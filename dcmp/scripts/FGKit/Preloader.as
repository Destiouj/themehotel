package FGKit
{
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.ProgressEvent;
   
   public class Preloader extends MovieClip
   {
      
      private var m_startBytes:int = -1;
      
      private var m_currentBytes:int = 0;
      
      private var m_totalBytes:int = 1;
      
      private var m_progressTimer:Number = 0;
      
      private var m_progressDelay:Number = 0;
      
      private var m_downloaded:Boolean = false;
      
      public function Preloader()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(!_loc2_)
            {
               super();
               if(!_loc1_)
               {
                  break;
               }
               loaderInfo.addEventListener(ProgressEvent.PROGRESS,this.OnProgress);
               if(_loc2_ && _loc1_)
               {
                  break;
               }
            }
            loaderInfo.addEventListener(Event.COMPLETE,this.OnComplete);
            if(!(_loc2_ && Boolean(_loc2_)))
            {
               addEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
               if(!(_loc2_ && Boolean(this)))
               {
                  break;
               }
            }
            §§goto(addr0086);
         }
         stop();
         addr0086:
      }
      
      protected function SetDelay(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_progressDelay = param1;
         }
      }
      
      protected function GetProgress() : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         loop0:
         while(true)
         {
            while(true)
            {
               if(_loc4_)
               {
                  §§push(this.m_startBytes);
                  if(_loc3_)
                  {
                     break;
                  }
                  if(§§pop() != this.m_totalBytes)
                  {
                     §§push(Number(this.m_currentBytes - this.m_startBytes) / (this.m_totalBytes - this.m_startBytes));
                     if(!_loc4_)
                     {
                        break loop0;
                     }
                     §§push(Number(§§pop()));
                     if(!_loc3_)
                     {
                        break loop0;
                     }
                     §§goto(addr0067);
                  }
               }
               §§push(1);
               break;
            }
            §§push(Number(§§pop()));
            if(_loc3_)
            {
            }
            break;
         }
         addr0067:
         var _loc1_:* = Number(§§pop());
         loop2:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(_loc1_)))
               {
                  §§push(this.m_progressDelay);
                  if(!_loc3_)
                  {
                     if(§§pop() <= 0)
                     {
                        break loop2;
                     }
                     if(!_loc4_)
                     {
                        break loop2;
                     }
                     §§push(this.m_progressTimer);
                     if(_loc3_)
                     {
                        break;
                     }
                  }
                  §§push(§§pop() / this.m_progressDelay);
                  if(!(_loc3_ && Boolean(_loc1_)))
                  {
                     §§push(Number(§§pop()));
                     if(_loc3_ && Boolean(this))
                     {
                        break;
                     }
                  }
                  _loc2_ = §§pop();
                  if(_loc3_)
                  {
                     break loop2;
                  }
               }
               §§push(Math.min(_loc1_,_loc2_));
               if(_loc4_)
               {
                  break;
               }
               §§goto(addr00d3);
            }
            _loc1_ = §§pop();
            break;
         }
         addr00d3:
         return _loc1_;
      }
      
      protected function OnLoadComplete() : void
      {
      }
      
      protected function OnProgressChanged() : void
      {
      }
      
      private function OnEnterFrame(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         loop0:
         while(true)
         {
            while(true)
            {
               if(!(_loc3_ && Boolean(param1)))
               {
                  §§push(this.m_progressTimer >= this.m_progressDelay);
                  if(!_loc4_)
                  {
                     break;
                  }
                  var _temp_3:* = §§pop();
                  §§push(_temp_3);
                  if(!_temp_3)
                  {
                     break loop0;
                  }
                  if(!(_loc4_ || Boolean(param1)))
                  {
                     break loop0;
                  }
                  §§pop();
               }
               §§push(this.m_downloaded);
               if(!(_loc3_ && _loc3_))
               {
                  §§push(Boolean(§§pop()));
                  if(!(_loc3_ && Boolean(_loc2_)))
                  {
                     break loop0;
                  }
               }
               break;
            }
            var _loc2_:* = §§pop();
            if(_loc2_)
            {
               loop2:
               while(true)
               {
                  while(true)
                  {
                     if(!_loc3_)
                     {
                        if(currentFrame != totalFrames)
                        {
                           gotoAndStop(totalFrames);
                           break;
                        }
                     }
                     loaderInfo.removeEventListener(Event.COMPLETE,this.OnComplete);
                     loaderInfo.removeEventListener(ProgressEvent.PROGRESS,this.OnProgress);
                     if(!(_loc3_ && _loc3_))
                     {
                        removeEventListener(Event.ENTER_FRAME,this.OnEnterFrame);
                        if(_loc4_)
                        {
                           this.OnLoadComplete();
                        }
                        break;
                     }
                     addr00d9:
                     §§push(this);
                     §§push(this.m_progressTimer);
                     if(_loc4_ || _loc3_)
                     {
                        §§push(§§pop() + 1 / stage.frameRate);
                     }
                     §§pop().m_progressTimer = §§pop();
                     this.OnProgressChanged();
                     break loop2;
                  }
                  break;
               }
            }
            else
            {
               if(this.m_progressDelay <= 0)
               {
                  break loop2;
               }
               §§goto(addr00d9);
            }
            break loop2;
         }
         §§push(Boolean(§§pop()));
         break loop1;
      }
      
      private function OnProgress(param1:ProgressEvent) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            while(true)
            {
               if(this.m_startBytes == -1)
               {
                  if(_loc3_ && Boolean(_loc3_))
                  {
                     break;
                  }
                  this.m_startBytes = param1.bytesLoaded;
                  if(!_loc2_)
                  {
                     break;
                  }
                  this.m_totalBytes = param1.bytesTotal;
                  if(!(_loc2_ || Boolean(this)))
                  {
                     break;
                  }
               }
               this.m_currentBytes = param1.bytesLoaded;
               if(!_loc3_)
               {
                  break;
               }
            }
            this.OnProgressChanged();
         }
      }
      
      private function OnComplete(param1:Event) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            this.m_downloaded = true;
         }
      }
   }
}

