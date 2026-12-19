package FGKit.Behaviours
{
   import FGKit.Graphics.MovieClipGraphic;
   import FGKit.World.Behaviour;
   
   public class RemoveOnLastFrameBehaviour extends Behaviour
   {
      
      public function RemoveOnLastFrameBehaviour()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(_loc2_)
         {
            super();
         }
      }
      
      override public function Update(param1:Number) : void
      {
         var _temp_1:* = true;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = _temp_1;
         var _loc2_:MovieClipGraphic = GetEntity().GetGraphic() as MovieClipGraphic;
         while(true)
         {
            if(_loc4_ || Boolean(_loc2_))
            {
               if(_loc2_.GetIntPropertyValue("frame") != _loc2_.GetTotalFrames())
               {
                  break;
               }
               if(!_loc4_)
               {
                  break;
               }
            }
            GetEntity().RemoveFromWorld();
            break;
         }
      }
   }
}

