package Hotel.Sounds
{
   import flash.media.Sound;
   
   [Embed(source="/_assets/513_Hotel.Sounds.Destroy_Hotel.Sounds.Destroy.mp3")]
   public dynamic class Destroy extends Sound
   {
      
      public function Destroy()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(this)))
         {
            super();
         }
      }
   }
}

