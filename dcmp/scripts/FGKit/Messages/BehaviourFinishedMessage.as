package FGKit.Messages
{
   import FGKit.World.Behaviour;
   import FGKit.World.Entity;
   
   public class BehaviourFinishedMessage extends Message
   {
      
      private var m_behaviour:Behaviour;
      
      public function BehaviourFinishedMessage(param1:Entity, param2:Behaviour)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc3_)
            {
               super(param1);
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_behaviour = param2;
            break;
         }
      }
      
      public function GetBehaviour() : Behaviour
      {
         return this.m_behaviour;
      }
   }
}

