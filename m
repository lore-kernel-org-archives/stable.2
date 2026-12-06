Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574541;
	b=imMzhVzks1Ka5p6EUrvugLHy0yzzGIsk+au+qHmmcYQFIAEL5VUYDcNc9jpzhdDTudcX
	 DQLos605DHNhq3jNnGKbw0gyBfszdni8fNXt5/MQc0bDiw/tdUa9byA9X2pm4t3afL4ve
	 ek7eiuCH0zE7gJJFVJARL8Hpyc0O6sK8+yqcAwtdUQSliko6/Rr6RWA02k3l/iwT6jMBa
	 PLn8c0yIF7LMUwFwVcAhz71kxUpyRdv5fuxRPa1kGH373Po53j/NbETcnLSBIrZk+Hem7
	 LNwo/6FOKWQM3/zLdrDHStHFM+eaX0CE7bV7ky2b/8MvCsgbuBKAm0x257mOchQgihA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574541;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=jpjsx+Jo+S62V7sVEidWencwWPyrGk6UHWcfu93sAug=;
	b=PSYHs/Drq0+rhqFYhOOVkkvtHBQmkGj1zz7QaMajPaeEuQXc32B4bvApVl9s4JVZthSi
	 UcIE8ekqHU3ocFdefehkVYzsF8rkrjwD5UHO+AemPlR91Q0d8zjhHzM1faPkH0K4twxFr
	 Z3nvNo6HkfAf1fRgGGFO1BEu5Nf+skCfTAEeV/gWq8RgIQ1c9J46Yd6RFSXz9fi+ffYr8
	 ZcEiAYiHkHGoz5XFwe1ABgy1HjfVJkyn3+aA+ZsdJ8G4G14luiiUaH+ZCxc+7leE84qgk
	 IllHFjBAgAYyTqgUePjLYGJ/D0Smc62qRAvg6tJGQBGg8cHMSpcdDxPa8G+84LoU+xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=stu.xidian.edu.cn;
	spf=pass smtp.mailfrom=stu.xidian.edu.cn;
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8A7C3606A31F;
	Sun,  6 Dec 2026 16:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A7C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=stu.xidian.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stu.xidian.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=stu.xidian.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-Id:MIME-Version:Content-Transfer-Encoding; bh=jpjsx+Jo+S
	62V7sVEidWencwWPyrGk6UHWcfu93sAug=; b=lcn2DPVrUmEGrwgYIzJG6Bpel5
	FfaOfdeCUSsjBvUDwUGpk2LUVdxKgX8bWrlFTimZ7AtQFuadHi4/JUv3KnqfZE5V
	9rLQufTGjbxa+i10oUFJAW0SM1pV3kgJloPgw043oHMQbYv0jPqhLLBBvzey2RJ0
	/oFAQ9ioFHnO2EFP0=
Received: from user-virtual-machine.localdomain (unknown [113.200.174.72])
	by hzbj-edu-front-4.icoremail.net (Coremail) with UTF8SMTPA id BrQMCkDGj8lIjRVrCm0AAA--.1220S2;
	Mon, 07 Dec 2026 00:28:56 +0800 (CST)
From: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
To: Takashi Iwai <tiwai@suse.de>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Bin Yu <byu@xidian.edu.cn>,
	Cheng Wen <wencheng@xidian.edu.cn>
Subject: [PATCH v2] ALSA: usx2y: Fix use-after-free of playback URBs at close
Date: Mon,  7 Dec 2026 00:28:56 +0800
Message-Id: <20261206162856.3060-1-25031212351@stu.xidian.edu.cn>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:BrQMCkDGj8lIjRVrCm0AAA--.1220S2
X-Coremail-Antispam: 1UD129KBjvJXoW3GF15ZryDXw17tr13AryxZrb_yoW7XrW7pr
	W8W3y5KryDJF92vrnrXa1Yvr1Fyrs5tF1jkrySva1F9r45Jw1SkF10k3W0grs8A3ykZFy2
	vF4qq34xGFn8ZrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUU9Ib7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c7CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r1l42xK82IYc2Ij64vIr41l4I8I3I0E4I
	kC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWU
	WwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_JF
	I_Gr1lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWU
	JVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJb
	IYCTnIWIevJa73UjIFyTuYvjxUv4CGUUUUU
X-CM-SenderInfo: ysvqjiysrsjkur6v33wo0lvxldqovvfxof0/1tbiAQUTD2sVdX8JuwABsf

The completion handlers of both directions use the URBs of the other
stream: when a capture URB completes, usx2y_usbframe_complete() passes
the URB stored in playbacksubs->completed_urb to
usx2y_urb_play_prepare(), and when a playback URB completes, it passes
capsubs->completed_urb the same way. snd_usx2y_pcm_hw_free() only
releases the capture URBs when the capture substream is not prepared,
and it releases the playback URBs first, so a completion that is still
running can write the ISO descriptors of a URB that was already freed:

  BUG: KASAN: slab-use-after-free in usx2y_urb_play_prepare
  Write of size 4 at addr ffff8880108620c0
  Call Trace:
   usx2y_urb_play_prepare sound/usb/usx2y/usbusx2yaudio.c:129
   usx2y_usbframe_complete sound/usb/usx2y/usbusx2yaudio.c:235
   i_usx2y_urb_complete sound/usb/usx2y/usbusx2yaudio.c:332
   __usb_hcd_giveback_urb
   usb_giveback_urb_bh

usb_kill_urb() only waits for the completion of the URB it is called
on, so killing one direction does not wait for a completion of the
other direction that uses its URBs. Split the release: set both
substreams to STATE_STOPPED, which stops the completion handlers from
submitting more URBs, then kill the URBs of both streams and only then
free them. usb_stream_stop() and caiaq do the same for their paired
URBs.

The capture stream cannot continue once the playback URBs it feeds are
gone, so stop it with snd_pcm_stop_xrun(), as the 6fire driver does for
its paired streams, instead of leaving it waiting for data that will
never come. Start the capture stream again in snd_usx2y_pcm_prepare()
when it has no URBs, even if its state still says prepared, so that a
trigger that runs concurrently with the teardown cannot leave playback
startup waiting for a capture stream that no longer exists.

A KASAN slab-use-after-free write was observed when an OSS PCM stream
was closed while a capture transfer was completing. The change is
compile-tested only, as no US-122 hardware was available.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Co-developed-by: Bin Yu <byu@xidian.edu.cn>
Signed-off-by: Bin Yu <byu@xidian.edu.cn>
Co-developed-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: Cheng Wen <wencheng@xidian.edu.cn>
Signed-off-by: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
---
v2: stop the URBs of both streams before freeing either; the previous
version released the capture URBs first, which left the mirror case of
the same use-after-free open for a playback completion that was still
using them. The capture stream is stopped with an xrun instead of
stalling, and prepare starts it again when its URBs are gone.
v1: https://lore.kernel.org/all/20261205164316.3665-1-25031212351@stu.xidian.edu.cn/

 sound/usb/usx2y/usbusx2yaudio.c | 31 ++++++++++++++++++++++++-------
 1 file changed, 24 insertions(+), 7 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index ef24c3ec690f..6230c64a841c 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -401,6 +401,17 @@ static void usx2y_urb_release(struct urb **urb, int free_tb)
 	}
 }
 
+/*
+ * stop a substream's urbs, without freeing them
+ */
+static void usx2y_urbs_kill(struct snd_usx2y_substream *subs)
+{
+	int i;
+
+	for (i = 0; i < NRURBS; i++)
+		usb_kill_urb(subs->urb[i]);
+}
+
 /*
  * release a substreams urbs
  */
@@ -824,14 +835,20 @@ static int snd_usx2y_pcm_hw_free(struct snd_pcm_substream *substream)
 
 	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK) {
 		cap_subs = subs->usx2y->subs[SNDRV_PCM_STREAM_CAPTURE];
+		/*
+		 * Both completion handlers use the other stream's URBs, so
+		 * stop both and wait for the completions still running before
+		 * releasing either; the capture stream cannot go on without
+		 * the playback URBs it feeds, so let it report the xrun.
+		 */
+		if (cap_subs->pcm_substream)
+			snd_pcm_stop_xrun(cap_subs->pcm_substream);
 		atomic_set(&subs->state, STATE_STOPPED);
+		atomic_set(&cap_subs->state, STATE_STOPPED);
+		usx2y_urbs_kill(cap_subs);
+		usx2y_urbs_kill(subs);
 		usx2y_urbs_release(subs);
-		if (!cap_subs->pcm_substream ||
-		    !cap_subs->pcm_substream->runtime ||
-		    cap_subs->pcm_substream->runtime->state < SNDRV_PCM_STATE_PREPARED) {
-			atomic_set(&cap_subs->state, STATE_STOPPED);
-			usx2y_urbs_release(cap_subs);
-		}
+		usx2y_urbs_release(cap_subs);
 	} else {
 		playback_subs = subs->usx2y->subs[SNDRV_PCM_STREAM_PLAYBACK];
 		if (atomic_read(&playback_subs->state) < STATE_PREPARED) {
@@ -861,7 +878,7 @@ static int snd_usx2y_pcm_prepare(struct snd_pcm_substream *substream)
 	usx2y_subs_prepare(subs);
 	// Start hardware streams
 	// SyncStream first....
-	if (atomic_read(&capsubs->state) < STATE_PREPARED) {
+	if (atomic_read(&capsubs->state) < STATE_PREPARED || !capsubs->urb[0]) {
 		if (usx2y->format != runtime->format) {
 			err = usx2y_format_set(usx2y, runtime->format);
 			if (err < 0)
-- 
2.34.1

