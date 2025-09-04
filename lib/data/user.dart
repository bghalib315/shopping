class Users {
  Users({required this.name, required this.password});
 final String name;
 final String password;
}

final List<Users> userData = [
  Users(name: "ahmed", password: "abc"),
  Users(name: "ali", password: "a12"),
  Users(name: "saleh", password: "abc"),
];
