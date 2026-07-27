<%@ Page Title="" Language="C#" MasterPageFile="~/TeacherPanel/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="StudentMarksDetails.aspx.cs" Inherits="SchoolManagementSystem.TeacherPanel.StudentMarksDetails" %>

<%@ Register Src="~/UserControls/StudentMarksDetails.ascx" TagPrefix="UC" TagName="MarksDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <UC:MarksDetail ID="ucMarksDetail" runat="server" />
</asp:Content>
