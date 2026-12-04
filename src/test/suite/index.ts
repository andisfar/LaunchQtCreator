import * as path from 'path';
import * as glob from 'glob';

const Mocha: typeof import('mocha') = require('mocha-legacy');

export function run(): Promise<void> {
	// Create the mocha test
	const mocha = new Mocha({
		ui: 'tdd',
	});

	const testsRoot = path.resolve(__dirname, '..');

	return new Promise((c, e) => {
		glob('**/**.test.js', { cwd: testsRoot }, (err, files) => {
			if (err) {
				return e(err);
			}
			if (files.length === 0) {
				return e(new Error('No extension tests were discovered.'));
			}
			console.log('discovered test files:', files);

			// Add files to the test suite
			files.forEach(f => mocha.addFile(path.resolve(testsRoot, f)));

			try {
				// Run the mocha test
				mocha.run(failures => {
					console.log('mocha run finished, failures =', failures);
					if (failures > 0) {
						e(new Error(`${failures} tests failed.`));
					} else {
						c();
					}
				});
			} catch (err) {
				console.error('mocha run threw', err);
				e(err);
			}
		});
	});
}
