import * as path from 'path';
import { runTests } from 'vscode-test';

async function main(): Promise<void> {
    const projectPath = path.resolve(__dirname, '../..');
    const extensionDevelopmentPath = process.env.VSCODE_EXTENSION_PATH || projectPath;
    const extensionTestsPath = path.resolve(__dirname, 'suite');
    const testDataPath = path.join(projectPath, '.vscode-test');
    const version = process.env.VSCODE_VERSION || 'stable';
    const profile = `profile-${version.replace(/[^a-zA-Z0-9._-]/g, '_')}`;

    await runTests({
        version,
        vscodeExecutablePath: process.env.VSCODE_EXECUTABLE_PATH,
        extensionDevelopmentPath,
        extensionTestsPath,
        extensionTestsEnv: { LAUNCHQT_TEST_NODE: process.execPath },
        launchArgs: [
            `--user-data-dir=${path.join(testDataPath, profile)}`,
            `--extensions-dir=${path.join(testDataPath, 'extensions')}`,
            '--disable-workspace-trust'
        ]
    });
}

main().catch(error => {
    console.error('Extension tests failed:', error);
    process.exitCode = 1;
});
