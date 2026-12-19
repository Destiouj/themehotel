package HotelCommon
{
   import FGKit.Sounds.FGSound;
   import FGKit.Sounds.FGSoundContext;
   import Hotel.Sounds.Build;
   import Hotel.Sounds.Buy;
   import Hotel.Sounds.Certify;
   import Hotel.Sounds.Destroy;
   import Hotel.Sounds.Wrong;
   
   public class Sounds
   {
      
      public static var m_certify:FGSound;
      
      public static var m_buy:FGSound;
      
      public static var m_build:FGSound;
      
      public static var m_destroy:FGSound;
      
      private static var m_enabled:Boolean = true;
      
      public static var m_soundContext:FGSoundContext;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      
      public static var m_wrong:FGSound = new FGSound(new Wrong());
      
      if(!_loc1_)
      {
         m_certify = new FGSound(new Certify());
         m_buy = new FGSound(new Buy());
         m_build = new FGSound(new Build());
         m_destroy = new FGSound(new Destroy());
         m_enabled = true;
         if(!_loc1_)
         {
            m_soundContext = new FGSoundContext();
         }
      }
      
      public function Sounds()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            super();
         }
      }
      
      public static function Toggle() : void
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            §§push(§§findproperty(SetEnabled));
            §§push(m_enabled);
            if(!(_loc1_ && _loc2_))
            {
               §§push(!§§pop());
            }
            §§pop().SetEnabled(§§pop());
         }
      }
      
      public static function IsEnabled() : Boolean
      {
         return m_enabled;
      }
      
      public static function SetEnabled(param1:Boolean) : void
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         while(true)
         {
            if(_loc3_)
            {
               m_soundContext.SetEnabled(param1);
               if(_loc2_ && _loc3_)
               {
                  break;
               }
            }
            m_enabled = param1;
            break;
         }
      }
      
      public static function PlayBuild() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            m_soundContext.PlaySound(m_build,null,1,0.25);
         }
      }
      
      public static function PlayHire() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            m_soundContext.PlaySound(m_buy,null,1,0.5);
         }
      }
      
      public static function PlayDestroy() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || _loc1_)
         {
            m_soundContext.PlaySound(m_destroy);
         }
      }
      
      public static function PlayStarGot() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            m_soundContext.PlaySound(m_certify,null,1,1.1);
         }
      }
      
      public static function PlayNoMoney() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!_loc2_)
         {
            m_soundContext.PlaySound(m_wrong,null,1,0.7);
         }
      }
      
      public static function PlayWrong() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_)
         {
            m_soundContext.PlaySound(m_wrong,null,1,0.7);
         }
      }
   }
}

