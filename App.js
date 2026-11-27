import { useState } from 'react';
import Constants from 'expo-constants';
import { StatusBar } from 'expo-status-bar';
import { ActivityIndicator, Image, Platform, Pressable, StyleSheet, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { WebView } from 'react-native-webview';

const DEFAULT_LAN_IP = '192.168.100.106';
const WEB_APP_PORT = '5176';

function getWebAppUrl() {
  const hostUri = Constants.expoConfig?.hostUri || `${DEFAULT_LAN_IP}:8081`;
  const host = hostUri.replace(/^[a-z]+:\/\//i, '').split(':')[0] || DEFAULT_LAN_IP;
  return `http://${host}:${WEB_APP_PORT}`;
}

export default function App() {
  const webUrl = getWebAppUrl();
  const [loadError, setLoadError] = useState('');
  const [reloadCount, setReloadCount] = useState(0);

  if (Platform.OS === 'web') {
    return (
      <SafeAreaView style={styles.container}>
        <StatusBar style="dark" />
        <View style={styles.messageBox}>
          <Text style={styles.messageTitle}>Use the TSMS dashboard in the browser</Text>
          <Text style={styles.messageText}>Open http://localhost:5176 on this computer.</Text>
        </View>
      </SafeAreaView>
    );
  }

  if (loadError) {
    return (
      <SafeAreaView style={styles.container}>
        <StatusBar style="dark" />
        <View style={styles.messageBox}>
          <Image source={require('./assets/logo.png')} style={styles.loadingLogo} resizeMode="contain" />
          <Text style={styles.messageTitle}>Can’t connect to TSMS</Text>
          <Text style={styles.messageText}>Start the TSMS services on the computer and make sure this device is on the same Wi-Fi network.</Text>
          <Text style={styles.urlText}>{webUrl}</Text>
          <Pressable style={styles.retryButton} onPress={() => { setLoadError(''); setReloadCount((count) => count + 1); }}>
            <Text style={styles.retryButtonText}>Retry connection</Text>
          </Pressable>
        </View>
      </SafeAreaView>
    );
  }

  return (
    <SafeAreaView style={styles.container}>
      <StatusBar style="dark" />
      <WebView
        key={reloadCount}
        source={{ uri: webUrl }}
        startInLoadingState
        onLoadStart={() => setLoadError('')}
        onError={(event) => setLoadError(event.nativeEvent.description || 'Dashboard could not be reached.')}
        onHttpError={(event) => setLoadError(`Dashboard returned HTTP ${event.nativeEvent.statusCode}.`)}
        renderLoading={() => (
          <View style={styles.loadingContainer}>
            <Image source={require('./assets/logo.png')} style={styles.loadingLogo} resizeMode="contain" />
            <Text style={styles.loadingTitle}>Teacher and Staff Management System</Text>
            <ActivityIndicator size="large" color="#182226" />
          </View>
        )}
        javaScriptEnabled
        domStorageEnabled
        allowsInlineMediaPlayback
        mediaPlaybackRequiresUserAction={false}
      />
    </SafeAreaView>
  );
}

const styles = StyleSheet.create({
  container: {
    flex: 1,
    backgroundColor: '#f4f0e8',
  },
  messageBox: {
    flex: 1,
    justifyContent: 'center',
    alignItems: 'center',
    padding: 24,
    backgroundColor: '#f4f0e8',
  },
  messageTitle: {
    fontSize: 22,
    fontWeight: '700',
    color: '#182226',
    marginBottom: 12,
    textAlign: 'center',
  },
  messageText: {
    fontSize: 15,
    color: '#3f4b4e',
    textAlign: 'center',
    lineHeight: 24,
  },
  urlText: {
    marginTop: 12,
    color: '#647073',
    fontSize: 12,
    textAlign: 'center',
  },
  retryButton: {
    marginTop: 22,
    paddingHorizontal: 20,
    paddingVertical: 13,
    backgroundColor: '#487351',
  },
  retryButtonText: {
    color: '#fffdf8',
    fontSize: 14,
    fontWeight: '700',
  },
  loadingContainer: {
    ...StyleSheet.absoluteFillObject,
    backgroundColor: '#f4f0e8',
    alignItems: 'center',
    justifyContent: 'center',
    gap: 16,
  },
  loadingLogo: {
    width: 132,
    height: 132,
    borderRadius: 20,
  },
  loadingTitle: {
    maxWidth: 300,
    color: '#b4533c',
    fontSize: 13,
    fontWeight: '700',
    letterSpacing: 1.1,
    textAlign: 'center',
    textTransform: 'uppercase',
  },
});
