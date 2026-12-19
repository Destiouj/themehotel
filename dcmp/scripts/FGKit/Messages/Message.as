package FGKit.Messages
{
   import FGKit.World.Entity;
   
   public class Message
   {
      
      private var m_sender:Entity;
      
      public function Message(param1:Entity)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               super();
               if(_loc2_ && _loc3_)
               {
                  break;
               }
            }
            this.m_sender = param1;
            break;
         }
      }
      
      public function GetSender() : Entity
      {
         return this.m_sender;
      }
   }
}

