package Hotel.Objects
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol873")]
   public dynamic class Properties_Guest_Window extends MovieClip
   {
      
      public var services:TextField;
      
      public var exit:SimpleButton;
      
      public var lift_rides:TextField;
      
      public var money:TextField;
      
      public var title:TextField;
      
      public var check_in:TextField;
      
      public function Properties_Guest_Window()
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

