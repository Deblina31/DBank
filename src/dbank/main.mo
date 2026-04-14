import Debug "mo:base/Debug";
import Time "mo:base/Time";
import Float "mo:base/Float";

actor DBank{
  stable var currentValue: Float= 300; //Orthogonal persistence; value will not change
  //currentValue:= 100;

  let id= 31102004; //Cant reassign value
   //Debug.print(debug_show(id));

  //Debug.print("Hello");
  Debug.print(debug_show(currentValue));

  public func topUp(amount: Float){
    currentValue +=amount;
    Debug.print(debug_show(currentValue));
  };

  public func withdrawal (amount: Float){
    let tempValue: Float =currentValue-amount;
    if(tempValue >= 0){
    currentValue -= amount;
    Debug.print(debug_show(currentValue));
    }
    else{
      Debug.print("Amount too large!")
    }
  };

  public query func checkBalance(): async Float{
    return currentValue;
  };

  stable var startTime=Time.now();
  Debug.print(debug_show(startTime));

  public func compound(){
    let currentTime= Time.now();
    let timeElapsedNS= currentTime-startTime;
    let timeElapsedS= Float.fromInt(timeElapsedNS)/Float.fromInt(1000000000);
    Debug.print("timeElapsedNS: " # debug_show(timeElapsedNS));
    Debug.print("timeElapsedS: " # debug_show(timeElapsedS));
    Debug.print("currentValue before: " # debug_show(currentValue));
    currentValue := currentValue * (1.01 ** timeElapsedS);
    Debug.print("currentValue after: " # debug_show(currentValue));
    startTime := currentTime;
};

public func reset(){
    currentValue := 300.0;
    startTime := Time.now();
};

}