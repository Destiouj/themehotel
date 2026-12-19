package HotelCommon
{
   import FGKit.Behaviours.RemoveOnLastFrameBehaviour;
   import FGKit.Graphics.CircleGraphic;
   import FGKit.Graphics.MovieClipGraphic;
   import FGKit.Graphics.ShapeGraphic;
   import FGKit.RegisteredClasses;
   import FGKit.Shapes.AxisAlignedBoxShape;
   import FGKit.Shapes.CircleShape;
   import FGKit.Shapes.PolygonShape;
   
   public class RegisterClasses
   {
      
      public function RegisterClasses()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(!(_loc2_ && _loc1_))
         {
            super();
         }
      }
      
      public static function Do() : void
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         while(true)
         {
            if(_loc1_ || _loc1_)
            {
               RegisteredClasses.Behaviours = [GuestBehaviour,RoomBehaviour,ElevatorBehaviour,ReceptionBehaviour,CafeBehaviour,CleanerBehaviour,WaiterBehaviour,ReceptionistBehaviour,LaundryBehaviour,BarBehaviour,ArcadeBehaviour,GymBehaviour,BeautySalonBehaviour,CinemaBehaviour,InternetBehaviour,BowlingBehaviour,PoolBehaviour,MechanicBehaviour,BreakableBehaviour,MainMenuGuestBehaviour,RemoveOnLastFrameBehaviour];
               if(!_loc2_)
               {
                  RegisteredClasses.Graphics = [ShapeGraphic,CircleGraphic,MovieClipGraphic,ElevatorGraphic,PersonGraphic,RoomGraphic,PaymentGraphic,BreakableRoomGraphic,LaundryGraphic,PresidentLuxGraphic];
                  if(!(_loc1_ || _loc1_))
                  {
                     break;
                  }
               }
            }
            RegisteredClasses.Collisions = [AxisAlignedBoxShape,CircleShape,PolygonShape];
            break;
         }
      }
   }
}

