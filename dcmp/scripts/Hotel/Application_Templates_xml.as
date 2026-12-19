package Hotel
{
   public class Application_Templates_xml
   {
      
      public static var data:XML;
      
      var _temp_1:* = true;
      var _loc1_:Boolean = false;
      var _loc2_:Boolean = _temp_1;
      if(!_loc1_)
      {
         data = <templates>
	<template friendlyName="Guest" group="Common" layer="110" name="Guest" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties hairType="25" movieClip="PersonWalk" torsoType="18"/>
		</graphic>
		<behaviour className="HotelCommon::GuestBehaviour"/>
	</template>
	<template friendlyName="Cafe" group="Common" layer="100" name="Cafe">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Cafe" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::CafeBehaviour">
			<properties guestFlips="0,1,0,1" guestPositions="117,160,187,227" queueRange="10 55"/>
		</behaviour>
	</template>
	<template friendlyName="Room" group="Common" layer="100" name="Room">
		<graphic className="HotelCommon::RoomGraphic">
			<properties movieClip="Room Single"/>
		</graphic>
		<behaviour className="HotelCommon::RoomBehaviour"/>
	</template>
	<template friendlyName="Reception" group="Common" layer="100" name="Reception">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Reception" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::ReceptionBehaviour">
			<properties guestPosition="170" queueRange="15 140" workerPosition="200"/>
		</behaviour>
	</template>
	<template friendlyName="Cleaner" group="Common" layer="130" name="Cleaner" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties movieClip="PersonWalk"/>
		</graphic>
		<behaviour className="HotelCommon::CleanerBehaviour"/>
	</template>
	<template friendlyName="Waiter" group="Common" layer="120" name="Waiter" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties hairType="4" movieClip="PersonWalk" torsoType="2"/>
		</graphic>
		<behaviour className="HotelCommon::WaiterBehaviour"/>
	</template>
	<template friendlyName="Receptionist" group="Common" layer="120" name="Receptionist" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties hairType="12" movieClip="PersonWalk" torsoType="7"/>
		</graphic>
		<behaviour className="HotelCommon::ReceptionistBehaviour"/>
	</template>
	<template friendlyName="Mechanic" group="Common" layer="130" name="Mechanic" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties movieClip="PersonWalk"/>
		</graphic>
		<behaviour className="HotelCommon::MechanicBehaviour"/>
	</template>
	<template friendlyName="Elevator" group="Common" layer="100" name="Elevator">
		<graphic className="HotelCommon::ElevatorGraphic">
			<properties cabinMC="ElevatorCabin_small" consolePos="70 -42" shaftMC="ElevatorShaft_small" shaftPos="80"/>
		</graphic>
		<behaviour className="HotelCommon::ElevatorBehaviour">
			<properties cabinGuestRange="90 110" queueRange="10 45"/>
		</behaviour>
	</template>
	<template friendlyName="Laundry" group="Common" layer="100" name="Laundry">
		<graphic className="HotelCommon::LaundryGraphic">
			<properties movieClip="Laundry" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::LaundryBehaviour">
			<properties guestFlips="0,0,0,0" guestPositions="85,125,165,205" queueRange="10 55"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="108 -33,148 -33,188 -33,228 -33"/>
		</behaviour>
	</template>
	<template friendlyName="background" group="Common" layer="75" name="background">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="background" useBaseScales="true"/>
		</graphic>
	</template>
	<template friendlyName="ground" group="Common" layer="80" name="ground">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="ground" useBaseScales="true"/>
		</graphic>
	</template>
	<template friendlyName="DiscoBar" group="Common" layer="100" name="DiscoBar">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="DiscoBar" useBaseScales="true" play="true"/>
		</graphic>
		<behaviour className="HotelCommon::BarBehaviour">
			<properties maxUsers="15" stageRange="100 450"/>
		</behaviour>
	</template>
	<template friendlyName="Arcade" group="Common" layer="100" name="Arcade">
		<graphic className="HotelCommon::BreakableRoomGraphic">
			<properties movieClip="Arcade" play="true" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::ArcadeBehaviour">
			<properties guestFlips="1,0,1,0" guestPositions="76,106,174,207" queueRange="10 55"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="50 -30,120 -30,150 -30,220 -30"/>
		</behaviour>
	</template>
	<template friendlyName="Gym" group="Common" layer="100" name="Gym">
		<graphic className="HotelCommon::BreakableRoomGraphic">
			<properties movieClip="Gym" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::GymBehaviour">
			<properties guestFlips="0,0,0,0,1,0" guestPositions="76,124,174,218,269,316"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="97 -8,142 -8,192 -8"/>
		</behaviour>
	</template>
	<template friendlyName="BeautySalon" group="Common" layer="100" name="BeautySalon">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="BeautySalon" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::BeautySalonBehaviour">
			<properties guestFlips="0,1,0,1" guestPositions="71,127,152,213" queueRange="10 55"/>
		</behaviour>
	</template>
	<template friendlyName="Restaurant" group="Common" layer="100" name="Restaurant">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Restaurant" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::CafeBehaviour">
			<properties guestFlips="0,1,0,1,0,1,0,1,0,1" guestPositions="85,136,165,217,244,297,326,376,405,457" queueRange="10 55"/>
		</behaviour>
	</template>
	<template friendlyName="Room_Lux" group="Common" layer="100" name="Room_Lux">
		<graphic className="HotelCommon::RoomGraphic">
			<properties movieClip="Room Lux"/>
		</graphic>
		<behaviour className="HotelCommon::RoomBehaviour"/>
	</template>
	<template friendlyName="Room_Lux_Pr" group="Common" layer="100" name="Room_Lux_Pr">
		<graphic className="HotelCommon::PresidentLuxGraphic">
			<properties movieClip="Room Pr"/>
		</graphic>
		<behaviour className="HotelCommon::RoomBehaviour"/>
	</template>
	<template friendlyName="Cinema" group="Common" layer="100" name="Cinema">
		<graphic className="HotelCommon::BreakableRoomGraphic">
			<properties movieClip="Cinema" play="true" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::CinemaBehaviour">
			<properties guestFlips="0,0,0,0,0,0" guestPositions="209,249,289,329,369,409" queueRange="10 190" sharedBreakable="true"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="185 -33"/>
		</behaviour>
	</template>
	<template friendlyName="ServiceElevator" group="Common" layer="100" name="ServiceElevator">
		<graphic className="HotelCommon::ElevatorGraphic">
			<properties cabinMC="ElevatorCabin_for_personal" consolePos="70 -42" shaftMC="ElevatorShaft_for_personal" shaftPos="80"/>
		</graphic>
		<behaviour className="HotelCommon::ElevatorBehaviour">
			<properties cabinGuestRange="90 110" queueRange="10 45" service="true"/>
		</behaviour>
	</template>
	<template friendlyName="Elevator10" group="Common" layer="100" name="Elevator10">
		<graphic className="HotelCommon::ElevatorGraphic">
			<properties consolePos="51 -42"/>
		</graphic>
		<behaviour className="HotelCommon::ElevatorBehaviour">
			<properties cabinGuestRange="70 110" maxLoad="10" queueRange="10 45"/>
		</behaviour>
	</template>
	<template friendlyName="Internet" group="Common" layer="100" name="Internet">
		<graphic className="HotelCommon::BreakableRoomGraphic">
			<properties movieClip="Internet" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::InternetBehaviour">
			<properties guestFlips="0,1,0,1" guestPositions="76,135,164,225" queueRange="10 55"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="96 -10,118 -10,182 -10,204 -10"/>
		</behaviour>
	</template>
	<template friendlyName="RoofCafe" group="Common" layer="100" name="RoofCafe">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Roofcafe" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::CafeBehaviour">
			<properties guestFlips="0,1,0,1,0,1" guestPositions="134,192,215,266,292,341" queueRange="10 55"/>
		</behaviour>
	</template>
	<template friendlyName="Pool" group="Common" layer="100" name="Pool">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Pool" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::PoolBehaviour">
			<properties guestFlips="1,1,1" guestPositions="90,347,412" queueRange="10 55"/>
		</behaviour>
	</template>
	<template friendlyName="Bowling" group="Common" layer="100" name="Bowling">
		<graphic className="HotelCommon::BreakableRoomGraphic">
			<properties movieClip="Bowling" useBaseScales="true"/>
		</graphic>
		<behaviour className="HotelCommon::BowlingBehaviour">
			<properties maxUsers="6" queueRange="10 55" stageRange="100 170"/>
		</behaviour>
		<behaviour className="HotelCommon::BreakableBehaviour">
			<properties breakPoints="252 -20"/>
		</behaviour>
	</template>
	<template friendlyName="Payment" group="Common" layer="150" name="Payment">
		<graphic className="HotelCommon::PaymentGraphic"/>
	</template>
	<template friendlyName="Corridor" group="Common" layer="100" name="Corridor">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties movieClip="Corridor" useBaseScales="true"/>
		</graphic>
	</template>
	<template friendlyName="MainMenuGuest" group="Common" layer="110" name="MainMenuGuest" updateOrder="200">
		<graphic className="HotelCommon::PersonGraphic">
			<properties hairType="25" movieClip="PersonWalk" torsoType="18"/>
		</graphic>
		<behaviour className="HotelCommon::MainMenuGuestBehaviour"/>
	</template>
	<template friendlyName="NotEnoughMoney" group="Common" layer="150" name="NotEnoughMoney">
		<graphic className="FGKit.Graphics::MovieClipGraphic">
			<properties cyclic="false" movieClip="NoMoney" play="true"/>
		</graphic>
		<behaviour className="FGKit.Behaviours::RemoveOnLastFrameBehaviour"/>
	</template>
</templates>;
      }
      
      public function Application_Templates_xml()
      {
         §§push(false);
         var _loc1_:Boolean = true;
         var _loc2_:* = §§pop();
         if(_loc1_ || Boolean(this))
         {
            super();
         }
      }
   }
}

