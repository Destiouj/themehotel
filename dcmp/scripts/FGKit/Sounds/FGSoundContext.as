package FGKit.Sounds
{
   import FGKit.Utils;
   import flash.geom.Point;
   import flash.media.SoundTransform;
   
   public class FGSoundContext
   {
      
      private static var s_tempPoint:Point;
      
      §§push(false);
      var _loc1_:Boolean = true;
      var _loc2_:* = §§pop();
      if(!(_loc2_ && _loc1_))
      {
         s_tempPoint = new Point();
      }
      
      private var m_listenerPosition:Point;
      
      private var m_volume:Number = 1;
      
      private var m_timer:Number = 0;
      
      private var m_stoppingAll:Boolean;
      
      private var m_sounds:Array;
      
      private var m_volumeFalloffFactor:Number = 0.002;
      
      private var m_volumeFalloffYScale:Number = 1;
      
      private var m_panFactor:Number = 0.006;
      
      private var m_enabled:Boolean = true;
      
      public function FGSoundContext(param1:Number = 0.002, param2:Number = 1, param3:Number = 0.006)
      {
         §§push(false);
         var _loc4_:Boolean = true;
         var _loc5_:* = §§pop();
         while(true)
         {
            if(_loc4_ || Boolean(param1))
            {
               this.m_listenerPosition = new Point();
               this.m_sounds = [];
               super();
               if(_loc5_)
               {
                  break;
               }
            }
            this.m_volumeFalloffFactor = param1;
            if(!(_loc5_ && Boolean(param2)))
            {
               this.m_volumeFalloffYScale = param2;
            }
            break;
         }
         this.m_panFactor = param3;
      }
      
      public function PlaySound(param1:FGSound, param2:Point = null, param3:int = 1, param4:Number = 1) : FGSoundChannel
      {
         §§push(false);
         var _loc6_:Boolean = true;
         var _loc7_:* = §§pop();
         var _loc5_:FGSoundChannel = null;
         while(true)
         {
            if(!(_loc7_ && Boolean(param3)))
            {
               if(!this.m_enabled)
               {
                  break;
               }
            }
            _loc5_ = new FGSoundChannel(param1,this,param2,param3,param4);
            if(_loc5_.IsPlaying())
            {
               if(!_loc7_)
               {
                  return _loc5_;
               }
            }
            break;
         }
         return null;
      }
      
      public function GetListenerPosition() : Point
      {
         return this.m_listenerPosition;
      }
      
      public function SetListenerPosition(param1:Point) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(!_loc3_)
         {
            this.m_listenerPosition.x = param1.x;
            if(_loc2_)
            {
               this.m_listenerPosition.y = param1.y;
            }
         }
      }
      
      public function SetVolume(param1:Number) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:FGSoundChannel = null;
         if(!_loc6_)
         {
            this.m_volume = Math.min(1,param1);
         }
         var _loc3_:int = 0;
         for each(_loc2_ in this.m_sounds)
         {
            if(_loc5_ || Boolean(_loc3_))
            {
               _loc2_.UpdateSoundParams();
            }
         }
      }
      
      public function GetVolume() : Number
      {
         return this.m_volume;
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_enabled = param1;
            if(!(_loc3_ && param1))
            {
               if(!param1)
               {
                  if(_loc2_ || _loc2_)
                  {
                     this.StopAll();
                  }
               }
            }
         }
      }
      
      public function IsEnabled() : Boolean
      {
         return this.m_enabled;
      }
      
      public function Update(param1:Number) : void
      {
         §§push(false);
         var _loc5_:Boolean = true;
         var _loc6_:* = §§pop();
         var _loc2_:FGSoundChannel = null;
         while(true)
         {
            if(_loc5_ || Boolean(_loc2_))
            {
               §§push(this);
               §§push(this.m_timer);
               if(!(_loc6_ && Boolean(_loc2_)))
               {
                  §§push(§§pop() + param1);
               }
               §§pop().m_timer = §§pop();
               if(!(_loc6_ && Boolean(_loc3_)))
               {
                  if(this.m_timer <= 0.1)
                  {
                     break;
                  }
                  if(!_loc6_)
                  {
                     this.m_timer = 0;
                  }
               }
            }
            for each(_loc2_ in this.m_sounds)
            {
               if(!_loc6_)
               {
                  if(_loc2_.GetPosition() != null)
                  {
                     if(_loc5_)
                     {
                        _loc2_.UpdateSoundParams();
                     }
                  }
               }
            }
            break;
         }
      }
      
      public function StopAll() : void
      {
         var _temp_1:* = true;
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = _temp_1;
         var _loc1_:FGSoundChannel = null;
         if(_loc5_ || Boolean(_loc3_))
         {
            this.m_stoppingAll = true;
         }
         var _loc3_:* = this.m_sounds;
         for each(_loc1_ in _loc3_)
         {
            if(_loc5_)
            {
               _loc1_.Stop();
            }
         }
         while(true)
         {
            if(_loc5_)
            {
               this.m_sounds = [];
               if(_loc4_ && Boolean(_loc3_))
               {
                  break;
               }
            }
            this.m_stoppingAll = false;
            break;
         }
      }
      
      public function GetActiveChannelsCount() : int
      {
         return this.m_sounds.length;
      }
      
      public function GetSoundTransform(param1:Point, param2:SoundTransform) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && _loc3_))
            {
               param2.volume = this.GetSoundVolume(param1);
               if(_loc3_)
               {
                  break;
               }
            }
            param2.pan = this.GetSoundPan(param1);
            break;
         }
      }
      
      public function GetSoundVolume(param1:Point) : Number
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:* = NaN;
         loop0:
         while(true)
         {
            if(_loc4_ || Boolean(this))
            {
               if(param1 != null)
               {
                  while(true)
                  {
                     if(!(_loc3_ && Boolean(this)))
                     {
                        s_tempPoint.x = param1.x - this.m_listenerPosition.x;
                        if(_loc3_ && Boolean(param1))
                        {
                           break;
                        }
                     }
                     s_tempPoint.y = (param1.y - this.m_listenerPosition.y) * this.m_volumeFalloffYScale;
                     if(!_loc3_)
                     {
                        break;
                     }
                     addr009c:
                     §§push(Math.max(1 - _loc2_ * this.m_volumeFalloffFactor,0) * this.m_volume);
                     if(_loc4_ || Boolean(_loc2_))
                     {
                        return §§pop();
                     }
                     break loop0;
                  }
                  §§push(s_tempPoint.length);
                  if(!(_loc4_ || Boolean(this)))
                  {
                     break;
                  }
                  _loc2_ = §§pop();
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     §§goto(addr009c);
                  }
               }
            }
            return this.m_volume;
         }
         return §§pop();
      }
      
      public function GetSoundPan(param1:Point) : Number
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         var _loc2_:* = NaN;
         if(!(_loc4_ && Boolean(_loc2_)))
         {
            if(param1 != null)
            {
               while(true)
               {
                  if(!_loc4_)
                  {
                     §§push(param1.x - this.m_listenerPosition.x);
                     if(_loc3_)
                     {
                        §§push(Number(§§pop()));
                        if(_loc4_)
                        {
                           break;
                        }
                     }
                     _loc2_ = §§pop();
                     if(!_loc3_)
                     {
                        §§goto(addr0082);
                     }
                  }
                  §§push(Utils);
                  §§push(_loc2_);
                  if(_loc3_ || Boolean(_loc2_))
                  {
                     §§push(§§pop() * this.m_panFactor);
                  }
                  return §§pop().Clamp(§§pop(),-1,1);
               }
               return §§pop();
            }
         }
         addr0082:
         return 0;
      }
      
      internal function AddSoundChannel(param1:FGSoundChannel) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_sounds.push(param1);
         }
      }
      
      internal function RemoveSoundChannel(param1:FGSoundChannel) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            if(!this.m_stoppingAll)
            {
               if(!_loc3_)
               {
                  Utils.ArrayRemove(this.m_sounds,param1);
               }
            }
         }
      }
   }
}

