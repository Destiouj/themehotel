package Hotel.Objects
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol914")]
   public dynamic class Properties_Room_Window extends MovieClip
   {
      
      public var served:TextField;
      
      public var per_night:TextField;
      
      public var description:TextField;
      
      public var exit:SimpleButton;
      
      public var title:TextField;
      
      public var keeping:TextField;
      
      public var delete_btn:SimpleButton;
      
      public function Properties_Room_Window()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && Boolean(_loc2_)))
         {
            super();
         }
      }
   }
}

