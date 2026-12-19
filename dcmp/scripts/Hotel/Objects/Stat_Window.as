package Hotel.Objects
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1032")]
   public dynamic class Stat_Window extends MovieClip
   {
      
      public var sub_staff:MovieClip;
      
      public var budget:SimpleButton;
      
      public var sub_budget:MovieClip;
      
      public var rooms:SimpleButton;
      
      public var exit:SimpleButton;
      
      public var staff:SimpleButton;
      
      public var sub_graph:MovieClip;
      
      public var sub_rooms:MovieClip;
      
      public var graph:SimpleButton;
      
      public function Stat_Window()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
   }
}

