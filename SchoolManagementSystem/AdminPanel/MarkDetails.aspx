<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="MarkDetails.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.MarkDetails" %>
<%@ Register Src="~/UserControls/StudentMarksDetails.ascx" TagPrefix="UC" TagName="MarksDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%--<div style="background-image:url('/Image/bg4.jpg'); width:100%; height:100vh; background-repeat:no-repeat; background-size:cover; background-attachment:fixed;">
        <div class="container p-md-4 p-sm-4">
            <div>
                <asp:Label ID="lblMsg" runat="server"></asp:Label>
            </div>

            <h2 class="text-center"> Student Marks Details Page</h2>

            <div class="row mb-3 mr-lg-5 ml-lg-5 mt-md-5">
                <div class="col-md-6">
                    <asp:Label ID="lblClassName" runat="server" Text="Select Class" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:DropDownList ID="ddlClassName" runat="server" CssClass="form-control" AppendDataBoundItems="true" ToolTip="Please Select">
                        <asp:ListItem Text="Please Select" Value="0"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvClassFees" runat="server" ErrorMessage="Please Select Class!!!" ControlToValidate="ddlClassName" Display="Dynamic" ForeColor="Red" InitialValue="0" SetFocusOnError="True"></asp:RequiredFieldValidator>
                </div>

                <div class="col-md-6">
                    <asp:Label ID="lblRollNo" runat="server" Text="Student Roll Number" Font-Bold="true" Font-Size="Large"></asp:Label>
                    <asp:TextBox ID="txtRollNo" runat="server" CssClass="form-control" placeholder="Enter Student Roll Number" required MaxLength="7" ></asp:TextBox>
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-3 col-md-offset-2 mb-3">
                    <asp:Button ID="btnShow" runat="server" Text="Show Marks" Enabled="true" CssClass="btn btn-primary btn-block" BackColor="#5558C9" OnClick="btnShow_Click" />
                </div>
            </div>

            <div class="row mb-3 mr-lg-5 ml-lg-5">
                <div class="col-md-12">
                    <asp:GridView ID="gvStudentMarksDetails" runat="server" CssClass="table table-hover table-bordered" AllowPaging="True" PageSize="5" AutoGenerateColumns="False"
                        EmptyDataText="No Records Found!!!" OnPageIndexChanging="gvStudentMarksDetails_PageIndexChanging" >
                        <Columns>
                            <asp:BoundField DataField="SR.NO" HeaderText="SR.NO" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="EXAM_ID" HeaderText="EXAM ID" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="CLASS_NAME" HeaderText="CLASS NAME" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="SUBJECT_NAME" HeaderText="SUBJECT NAME" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="STU_ROLLNO" HeaderText="STUDENT ROLL NUMBER" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="TOTAL_MARKS" HeaderText="OBTAINED MARKS" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>

                            <asp:BoundField DataField="OUT_OF_MARKS" HeaderText="TOTAL MARKS" >
                                <ItemStyle HorizontalAlign="Center" />
                            </asp:BoundField>
                        </Columns>

                        <HeaderStyle BackColor="#5558C9" ForeColor="White"/>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>--%>

    <UC:MarksDetail ID="ucMarksDetail" runat="server" />
</asp:Content>
