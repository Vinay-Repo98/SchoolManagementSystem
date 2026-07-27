<%@ Page Title="" Language="C#" MasterPageFile="~/TeacherPanel/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="StudentAttendance.aspx.cs" Inherits="SchoolManagementSystem.TeacherPanel.StudentAttendance" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <div class="ml-auto text-right">
                <asp:ScriptManager ID="smLiveTimer" runat="server" ></asp:ScriptManager>
                <asp:UpdatePanel ID="upLiveTimer" runat="server" >
                    <ContentTemplate>
                        <asp:Timer ID="liveTimer" runat="server" Interval="1000" OnTick="liveTimer_Tick" ></asp:Timer>
                        <asp:Label ID="lblLiveTimer" runat="server" ></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <h2 class="text-center">Student's Attendance Page</h2>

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
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnShow" runat="server" Text="Show Students" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnShow_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvStudentAttendance" runat="server" CssClass="table table-hover table-bordered" AutoGenerateColumns="False" EmptyDataText="No Records Found!!!"  >
                        <Columns>
                            <asp:TemplateField HeaderText="ATTENDANCE STATUS">
                                <ItemTemplate>
                                    <asp:RadioButton ID="rdbPresent" runat="server" Checked="true" GroupName="Attendance" Text="Present" />&nbsp;
                                    <asp:RadioButton ID="rdbAbsent" runat="server" GroupName="Attendance" Text="Absent" />
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>

                            <asp:BoundField HeaderText="STUDENT ID" DataField="STUDENT_ID" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                            
                            <asp:BoundField HeaderText="STUDENT ROLL NUMBER" DataField="STUDENT_ROLLNO" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField HeaderText="STUDENT NAME" DataField="STUDENT_NAME" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField HeaderText="STUDENT EMAIL ID" DataField="STUDENT_MOBILE" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnMarkAttendance" runat="server" Text="Mark Attendance" Visible="false" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnMarkAttendance_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
