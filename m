Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359250;
	b=5igs7LnFpBsl8BDs9MCg6f+3HhCZoaTcP/tNbXdixPwrBW7IlMW6JEHTFKNZrYkQgudJ
	 EvpH+qd8iFMpv7cgIbhiJ07kJRtFo23BjooHubWXCiVLLDZQS281fJpDVx2AIgCVZDTd/
	 qaDsj5P+HpcgSFS4/XeUlxv5Q8V9Yhlhb690PVf1WLKzl0EH4OiYSRz3KKqpocEa4oK+K
	 w4AeGbtStsVxSk0oot+X4RvuZpSkUBJK1m36qjqt1Qa7yoqScVxZOqSX/Rt4x28/HEWX7
	 CqF6DwyDLaraYtQ8brcbJJq1Q03mWEl1jXm5pBh/gKzMaNP9LwIQIEcff+jLpiWr7Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359250;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A2MQorbicnryW90qip5TZMFGJcqlwybB0vb6DvSqK9E=;
	b=sOd1tYotH+7mFGLLFChrZ+9S1DYjq+4OcQujAH4tIadA+7FGjwJQdxD2viguF1Jiltjs
	 QVPzKTS3qnsV9HCVM4VEffvTAnBusBwrquagOIHMKslkw5h2xRF7ZVKoEeEka1oBPM2IV
	 ScEuhu7LCeKIv8LUmw/S/YRxv3ZK7xsA2lhN3SJRU/gABdAWZZz1dzZDe4bXI3iP5Y0Q0
	 4X5TIQnRdXSMRUqnS3/OgQLc2MmdBXPp+4AdghbUQUp0u1YxEHQ1PyAhj5QhLQLD3/mfE
	 cv0JOBhiFVzpxORvKx31Jk+BBpeixDUR1uILDobtKz6Gm85J4SZcDmdWG/V0YPm9fBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfB1DGG3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34D67606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:27:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfB1DGG3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75EA61F00936;
	Tue, 15 Dec 2026 18:27:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359250;
	bh=A2MQorbicnryW90qip5TZMFGJcqlwybB0vb6DvSqK9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MfB1DGG3IWbjadII+shkkJnFWQDvRcFpFuYjpSpaiRuPI7h2RxKyo3dilAdURLjx6
	 7qW0HJOVS/4OQ1/0M01vsW7p0sTQsw8slPzKMIRKTegovcfQi1B9CgvALzLJuvR5qQ
	 SeBxm/SjhlMgq9Y2bI1/r0dbETgHBeASSywfrFpRdAbRuDyaKJQAgiZRMP7b/6IG6f
	 J69a+NvnQjtRPtCqrUjU0ccD5bpH+KAgvJvPfFmjX7pN6W6VqtUQBW5naDnZUGb5i8
	 iaEqNPmo58MWrWcc6DstKRA7Nv6iZzaeH5KQhP5jaZO1CWuSy6L2r13AnvhoC9sPcK
	 G0hdckZoqiuWQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Masanori Suto <suto@geek-masa.com>,
	London grad <londongrad@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000
Date: Tue, 15 Dec 2026 13:27:28 -0500
Message-ID: <20261215182610.1347664-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121543-graveness-friend-1262@gregkh>
References: <2026121543-graveness-friend-1262@gregkh>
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

From: Masanori Suto <suto@geek-masa.com>

[ Upstream commit 322021fca80d71464fc49df9d46227383fd55845 ]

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
[ sashal: Adjusted indentation to match the shallower nesting in capture_urb_complete(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/misc/ua101.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/sound/usb/misc/ua101.c b/sound/usb/misc/ua101.c
index 430dac0b00820..3a4352016de43 100644
--- a/sound/usb/misc/ua101.c
+++ b/sound/usb/misc/ua101.c
@@ -371,7 +371,7 @@ static void capture_urb_complete(struct urb *urb)
 	struct ua101 *ua = urb->context;
 	struct ua101_stream *stream = &ua->capture;
 	unsigned long flags;
-	unsigned int frames, write_ptr;
+	unsigned int frames, max_frames, write_ptr;
 	bool do_period_elapsed;
 	int err;
 
@@ -403,6 +403,21 @@ static void capture_urb_complete(struct urb *urb)
 			goto stream_stopped;
 		}
 
+		/*
+		 * The playback stream reuses this packet size, but its
+		 * URB buffers hold only playback.max_packet_bytes.  The
+		 * capture packet size comes from the device, so clamp it
+		 * to what fits into one playback packet.
+		 */
+		max_frames = ua->playback.max_packet_bytes /
+			     ua->playback.frame_bytes;
+		if (unlikely(frames > max_frames)) {
+			dev_warn_ratelimited(&ua->dev->dev,
+					     "capture packet of %u frames clamped\n",
+					     frames);
+			frames = max_frames;
+		}
+
 		/* append packet size to FIFO */
 		write_ptr = ua->rate_feedback_start;
 		add_with_wraparound(ua, &write_ptr, ua->rate_feedback_count);
@@ -1046,12 +1061,17 @@ static int detect_usb_format(struct ua101 *ua)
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
-- 
2.53.0

