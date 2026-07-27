<%@ Control Language="C#" AutoEventWireup="true" CodeBehind="StudentAttendanceDetails.ascx.cs" Inherits="SchoolManagementSystem.UserControls.StudentAttendanceDetails" %>

<div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
    <div class="container p-md-4 p-sm-4">
        <div>
            <asp:Label ID="lblMsg" runat="server"></asp:Label>
        </div>

        <h2 class="text-center">Student Attendance Details Page</h2>

        <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
            <div class="col-md-6">
                <asp:Label ID="lblClass" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                <asp:DropDownList ID="ddlClass" runat="server" AutoPostBack="true" CssClass="form-control" AppendDataBoundItems="true" OnSelectedIndexChanged="ddlClass_SelectedIndexChanged" ToolTip="Please Select">
                    <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                </asp:DropDownList>
                <asp:RequiredFieldValidator ID="rfvClass" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClass" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
            </div>

            <div class="col-md-6">
                <asp:Label ID="lblSubject" runat="server" Text="Select Subject" Font-Bold="true" Font-Size="Large"></asp:Label>
                <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                    <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="col-md-6 mt-2">
                <asp:Label ID="lblRollNo" runat="server" Text="Student Roll Number" Font-Bold="true" Font-Size="Large"></asp:Label>
                <asp:TextBox ID="txtRollNo" runat="server" CssClass="form-control" placeholder="Enter Student Roll Number" required></asp:TextBox>
            </div>

            <div class="col-md-6 mt-2">
                <asp:Label ID="lblMonth" runat="server" Text="Select Month" Font-Bold="true" Font-Size="Large"></asp:Label>
                <asp:TextBox ID="txtMonth" runat="server" CssClass="form-control" TextMode="Month" required></asp:TextBox>
            </div>
        </div>

        <div class="row mb-3 mr-lg-5 ml-lg-5">
            <div class="col-md-3 col-md-offset-2 mb-3">
                <asp:Button ID="btnShowAttendance" runat="server" Text="Check Attendance" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnShowAttendance_Click" />
            </div>
        </div>

        <div class="row mb-3 mr-lg-5 ml-lg-5">
            <div class="col-md-12">
                <asp:GridView ID="gvStudentAttendanceDetails" runat="server" CssClass="table table-hover table-bordered" AutoGenerateColumns="False" EmptyDataText="No Records Found!!!" >
                    <Columns>
                        <asp:BoundField DataField="SR.NO" HeaderText="SR.NO">
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>

                        <asp:BoundField DataField="STUDENT_NAME" HeaderText="STUDENT NAME" >
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>

                        <asp:BoundField DataField="STU_ROLLNO" HeaderText="STUDENT ROLL NUMBER" >
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>

                        <asp:TemplateField HeaderText="ATTENDANCE STATUS" >
                            <ItemTemplate>
                                <asp:Label ID="lblAttendanceStatus" runat="server" Text='<%# Boolean.Parse(Eval("STU_ATTEND_STATUS").ToString()) ? "Present" : "Absent" %>' ></asp:Label>
                            </ItemTemplate>
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:TemplateField>

                        <asp:BoundField DataField="STU_ATTEND_DATE" HeaderText="ATTENDANCE DATE" DataFormatString="{0:dd MMMM yyyy}" >
                            <ItemStyle HorizontalAlign="Center" />
                        </asp:BoundField>
                    </Columns>

                    <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                </asp:GridView>
            </div>
        </div>
    </div>
</div>