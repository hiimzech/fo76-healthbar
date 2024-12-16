package HUDMenu_fla
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.QuestTrackerObjectiveMeterTwoWay_412")]
   public dynamic class QuestTrackerObjectiveMeterTwoWay_412 extends MovieClip
   {
       
      
      public var LeftLabel_tf:TextField;
      
      public var MeterBacker_mc:MovieClip;
      
      public var RightLabel_tf:TextField;
      
      public var Sizer_mc:MovieClip;
      
      public function QuestTrackerObjectiveMeterTwoWay_412()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         stop();
      }
   }
}
