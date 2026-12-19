package Hotel.Objects
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1188")]
   public dynamic class Loan_Window extends MovieClip
   {
      
      public var limit:TextField;
      
      public var borrow:SimpleButton;
      
      public var exit:SimpleButton;
      
      public var borrowed:TextField;
      
      public var rate:TextField;
      
      public var title:TextField;
      
      public function Loan_Window()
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

