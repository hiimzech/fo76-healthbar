package HUDMenu_fla
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="HUDMenu_fla.QuestTrackerObjectiveMeterPlain_409")]
   public dynamic class QuestTrackerObjectiveMeterPlain_409 extends MovieClip
   {
       
      
      public var MeterBacker_mc:MovieClip;
      
      public var Sizer_mc:MovieClip;
      
      public function QuestTrackerObjectiveMeterPlain_409()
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
