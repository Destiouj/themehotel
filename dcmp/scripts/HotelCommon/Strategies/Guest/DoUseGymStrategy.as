package HotelCommon.Strategies.Guest
{
   import FGKit.Properties.NumberProperty;
   import FGKit.World.Entity;
   
   public class DoUseGymStrategy extends DoUseTableBasedServiceStrategy
   {
      
      public function DoUseGymStrategy(param1:Entity, param2:NumberProperty, param3:String, param4:int)
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         if(!(_loc5_ && Boolean(param3)))
         {
            super(param1,param2,param3,param4);
         }
      }
      
      override protected function OnUseEntered() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_)
            {
               if(m_tablePosition >= 200)
               {
                  m_useAnimation = "PersonGym";
                  if(_loc2_ || Boolean(this))
                  {
                     break;
                  }
                  §§goto(addr00a9);
               }
               if(_loc2_ || Boolean(this))
               {
                  while(true)
                  {
                     §§push(§§findproperty(m_useAnimation));
                     if(!(_loc1_ && _loc1_))
                     {
                        if(Math.random() >= 0.5)
                        {
                           §§push("PersonWalk");
                           break;
                        }
                     }
                     §§push("PersonRun");
                     break;
                  }
                  §§pop().m_useAnimation = §§pop();
                  if(!_loc1_)
                  {
                     m_person.GetEntity().SetY(m_person.GetEntity().GetY() - 5);
                     if(!_loc2_)
                     {
                        break;
                     }
                  }
               }
            }
            break;
         }
         super.OnUseEntered();
         addr00a9:
      }
      
      override protected function OnComplete() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            m_person.AdjustToFloor();
         }
      }
   }
}

