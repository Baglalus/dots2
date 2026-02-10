vim.cmd("nmap m <cmd> DapToggleBreakpoint <cr>")
vim.cmd("nmap . <cmd> DapContinue <cr>")
vim.cmd("nmap , <cmd> DapStepInto <cr>")
vim.cmd("nmap z <cmd> lua require('dapui').toggle() <cr>")
