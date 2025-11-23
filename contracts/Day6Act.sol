// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;


contract Day6Act{

    //Activity 1 Fixed Array Practice
    uint[3] favoriteNumbers;

    function setNumber(uint index, uint value) public {
        favoriteNumbers[index] = value;
    }

    function getNumber(uint index) public view returns (uint) {
        return favoriteNumbers[index];
    }

    //Activity 2: Dynamic Array Practice
    uint[] scores;

    function addScore(uint value) public {
        scores.push(value);
    }

    function removeLast() public {
        require(scores.length > 0, "Invalid Index");
        scores.pop();
    }

    function getScore(uint index) public view returns (uint) {
        require(index < scores.length, "Invalid Index");
        return scores[index];
    }

    function getTotalScores() public view returns (uint) {
        uint sum = 0;
        for(uint i = 0; i < scores.length; i++) {
            sum += scores[i];
        }
        return sum;
    }

    //Activity 3: Wallet Balances
    mapping(address => uint) public balances;

    function deposit(uint amount) public {
        balances[msg.sender] += amount;
    }

    function getBalance(address user) public view returns (uint) {
        return balances[user];
    }

    function resetMyBalance() public {
        balances[msg.sender] = 0;
    }

    //Activity4: Struct + Array

    struct Student {
        string name;
        uint age;
        bool enrolled;
    }

    Student[] public students;

    function addStudent(string memory _name, uint _age, bool _enrolled) public {
        students.push(Student(_name, _age, _enrolled));
    }

    function getStudent(uint index) public view returns (string memory, uint, bool) {
        require(index < students.length, "Invalid Index");
        Student memory student = students[index];
        return (student.name, student.age, student.enrolled);
    }

    function getTotalStudents() public view returns (uint) {
        return students.length;
    }

}