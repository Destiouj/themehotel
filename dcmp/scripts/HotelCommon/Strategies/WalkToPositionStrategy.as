package HotelCommon.Strategies
{
   import FGKit.Utils;
   
   public class WalkToPositionStrategy extends PersonStrategy
   {
      
      private var m_minX:Number;
      
      private var m_maxX:Number;
      
      private var m_target:Number;
      
      public function WalkToPositionStrategy(param1:Number, param2:Number = NaN)
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         while(true)
         {
            if(!_loc4_)
            {
               super();
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_minX = param1;
            if(_loc3_ || Boolean(param2))
            {
               loop1:
               while(true)
               {
                  while(true)
                  {
                     §§push(this);
                     if(_loc3_ || Boolean(param2))
                     {
                        if(!isNaN(param2))
                        {
                           §§push(param2);
                           if(_loc3_ || Boolean(this))
                           {
                              break;
                           }
                           break loop1;
                        }
                     }
                     §§push(param1);
                     if(!_loc4_)
                     {
                        §§push(Number(§§pop()));
                        if(!_loc4_)
                        {
                           break loop1;
                        }
                        break;
                     }
                     break loop1;
                  }
                  §§push(Number(§§pop()));
                  break;
               }
               §§pop().m_maxX = §§pop();
            }
            break;
         }
      }
      
      override public function Init() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_ || Boolean(this))
         {
            super.Init();
            if(_loc2_ || Boolean(_loc3_))
            {
               m_person.SetAnimation("PersonWalk");
            }
         }
         var _loc1_:Number = m_person.GetEntity().GetX();
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               while(true)
               {
                  §§push(_loc1_);
                  if(_loc2_ || Boolean(_loc3_))
                  {
                     §§push(this.m_minX);
                     if(!_loc2_)
                     {
                        break;
                     }
                     if(§§pop() < §§pop())
                     {
                        this.m_target = this.m_minX;
                        if(!(_loc3_ && _loc2_))
                        {
                           m_person.LookRight();
                           break loop0;
                        }
                        break loop1;
                     }
                     §§push(_loc1_);
                  }
                  §§push(this.m_maxX);
                  break;
               }
               if(§§pop() > §§pop())
               {
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     this.m_target = this.m_maxX;
                     break;
                  }
                  break loop0;
               }
               this.m_target = _loc1_;
               break loop0;
            }
            m_person.LookLeft();
            break;
         }
      }
      
      override public function Update(param1:Number) : int
      {
         var _temp_1:* = true;
         var _loc5_:Boolean = false;
         var _loc6_:Boolean = _temp_1;
         var _loc2_:Number = m_person.GetEntity().GetX();
         §§push(Utils);
         §§push(_loc2_);
         §§push(this.m_target);
         §§push(param1);
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§push(§§pop() * m_person.GetWalkSpeed());
         }
         §§push(§§pop().AdvanceNumber(§§pop(),§§pop(),§§pop()));
         if(!(_loc5_ && Boolean(_loc3_)))
         {
            §§push(Number(§§pop()));
         }
         var _loc3_:* = §§pop();
         var _loc4_:Boolean = _loc3_ == this.m_target;
         while(true)
         {
            if(!(_loc5_ && Boolean(this)))
            {
               m_person.GetEntity().SetX(_loc3_);
               if(_loc5_ && Boolean(_loc2_))
               {
                  break;
               }
            }
            if(_loc4_)
            {
               break;
            }
            addr00d1:
            §§push(StrategyResult.ACTIVE);
            if(!(_loc5_ && Boolean(_loc2_)))
            {
               return int(§§pop());
            }
         }
         while(true)
         {
            §§push(StrategyResult.FINISHED);
            if(!_loc5_)
            {
               §§push(int(§§pop()));
               if(_loc5_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            break;
         }
         §§goto(addr00d1);
      }
   }
}

