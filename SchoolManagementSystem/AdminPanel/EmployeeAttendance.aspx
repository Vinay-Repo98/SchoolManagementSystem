<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="EmployeeAttendance.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.EmployeeAttendance" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <div class="ml-auto text-right">
                <asp:ScriptManager ID="sMforLiveTimer" runat="server" ></asp:ScriptManager>
                <asp:UpdatePanel ID="uPforLiveTimer" runat="server" >
                    <ContentTemplate>
                        <asp:Timer ID="liveTimer" runat="server" Interval="1000" OnTick="liveTimer_Tick" ></asp:Timer>
                        <asp:Label ID="lblTimer" runat="server" Font-Bold="true" ></asp:Label>
                    </ContentTemplate>
                </asp:UpdatePanel>
            </div>

            <h2 class="text-center">Teacher's Attendance Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-3">
                <div class="col-md-12">
                    <asp:GridView ID="gvTeacherAttendance" runat="server" AutoGenerateColumns="false" CssClass="table table-hover table-bordered" EmptyDataText="No Records Found!!!"  >
                        <Columns>
                            <asp:TemplateField HeaderText="ATTENDANCE STATUS">
                                <ItemTemplate>
                                    <asp:RadioButton ID="rbPresent" runat="server" Checked="true" Text="Present" GroupName="Attendance" />&nbsp;
                                    <asp:RadioButton ID="rbAbsent" runat="server" Text="Absent" GroupName="Attendance" />
                                </ItemTemplate>
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:TemplateField>
                            <asp:BoundField DataField="TEACHER_ID" HeaderText="TEACHER ID">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="TEACHER_NAME" HeaderText="TEACHER NAME">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="TEACHER_MOBILE" HeaderText="MOBILE NUMBER">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                            <asp:BoundField DataField="TEACHER_EMAILID" HeaderText="EMAIL ID">
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-4 col-md-offset-2 mb-3">
                    <asp:Button ID="btnMarkAttendance" runat="server" Text="Mark Attendance" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnMarkAttendance_Click" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
