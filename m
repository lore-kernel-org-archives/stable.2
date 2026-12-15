Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340890;
	b=XTAOmCQ+cIJpdlX5tpt+G/qgnjAL9UohEEITZs+1UF4VdZO+ec3ZUey/IwfxtNiZnYL7
	 5FgYXyhAA9G/RNWKaxDn8TDXBzZYNVS+l2h2QQaBjunMMnQ4GZ9rRxamx4C+SNtUD+2MP
	 6NArjXEN5/amB/+eY0SeZ7L1x9w/jSwmec5RYH5N9hux3mIPcCWaO8om3NVamHwICMJhg
	 /nfmfecYj3Eo4OvnOAqmLcgU15GJu/ifYrvpCxd71w9Rw0gXo5bkPUcSisCi4M5YTtIPL
	 VO2O52c0i2jZ0LxgQTksJo5SzvXnIh3/19M+ZUs3kBUjCXHVH3mWZBt+bBEO5l/+taQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340890;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gqtk12dch1JqhP/MmS3mRtlvonwA8yK0XC9A0YCc1dI=;
	b=W8BWxMy7gVOJ3U8iu747ivOp5O+9d4RlKJThbulE6oWxXNVPmekzJps+ewmt5XpIUS3c
	 czsIUEFvD/MlAloLqGhavGh/3t9f9es/UbPaHnma1CRcqKjVc36t+BhLvOKGoTHYRwPFP
	 7SilNpixTytx8BS/ktIEKiDZ3Z9yUgcsvJVp8Q4U2cp8LRjbDpdspVKQ3e/RF0ccPJQgA
	 eM6lc89TR313JgmZFx/MqqDW2a4UEKrnf0IUcDM6ZNEoxI2Lr8EmoDiKAiLOKBPqLMqfd
	 /bk9txaMnGZBp2l2szigdmoyRp+8Ucn2RWiU1JtfgAZ4WSi49lPS49H/hdCNUeTfaAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEMEWkba;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E486606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OEMEWkba
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B1D1F00936;
	Tue, 15 Dec 2026 13:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340889;
	bh=gqtk12dch1JqhP/MmS3mRtlvonwA8yK0XC9A0YCc1dI=;
	h=Subject:To:Cc:From:Date;
	b=OEMEWkbaTb7hgjDjIYcJp1mB/w8MODtdmzGaIVLCBgFwORG+QY0BHoEk2P1kfyZGc
	 AGXEPT2Dyx5UlEvJrzWkRevSf0oyUirl1NbcH4TSqguS6yWhqzC+4Udu1zuhvLbc8q
	 dHEm4MaMyKrkV3kzlUlzpQPCK8dHg6vAsKpELkH8=
Subject: FAILED: patch "[PATCH] ALSA: ua101: clamp playback packet sizes instead of rejecting" failed to apply to 6.12-stable tree
To: suto@geek-masa.com,londongrad@gmail.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:13:42 +0100
Message-ID: <2026121542-erased-chevy-9ff1@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x 322021fca80d71464fc49df9d46227383fd55845
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121542-erased-chevy-9ff1@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 322021fca80d71464fc49df9d46227383fd55845 Mon Sep 17 00:00:00 2001
From: Masanori Suto <suto@geek-masa.com>
Date: Fri, 27 Nov 2026 06:46:23 +0000
Subject: [PATCH] ALSA: ua101: clamp playback packet sizes instead of rejecting
 UA-1000

Commit 86f86e6fdedc ("ALSA: ua101: reject mismatched capture/playback
packet sizes") rejects a device at probe time when a capture packet of
wMaxPacketSize bytes would carry more frames than fit into a playback
packet.  It assumed that genuine hardware declares proportional packet
sizes, but the UA-1000 does not:

  capture  EP 0x81: 12 ch x 4 bytes, wMaxPacketSize 720 -> 15 frames
  playback EP 0x02: 10 ch x 4 bytes, wMaxPacketSize 560 -> 14 frames

so the UA-1000 now fails to probe with

  playback packet size 560 too small for 15 capture frames

In practice the device sends about rate/8000 frames per packet at high
speed (6 at 48 kHz, 12 at 96 kHz), which always fits the playback
packet.

The out-of-bounds write has a single source: capture_urb_complete()
stores the received frame count in rate_feedback[], and both
start_usb_playback() and playback_work() take their packet sizes only
from that FIFO.  Clamp the value there to what fits into one playback
packet, so the playback URB buffer cannot be overrun whatever the
descriptors say, and relax the probe check to require only that one
packet at the nominal rate fits.

Tested on a UA-1000 (0582:0044): the device probes again, and playback
and capture both work.

Fixes: 86f86e6fdedc ("ALSA: ua101: reject mismatched capture/playback packet sizes")
Cc: stable@vger.kernel.org
Reported-by: London grad <londongrad@gmail.com>
Closes: https://lore.kernel.org/all/CANd6Td+b6ituLFzkhvX09vricCY541fQapNOk3rTa=74zWA5LA@mail.gmail.com/
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222261
Signed-off-by: Suto, Masanori <suto@geek-masa.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/010101a21bc150d7-627da1ea-4ebf-499d-9ae0-edf88db3e063-000000@us-west-2.amazonses.com

diff --git a/sound/usb/misc/ua101.c b/sound/usb/misc/ua101.c
index bd8e0ed0ba5d..196a588f3070 100644
--- a/sound/usb/misc/ua101.c
+++ b/sound/usb/misc/ua101.c
@@ -371,7 +371,7 @@ static void capture_urb_complete(struct urb *urb)
 	struct ua101_urb *ua_urb = urb->context;
 	struct ua101 *ua = ua_urb->ua;
 	struct ua101_stream *stream = &ua->capture;
-	unsigned int frames, write_ptr;
+	unsigned int frames, max_frames, write_ptr;
 	bool do_period_elapsed;
 	int err;
 
@@ -402,6 +402,21 @@ static void capture_urb_complete(struct urb *urb)
 				goto stream_stopped;
 			}
 
+			/*
+			 * The playback stream reuses this packet size, but its
+			 * URB buffers hold only playback.max_packet_bytes.  The
+			 * capture packet size comes from the device, so clamp it
+			 * to what fits into one playback packet.
+			 */
+			max_frames = ua->playback.max_packet_bytes /
+				     ua->playback.frame_bytes;
+			if (unlikely(frames > max_frames)) {
+				dev_warn_ratelimited(&ua->dev->dev,
+						     "capture packet of %u frames clamped\n",
+						     frames);
+				frames = max_frames;
+			}
+
 			/* append packet size to FIFO */
 			write_ptr = ua->rate_feedback_start;
 			add_with_wraparound(ua, &write_ptr, ua->rate_feedback_count);
@@ -1031,12 +1046,17 @@ static int detect_usb_format(struct ua101 *ua)
 	ua->playback.usb_pipe = usb_sndisocpipe(ua->dev, usb_endpoint_num(epd));
 	ua->playback.max_packet_bytes = usb_endpoint_maxp(epd);
 
-	if (ua->capture.max_packet_bytes / ua->capture.frame_bytes *
+	/*
+	 * capture_urb_complete() clamps the packet sizes passed to the playback
+	 * stream to playback.max_packet_bytes, so only the nominal rate must
+	 * fit here.  wMaxPacketSize of the capture endpoint may legitimately
+	 * be larger (e.g. UA-1000).
+	 */
+	if (DIV_ROUND_UP(ua->rate, ua->packets_per_second) *
 	    ua->playback.frame_bytes > ua->playback.max_packet_bytes) {
 		dev_err(&ua->dev->dev,
-			"playback packet size %u too small for %u capture frames\n",
-			ua->playback.max_packet_bytes,
-			ua->capture.max_packet_bytes / ua->capture.frame_bytes);
+			"playback packet size %u too small for %u Hz\n",
+			ua->playback.max_packet_bytes, ua->rate);
 		return -ENXIO;
 	}
 	return 0;

