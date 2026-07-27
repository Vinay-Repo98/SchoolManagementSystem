<%@ Page Title="" Language="C#" MasterPageFile="~/AdminPanel/AdminMaster.Master" AutoEventWireup="true" CodeBehind="StudAttendanceDetails.aspx.cs" Inherits="SchoolManagementSystem.AdminPanel.StudAttendanceDetails" %>
<%@ Register Src="~/UserControls/StudentAttendanceDetails.ascx" TagPrefix="UC" TagName="StudAttendanceDetail" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <UC:StudAttendanceDetail ID="studAttendanceDetails" runat="server" />
</asp:Content>
