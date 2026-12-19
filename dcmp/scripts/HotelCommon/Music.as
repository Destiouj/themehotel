package HotelCommon
{
   import FGKit.MainTimer;
   import FGKit.Utils;
   import Hotel.Sounds.InGameMusic;
   import Hotel.Sounds.MenuMusic;
   import flash.media.Sound;
   import flash.media.SoundChannel;
   import flash.media.SoundTransform;
   
   public class Music
   {
      
      private static var m_instance:Music;
      
      private var m_musics:Object;
      
      private var m_desiredSound:Sound = null;
      
      private var m_currentSound:Sound = null;
      
      private var m_currentChannel:SoundChannel = null;
      
      private var m_desiredSoundName:String = null;
      
      private var m_enabled:Boolean = true;
      
      private const m_maxVolume:Number = 0.7;
      
      private var m_volume:Number = 0.7;
      
      public function Music()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!_loc1_)
            {
               this.m_musics = {
                  "mainmenu":new MenuMusic(),
                  "level":new InGameMusic()
               };
               if(_loc1_ && Boolean(this))
               {
                  break;
               }
            }
            super();
            if(_loc2_ || Boolean(this))
            {
               MainTimer.Instance().AddHandler(this);
            }
            break;
         }
      }
      
      public static function Instance() : Music
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(_loc2_ || Boolean(Music))
            {
               §§push(m_instance);
               if(!(_loc2_ || Boolean(Music)))
               {
                  break;
               }
               if(§§pop() == null)
               {
                  if(_loc2_)
                  {
                     m_instance = new Music();
                  }
               }
            }
            return m_instance;
         }
         return §§pop();
      }
      
      public function GetCurrentDesiredSound() : String
      {
         return this.m_desiredSoundName;
      }
      
      public function Play(param1:String) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         while(true)
         {
            if(!_loc3_)
            {
               this.m_desiredSoundName = param1;
               if(_loc3_)
               {
                  break;
               }
            }
            this.m_desiredSound = this.m_musics[param1];
            break;
         }
      }
      
      public function OnMainTimer(param1:Number) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         loop0:
         while(true)
         {
            while(true)
            {
               if(this.IsPlaying())
               {
                  §§push(this.m_enabled);
                  if(!(_loc3_ && Boolean(param1)))
                  {
                     if(!§§pop())
                     {
                        if(!_loc3_)
                        {
                           while(true)
                           {
                              §§push(this);
                              §§push(param1);
                              if(!_loc3_)
                              {
                                 §§push(3);
                                 if(_loc3_)
                                 {
                                    break;
                                 }
                                 §§push(§§pop() * §§pop());
                              }
                              §§push(0);
                              break;
                           }
                           if(§§pop().FadeTo(§§pop(),§§pop()))
                           {
                              this.Stop();
                           }
                        }
                        else
                        {
                           addr00aa:
                           this.Stop();
                           if(!(_loc2_ || _loc2_))
                           {
                              addr0104:
                              addr00f3:
                              if(this.m_desiredSound != null)
                              {
                                 if(_loc2_)
                                 {
                                    break;
                                 }
                              }
                              break loop0;
                           }
                           addr00bc:
                        }
                     }
                     else if(this.m_currentSound != this.m_desiredSound)
                     {
                        while(true)
                        {
                           §§push(this);
                           §§push(param1);
                           if(!_loc3_)
                           {
                              §§push(4);
                              if(!(_loc2_ || _loc2_))
                              {
                                 break;
                              }
                              §§push(§§pop() * §§pop());
                           }
                           §§push(0);
                           break;
                        }
                        §§push(§§pop().FadeTo(§§pop(),§§pop()));
                        if(_loc2_ || Boolean(param1))
                        {
                           if(§§pop())
                           {
                              if(_loc2_ || Boolean(param1))
                              {
                                 §§goto(addr00aa);
                              }
                           }
                           §§goto(addr00bc);
                        }
                        §§goto(addr0104);
                     }
                     else
                     {
                        this.FadeTo(param1,this.m_maxVolume);
                        if(!(_loc2_ || Boolean(this)))
                        {
                           break;
                        }
                     }
                     break loop0;
                  }
               }
               else
               {
                  §§push(this.m_enabled);
                  if(_loc2_ || Boolean(param1))
                  {
                     var _temp_8:* = §§pop();
                     §§push(_temp_8);
                     if(_temp_8)
                     {
                        §§pop();
                        §§goto(addr00f3);
                     }
                  }
               }
               §§goto(addr0104);
            }
            this.PlaySound(this.m_desiredSound);
            break;
         }
      }
      
      private function IsPlaying() : Boolean
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         §§push(this.m_currentChannel == null);
         if(!(_loc2_ && _loc1_))
         {
            return !§§pop();
         }
      }
      
      private function PlaySound(param1:Sound) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(_loc3_ || _loc2_)
         {
            this.m_currentSound = param1;
            while(true)
            {
               if(!_loc2_)
               {
                  this.m_currentChannel = this.m_currentSound.play(0,2147483647,new SoundTransform(this.m_maxVolume,0));
                  if(_loc2_)
                  {
                     break;
                  }
               }
               this.m_volume = this.m_maxVolume;
               break;
            }
         }
      }
      
      private function Stop() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc1_ && _loc1_))
            {
               this.m_currentChannel.stop();
               if(_loc2_)
               {
                  this.m_currentChannel = null;
                  if(_loc1_ && _loc1_)
                  {
                     break;
                  }
               }
            }
            this.m_currentSound = null;
            break;
         }
      }
      
      private function FadeTo(param1:Number, param2:Number) : Boolean
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         while(true)
         {
            if(!(_loc3_ && Boolean(this)))
            {
               if(this.m_volume != param2)
               {
                  while(true)
                  {
                     if(!_loc3_)
                     {
                        §§push(this);
                        §§push(Utils);
                        §§push(this.m_volume);
                        §§push(param2);
                        §§push(param1);
                        if(_loc4_)
                        {
                           §§push(§§pop() * 0.9);
                        }
                        §§pop().m_volume = §§pop().AdvanceNumber(§§pop(),§§pop(),§§pop());
                        if(_loc3_)
                        {
                           break;
                        }
                     }
                     this.m_currentChannel.soundTransform = new SoundTransform(this.m_volume,0);
                     if(_loc4_)
                     {
                        break;
                     }
                  }
                  addr0071:
                  §§push(false);
                  if(!(_loc3_ && _loc3_))
                  {
                     return §§pop();
                  }
                  break;
               }
               §§push(true);
               break;
            }
            §§goto(addr0071);
         }
         return §§pop();
      }
      
      public function SetEnabled(param1:Boolean) : void
      {
         §§push(false);
         var _loc2_:Boolean = true;
         var _loc3_:* = §§pop();
         if(_loc2_)
         {
            this.m_enabled = param1;
         }
      }
      
      public function Toggle() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            §§push(this);
            §§push(this.m_enabled);
            if(_loc2_)
            {
               §§push(!§§pop());
            }
            §§pop().SetEnabled(§§pop());
         }
      }
      
      public function IsEnabled() : Boolean
      {
         return this.m_enabled;
      }
   }
}

