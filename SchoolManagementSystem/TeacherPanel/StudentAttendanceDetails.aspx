<%@ Page Title="" Language="C#" MasterPageFile="~/TeacherPanel/TeacherMaster.Master" AutoEventWireup="true" CodeBehind="StudentAttendanceDetails.aspx.cs" Inherits="SchoolManagementSystem.TeacherPanel.StudentAttendanceDetails" %>
<%@ Register Src="~/UserControls/StudentAttendanceDetails.ascx" TagPrefix="UC" TagName="StudAttendanceDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <UC:StudAttendanceDetail ID="studAttendanceDetails" runat="server" />
</asp:Content>
