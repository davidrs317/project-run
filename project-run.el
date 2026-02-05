;; project-run.el --- Use `compile' to run project -*- lexical-binding: t; -*-

;; Copyright (C) 2026 David Sullivan

;; Author: David Sullivan
;; Created: 02 Feb 2026
;; Version: 0.1
;; Keywords: project, run, compile
;; URL: https://github.com/davidrs317/project-run
;; Package-Requires: ((project "0.11.1"))

;; This file is not part of GNU Emacs.

;; This program is free software: you can redistribute it and/or modify it under
;; the terms of the GNU General Public License as published by the Free Software
;; Foundation (FSF), either version 3 of the License, or (at the option of the
;; reader) any later version.

;; This program is distributed in the hope that it will be useful, but WITHOUT
;; ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS
;; FOR A PARTICULAR PURPOSE. See the GNU General Public License for more
;; details.

;; A copy of the GNU General Public License should have been received along with
;; this program. If not, see <http://www.gnu.org/licenses/>.

;;; Commentary:
;; This package provides an interface for executing a command to perform the
;; "run step" of a program. This is a convenience interface because it uses
;; the same `compile' functionality as `project-compile' but is useful for
;; projects with run steps that are separate from their compile step.

;;; Code:

(defgroup project-run nil
  "Provide an interface to execute \"run step\" commands on a project."
  :group 'project
  :prefix "project-configure")


;;; ###autoload
(defcustom project-run-command ""
  "Command to run in order to execute a project's run step.
The default value is an empty string."
  :group 'project-run
  :type 'string)


;;;###autoload
(defun project-run-run ()
  "Execute the `project-run-command' to perform project's run step."
  (declare (interactive-only compile))
  (interactive)
  (let ((default-directory (project-root (project-current t)))
		(compilation-buffer-name-function
		 (or project-compilation-buffer-name-function
			 compilation-buffer-name-function)))
	(compile project-run-command)))

(provide 'project-run)
;;; project-run.el ends here
