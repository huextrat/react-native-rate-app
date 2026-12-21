import { fixupConfigRules } from '@eslint/compat';
import reactNative from '@react-native/eslint-config/flat';
import prettierRecommended from 'eslint-plugin-prettier/recommended';
import { defineConfig } from 'eslint/config';

export default defineConfig([
  // eslint-plugin-ft-flow (pulled in by the RN config) still uses the
  // ESLint 8 rule API.
  fixupConfigRules(reactNative),
  prettierRecommended,
  {
    rules: {
      'react/react-in-jsx-scope': 'off',
      '@typescript-eslint/no-shadow': 'off',
    },
  },
  {
    ignores: ['node_modules/', 'lib/', 'coverage/'],
  },
]);
