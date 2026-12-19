package Hotel.AppStates
{
   public class LevelState_Level_xml
   {
      
      public static var data:XML;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(_loc2_ || _loc1_)
      {
         data = <world height="3000" width="4980" tileSize="60 60" parallaxes="0.8 0.4 70,0.8 0.4 75,1 1 2147483647"><entities><entity template="background" positions="245 1050,2245 1050,4225 1050"/><entity template="ground" positions="2499 2971"/></entities></world>;
      }
      
      public function LevelState_Level_xml()
      {
         var _temp_1:* = true;
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = _temp_1;
         if(!(_loc1_ && _loc2_))
         {
            super();
         }
      }
   }
}

