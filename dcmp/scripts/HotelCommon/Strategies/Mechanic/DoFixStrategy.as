package HotelCommon.Strategies.Mechanic
{
   import HotelCommon.BreakableBehaviour;
   import HotelCommon.MechanicBehaviour;
   import HotelCommon.Strategies.IdleStrategy;
   import HotelCommon.Strategies.StrategyResult;
   
   public class DoFixStrategy extends IdleStrategy
   {
      
      private var m_room:BreakableBehaviour;
      
      private var m_point:int;
      
      public function DoFixStrategy(param1:BreakableBehaviour, param2:int)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!_loc4_)
            {
               §§push(this);
               §§push(5);
               §§push(param1.GetBreakFactor(param2));
               if(_loc3_ || Boolean(param2))
               {
                  §§push(§§pop() * 0.05);
               }
               §§pop().super(§§pop() - §§pop());
               if(!_loc4_)
               {
                  this.m_room = param1;
                  if(!(_loc3_ || Boolean(param1)))
                  {
                     break;
                  }
               }
            }
            this.m_point = param2;
            break;
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            super.Init();
            if(!_loc2_)
            {
               m_person.SetAnimation("PersonFix");
            }
         }
      }
      
      override public function Update(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         §§push(super.Update(param1));
         if(_loc4_)
         {
            §§push(int(§§pop()));
         }
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               §§push(_loc2_);
               if(!(_loc4_ || Boolean(param1)))
               {
                  break;
               }
               if(§§pop() == StrategyResult.FINISHED)
               {
                  if(_loc4_ || Boolean(param1))
                  {
                     this.m_room.Repair(GetPerson() as MechanicBehaviour,this.m_point);
                  }
               }
            }
            return _loc2_;
         }
         return §§pop();
      }
   }
}

