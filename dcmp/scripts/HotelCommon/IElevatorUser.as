package HotelCommon
{
   public interface IElevatorUser
   {
      
      function GetFloor() : int;
      
      function GetTargetFloor() : int;
      
      function StartBoarding() : void;
      
      function StartUnboarding() : void;
      
      function ElevatorStopped() : void;
   }
}

