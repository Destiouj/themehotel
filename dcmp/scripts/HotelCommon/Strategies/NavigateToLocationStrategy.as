package HotelCommon.Strategies
{
   public class NavigateToLocationStrategy extends SequenceStrategy
   {
      
      private var m_floor:int;
      
      private var m_minPosition:Number;
      
      private var m_maxPosition:Number;
      
      public function NavigateToLocationStrategy(param1:int, param2:Number, param3:Number = NaN)
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc4_ && Boolean(param1)))
            {
               super();
               if(_loc5_ || Boolean(param3))
               {
                  this.m_floor = param1;
                  if(_loc4_ && Boolean(param2))
                  {
                     break;
                  }
               }
               this.m_minPosition = param2;
               if(_loc4_ && Boolean(this))
               {
                  break;
               }
            }
            while(true)
            {
               §§push(this);
               if(_loc5_)
               {
                  if(!isNaN(param3))
                  {
                     §§push(param3);
                     if(!_loc4_)
                     {
                        §§push(Number(§§pop()));
                     }
                     break;
                  }
               }
               §§push(this.m_minPosition);
               if(_loc5_)
               {
                  §§push(Number(§§pop()));
                  if(_loc4_ && Boolean(this))
                  {
                     break;
                  }
               }
               break;
            }
            §§pop().m_maxPosition = §§pop();
            break;
         }
      }
      
      override public function Init() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc3_:NavigateToFloorStrategy = null;
         if(!_loc4_)
         {
            super.Init();
         }
         var _loc1_:Boolean = m_person.GetMyFloor() == this.m_floor;
         while(true)
         {
            if(_loc5_)
            {
               if(_loc1_)
               {
                  break;
               }
            }
            _loc3_ = new NavigateToFloorStrategy(this.m_floor);
            if(!_loc4_)
            {
               m_strategies.push(_loc3_);
            }
            break;
         }
         var _loc2_:WalkToPositionStrategy = new WalkToPositionStrategy(this.m_minPosition,this.m_maxPosition);
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            m_strategies.push(_loc2_);
         }
      }
   }
}

