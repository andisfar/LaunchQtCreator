import * as assert from 'assert';
import * as childProcess from 'child_process';
import * as fs from 'fs';
import * as path from 'path';
import * as vscode from 'vscode';
import { doOpenInQtDesigner } from '../../designer';

suite('Launch Qt Creator extension', () => {
    const calls: Array<{ executable: string; args: string[] }> = [];
    let execFileDescriptor: PropertyDescriptor;
    let launchError: NodeJS.ErrnoException | null;

    suiteSetup(async () => {
        const extension = vscode.extensions.getExtension('OralShaneCurtis-6510.launchqtcreator');
        assert.ok(extension, 'Extension should be available');
        await extension.activate();
        const config = vscode.workspace.getConfiguration('launchqtcreator');
        await config.update('qtCreatorPath', 'mock-creator', vscode.ConfigurationTarget.Global);
        await config.update('qtDesignerPath', 'mock-designer', vscode.ConfigurationTarget.Global);
    });

    setup(() => {
        calls.length = 0;
        launchError = null;
        const descriptor = Object.getOwnPropertyDescriptor(childProcess, 'execFile');
        assert.ok(descriptor, 'child_process.execFile should be available');
        execFileDescriptor = descriptor;
        Object.defineProperty(childProcess, 'execFile', {
            ...descriptor,
            value: (executable: string, args: string[], callback: (error: NodeJS.ErrnoException | null, stdout: string, stderr: string) => void) => {
                calls.push({ executable, args });
                setImmediate(() => callback(launchError, '', ''));
            }
        });
    });

    teardown(() => {
        Object.defineProperty(childProcess, 'execFile', execFileDescriptor);
    });

    suiteTeardown(async () => {
        const config = vscode.workspace.getConfiguration('launchqtcreator');
        await config.update('qtCreatorPath', undefined, vscode.ConfigurationTarget.Global);
        await config.update('qtDesignerPath', undefined, vscode.ConfigurationTarget.Global);
    });

    test('registers the extension commands', async () => {
        const commands = await vscode.commands.getCommands(true);
        for (const command of [
            'launchqtcreator.launchqtselection',
            'launchqtcreator.launchqtcreator',
            'launchqtcreator.launchqtdesigner',
            'launchqtcreator.openinqtcreator',
            'launchqtcreator.openinqtdesigner'
        ]) {
            assert.ok(commands.includes(command), `${command} should be registered`);
        }
    });

    test('includes the icons referenced by the extension manifest', () => {
        const extension = vscode.extensions.getExtension('OralShaneCurtis-6510.launchqtcreator');
        assert.ok(extension, 'Extension should be available');
        const manifest: {
            icon: string;
            contributes: { commands: Array<{ icon?: { light: string; dark: string } }> };
        } = extension.packageJSON;
        const icons = [manifest.icon];
        for (const command of manifest.contributes.commands) {
            if (command.icon) {
                icons.push(command.icon.light, command.icon.dark);
            }
        }
        for (const icon of icons) {
            assert.ok(fs.existsSync(path.join(extension.extensionPath, icon)), `${icon} should exist`);
        }
    });

    test('launches Creator and Designer with their expected arguments', async () => {
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.launchqtcreator'), true);
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.launchqtdesigner'), true);
        assert.deepStrictEqual(calls, [
            { executable: 'mock-creator', args: ['-color', 'teal'] },
            { executable: 'mock-designer', args: [] }
        ]);
    });

    test('opens supported project and form files in Creator', async () => {
        for (const name of ['project.pro', 'resources.qrc', 'CMakeLists.txt', 'form.UI']) {
            const file = vscode.Uri.file(path.join(__dirname, name));
            assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.openinqtcreator', file), true);
            assert.deepStrictEqual(calls[calls.length - 1], {
                executable: 'mock-creator',
                args: ['-color', 'teal', file.fsPath]
            });
        }
    });

    test('opens UI files in Designer', async () => {
        const file = vscode.Uri.file(path.join(__dirname, 'form with spaces.UI'));
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.openinqtdesigner', file), true);
        assert.deepStrictEqual(calls, [{ executable: 'mock-designer', args: [file.fsPath] }]);
    });

    test('rejects unsupported files without launching a process', async () => {
        const file = vscode.Uri.file(path.join(__dirname, 'notes.txt'));
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.openinqtcreator', file), false);
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.openinqtdesigner', file), false);
        const project = vscode.Uri.file(path.join(__dirname, 'project.pro'));
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.openinqtdesigner', project), false);
        assert.deepStrictEqual(calls, []);
    });

    test('starts a real process with the selected file as an argument', async () => {
        Object.defineProperty(childProcess, 'execFile', execFileDescriptor);
        const node = process.env.LAUNCHQT_TEST_NODE;
        assert.ok(node, 'Test Node executable should be available');
        const fixture = vscode.Uri.file(path.join(__dirname, '../fixtures/designer.js'));
        await doOpenInQtDesigner({ qtdesigner: node, qtfile: fixture });
    });

    test('reports process launch failures', async () => {
        launchError = new Error('test launch failure');
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.launchqtcreator'), false);
        assert.strictEqual(await vscode.commands.executeCommand('launchqtcreator.launchqtdesigner'), false);
    });
});
