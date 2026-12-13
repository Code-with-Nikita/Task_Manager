INSERT INTO tasks (title, description, status, priority, due_date) VALUES
 ('Prepare weekly report', 'Collect numbers from the team and draft the summary.', 'in_progress', 'high',   date('now', '+2 days')),
 ('Buy groceries',         'Milk, eggs, vegetables, rice.',                         'todo',        'medium', date('now', '+1 day')),
 ('Book dentist appointment', 'Call the clinic for a check-up slot.',              'todo',        'low',    date('now', '+7 days')),
 ('Pay electricity bill',  'Due at the end of the week.',                           'todo',        'high',   date('now', '+3 days')),
 ('Review pull requests',  'Review the two open PRs on the project repo.',          'done',        'medium', date('now', '-1 day')),
 ('Plan weekend trip',     'Pick a destination and check train tickets.',           'in_progress', 'low',    NULL);
