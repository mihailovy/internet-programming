let phonebook = [];

onload = (event) => { 
    const createButton = document.getElementById('create_button');
    createButton.addEventListener("click", create);
    const deleteButton = document.getElementById('delete_button');
    deleteButton.addEventListener("click", erase);
    const editButton = document.getElementById('edit_button');
    editButton.addEventListener("click", edit);
    const saveButton = document.getElementById('save_button');
    editButton.addEventListener("click", save);
}

function create()
{
    const fname = document.getElementsByName('fname');
    const sname = document.getElementsByName('sname');
    const tname = document.getElementsByName('tname');
    const phone  = document.getElementsByName('phone');
    console.log(fname[0].value);

    // Create new object
    const phoneEntry = {
        'fname': fname[0].value,
        'sname': sname[0].value,
        'tname': sname[0].value,
        'phone': phone[0].value
    }
    phonebook.push(phoneEntry);
    console.log(phonebook);
    read();
}

function read()
{
    document.getElementById('read').innerHTML = "";
    for(let i = 0; i < phonebook.length; i++)
    {
        const li = document.createElement("li");
        li.innerHTML  = phonebook[i].fname + " " + phonebook[i].sname + " ";
        li.innerHTML += phonebook[i].tname + " / " + phonebook[i].phone;
        document.getElementById('read').appendChild(li);
    }
}

function search(phone)
{
    for(let i = 0; i < phonebook.length; i++)
    {
        if(phonebook[i].phone == phone)
        {
            return i;
        }
    }
}

function erase()
{
    const delPhone = document.getElementsByName('del_phone');
    console.log(delPhone[0].value);
    for(let i = 0; i < phonebook.length; i++)
    {
        if(phonebook[i].phone == delPhone[0].value)
        {
            phonebook.splice(i, 1);
            break;
        }
    }
    read();
}

function edit()
{
    console.log("debug.");
    const editDiv = document.getElementById('edit');
    editDiv.style.visibility = "visible";
    const phone = document.getElementsByName('del_phone')[0].value;
    const editIndex = search(phone);
    const editObj =phonebook[editIndex];
    document.getElementsByName('editId')[0].value = editIndex;
    document.getElementsByName('fname')[1].value = editObj.fname;
    document.getElementsByName('sname')[1].value = editObj.sname;
    document.getElementsByName('tname')[1].value = editObj.tname;
    document.getElementsByName('phone')[1].value = editObj.phone;
}

function save()
{
    const editId = document.getElementsByName('editId')[0].value;
    phonebook[editId] = {
        'fname': document.getElementsByName('fname')[1].value,
        'sname': document.getElementsByName('sname')[1].value,
        'tname':document.getElementsByName('tname')[1].value,
        'phone': document.getElementsByName('phone')[1].value
    }
}