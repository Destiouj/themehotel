package FGKit.Sounds
{
   import flash.media.Sound;
   
   public class FGSound
   {
      
      private var m_flashSound:Sound;
      
      public function FGSound(param1:Sound)
      {
         var _temp_1:* = true;
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = _temp_1;
         if(!_loc2_)
         {
            super();
            if(_loc3_)
            {
               this.m_flashSound = param1;
            }
         }
      }
      
      internal function GetInnerSound() : Sound
      {
         return this.m_flashSound;
      }
   }
}

