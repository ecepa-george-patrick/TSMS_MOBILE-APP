import { registerRootComponent } from 'expo';
import { SafeAreaProvider } from 'react-native-safe-area-context';

import App from './App';

function Root() {
	return (
		<SafeAreaProvider>
			<App />
		</SafeAreaProvider>
	);
}

// registerRootComponent registers Root with AppRegistry and configures it for
// Expo Go and native builds.
registerRootComponent(Root);
