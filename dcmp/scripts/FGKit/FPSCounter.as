package FGKit
{
   import flash.utils.getTimer;
   
   public class FPSCounter
   {
      
      private static var m_instance:FPSCounter;
      
      private var m_frames:int = 0;
      
      private var m_startTimer:int = 0;
      
      private var m_fps:int = 0;
      
      private var m_time:int = 0;
      
      public function FPSCounter()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            super();
            if(_loc2_)
            {
               this.m_startTimer = getTimer();
               if(!_loc1_)
               {
                  MainTimer.Instance().AddHandler(this);
               }
            }
         }
      }
      
      public static function Instance() : FPSCounter
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(FPSCounter))
            {
               §§push(m_instance);
               if(_loc1_ && _loc2_)
               {
                  break;
               }
               if(§§pop() == null)
               {
                  if(_loc2_ || Boolean(FPSCounter))
                  {
                     m_instance = new FPSCounter();
                  }
               }
            }
            return m_instance;
         }
         return §§pop();
      }
      
      public function GetFPS() : int
      {
         return this.m_fps;
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc2_:* = 0;
         var _loc3_:int = 0;
         loop0:
         while(true)
         {
            loop1:
            while(true)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(!(_loc7_ && Boolean(_loc3_)))
                     {
                        var _loc4_:FPSCounter = this;
                        §§push(_loc4_.m_frames);
                        if(!(_loc7_ && Boolean(this)))
                        {
                           §§push(§§pop() + 1);
                        }
                        var _loc5_:* = §§pop();
                        if(!(_loc7_ && Boolean(param1)))
                        {
                           _loc4_.m_frames = _loc5_;
                        }
                        if(!_loc6_)
                        {
                           break loop1;
                        }
                        §§push(this.m_frames);
                        if(_loc7_ && Boolean(this))
                        {
                           break;
                        }
                        §§push(30);
                        if(!(_loc6_ || Boolean(_loc3_)))
                        {
                           break loop2;
                        }
                        if(§§pop() != §§pop())
                        {
                           break loop1;
                        }
                        if(!(_loc6_ || Boolean(param1)))
                        {
                           break loop0;
                        }
                     }
                     §§push(getTimer());
                     if(_loc7_ && Boolean(this))
                     {
                        break;
                     }
                     _loc2_ = §§pop();
                     §§push(_loc2_);
                     if(!_loc7_)
                     {
                        break;
                     }
                     §§goto(addr00c4);
                  }
                  §§push(this.m_startTimer);
                  break;
               }
               addr00c4:
               _loc3_ = §§pop() - §§pop();
               loop4:
               while(true)
               {
                  loop5:
                  while(true)
                  {
                     while(true)
                     {
                        §§push(this);
                        if(_loc6_ || Boolean(param1))
                        {
                           §§push(_loc3_);
                           if(!(_loc6_ || Boolean(param1)))
                           {
                              break;
                           }
                           §§push(0);
                           if(_loc7_ && Boolean(param1))
                           {
                              break loop5;
                           }
                           if(§§pop() <= §§pop())
                           {
                              §§push(0);
                              break loop4;
                           }
                        }
                        §§push(30000);
                        if(!_loc7_)
                        {
                           break;
                        }
                        §§goto(addr0113);
                     }
                     §§push(_loc3_);
                     break;
                  }
                  §§push(int(§§pop() / §§pop()));
                  if(!(_loc7_ && Boolean(this)))
                  {
                     addr0113:
                  }
                  break;
               }
               §§pop().m_fps = §§pop();
               break loop0;
            }
            return;
         }
         this.m_frames = 0;
         if(!_loc7_)
         {
            this.m_startTimer = _loc2_;
         }
         break loop1;
      }
   }
}

