package HotelCommon.Strategies.Waiter
{
   import FGKit.Utils;
   import HotelCommon.CafeBehaviour;
   import HotelCommon.Strategies.IdleStrategy;
   import HotelCommon.Strategies.PersonStrategy;
   import HotelCommon.Strategies.StrategyResult;
   import HotelCommon.Strategies.WalkToPositionStrategy;
   import HotelCommon.WaiterBehaviour;
   import HotelCommon.WorkerBeaviour;
   
   public class DoServeStrategy extends PersonStrategy
   {
      
      private static const STATE_IDLE:int = 0;
      
      private static const STATE_MOVE:int = 1;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      while(true)
      {
         if(_loc1_ || Boolean(_loc2_))
         {
            STATE_IDLE = 0;
            if(_loc2_ && _loc1_)
            {
               break;
            }
         }
         STATE_MOVE = 1;
         break;
      }
      
      private var m_currentStrategy:PersonStrategy;
      
      private var m_state:int = 0;
      
      private var m_cafe:CafeBehaviour;
      
      public function DoServeStrategy(param1:CafeBehaviour)
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(_loc2_)
            {
               super();
               if(!_loc2_)
               {
                  break;
               }
            }
            this.m_cafe = param1;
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
            if(_loc1_ || Boolean(this))
            {
               this.m_cafe.AddWaiter(m_person as WaiterBehaviour);
            }
         }
      }
      
      override public function Update(param1:Number) : int
      {
         §§push(false);
         var _loc8_:Boolean = true;
         var _loc9_:* = §§pop();
         var _loc2_:* = NaN;
         var _loc3_:Array = null;
         var _loc4_:* = 0;
         var _loc5_:* = NaN;
         var _loc6_:* = 0;
         if(_loc8_ || Boolean(this))
         {
            loop4:
            while(true)
            {
               §§push(this.m_cafe.GetEntity().GetWorld() == m_person.GetEntity().GetWorld());
               if(_loc8_)
               {
                  §§push(!§§pop());
                  if(_loc9_ && Boolean(_loc3_))
                  {
                     break;
                  }
               }
               var _temp_3:* = §§pop();
               §§push(_temp_3);
               if(_temp_3)
               {
                  break;
               }
               while(true)
               {
                  if(_loc8_ || Boolean(param1))
                  {
                     §§pop();
                     if(_loc9_)
                     {
                        break;
                     }
                     §§push((m_person as WorkerBeaviour).IsFired());
                     if(_loc9_ && Boolean(this))
                     {
                        break loop4;
                     }
                  }
                  §§push(Boolean(§§pop()));
                  break loop4;
               }
            }
            if(§§pop())
            {
               if(_loc8_)
               {
                  return StrategyResult.FAILED;
               }
            }
         }
         loop6:
         while(true)
         {
            §§push(this.m_state);
            if(_loc8_ || Boolean(param1))
            {
               var _loc7_:* = §§pop();
               loop7:
               while(true)
               {
                  loop8:
                  while(true)
                  {
                     if(_loc8_)
                     {
                        §§push(STATE_IDLE);
                        if(!_loc8_)
                        {
                           break;
                        }
                        while(true)
                        {
                           §§push(_loc7_);
                           if(!(_loc9_ && Boolean(_loc3_)))
                           {
                              if(§§pop() === §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    break;
                                 }
                                 §§push(0);
                                 if(!_loc9_)
                                 {
                                    break loop7;
                                 }
                              }
                              else
                              {
                                 §§push(STATE_MOVE);
                                 if(!(_loc8_ || Boolean(this)))
                                 {
                                    break loop8;
                                 }
                              }
                              §§push(_loc7_);
                           }
                           if(§§pop() === §§pop())
                           {
                              break;
                           }
                           §§push(2);
                           break loop7;
                        }
                     }
                     §§push(1);
                     if(_loc8_ || Boolean(_loc2_))
                     {
                        break;
                     }
                     break loop7;
                  }
                  break;
               }
               if(_loc9_)
               {
                  break;
               }
            }
            loop0:
            while(true)
            {
               loop10:
               switch(§§pop())
               {
                  case 0:
                     loop11:
                     while(true)
                     {
                        while(true)
                        {
                           addr0272:
                           §§push(this.m_currentStrategy);
                           if(_loc8_ || Boolean(_loc2_))
                           {
                              §§push(null);
                              if(!_loc9_)
                              {
                                 if(§§pop() == §§pop())
                                 {
                                    this.m_currentStrategy = new IdleStrategy(1);
                                    if(_loc9_)
                                    {
                                       break loop0;
                                    }
                                    m_person.InitStrategy(this.m_currentStrategy);
                                 }
                                 §§push(this.m_currentStrategy);
                                 if(!_loc9_)
                                 {
                                    §§push(param1);
                                    if(!(_loc8_ || Boolean(_loc3_)))
                                    {
                                       break;
                                    }
                                    §§push(§§pop().Update(§§pop()));
                                    if(!(_loc8_ || Boolean(_loc2_)))
                                    {
                                       continue loop0;
                                    }
                                    §§push(StrategyResult.FINISHED);
                                    if(!_loc9_)
                                    {
                                       if(§§pop() == §§pop())
                                       {
                                          this.m_state = STATE_MOVE;
                                          this.m_currentStrategy = null;
                                       }
                                       break loop0;
                                    }
                                    addr0289:
                                    if(§§pop() == §§pop())
                                    {
                                       this.m_state = STATE_IDLE;
                                       break loop11;
                                    }
                                    §§goto(addr029f);
                                 }
                                 else
                                 {
                                    addr013b:
                                    §§push(null);
                                 }
                              }
                              if(§§pop() == §§pop())
                              {
                                 if(!_loc8_)
                                 {
                                    break loop10;
                                 }
                                 _loc2_ = Number.NaN;
                                 if(_loc9_)
                                 {
                                    break loop11;
                                 }
                                 _loc3_ = [];
                                 if(_loc8_)
                                 {
                                    §§push(0);
                                    if(!(_loc9_ && Boolean(_loc3_)))
                                    {
                                       _loc4_ = §§pop();
                                       while(true)
                                       {
                                          §§push(_loc4_);
                                          _loc4_++;
                                       }
                                       break loop0;
                                    }
                                    loop2:
                                    while(true)
                                    {
                                       §§push(10);
                                       loop3:
                                       while(true)
                                       {
                                          if(§§pop() >= §§pop())
                                          {
                                             if(_loc9_)
                                             {
                                                break loop2;
                                             }
                                          }
                                          else
                                          {
                                             while(true)
                                             {
                                                §§push(this.m_cafe.GetEntity().GetX() + this.m_cafe.GetTablePosition(Utils.RandomInt(0,this.m_cafe.GetTableCount() - 1)) - 7);
                                                if(_loc8_ || Boolean(_loc2_))
                                                {
                                                   §§push(Number(§§pop()));
                                                   if(_loc8_ || Boolean(_loc3_))
                                                   {
                                                      _loc2_ = §§pop();
                                                      §§push(_loc2_);
                                                      if(!(_loc8_ || Boolean(_loc3_)))
                                                      {
                                                         break;
                                                      }
                                                   }
                                                   §§push(§§pop() - m_person.GetEntity().GetX());
                                                   if(_loc9_ && Boolean(_loc3_))
                                                   {
                                                      break;
                                                   }
                                                }
                                                §§push(Number(§§pop()));
                                                break;
                                             }
                                             _loc5_ = §§pop();
                                             if(Math.abs(_loc5_) <= 5)
                                             {
                                                _loc3_.push(_loc2_);
                                                if(!_loc8_)
                                                {
                                                   break;
                                                }
                                                while(true)
                                                {
                                                   §§push(_loc4_);
                                                   if(!_loc9_)
                                                   {
                                                      §§push(9);
                                                      if(!(_loc8_ || Boolean(_loc2_)))
                                                      {
                                                         continue loop3;
                                                      }
                                                      if(§§pop() != §§pop())
                                                      {
                                                         break;
                                                      }
                                                      if(!_loc8_)
                                                      {
                                                         break loop2;
                                                      }
                                                      §§push(0);
                                                      if(_loc9_)
                                                      {
                                                         break loop3;
                                                      }
                                                   }
                                                   _loc6_ = §§pop();
                                                   break;
                                                }
                                                _loc4_++;
                                                §§goto(addr023c);
                                             }
                                          }
                                          this.m_currentStrategy = new WalkToPositionStrategy(_loc2_);
                                          if(_loc8_ || Boolean(param1))
                                          {
                                             break loop2;
                                          }
                                          break;
                                       }
                                    }
                                    m_person.InitStrategy(this.m_currentStrategy);
                                 }
                              }
                              §§push(this.m_currentStrategy);
                           }
                           §§push(param1);
                           break;
                        }
                        §§push(§§pop().Update(§§pop()));
                        if(_loc9_ && Boolean(this))
                        {
                           continue loop0;
                        }
                        §§goto(addr0289);
                        §§push(StrategyResult.FINISHED);
                     }
                     this.m_currentStrategy = null;
                     if(_loc8_)
                     {
                        addr029f:
                     }
                     break;
                  case 1:
                     §§push(this.m_currentStrategy);
                     if(!(_loc9_ && Boolean(param1)))
                     {
                        §§goto(addr013b);
                     }
                     §§goto(addr0272);
               }
               addr034b:
               §§push(StrategyResult.ACTIVE);
               break loop6;
            }
            §§goto(addr034b);
         }
         return §§pop();
      }
      
      override public function GetCurrentSubStrategy() : PersonStrategy
      {
         return this.m_currentStrategy;
      }
   }
}

