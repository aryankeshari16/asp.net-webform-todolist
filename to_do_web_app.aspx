<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="to_do_web_app.aspx.cs" Inherits="to_do_list.to_do_web_app" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>To-Do List</title>
    <style>
        body {
            font-family: "Segoe UI", Arial, sans-serif;
            background: linear-gradient(135deg, #d4fc79, #96e6a1);
            margin: 0;
            padding: 0;
        }

        .container {
            max-width: 500px;
            margin: 80px auto;
            padding: 30px;
            background: #ffffff;
            border-radius: 15px;
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.15);
        }

        h1 {
            text-align: center;
            color: #2d572c;
            margin-bottom: 20px;
            font-size: 2rem;
        }

        .input-area {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;

        }

        input[type="text"], .aspNetDisabled {
            flex: 1;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 1rem;
            outline: none;
            transition: 0.3s;
        }

        input[type="text"]:focus {
            border-color: #28a745;
            box-shadow: 0 0 6px rgba(40, 167, 69, 0.3);
        }

        button, input[type="submit"], .aspNetDisabled {
            padding: 12px 20px;
            background-color: #28a745;
            color: white;
            font-size: 1rem;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover, input[type="submit"]:hover {
            background-color: #218838;
        }

        ul {
            list-style-type: none;
            padding: 0;
            margin-top: 20px;
        }

        li {
            background: #f9f9f9;
            margin-bottom: 10px;
            padding: 12px;
            border-radius: 8px;
            font-size: 1rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            transition: 0.3s;
        }

        li:hover {
            background: #eafbea;
        }

        .task-details {
            flex: 1;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <h1>✅To-Do List</h1>
            <div class="input-area">
                <asp:TextBox ID="taskInput" runat="server" Placeholder="Task name"></asp:TextBox>
                <asp:TextBox ID="taskDescInput" runat="server" Placeholder="Description"></asp:TextBox>
                <asp:Button ID="addTaskButton" runat="server" Text="Add" OnClick="AddTaskButton_Click" />
            </div>

            <!-- Task List -->
            <asp:Repeater ID="taskRepeater" runat="server" OnItemCommand="taskRepeater_ItemCommand">
    <HeaderTemplate>
        <ul>
    </HeaderTemplate>

    <ItemTemplate>
        <li>
            <asp:HiddenField ID="hiddenId" runat="server" Value='<%# Eval("Id") %>' />

            <!-- View mode -->
            <asp:Panel ID="pnlView" runat="server">
                <div class="task-details">
                    <strong><%# Eval("TaskName") %></strong><br />
                    <span><%# Eval("TaskDescription") %></span>
                </div>
                <div>
                    <asp:LinkButton ID="btnEdit" runat="server"
                        CommandName="EditTask" CommandArgument='<%# Eval("Id") %>'
                        Text="✏️" />
                    <asp:LinkButton ID="btnDelete" runat="server"
                        CommandName="DeleteTask" CommandArgument='<%# Eval("Id") %>'
                        Text="🗑️" OnClientClick="return confirm('Delete this task?');" />
                </div>
            </asp:Panel>

            <!-- Edit mode -->
            <asp:Panel ID="pnlEdit" runat="server" Visible="false">
                <asp:TextBox ID="editTaskName" runat="server" Text='<%# Eval("TaskName") %>' />
                <asp:TextBox ID="editTaskDesc" runat="server" Text='<%# Eval("TaskDescription") %>' />
                <asp:LinkButton ID="btnUpdate" runat="server"
                    CommandName="UpdateTask" CommandArgument='<%# Eval("Id") %>'
                    Text="💾 Save" />
                <asp:LinkButton ID="btnCancel" runat="server"
                    CommandName="CancelEdit" CommandArgument='<%# Eval("Id") %>'
                    Text="❌ Cancel" />
            </asp:Panel>
        </li>
    </ItemTemplate>

    <FooterTemplate>
        </ul>
    </FooterTemplate>
</asp:Repeater>

        </div>
    </form>
</body>
</html>
