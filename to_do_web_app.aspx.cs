using System;
using System.Linq;
using System.Threading.Tasks;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace to_do_list
{
    public partial class to_do_web_app : System.Web.UI.Page
    {
        // your EF context
        ToDoDBEntities3 db = new ToDoDBEntities3();

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadTasks();
        }

        // Load all tasks into Repeater
        private void LoadTasks()
        {
            var tasks = db.Tasks.ToList();
            taskRepeater.DataSource = tasks;
            taskRepeater.DataBind();
        }

        // Add a new task
        protected void AddTaskButton_Click(object sender, EventArgs e)
        {
            if (!string.IsNullOrWhiteSpace(taskInput.Text))
            {
                var task = new Task
                {
                    TaskName = taskInput.Text.Trim(),
                    TaskDescription = taskDescInput.Text.Trim()
                };  

                db.Tasks.Add(task);
                db.SaveChanges();

                taskInput.Text = "";
                taskDescInput.Text = "";
                LoadTasks();
            }
        }

        // Handle Repeater commands (Edit/Delete/Update/Cancel)
        protected void taskRepeater_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "DeleteTask")
            {
                var task = db.Tasks.Find(id);
                if (task != null)
                {
                    db.Tasks.Remove(task);
                    db.SaveChanges();
                    LoadTasks();
                }
            }
            else if (e.CommandName == "EditTask")
            {
                // store taskId in ViewState so we know which one is being edited
                ViewState["EditTaskId"] = id;
                LoadEditMode();
            }
            else if (e.CommandName == "UpdateTask")
            {
                var task = db.Tasks.Find(id);
                if (task != null)
                {
                    TextBox editName = (TextBox)e.Item.FindControl("editTaskName");
                    TextBox editDesc = (TextBox)e.Item.FindControl("editTaskDesc");

                    task.TaskName = editName.Text.Trim();
                    task.TaskDescription = editDesc.Text.Trim();

                    db.SaveChanges();
                }
                ViewState["EditTaskId"] = null;
                LoadTasks();
            }
            else if (e.CommandName == "CancelEdit")
            {
                ViewState["EditTaskId"] = null;
                LoadTasks();
            }
        }

        // Helper: bind Repeater but put current task in Edit Mode
        private void LoadEditMode()
        {
            var tasks = db.Tasks.ToList();
            int? editId = ViewState["EditTaskId"] as int?;

            taskRepeater.DataSource = tasks;
            taskRepeater.DataBind();

            // loop through items, find the one to edit
            if (editId.HasValue)
            {
                foreach (RepeaterItem item in taskRepeater.Items)
                {
                    HiddenField hf = (HiddenField)item.FindControl("hiddenId");
                    if (hf != null && Convert.ToInt32(hf.Value) == editId.Value)
                    {
                        Panel pnlView = (Panel)item.FindControl("pnlView");
                        Panel pnlEdit = (Panel)item.FindControl("pnlEdit");

                        if (pnlView != null && pnlEdit != null)
                        {
                            pnlView.Visible = false;
                            pnlEdit.Visible = true;
                        }
                    }
                }
            }
        }
    }
}
