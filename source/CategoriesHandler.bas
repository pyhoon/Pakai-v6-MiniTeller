B4J=true
Group=Handlers
ModulesStructureVersion=1
Type=Class
Version=10.3
@EndOfDesignText@
' Categories Handler class
' Version 6.00
Sub Class_Globals
	Private DB As MiniORM
	Private App As EndsMeet
	Private Method As String
	Private Request As ServletRequest
	Private Response As ServletResponse
End Sub

Public Sub Initialize
	App = Main.App
	DB.Initialize(Main.DBType, Null)
End Sub

Sub Handle (req As ServletRequest, resp As ServletResponse)
	Request = req
	Response = resp
	Method = req.Method
	Log($"${Request.Method}: ${Request.RequestURI}"$)
	Dim path As String = req.RequestURI
	If path = "/categories" Then
		RenderPage
	Else If path = "/hx/categories/table" Then
		HandleTable
	Else If path = "/hx/categories/add" Then
		HandleAddModal
	Else If path.StartsWith("/hx/categories/edit/") Then
		HandleEditModal
	Else If path.StartsWith("/hx/categories/delete/") Then
		HandleDeleteModal
	Else
		HandleCategories
	End If
End Sub

Sub Div As MiniHtml
	Return CreateTag("div")
End Sub

Sub Anchor As MiniHtml
	Return CreateTag("a")
End Sub

Sub Button As MiniHtml
	Return CreateTag("button")
End Sub

Sub Icon As MiniHtml
	Return CreateTag("i")
End Sub

Sub Span As MiniHtml
	Return CreateTag("span")
End Sub

Sub Label As MiniHtml
	Return CreateTag("label")
End Sub

Sub Input As MiniHtml
	Return CreateTag("input")
End Sub

Sub Form As MiniHtml
	Return CreateTag("form")
End Sub

Private Sub H3 As MiniHtml
	Return CreateTag("h3")
End Sub

Private Sub H5 As MiniHtml
	Return CreateTag("h5")
End Sub

Private Sub Th As MiniHtml
	Return CreateTag("th")
End Sub

Private Sub Tr As MiniHtml
	Return CreateTag("tr")
End Sub

Private Sub Td As MiniHtml
	Return CreateTag("td")
End Sub

Private Sub Li As MiniHtml
	Return CreateTag("li")
End Sub

Sub CreateTag (Name As String) As MiniHtml
	Dim tag1 As MiniHtml
	tag1.Initialize(Name)
	Return tag1
End Sub

Private Sub RenderPage
	Dim main1 As MainView
	main1.Initialize
	main1.LoadContent(ContentContainer)
	main1.LoadModal(ModalContainer)
	main1.LoadToast(ToastContainer)

	Dim page1 As MiniHtml = main1.Render
	Dim ulist1 As MiniHtml = FindUListTag(page1)
	
	Dim list0 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	Dim anchor0 As MiniHtml = Anchor.attr("href", "/help").up(list0)
	anchor0.cls("nav-link")
	anchor0.add(Icon.cls("bi bi-gear mr-2").attr("title", "API"))
	anchor0.text("API")

	Dim list1 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	Dim anchor1 As MiniHtml = Anchor.attr("href", "#").up(list1)
	anchor1.cls("nav-link")
	anchor1.text("Categories")

	' Sample for adding additional menu link
	'Dim list2 As MiniHtml = Li.cls("nav-item d-block d-lg-block").up(ulist1)
	'Dim anchor2 As MiniHtml = Anchor.href("/users").up(list2)
	'anchor2.cls("nav-link")
	'anchor2.text("Users")
	
	Dim doc As MiniHtml
	doc.Initialize("")
	doc.Write("<!DOCTYPE html>")
	doc.Write(page1.build)
	App.WriteHtml2(Response, doc.ToString, App.ctx)
End Sub

' Retrieve ulist tag from DOM
Private Sub FindUListTag (dom As MiniHtml) As MiniHtml
	Dim body1 As MiniHtml = dom.Child(1)
	Dim nav1 As MiniHtml = body1.Child(1)
	Dim container1 As MiniHtml = nav1.Child(0)
	Dim navbar1 As MiniHtml = container1.Child(3)
	Dim ulist1 As MiniHtml = navbar1.Child(0)
	Return ulist1
End Sub

Private Sub ContentContainer As MiniHtml
	Dim content1 As MiniHtml = Div.cls("row mt-3 text-center align-items-center justify-content-center")
	Dim col1 As MiniHtml = Div.up(content1).cls("col-md-12 col-lg-6")
	Dim form1 As MiniHtml = Form.up(col1).cls("form mb-3").attr("action", "")
	Dim row1 As MiniHtml = Div.up(form1).cls("row")
	Dim col2 As MiniHtml = Div.up(row1).cls("col-md-6 col-lg-6 text-start")
	H3.up(col2).text("CATEGORY LIST")
	Dim div1 As MiniHtml = Div.up(row1).cls("col-md-6 col-lg-6")
	Dim div2 As MiniHtml = Div.up(div1).cls("text-end mt-2")
	
	Dim anchor1 As MiniHtml = Anchor.up(div2)
	anchor1.attr("href", "$SERVER_URL$")
	anchor1.cls("btn btn-primary me-2")
	anchor1.text("Home")
	Icon.up(anchor1).cls("bi bi-house me-2")

	Dim button2 As MiniHtml = Button.up(div2)
	button2.cls("btn btn-success ml-2")
	button2.attr("hx-get", "/hx/categories/add")
	button2.attr("hx-target", "#modal-content")
	button2.attr("hx-trigger", "click")
	button2.attr("data-bs-toggle", "modal")
	button2.attr("data-bs-target", "#modal-container")
	button2.text("Add Category")
	Icon.up(button2).cls("bi bi-plus-lg me-2")

	Dim container1 As MiniHtml = Div.up(col1)
	container1.attr("id", "categories-container")
	container1.attr("hx-get", "/hx/categories/table")
	container1.attr("hx-trigger", "load")
	container1.text("Loading...")

	Return content1
End Sub

Private Sub ModalContainer As MiniHtml
	Dim modal1 As MiniHtml = Div.attr("id", "modal-container")
	modal1.cls("modal fade")
	modal1.attr("tabindex", "-1")
	modal1.attr("aria-hidden", "true")
	Dim modalDialog As MiniHtml = Div.up(modal1).cls("modal-dialog modal-dialog-centered")
	Div.up(modalDialog).cls("modal-content").attr("id", "modal-content")
	Return modal1
End Sub

Private Sub ToastContainer As MiniHtml
	Dim div1 As MiniHtml = Div.cls("position-fixed end-0 p-3")
	div1.sty("z-index: 2000")
	div1.sty("bottom: 0%")
	Dim toast1 As MiniHtml = Div.attr("id", "toast-container").up(div1)
	toast1.cls("toast align-items-center text-bg-success border-0")
	toast1.attr("role", "alert")
	Dim div2 As MiniHtml = Div.cls("d-flex").up(toast1)
	Dim div3 As MiniHtml = Div.cls("toast-body").attr("id", "toast-body").up(div2)
	div3.text("Operation successful!")
	Dim button1 As MiniHtml = Button.attr("type", "button").up(div2)
	button1.cls("btn-close btn-close-white me-2 m-auto")
	button1.attr("data-bs-dismiss", "toast")
	Return div1
End Sub

' Return table HTML
Private Sub HandleTable
	App.WriteHtml(Response, CreateCategoriesTable.build)
End Sub

' Add modal
Private Sub HandleAddModal
	Dim form1 As MiniHtml = Form
	form1.attr("hx-post", "/hx/categories")
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")
	
	Dim modalHeader As MiniHtml = Div.up(form1).cls("modal-header")
	H5.up(modalHeader).cls("modal-title").text("Add Category")
	Button.up(modalHeader).attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal")

	Dim modalBody As MiniHtml = Div.up(form1).cls("modal-body")
	Div.up(modalBody).attr("id", "modal-messages")'.hxSwapOob("true")
	
	Dim group1 As MiniHtml = Div.up(modalBody).cls("form-group")
	Label.up(group1).attr("for", "name").text("Name ").add(Span.cls("text-danger").text("*"))
	Input.up(group1).attr("type", "text").attr("id", "name").attr("name", "name").cls("form-control").attr3("required")

	Dim modalFooter As MiniHtml = Div.up(form1).cls("modal-footer")
	Button.up(modalFooter).attr("type", "submit").cls("btn btn-success px-3").text("Create")
	Button.up(modalFooter).attr("type", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").text("Cancel")
	App.WriteHtml(Response, form1.build)
End Sub

' Edit modal
Private Sub HandleEditModal
	Dim id As String = Request.RequestURI.SubString("/hx/categories/edit/".Length)
	Dim form1 As MiniHtml = Form
	form1.attr("hx-put", $"/hx/categories"$)
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")

	DB.SQL = Main.DBOpen
	DB.Table = "tbl_categories"
	DB.Columns = Array("id", "category_name AS name")
	DB.WhereParam("id = ?", id)
	DB.Query
	If DB.Found Then
		Dim name As String = DB.First.Get("name")

		Dim modalHeader As MiniHtml = Div.cls("modal-header").up(form1)
		H5.cls("modal-title").text("Edit Category").up(modalHeader)
		Button.attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal").up(modalHeader)
		
		Dim modalBody As MiniHtml = Div.cls("modal-body").up(form1)
		Div.attr("id", "modal-messages").up(modalBody)
		Input.attr("type", "hidden").up(modalBody).attr("name", "id").attr("value", id)
		
		Dim group1 As MiniHtml = Div.cls("form-group").up(modalBody)
		Label.attr("for", "name").text("Name ").up(group1).add(Span.cls("text-danger").text("*"))
		Input.attr("type", "text").cls("form-control").attr("id", "name").attr("name", "name").attr("value", name).attr3("required").up(group1)

		Dim modalFooter As MiniHtml = Div.cls("modal-footer").up(form1)
		Button.attr("type", "submit").cls("btn btn-primary px-3").text("Update").up(modalFooter)
		Button.attr("type", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").text("Cancel").up(modalFooter)
	End If
	DB.Close
	App.WriteHtml(Response, form1.build)
End Sub

' Delete modal
Private Sub HandleDeleteModal
	Dim id As String = Request.RequestURI.SubString("/hx/categories/delete/".Length)
	Dim form1 As MiniHtml = Form
	form1.attr("hx-delete", $"/hx/categories"$)
	form1.attr("hx-target", "#modal-messages")
	form1.attr("hx-swap", "innerHTML")

	DB.SQL = Main.DBOpen
	DB.Table = "tbl_categories"
	DB.Columns = Array("id", "category_name AS name")
	DB.WhereParam("id = ?", id)
	DB.Query
	If DB.Found Then
		Dim name As String = DB.First.Get("name")

		Dim modalHeader As MiniHtml = Div.cls("modal-header").up(form1)
		H5.cls("modal-title").text("Delete Category").up(modalHeader)
		Button.attr("type", "button").cls("btn-close").attr("data-bs-dismiss", "modal").up(modalHeader)
		
		Dim modalBody As MiniHtml = Div.cls("modal-body").up(form1)
		Div.attr("id", "modal-messages").up(modalBody)
		Input.attr("type", "hidden").attr("name", "id").attr("value", id).up(modalBody)
		CreateTag("p").text($"Delete ${name}?"$).up(modalBody)

		Dim modalFooter As MiniHtml = Div.cls("modal-footer").up(form1)
		Button.attr("type", "submit").cls("btn btn-danger px-3").text("Delete").up(modalFooter)
		Button.attr("typr", "button").cls("btn btn-secondary px-3").attr("data-bs-dismiss", "modal").text("Cancel").up(modalFooter)
	End If
	DB.Close
	App.WriteHtml(Response, form1.build)
End Sub

' Handle CRUD operations
Private Sub HandleCategories
	Select Method
		Case "POST"
			' Create
			Dim name As String = Request.GetParameter("name")
			If name = "" Or name.Trim.Length < 2 Then
				ShowAlert("Category name must be at least 2 characters long.", "warning")
				Return
			End If
			Try
				DB.SQL = Main.DBOpen
				DB.Table = "tbl_categories"
				DB.Where = Array("category_name = ?")
				DB.Parameters = Array(name)
				DB.Query
				If DB.Found Then
					ShowAlert("Category already exists!", "warning")
					DB.Close
					Return
				End If
			Catch
				Log(LastException)
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try

			' Insert new row
			Try
				DB.Reset
				DB.Columns = Array("category_name", "created_date")
				DB.Parameters = Array(name, Main.CurrentDateTime)
				DB.Save
				ShowToast("Category", "created", "Category created successfully!", "success")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
		Case "PUT"
			' Update
			Dim id As Int = Request.GetParameter("id")
			Dim name As String = Request.GetParameter("name")
			DB.SQL = Main.DBOpen
			DB.Table = "tbl_categories"
			
			DB.Find(id)
			If DB.Found = False Then
				ShowAlert("Category not found!", "warning")
				DB.Close
				Return
			End If

			DB.Reset
			DB.Where = Array("category_name = ?", "id <> ?")
			DB.Parameters = Array(name, id)
			DB.Query
			If DB.Found Then
				ShowAlert("Category already exists!", "warning")
				DB.Close
				Return
			End If
			
			' Update row
			Try
				DB.Reset
				DB.Columns = Array("category_name", "modified_date")
				DB.Parameters = Array(name, Main.CurrentDateTime)
				DB.Id = id
				DB.Save
				ShowToast("Category", "updated", "Category updated successfully!", "info")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
		Case "DELETE"
			' Delete
			Dim id As Int = Request.GetParameter("id")
			DB.SQL = Main.DBOpen
			DB.Table = "tbl_categories"
			
			DB.Find(id)
			If DB.Found = False Then
				ShowAlert("Category not found!", "warning")
				DB.Close
				Return
			End If
			
			DB.Table = "tbl_products"
			DB.WhereParam("category_id = ?", id)
			DB.Query
			If DB.Found Then
				ShowAlert("Cannot delete category with associated products!", "warning")
				DB.Close
				Return
			End If

			' Delete row
			Try
				DB.Table = "tbl_categories"
				DB.Id = id
				DB.Delete
				ShowToast("Category", "deleted", "Category deleted successfully!", "danger")
			Catch
				ShowAlert($"Database error: ${LastException.Message}"$, "danger")
			End Try
			DB.Close
	End Select
End Sub

Private Sub CreateCategoriesTable As MiniHtml
	Dim table1 As MiniHtml = CreateTag("table").cls("table table-bordered table-hover rounded small")
	Dim thead1 As MiniHtml = CreateTag("thead").cls("table-light").up(table1)
	thead1.add(Th.sty("text-align: right; width: 50px").text("#"))
	thead1.add(Th.text("Name"))
	thead1.add(Th.sty("text-align: center; width: 120px").text("Actions"))
	Dim tbody1 As MiniHtml = CreateTag("body").up(table1)
	
	DB.SQL = Main.DBOpen
	DB.Table = "tbl_categories"
	DB.Columns = Array("id", "category_name AS name")
	DB.OrderBy = CreateMap("id": "")
	DB.Query
	For Each row As Map In DB.Results
		Dim tr1 As MiniHtml = CreateCategoriesRow(row)
		tr1.up(tbody1)
	Next
	DB.Close
	Return table1
End Sub

Private Sub CreateCategoriesRow (data As Map) As MiniHtml
	Dim id As Int = data.Get("id")
	Dim name As String = data.Get("name")

	Dim tr1 As MiniHtml = Tr
	tr1.add(Td.cls("align-middle").sty("text-align: right").text(id))
	tr1.add(Td.cls("align-middle").text(name))
	Dim td3 As MiniHtml = Td.cls("align-middle text-center px-1 py-1").up(tr1)

	Dim anchor1 As MiniHtml = Anchor.cls("edit text-primary mx-2").up(td3)
	anchor1.attr("hx-get", $"/hx/categories/edit/${id}"$)
	anchor1.attr("hx-target", "#modal-content")
	anchor1.attr("hx-trigger", "click")
	anchor1.attr("data-bs-toggle", "modal")
	anchor1.attr("data-bs-target", "#modal-container")
	anchor1.add(Icon.cls("bi bi-pencil"))
	anchor1.attr("title", "Edit")
		
	Dim anchor2 As MiniHtml = Anchor.cls("delete text-danger mx-2").up(td3)
	anchor2.attr("hx-get", $"/hx/categories/delete/${id}"$)
	anchor2.attr("hx-target", "#modal-content")
	anchor2.attr("hx-trigger", "click")
	anchor2.attr("data-bs-toggle", "modal")
	anchor2.attr("data-bs-target", "#modal-container")
	anchor2.add(Icon.cls("bi bi-trash3"))
	anchor2.attr("title", "Delete")
	
	Return tr1
End Sub

Private Sub ShowAlert (message As String, status As String)
	Dim div1 As MiniHtml = Div.cls("alert alert-" & status).text(message)
	App.WriteHtml(Response, div1.build)
End Sub

Private Sub ShowToast (entity As String, action As String, message As String, status As String)
	Dim div1 As MiniHtml = Div.attr("id", "categories-container")
	div1.attr("hx-swap-oob", "true")
	div1.add(CreateCategoriesTable)

	Dim script1 As MiniJs
	script1.Initialize
	script1.AddCustomEventDispatch("entity:changed", _
	CreateMap( _
	"entity": entity, _
	"action": action, _
	"message": message, _
	"status": status))

	App.WriteHtml(Response, div1.build & CRLF & script1.Generate)
End Sub