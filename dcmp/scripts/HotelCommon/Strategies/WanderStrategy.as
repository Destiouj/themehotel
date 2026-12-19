package HotelCommon.Strategies
{
   import FGKit.Utils;
   
   public class WanderStrategy extends SequenceStrategy
   {
      
      public function WanderStrategy()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc6_:Boolean = false;
         var _loc7_:Boolean = _temp_1;
         var _loc5_:PersonStrategy = null;
         var _loc1_:Object = m_person.GetWorldQuery().GetFloorRange(m_person.GetMyFloor());
         var _loc2_:Number = Math.max(_loc1_.min + 10,m_person.GetEntity().GetX() - 300);
         var _loc3_:Number = Math.min(_loc1_.max - 10,m_person.GetEntity().GetX() + 300);
         while(true)
         {
            if(_loc7_ || Boolean(_loc3_))
            {
               if(_loc2_ >= _loc3_)
               {
                  break;
               }
            }
            _loc5_ = new WalkToPositionStrategy(Utils.Random(_loc2_,_loc3_));
            if(_loc7_)
            {
               m_strategies.push(_loc5_);
            }
            break;
         }
         var _loc4_:PersonStrategy = new IdleStrategy(2);
         if(!_loc6_)
         {
            m_strategies.push(_loc4_);
         }
      }
   }
}

