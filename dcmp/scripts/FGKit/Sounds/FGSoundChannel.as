package FGKit.Sounds
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class FGSoundChannel
   {
      
      private static var s_tempPoint:Point;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc2_)
      {
         s_tempPoint = new Point();
      }
      
      private var m_context:FGSoundContext;
      
      private var m_flashChannel:SoundChannel;
      
      private var m_position:Point;
      
      private var m_baseVolume:Number;
      
      public function FGSoundChannel(param1:FGSound, param2:FGSoundContext, param3:Point, param4:int, param5:Number)
      {
         §§push(false);
         var _loc7_:Boolean = true;
         var _loc8_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(!_loc8_)
               {
                  super();
                  if(_loc8_ && Boolean(param3))
                  {
                     break;
                  }
                  this.m_baseVolume = param5;
                  if(_loc8_)
                  {
                     break loop0;
                  }
               }
               this.m_context = param2;
               if(_loc7_ || Boolean(param2))
               {
                  break loop0;
               }
               break;
            }
            var _loc6_:SoundTransform = new SoundTransform(this.m_context.GetSoundVolume(param3) * this.m_baseVolume,this.m_context.GetSoundPan(param3));
            while(true)
            {
               if(_loc7_)
               {
                  this.m_flashChannel = param1.GetInnerSound().play(0,param4,_loc6_);
                  if(!(_loc8_ && Boolean(this)))
                  {
                     if(this.m_flashChannel == null)
                     {
                        break;
                     }
                     if(!_loc8_)
                     {
                        this.m_context.AddSoundChannel(this);
                        if(!_loc7_)
                        {
                           break;
                        }
                     }
                  }
               }
               this.m_flashChannel.addEventListener(Event.SOUND_COMPLETE,this.OnSoundComplete);
               break;
            }
            return;
         }
         while(true)
         {
            §§push(this);
            if(!_loc8_)
            {
               if(param3 == null)
               {
                  §§push(null);
                  break;
               }
            }
            §§push(param3.clone());
            break;
         }
         §§pop().m_position = §§pop();
         break loop1;
      }
      
      public function SetVolume(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc2_)
            {
               this.m_baseVolume = param1;
               if(_loc3_)
               {
                  if(this.m_flashChannel == null)
                  {
                     break;
                  }
                  if(_loc2_ && _loc2_)
                  {
                     break;
                  }
               }
            }
            this.UpdateSoundParams();
            break;
         }
      }
      
      public function GetVolume() : Number
      {
         return this.m_baseVolume;
      }
      
      public function SetPosition(param1:Point) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_ || Boolean(param1))
            {
               if(this.m_position != null)
               {
                  break;
               }
               if(!_loc3_)
               {
                  break;
               }
            }
            this.m_position = new Point();
            if(_loc3_ || _loc2_)
            {
               break;
            }
            §§goto(addr007c);
         }
         this.m_position.x = param1.x;
         if(!(_loc2_ && _loc3_))
         {
            this.m_position.y = param1.y;
         }
         addr007c:
      }
      
      public function GetPosition() : Point
      {
         return this.m_position;
      }
      
      public function Stop() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!_loc1_)
         {
            if(this.m_flashChannel != null)
            {
               if(!(_loc1_ && _loc2_))
               {
                  this.m_flashChannel.stop();
                  if(_loc2_ || Boolean(this))
                  {
                     this.OnStopped();
                  }
               }
            }
         }
      }
      
      public function IsPlaying() : Boolean
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         §§push(this.m_flashChannel == null);
         if(!_loc1_)
         {
            return !§§pop();
         }
      }
      
      internal function UpdateSoundParams() : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         var _loc1_:SoundTransform = new SoundTransform(this.m_context.GetSoundVolume(this.m_position) * this.m_baseVolume,this.m_context.GetSoundPan(this.m_position));
         if(_loc2_)
         {
            this.m_flashChannel.soundTransform = _loc1_;
         }
      }
      
      private function OnSoundComplete(param1:Event) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.OnStopped();
         }
      }
      
      private function OnStopped() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            this.m_context.RemoveSoundChannel(this);
            while(true)
            {
               if(_loc1_)
               {
                  this.m_context = null;
                  if(!(_loc1_ || Boolean(this)))
                  {
                     break;
                  }
               }
               this.m_flashChannel = null;
               break;
            }
         }
      }
   }
}

