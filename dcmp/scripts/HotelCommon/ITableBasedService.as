package HotelCommon
{
   public interface ITableBasedService
   {
      
      function AddRequest(param1:ITableBasedServiceUser) : void;
      
      function CancelRequest(param1:ITableBasedServiceUser) : void;
      
      function FinishedUse(param1:ITableBasedServiceUser) : void;
      
      function GetServiceSpeed() : Number;
      
      function GetQueueLength() : int;
   }
}

