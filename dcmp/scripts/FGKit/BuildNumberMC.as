package FGKit
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   public class BuildNumberMC extends MovieClip
   {
      
      public function BuildNumberMC()
      {
         §§push(false);
         var _loc3_:Boolean = true;
         var _loc4_:* = §§pop();
         if(_loc3_ || Boolean(this))
         {
            super();
         }
         var _loc1_:TextField = new TextField();
         var _loc2_:* = "Build: ";
         _loc2_ += "R";
         while(true)
         {
            if(_loc3_ || Boolean(_loc1_))
            {
               §§push(_loc2_);
               if(!(_loc4_ && Boolean(this)))
               {
                  §§push(§§pop() + "28.11.2011".replace(/[.]/g,""));
               }
               _loc2_ = §§pop();
               if(_loc3_)
               {
                  _loc1_.text = _loc2_;
                  if(_loc3_)
                  {
                     _loc1_.mouseEnabled = false;
                     if(!_loc3_)
                     {
                        break;
                     }
                  }
               }
            }
            _loc1_.width = 300;
            if(_loc3_)
            {
               addChild(_loc1_);
            }
            break;
         }
      }
   }
}

