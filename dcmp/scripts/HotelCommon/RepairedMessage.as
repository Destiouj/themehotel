package HotelCommon
{
   import FGKit.Messages.Message;
   import FGKit.World.Entity;
   
   public class RepairedMessage extends Message
   {
      
      public function RepairedMessage(param1:Entity)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!(_loc3_ && Boolean(this)))
         {
            super(param1);
         }
      }
   }
}

