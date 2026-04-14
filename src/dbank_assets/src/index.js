import {dbank} from "../../declarations/dbank";

window.addEventListener("load", async function(){
  await dbank.compound();
  // console.log("Type:", typeof currentAmount);
  //   console.log("Value:", currentAmount);
  update();
})

 document.querySelector("form").addEventListener("submit", async function(event) {
  event.preventDefault();

  const button= event.target.querySelector("#submit-btn");

  var inputAmount=parseFloat(document.getElementById("input-amount").value);
  var outputAmount=parseFloat(document.getElementById("withdrawal-amount").value);

  button.setAttribute("disabled", true);

  if(document.getElementById("input-amount").value.length != 0){
  await dbank.topUp(inputAmount);
  }

  if(document.getElementById("withdrawal-amount").value.length != 0){
  await dbank.withdrawal(outputAmount);
  }

  update();
  
  document.getElementById("input-amount").value="";
  document.getElementById("withdrawal-amount").value="";
  button.removeAttribute("disabled");
  
})

async function update(){
const currentAmount= await dbank.checkBalance();
document.getElementById("value").innerText=Math.round(currentAmount*100)/100;
}