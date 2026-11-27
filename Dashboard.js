import { useEffect, useMemo, useState } from 'react';
import { ActivityIndicator, FlatList, Image, Pressable, ScrollView, StyleSheet, Text, TextInput, View } from 'react-native';

const ROLE_OPTIONS = [
  'Administrator',
  'Head Teacher',
  'Deputy Head Teacher',
  'Teacher',
  'Human Resource Officer',
  'School Secretary',
  'Accountant',
  'Cook',
  'Store Keeper'
];

const ROLE_PERMISSIONS = {
  Administrator: ['staff', 'organization', 'planning', 'operations'],
  'Head Teacher': ['organization', 'planning', 'operations'],
  'Deputy Head Teacher': ['planning', 'operations'],
  Teacher: ['operations'],
  'Human Resource Officer': ['organization', 'operations'],
  'School Secretary': ['organization', 'operations'],
  Accountant: ['operations'],
  Cook: ['operations'],
  'Store Keeper': ['operations']
};

const SECTION_ORDER = ['staff', 'organization', 'planning', 'operations'];

export default function Dashboard({ session, onLogout, apiUrl }) {
  const [activeSection, setActiveSection] = useState('staff');
  const [message, setMessage] = useState('');
  const [staff, setStaff] = useState([]);
  const [selectedStaff, setSelectedStaff] = useState(null);
  const [detailsLoading, setDetailsLoading] = useState(false);
  const [departments, setDepartments] = useState([]);
  const [terms, setTerms] = useState([]);
  const [subjects, setSubjects] = useState([]);
  const [classes, setClasses] = useState([]);
  const [allocations, setAllocations] = useState([]);
  const [leaveRecords, setLeaveRecords] = useState([]);
  const [attendanceRecords, setAttendanceRecords] = useState([]);
  const [resetRequests, setResetRequests] = useState([]);
  const [loading, setLoading] = useState(false);
  const [saving, setSaving] = useState(false);
  const [departmentForm, setDepartmentForm] = useState({ department_name: '', department_type: 'Academic', description: '' });
  const [accountForm, setAccountForm] = useState({ staff_id: '', username: '', password: '', role: 'Head Teacher' });
  const [termForm, setTermForm] = useState({ academic_year: '', term_name: 'Term 1', start_date: '', end_date: '', is_current: false });
  const [subjectForm, setSubjectForm] = useState({ subject_code: '', subject_name: '', school_level: 'Primary' });
  const [classForm, setClassForm] = useState({ class_name: '', stream: '', school_level: 'Primary', capacity: '' });
  const [allocationForm, setAllocationForm] = useState({ staff_id: '', subject_id: '', class_id: '', term_id: '', periods_per_week: '1' });
  const [leaveForm, setLeaveForm] = useState({ staff_id: '', leave_type: 'Annual', start_date: '', end_date: '', days_taken: '1' });
  const [attendanceForm, setAttendanceForm] = useState({ staff_id: '', attendance_date: '', time_in: '', time_out: '', status: 'Present' });

  const allowedSections = useMemo(() => ROLE_PERMISSIONS[session?.user?.role] || ['staff'], [session]);

  const allRoles = ['Administrator', 'Head Teacher', 'Deputy Head Teacher', 'Teacher', 'Human Resource Officer', 'School Secretary', 'Accountant', 'Cook', 'Store Keeper'];

  // Send one request to the backend.
  // Add the login token so the backend knows which user is making the request.
  async function request(path, options = {}) {
    const response = await fetch(`${apiUrl}${path}`, {
      ...options,
      headers: {
        'Content-Type': 'application/json',
        Authorization: `Bearer ${session.token}`,
        ...(options.headers || {})
      }
    });
    const result = await response.json();
    if (!response.ok) throw new Error(result.message || 'Request failed.');
    return result;
  }

  // Load the records needed by the selected dashboard section.
  // The section name decides which database lists are requested.
  async function loadSection(section) {
    setLoading(true);
    setMessage('');
    try {
      if (section === 'staff') {
        setStaff(await request('/staff'));
      } else if (section === 'organization') {
        setDepartments(await request('/departments'));
        if (session.user.role === 'Administrator') {
          setResetRequests(await request('/password-resets/requests'));
        }
      } else if (section === 'planning') {
        setTerms(await request('/terms'));
        setSubjects(await request('/subjects'));
        setClasses(await request('/classes'));
        setAllocations(await request('/allocations'));
      } else if (section === 'operations') {
        setLeaveRecords(await request('/leave'));
        setAttendanceRecords(await request('/attendance'));
      }
    } catch (error) {
      setMessage(error.message || 'Failed to load dashboard data.');
    } finally {
      setLoading(false);
    }
  }

  // Open one staff member's profile and load the full record from the backend.
  async function openStaffDetails(staffId) {
    setDetailsLoading(true);
    setMessage('');
    try {
      setSelectedStaff(await request(`/staff/${staffId}`));
    } catch (error) {
      setMessage(error.message || 'Could not load staff details.');
    } finally {
      setDetailsLoading(false);
    }
  }

  // Close the profile and return to the staff list.
  function closeStaffDetails() {
    setSelectedStaff(null);
  }

  // Select the first section allowed for this user's role when the dashboard opens.
  // Then load the data for that section.
  useEffect(() => {
    const firstAllowed = allowedSections.includes(activeSection) ? activeSection : allowedSections[0];
    setActiveSection(firstAllowed);
    loadSection(firstAllowed);
  }, [session, allowedSections]);

  // Save a new department in the database, clear the form, and reload the department list.
  async function createDepartment() {
    setSaving(true);
    try {
      await request('/departments', { method: 'POST', body: JSON.stringify(departmentForm) });
      setDepartmentForm({ department_name: '', department_type: 'Academic', description: '' });
      setMessage('Department created successfully.');
      loadSection('organization');
    } catch (error) {
      setMessage(error.message || 'Department could not be created.');
    } finally {
      setSaving(false);
    }
  }

  // Create a login account and connect it to the selected staff member.
  // Only an Administrator is allowed to perform this action.
  async function createAccount() {
    if (session.user.role !== 'Administrator') {
      setMessage('Only the administrator can create staff accounts.');
      return;
    }
    setSaving(true);
    try {
      await request('/auth/users', { method: 'POST', body: JSON.stringify({ ...accountForm, full_name: staff.find((person) => String(person.staff_id) === String(accountForm.staff_id)) ? `${staff.find((person) => String(person.staff_id) === String(accountForm.staff_id)).first_name} ${staff.find((person) => String(person.staff_id) === String(accountForm.staff_id)).last_name}` : '', linked_id: accountForm.staff_id }) });
      setAccountForm({ staff_id: '', username: '', password: '', role: 'Head Teacher' });
      setMessage('Login account created.');
      loadSection('organization');
    } catch (error) {
      setMessage(error.message || 'Could not create login account.');
    } finally {
      setSaving(false);
    }
  }

  // Ask the backend to create and email fresh login credentials for a staff member.
  async function resendCredentials() {
    if (!accountForm.staff_id) {
      setMessage('Choose a staff member before resending credentials.');
      return;
    }
    setSaving(true);
    try {
      const result = await request('/auth/users/resend-credentials', {
        method: 'POST',
        body: JSON.stringify({ linked_id: accountForm.staff_id })
      });
      setMessage(result.message || 'Credentials sent.');
    } catch (error) {
      setMessage(error.message || 'Could not resend credentials.');
    } finally {
      setSaving(false);
    }
  }

  // Approve a password-reset request, then reload the organization section.
  async function approveResetRequest(requestId) {
    setSaving(true);
    try {
      const result = await request(`/password-resets/requests/${requestId}/approve`, { method: 'POST' });
      setMessage(result.message || 'Reset request approved.');
      loadSection('organization');
    } catch (error) {
      setMessage(error.message || 'Could not approve the request.');
    } finally {
      setSaving(false);
    }
  }

  // Save a new academic term and reload the planning data.
  async function createTerm() {
    setSaving(true);
    try {
      await request('/terms', { method: 'POST', body: JSON.stringify(termForm) });
      setTermForm({ academic_year: '', term_name: 'Term 1', start_date: '', end_date: '', is_current: false });
      setMessage('Term saved.');
      loadSection('planning');
    } catch (error) {
      setMessage(error.message || 'Could not create term.');
    } finally {
      setSaving(false);
    }
  }

  // Save a new subject and reload subjects, classes, and allocations.
  async function createSubject() {
    setSaving(true);
    try {
      await request('/subjects', { method: 'POST', body: JSON.stringify(subjectForm) });
      setSubjectForm({ subject_code: '', subject_name: '', school_level: 'Primary' });
      setMessage('Subject saved.');
      loadSection('planning');
    } catch (error) {
      setMessage(error.message || 'Could not create subject.');
    } finally {
      setSaving(false);
    }
  }

  // Save a new class and reload the planning data.
  async function createClass() {
    setSaving(true);
    try {
      await request('/classes', { method: 'POST', body: JSON.stringify(classForm) });
      setClassForm({ class_name: '', stream: '', school_level: 'Primary', capacity: '' });
      setMessage('Class saved.');
      loadSection('planning');
    } catch (error) {
      setMessage(error.message || 'Could not create class.');
    } finally {
      setSaving(false);
    }
  }

  // Assign a staff member to a subject and class for a term.
  // Convert periods per week from text to a number before sending it to the backend.
  async function createAllocation() {
    setSaving(true);
    try {
      await request('/allocations', { method: 'POST', body: JSON.stringify({ ...allocationForm, periods_per_week: Number(allocationForm.periods_per_week) }) });
      setAllocationForm({ staff_id: '', subject_id: '', class_id: '', term_id: '', periods_per_week: '1' });
      setMessage('Allocation saved.');
      loadSection('planning');
    } catch (error) {
      setMessage(error.message || 'Could not create allocation.');
    } finally {
      setSaving(false);
    }
  }

  // Submit a leave request and refresh the leave and attendance lists.
  async function createLeave() {
    setSaving(true);
    try {
      await request('/leave', { method: 'POST', body: JSON.stringify({ ...leaveForm, days_taken: Number(leaveForm.days_taken) }) });
      setLeaveForm({ staff_id: '', leave_type: 'Annual', start_date: '', end_date: '', days_taken: '1' });
      setMessage('Leave request submitted.');
      loadSection('operations');
    } catch (error) {
      setMessage(error.message || 'Could not submit leave.');
    } finally {
      setSaving(false);
    }
  }

  // Save one attendance record and refresh the operations section.
  async function createAttendance() {
    setSaving(true);
    try {
      await request('/attendance', { method: 'POST', body: JSON.stringify(attendanceForm) });
      setAttendanceForm({ staff_id: '', attendance_date: '', time_in: '', time_out: '', status: 'Present' });
      setMessage('Attendance recorded.');
      loadSection('operations');
    } catch (error) {
      setMessage(error.message || 'Could not save attendance.');
    } finally {
      setSaving(false);
    }
  }

  const renderSection = () => {
    if (activeSection === 'staff') {
      return (
        <View>
          <View style={styles.overview}>
            <View style={styles.overviewCopy}>
              <Text style={styles.eyebrow}>PEOPLE & OPERATIONS</Text>
              <Text style={styles.overviewTitle}>Know your team at a glance.</Text>
              <Text style={styles.overviewText}>View and manage your school staff records from one connected workspace.</Text>
            </View>
            <View style={styles.statBlock}>
              <Text style={styles.statNumber}>{staff.length}</Text>
              <Text style={styles.statLabel}>staff records</Text>
            </View>
          </View>
          <View style={[styles.panel, styles.directoryPanel]}>
          {selectedStaff ? (
            <View>
              <Pressable style={styles.secondaryButton} onPress={closeStaffDetails}>
                <Text style={styles.secondaryButtonText}>Back to staff list</Text>
              </Pressable>
              <Text style={styles.sectionTitle}>Staff details</Text>
              <View style={styles.detailsBlock}>
                <Text style={styles.detailLabel}>Full name</Text>
                <Text style={styles.detailValue}>{selectedStaff.first_name} {selectedStaff.last_name}</Text>
                <Text style={styles.detailLabel}>Staff number</Text>
                <Text style={styles.detailValue}>{selectedStaff.staff_no || 'Not recorded'}</Text>
                <Text style={styles.detailLabel}>Staff type</Text>
                <Text style={styles.detailValue}>{selectedStaff.staff_type || 'Not recorded'}</Text>
                <Text style={styles.detailLabel}>Job title</Text>
                <Text style={styles.detailValue}>{selectedStaff.job_title || 'Not recorded'}</Text>
                <Text style={styles.detailLabel}>Department</Text>
                <Text style={styles.detailValue}>{selectedStaff.department_name || 'Unassigned'}</Text>
                <Text style={styles.detailLabel}>Status</Text>
                <Text style={styles.detailValue}>{selectedStaff.status || 'Not recorded'}</Text>
                <Text style={styles.detailLabel}>Email</Text>
                <Text style={styles.detailValue}>{selectedStaff.email || 'No email on file'}</Text>
                <Text style={styles.detailLabel}>Date joined</Text>
                <Text style={styles.detailValue}>{selectedStaff.date_joined || 'Not recorded'}</Text>
              </View>
            </View>
          ) : (
            <>
              <Text style={styles.sectionTitle}>Staff records</Text>
              <Text style={styles.meta}>{staff.length} staff members</Text>
              {staff.length ? (
                <FlatList data={staff} scrollEnabled={false} keyExtractor={(item) => String(item.staff_id)} renderItem={({ item }) => (
                  <Pressable style={styles.card} onPress={() => openStaffDetails(item.staff_id)}>
                    <Text style={styles.cardTitle}>{item.first_name} {item.last_name}</Text>
                    <Text style={styles.cardText}>{item.staff_type || 'Staff'} • {item.department_name || 'Unassigned'}</Text>
                    <Text style={styles.cardText}>{item.email || 'No email on file'}</Text>
                    <Text style={styles.openDetails}>View details</Text>
                  </Pressable>
                )} />
              ) : <Text style={styles.empty}>No staff records loaded.</Text>}
            </>
          )}
          </View>
        </View>
      );
    }

    if (activeSection === 'organization') {
      return (
        <ScrollView>
          <View style={styles.panel}>
            <Text style={styles.sectionTitle}>Departments</Text>
            <TextInput style={styles.input} placeholder="Department name" value={departmentForm.department_name} onChangeText={(value) => setDepartmentForm({ ...departmentForm, department_name: value })} />
            <TextInput style={styles.input} placeholder="Department type" value={departmentForm.department_type} onChangeText={(value) => setDepartmentForm({ ...departmentForm, department_type: value })} />
            <TextInput style={styles.input} placeholder="Description" value={departmentForm.description} onChangeText={(value) => setDepartmentForm({ ...departmentForm, description: value })} />
            <Pressable style={styles.primaryButton} onPress={createDepartment} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Add department'}</Text></Pressable>
            {departments.length ? (
              departments.map((department) => (
                <View key={department.department_id} style={styles.card}>
                  <Text style={styles.cardTitle}>{department.department_name}</Text>
                  <Text style={styles.cardText}>{department.department_type} • {department.staff_count || 0} staff</Text>
                </View>
              ))
            ) : <Text style={styles.empty}>No departments yet.</Text>}
          </View>

          {session.user.role === 'Administrator' ? (
            <View style={styles.panel}>
              <Text style={styles.sectionTitle}>Admin access</Text>
              <Text style={styles.meta}>Create linked login accounts</Text>
              <TextInput style={styles.input} placeholder="Staff ID" keyboardType="numeric" value={accountForm.staff_id} onChangeText={(value) => setAccountForm({ ...accountForm, staff_id: value })} />
              <TextInput style={styles.input} placeholder="Username" autoCapitalize="none" value={accountForm.username} onChangeText={(value) => setAccountForm({ ...accountForm, username: value })} />
              <TextInput style={styles.input} placeholder="Temporary password" secureTextEntry value={accountForm.password} onChangeText={(value) => setAccountForm({ ...accountForm, password: value })} />

              <View style={styles.roleGroup}>
                <Text style={styles.roleLabel}>Choose role</Text>
                {allRoles.map((role) => (
                  <Pressable
                    key={role}
                    style={[styles.roleOption, accountForm.role === role && styles.roleOptionSelected]}
                    onPress={() => setAccountForm({ ...accountForm, role })}
                  >
                    <Text style={[styles.roleOptionText, accountForm.role === role && styles.roleOptionTextSelected]}>{role}</Text>
                  </Pressable>
                ))}
              </View>

              <Pressable style={styles.primaryButton} onPress={createAccount} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Create login account'}</Text></Pressable>
              <Pressable style={styles.secondaryButton} onPress={resendCredentials} disabled={saving}><Text style={styles.secondaryButtonText}>Resend credentials</Text></Pressable>

              <Text style={styles.meta}>Pending reset approvals</Text>
              {resetRequests.length ? (
                resetRequests.filter((request) => request.status === 'Pending').map((request) => (
                  <View key={request.request_id} style={styles.card}>
                    <Text style={styles.cardTitle}>{request.full_name}</Text>
                    <Text style={styles.cardText}>{request.email || 'No email on staff record'}</Text>
                    <Pressable style={styles.secondaryButton} onPress={() => approveResetRequest(request.request_id)}><Text style={styles.secondaryButtonText}>Approve and email link</Text></Pressable>
                  </View>
                ))
              ) : <Text style={styles.empty}>No pending password requests.</Text>}
            </View>
          ) : null}
        </ScrollView>
      );
    }

    if (activeSection === 'planning') {
      return (
        <ScrollView>
          <View style={styles.panel}>
            <Text style={styles.sectionTitle}>Terms</Text>
            <TextInput style={styles.input} placeholder="Academic year" value={termForm.academic_year} onChangeText={(value) => setTermForm({ ...termForm, academic_year: value })} />
            <TextInput style={styles.input} placeholder="Term name" value={termForm.term_name} onChangeText={(value) => setTermForm({ ...termForm, term_name: value })} />
            <TextInput style={styles.input} placeholder="Start date" value={termForm.start_date} onChangeText={(value) => setTermForm({ ...termForm, start_date: value })} />
            <TextInput style={styles.input} placeholder="End date" value={termForm.end_date} onChangeText={(value) => setTermForm({ ...termForm, end_date: value })} />
            <Pressable style={styles.primaryButton} onPress={createTerm} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Add term'}</Text></Pressable>
            {terms.length ? terms.map((term) => <View key={term.term_id} style={styles.card}><Text style={styles.cardTitle}>{term.academic_year} - {term.term_name}</Text><Text style={styles.cardText}>{term.start_date} to {term.end_date}</Text></View>) : <Text style={styles.empty}>No terms set.</Text>}
          </View>

          <View style={styles.panel}>
            <Text style={styles.sectionTitle}>Subjects</Text>
            <TextInput style={styles.input} placeholder="Subject code" value={subjectForm.subject_code} onChangeText={(value) => setSubjectForm({ ...subjectForm, subject_code: value })} />
            <TextInput style={styles.input} placeholder="Subject name" value={subjectForm.subject_name} onChangeText={(value) => setSubjectForm({ ...subjectForm, subject_name: value })} />
            <TextInput style={styles.input} placeholder="School level" value={subjectForm.school_level} onChangeText={(value) => setSubjectForm({ ...subjectForm, school_level: value })} />
            <Pressable style={styles.primaryButton} onPress={createSubject} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Add subject'}</Text></Pressable>
            {subjects.length ? subjects.map((subject) => <View key={subject.subject_id} style={styles.card}><Text style={styles.cardTitle}>{subject.subject_code} - {subject.subject_name}</Text><Text style={styles.cardText}>{subject.school_level}</Text></View>) : <Text style={styles.empty}>No subjects set.</Text>}
          </View>

          <View style={styles.panel}>
            <Text style={styles.sectionTitle}>Classes</Text>
            <TextInput style={styles.input} placeholder="Class name" value={classForm.class_name} onChangeText={(value) => setClassForm({ ...classForm, class_name: value })} />
            <TextInput style={styles.input} placeholder="Stream" value={classForm.stream} onChangeText={(value) => setClassForm({ ...classForm, stream: value })} />
            <TextInput style={styles.input} placeholder="School level" value={classForm.school_level} onChangeText={(value) => setClassForm({ ...classForm, school_level: value })} />
            <TextInput style={styles.input} placeholder="Capacity" keyboardType="numeric" value={classForm.capacity} onChangeText={(value) => setClassForm({ ...classForm, capacity: value })} />
            <Pressable style={styles.primaryButton} onPress={createClass} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Add class'}</Text></Pressable>
            {classes.length ? classes.map((schoolClass) => <View key={schoolClass.class_id} style={styles.card}><Text style={styles.cardTitle}>{schoolClass.class_name}{schoolClass.stream ? ` ${schoolClass.stream}` : ''}</Text><Text style={styles.cardText}>{schoolClass.school_level} • Capacity {schoolClass.capacity || 'n/a'}</Text></View>) : <Text style={styles.empty}>No classes set.</Text>}
          </View>

          <View style={styles.panel}>
            <Text style={styles.sectionTitle}>Allocations</Text>
            <TextInput style={styles.input} placeholder="Staff ID" keyboardType="numeric" value={allocationForm.staff_id} onChangeText={(value) => setAllocationForm({ ...allocationForm, staff_id: value })} />
            <TextInput style={styles.input} placeholder="Subject ID" keyboardType="numeric" value={allocationForm.subject_id} onChangeText={(value) => setAllocationForm({ ...allocationForm, subject_id: value })} />
            <TextInput style={styles.input} placeholder="Class ID" keyboardType="numeric" value={allocationForm.class_id} onChangeText={(value) => setAllocationForm({ ...allocationForm, class_id: value })} />
            <TextInput style={styles.input} placeholder="Term ID" keyboardType="numeric" value={allocationForm.term_id} onChangeText={(value) => setAllocationForm({ ...allocationForm, term_id: value })} />
            <TextInput style={styles.input} placeholder="Periods per week" keyboardType="numeric" value={allocationForm.periods_per_week} onChangeText={(value) => setAllocationForm({ ...allocationForm, periods_per_week: value })} />
            <Pressable style={styles.primaryButton} onPress={createAllocation} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Add allocation'}</Text></Pressable>
            {allocations.length ? allocations.map((allocation) => <View key={allocation.allocation_id} style={styles.card}><Text style={styles.cardTitle}>{allocation.teacher_name}</Text><Text style={styles.cardText}>{allocation.subject_name} • {allocation.class_name} • {allocation.periods_per_week} periods</Text></View>) : <Text style={styles.empty}>No allocations set.</Text>}
          </View>
        </ScrollView>
      );
    }

    return (
      <ScrollView>
        <View style={styles.panel}>
          <Text style={styles.sectionTitle}>Leave</Text>
          <TextInput style={styles.input} placeholder="Staff ID" keyboardType="numeric" value={leaveForm.staff_id} onChangeText={(value) => setLeaveForm({ ...leaveForm, staff_id: value })} />
          <TextInput style={styles.input} placeholder="Leave type" value={leaveForm.leave_type} onChangeText={(value) => setLeaveForm({ ...leaveForm, leave_type: value })} />
          <TextInput style={styles.input} placeholder="Start date" value={leaveForm.start_date} onChangeText={(value) => setLeaveForm({ ...leaveForm, start_date: value })} />
          <TextInput style={styles.input} placeholder="End date" value={leaveForm.end_date} onChangeText={(value) => setLeaveForm({ ...leaveForm, end_date: value })} />
          <TextInput style={styles.input} placeholder="Days taken" keyboardType="numeric" value={leaveForm.days_taken} onChangeText={(value) => setLeaveForm({ ...leaveForm, days_taken: value })} />
          <Pressable style={styles.primaryButton} onPress={createLeave} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Submit leave'}</Text></Pressable>
          {leaveRecords.length ? leaveRecords.map((record) => <View key={record.leave_id} style={styles.card}><Text style={styles.cardTitle}>{record.staff_name || `Staff #${record.staff_id}`}</Text><Text style={styles.cardText}>{record.leave_type} • {record.start_date} to {record.end_date}</Text></View>) : <Text style={styles.empty}>No leave records.</Text>}
        </View>

        <View style={styles.panel}>
          <Text style={styles.sectionTitle}>Attendance</Text>
          <TextInput style={styles.input} placeholder="Staff ID" keyboardType="numeric" value={attendanceForm.staff_id} onChangeText={(value) => setAttendanceForm({ ...attendanceForm, staff_id: value })} />
          <TextInput style={styles.input} placeholder="Date" value={attendanceForm.attendance_date} onChangeText={(value) => setAttendanceForm({ ...attendanceForm, attendance_date: value })} />
          <TextInput style={styles.input} placeholder="Time in" value={attendanceForm.time_in} onChangeText={(value) => setAttendanceForm({ ...attendanceForm, time_in: value })} />
          <TextInput style={styles.input} placeholder="Time out" value={attendanceForm.time_out} onChangeText={(value) => setAttendanceForm({ ...attendanceForm, time_out: value })} />
          <TextInput style={styles.input} placeholder="Status" value={attendanceForm.status} onChangeText={(value) => setAttendanceForm({ ...attendanceForm, status: value })} />
          <Pressable style={styles.primaryButton} onPress={createAttendance} disabled={saving}><Text style={styles.primaryButtonText}>{saving ? 'Saving...' : 'Save attendance'}</Text></Pressable>
          {attendanceRecords.length ? attendanceRecords.map((record) => <View key={record.attendance_id} style={styles.card}><Text style={styles.cardTitle}>{record.staff_name || `Staff #${record.staff_id}`}</Text><Text style={styles.cardText}>{record.attendance_date} • {record.status}</Text></View>) : <Text style={styles.empty}>No attendance records.</Text>}
        </View>
      </ScrollView>
    );
  };

  return (
    <View style={styles.container}>
      <View style={styles.header}>
        <View style={styles.brandBlock}>
          <Image source={require('./assets/logo.png')} style={styles.dashboardLogo} resizeMode="contain" />
          <View>
            <Text style={styles.kicker}>TEACHER AND STAFF MANAGEMENT SYSTEM</Text>
            <Text style={styles.brandTitle}>TSMS</Text>
            <Text style={styles.brandSubtitle}>School operations</Text>
          </View>
        </View>
        <View style={styles.accountBlock}>
          <Text style={styles.accountName}>{session.user.full_name}</Text>
          <Text style={styles.accountRole}>{session.user.role}</Text>
          <Pressable onPress={onLogout}><Text style={styles.signOut}>Sign out</Text></Pressable>
        </View>
      </View>

      <ScrollView horizontal showsHorizontalScrollIndicator={false} style={styles.tabs} contentContainerStyle={styles.tabsContent}>
        {SECTION_ORDER.filter((section) => allowedSections.includes(section)).map((section) => (
          <Pressable key={section} style={[styles.tab, activeSection === section && styles.tabActive]} onPress={() => setActiveSection(section)}>
            <Text style={styles.tabNumber}>{String(SECTION_ORDER.indexOf(section) + 1).padStart(2, '0')}</Text>
            <Text style={[styles.tabText, activeSection === section && styles.tabTextActive]}>{section.charAt(0).toUpperCase() + section.slice(1)}</Text>
          </Pressable>
        ))}
      </ScrollView>

      {message ? <Text style={styles.message}>{message}</Text> : null}
      {loading ? <ActivityIndicator color="#e36d4c" /> : renderSection()}
    </View>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: '#f4f0e8', padding: 18 },
  header: { marginHorizontal: -18, marginTop: -18, marginBottom: 16, padding: 18, backgroundColor: '#182226', flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between' },
  brandBlock: { flexDirection: 'row', alignItems: 'center', flex: 1 },
  dashboardLogo: { width: 46, height: 46, marginRight: 10 },
  kicker: { color: '#f3b37c', fontSize: 9, fontWeight: '700', letterSpacing: 0.8, maxWidth: 190 },
  brandTitle: { color: '#fffdf8', fontSize: 26, fontWeight: '700', marginTop: 2 },
  brandSubtitle: { color: '#b9c9c0', fontSize: 11 },
  accountBlock: { alignItems: 'flex-end', maxWidth: 150 },
  accountName: { color: '#fffdf8', fontSize: 12, fontWeight: '700', textAlign: 'right' },
  accountRole: { color: '#b9c9c0', fontSize: 10, marginTop: 2, textAlign: 'right' },
  signOut: { color: '#f3b37c', fontWeight: '700', fontSize: 11, marginTop: 8 },
  tabs: { maxHeight: 54, marginBottom: 16, marginHorizontal: -4 },
  tabsContent: { gap: 8, paddingHorizontal: 4 },
  tab: { minWidth: 94, paddingHorizontal: 12, paddingVertical: 8, borderWidth: 1, borderColor: '#d8d5cc', backgroundColor: '#fffdf8' },
  tabActive: { backgroundColor: '#182226', borderColor: '#182226' },
  tabNumber: { color: '#b4533c', fontSize: 9, fontWeight: '700', marginBottom: 2 },
  tabText: { color: '#647073', fontSize: 12, fontWeight: '700' },
  tabTextActive: { color: '#fffdf8' },
  overview: { flexDirection: 'row', justifyContent: 'space-between', marginBottom: 16, padding: 18, backgroundColor: '#e5eee8', borderTopWidth: 4, borderTopColor: '#182226' },
  overviewCopy: { flex: 1, paddingRight: 12 },
  eyebrow: { color: '#b4533c', fontSize: 9, fontWeight: '700', letterSpacing: 1.1, marginBottom: 6 },
  overviewTitle: { color: '#182226', fontSize: 22, fontWeight: '700', lineHeight: 27 },
  overviewText: { color: '#647073', fontSize: 12, lineHeight: 18, marginTop: 7 },
  statBlock: { minWidth: 78, justifyContent: 'center', alignItems: 'center', borderLeftWidth: 1, borderLeftColor: '#cbd9d1' },
  statNumber: { color: '#182226', fontSize: 28, fontWeight: '700' },
  statLabel: { color: '#647073', fontSize: 10, textAlign: 'center' },
  panel: { marginBottom: 18, padding: 14, backgroundColor: '#fffdf8', borderWidth: 1, borderColor: '#e5dfd2' },
  directoryPanel: { borderTopWidth: 4, borderTopColor: '#182226' },
  sectionTitle: { marginBottom: 8, color: '#182226', fontSize: 18, fontWeight: '700' },
  meta: { marginBottom: 10, color: '#647073', fontWeight: '700' },
  input: { marginBottom: 10, padding: 12, borderWidth: 1, borderColor: '#d8d5cc', backgroundColor: '#fff', fontSize: 14 },
  primaryButton: { alignItems: 'center', padding: 12, backgroundColor: '#182226', marginBottom: 10 },
  primaryButtonText: { color: '#fffdf8', fontWeight: '700' },
  secondaryButton: { alignItems: 'center', padding: 12, backgroundColor: '#e9efe7', marginBottom: 10 },
  secondaryButtonText: { color: '#182226', fontWeight: '700' },
  card: { marginTop: 10, padding: 12, backgroundColor: '#f7f3ee', borderWidth: 1, borderColor: '#e5dfd2' },
  cardTitle: { color: '#182226', fontSize: 15, fontWeight: '700' },
  cardText: { marginTop: 4, color: '#647073', fontSize: 12 },
  openDetails: { marginTop: 10, color: '#b4533c', fontSize: 12, fontWeight: '700' },
  detailsBlock: { marginTop: 8, padding: 12, backgroundColor: '#f7f3ee', borderWidth: 1, borderColor: '#e5dfd2' },
  detailLabel: { marginTop: 10, color: '#647073', fontSize: 12, fontWeight: '700' },
  detailValue: { marginTop: 3, color: '#182226', fontSize: 15 },
  empty: { paddingVertical: 12, color: '#647073' },
  message: { marginBottom: 12, color: '#ae3d3d', fontWeight: '700' },
  roleGroup: { marginTop: 8, marginBottom: 12 },
  roleLabel: { marginBottom: 8, color: '#647073', fontWeight: '700' },
  roleOption: { paddingVertical: 10, paddingHorizontal: 12, borderWidth: 1, borderColor: '#d8d5cc', backgroundColor: '#fff', marginBottom: 8 },
  roleOptionSelected: { borderColor: '#182226', backgroundColor: '#eef3ee' },
  roleOptionText: { color: '#182226', fontWeight: '700' },
  roleOptionTextSelected: { color: '#182226' },
});
