Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340896;
	b=HcPmC0ty3USyuObAomaK2HIH6RbuWeaPPcnXrusNIZu35X9P8bVXX7yrR5d8wk48vwU8
	 WyenIX1zujiHVy/02CMkxfh6ZK+N1u4P/0HDASNjm5cWmqQFtw/4coEcZUN/ZD9BojbJn
	 ec7fvjpsOYoF6ntUtn2WoqNHrIqV7gpta8w2koAyxtU8N6+p+FybKUO++efCB5WBnCZOC
	 q4UGDqg7yKuUiXx5a5yTsSkJ8oYfsbHGECkD8Lxc2SiITjlUQhMuybQkk/66b34OeGuF4
	 a5NlhpdhXOzfuw1G1zuInTK96/nsPJ08f80ayO1tq7hz6vfkARAp9oQ+ePRmf5Vv8oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340896;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xVvjx7YvL4sBgZ4qJPx0+u6lBCC2FPku8ZLDk71vcXE=;
	b=4HQxxr/tUKjLz1gC6bRHJdhCm4qv+91GF6NtXNlvW4oEN1KVqRFETKsJLLKJyq54/HW0
	 SGZZMdoOT3HmvbTy49wVTkktQOYE1PWL9v0CwRM06T2JkSITMYRA7b7ZW4e/iQneMCrTQ
	 sXOF2zRaj9zv88jX+KZnJ8a1EPyDrk3LrArcPR3Jnvby+6wK6C64QMV1ncMXK07nIF2YP
	 B91Djp7R2YiueDkIIioMLRD5YIjjnVKwGPffedGdZA/W7KhAN9tFysg4lE5eVILq1YysU
	 P0l+2AOfvPSYT4xYCvByT49MlUmOptUL1FsPZLTg7i6YBQ8lYmJyrBiMIO/g0NLn+lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ke6f0I9T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0693606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ke6f0I9T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BEB61F00936;
	Tue, 15 Dec 2026 13:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340895;
	bh=xVvjx7YvL4sBgZ4qJPx0+u6lBCC2FPku8ZLDk71vcXE=;
	h=Subject:To:Cc:From:Date;
	b=ke6f0I9Tgob+FwO/1tn1TxQZQOGLTNez2wBZNxOy3jqN0W0or4Bh0aAlipbNLJTw2
	 d0ea4WI9j1cKp5gmac8KldFw4GN71Y1kFWakWiLWv2oNcKzTQAdsrJ5mMvvSHScZBJ
	 6PfQLUzo38BgyoeAF4RVzEsjXM8lnt32frB81aG8=
Subject: FAILED: patch "[PATCH] ALSA: ua101: clamp playback packet sizes instead of rejecting" failed to apply to 6.6-stable tree
To: suto@geek-masa.com,londongrad@gmail.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:13:43 +0100
Message-ID: <2026121543-graveness-friend-1262@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 322021fca80d71464fc49df9d46227383fd55845
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121543-graveness-friend-1262@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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

