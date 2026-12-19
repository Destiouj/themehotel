package HotelCommon.Strategies.Mechanic
{
   import FGKit.World.Entity;
   import HotelCommon.BreakableBehaviour;
   import HotelCommon.Strategies.NavigateToLocationStrategy;
   import HotelCommon.Strategies.SequenceStrategy;
   import HotelCommon.Strategies.StrategyResult;
   
   public class FixStrategy extends SequenceStrategy
   {
      
      private var m_room:BreakableBehaviour;
      
      private var m_table:int;
      
      public function FixStrategy(param1:BreakableBehaviour, param2:int)
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc3_)
            {
               super();
               if(!_loc4_)
               {
                  break;
               }
               this.m_room = param1;
               if(!_loc4_)
               {
                  break;
               }
            }
            this.m_table = param2;
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         if(!_loc3_)
         {
            super.Init();
         }
         var _loc1_:Entity = this.m_room.GetEntity();
         var _loc2_:NavigateToLocationStrategy = new NavigateToLocationStrategy(m_person.GetWorldQuery().GetEntityFloor(_loc1_),_loc1_.GetX() + this.m_room.GetBreakPositions()[this.m_table].x);
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            m_strategies.push(_loc2_);
            if(_loc4_)
            {
               m_strategies.push(new DoFixStrategy(this.m_room,this.m_table));
            }
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               while(true)
               {
                  §§push(m_currentStrategy == 0);
                  if(!_loc3_)
                  {
                     var _temp_1:* = §§pop();
                     §§push(_temp_1);
                     if(!_temp_1)
                     {
                        break;
                     }
                     if(_loc3_)
                     {
                        break;
                     }
                  }
                  §§pop();
                  if(_loc2_ || Boolean(param1))
                  {
                     §§push(this.m_room.GetBreakFactor(this.m_table) > 70);
                     break;
                  }
               }
               if(§§pop())
               {
                  if(!_loc3_)
                  {
                     §§push(StrategyResult.FINISHED);
                     if(!(_loc3_ && Boolean(this)))
                     {
                        return §§pop();
                     }
                     break;
                  }
               }
            }
            return super.Update(param1);
         }
         return §§pop();
      }
   }
}

