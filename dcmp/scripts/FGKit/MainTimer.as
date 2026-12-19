package FGKit
{
   import flash.errors.IllegalOperationError;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.system.Capabilities;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class MainTimer
   {
      
      private static var m_instance:MainTimer;
      
      private var m_step:int = 0;
      
      private var m_diff:int = 0;
      
      private var m_handlers:Array;
      
      private var m_prevTime:int = 0;
      
      private var m_globalTime:Number = 0;
      
      private var m_fixedDt:Number;
      
      private var m_useTimer:Boolean = false;
      
      private var m_useFixedDt:Boolean = false;
      
      public function MainTimer()
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:Timer = null;
         if(!(_loc3_ && Boolean(_loc1_)))
         {
            this.m_handlers = [];
            super();
            this.m_fixedDt = 1 / Application.Instance().GetMainWindow().stage.frameRate;
            this.m_useTimer = false;
         }
         if(this.m_useTimer)
         {
            if(!_loc3_)
            {
               _loc1_ = new Timer(this.m_fixedDt * 1000);
               if(!_loc3_)
               {
                  _loc1_.addEventListener(TimerEvent.TIMER,this.OnEnterFrame);
                  if(!_loc3_)
                  {
                     _loc1_.start();
                  }
               }
            }
         }
         else
         {
            Application.Instance().GetMainWindow().addEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
         }
      }
      
      public static function Instance() : MainTimer
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc1_)
               {
                  §§push(m_instance);
                  if(_loc1_)
                  {
                     break;
                  }
                  if(§§pop() != null)
                  {
                     break loop0;
                  }
                  if(_loc1_)
                  {
                     break loop0;
                  }
               }
               m_instance = new MainTimer();
               break loop0;
            }
            return §§pop();
         }
         §§push(m_instance);
         break loop1;
      }
      
      public function UseFixedDt(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || param1)
         {
            this.m_useFixedDt = param1;
         }
      }
      
      public function AddHandler(param1:Object) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || _loc3_)
            {
               if(!Capabilities.isDebugger)
               {
                  break;
               }
               if(_loc2_)
               {
                  break;
               }
            }
            §§push(this.m_handlers);
            if(_loc3_)
            {
               if(§§pop().indexOf(param1) != -1)
               {
                  if(!(_loc2_ && Boolean(this)))
                  {
                     throw new IllegalOperationError("Handler already attached to timer");
                  }
                  §§goto(addr007e);
               }
               break;
            }
            §§goto(addr007a);
         }
         addr007a:
         §§pop().push(param1);
         addr007e:
      }
      
      public function RemoveHandler(param1:Object) : Boolean
      {
         return Utils.ArrayRemove(this.m_handlers,param1);
      }
      
      public function GetGlobalTime() : Number
      {
         return this.m_globalTime;
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc7_:Boolean = false;
         var _loc8_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         var _loc3_:Object = null;
         var _loc4_:* = 0;
         loop1:
         while(true)
         {
            loop2:
            while(true)
            {
               loop3:
               while(true)
               {
                  if(this.m_useFixedDt)
                  {
                     §§push(this.m_fixedDt);
                     if(!_loc7_)
                     {
                        §§push(Number(§§pop()));
                        if(!_loc7_)
                        {
                           _loc2_ = §§pop();
                           break loop2;
                        }
                     }
                     addr0115:
                     §§push(Number(§§pop()));
                     if(_loc8_)
                     {
                        _loc2_ = §§pop();
                        if(!(_loc8_ || Boolean(_loc2_)))
                        {
                           break loop1;
                        }
                        §§push(Utils.Clamp(_loc2_,0.0001,0.1));
                        if(_loc8_ || Boolean(this))
                        {
                           §§push(Number(§§pop()));
                        }
                     }
                  }
                  else
                  {
                     §§push(this);
                     §§push(this.m_step + 1);
                     if(!_loc7_)
                     {
                        §§push(§§pop() % 20);
                     }
                     §§pop().m_step = §§pop();
                     while(true)
                     {
                        §§push(this.m_step);
                        if(!(_loc7_ && Boolean(_loc3_)))
                        {
                           §§push(0);
                           if(!_loc8_)
                           {
                              break;
                           }
                           if(§§pop() == §§pop())
                           {
                              if(!(_loc8_ || Boolean(_loc3_)))
                              {
                                 break loop2;
                              }
                              §§push(getTimer());
                              if(!_loc8_)
                              {
                                 break loop3;
                              }
                              _loc4_ = §§pop();
                              if(_loc7_)
                              {
                                 break loop1;
                              }
                              loop5:
                              while(true)
                              {
                                 loop6:
                                 while(true)
                                 {
                                    while(true)
                                    {
                                       §§push(this);
                                       if(_loc8_)
                                       {
                                          §§push(this.m_prevTime);
                                          if(!_loc8_)
                                          {
                                             break;
                                          }
                                          §§push(0);
                                          if(_loc7_ && Boolean(this))
                                          {
                                             break loop6;
                                          }
                                          if(§§pop() == §§pop())
                                          {
                                             §§push(0);
                                             break loop5;
                                          }
                                       }
                                       §§push(_loc4_);
                                       if(!_loc7_)
                                       {
                                          §§push(this.m_prevTime);
                                          break loop6;
                                       }
                                       break loop5;
                                    }
                                    break loop5;
                                 }
                                 §§push(§§pop() - §§pop());
                                 if(!(_loc7_ && Boolean(param1)))
                                 {
                                    §§push(§§pop() / 20);
                                 }
                                 §§push(int(§§pop()));
                                 if(!_loc7_)
                                 {
                                    break loop7;
                                 }
                                 break;
                              }
                              §§pop().m_diff = §§pop();
                              this.m_prevTime = _loc4_;
                           }
                           §§push(this.m_diff);
                           if(_loc7_ && Boolean(this))
                           {
                              break loop3;
                           }
                        }
                        §§push(1000);
                        break;
                     }
                     §§push(§§pop() / §§pop());
                     if(!_loc7_)
                     {
                        §§goto(addr0115);
                     }
                  }
                  _loc2_ = §§pop();
                  break loop2;
               }
               §§goto(addr0158);
            }
            §§push(this);
            §§push(this.m_globalTime);
            if(_loc8_)
            {
               §§push(§§pop() + _loc2_);
            }
            §§pop().m_globalTime = §§pop();
            break;
         }
         addr0158:
         for each(_loc3_ in this.m_handlers)
         {
            if(!(_loc7_ && Boolean(this)))
            {
               _loc3_.OnMainTimer(_loc2_);
            }
         }
      }
   }
}

