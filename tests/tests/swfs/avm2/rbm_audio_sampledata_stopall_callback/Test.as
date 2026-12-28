package {
    import flash.display.MovieClip;
    import flash.events.Event;
    import flash.events.SampleDataEvent;
    import flash.media.Sound;
    import flash.media.SoundChannel;
    import flash.media.SoundMixer;

    [SWF(frameRate="24")]
    public class Test extends MovieClip {

        private var first:Sound = new Sound();
        private var second:Sound = new Sound();
        private var a:SoundChannel;
        private var b:SoundChannel;
        private var callsA:int = 0;
        private var callsB:int = 0;
        private var callsAtStop:int = -1;
        private var complete:int = 0;
        private var ticks:int = 0;
        public function Test() {
            first.addEventListener(SampleDataEvent.SAMPLE_DATA, fillA);
            second.addEventListener(SampleDataEvent.SAMPLE_DATA, fillB);
            a = first.play(); b = second.play();
            trace("channels: " + (a != null && b != null));
            if (a) a.addEventListener(Event.SOUND_COMPLETE, finished);
            if (b) b.addEventListener(Event.SOUND_COMPLETE, finished);
            addEventListener(Event.ENTER_FRAME, step);
        }
        private function finished(e:Event):void { complete++; }
        private function fillA(e:SampleDataEvent):void {
            callsA++;
            for (var i:int = 0; i < 2048; i++) {
                e.data.writeFloat(0.25); e.data.writeFloat(0.25);
            }
        }
        private function fillB(e:SampleDataEvent):void {
            callsB++;
            callsAtStop = callsA;
            SoundMixer.stopAll();
            for (var i:int = 0; i < 2048; i++) {
                e.data.writeFloat(0.25); e.data.writeFloat(0.25);
            }
        }
        private function step(e:Event):void {
            if (++ticks == 16) {
                trace("stopAll: " + (callsB == 1 && callsA == callsAtStop));
                trace("no completion after stopAll: " + (complete == 0));
                removeEventListener(Event.ENTER_FRAME, step);
            }
        }
    }
}
