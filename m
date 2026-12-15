Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358974;
	b=EhPrb3KXj+v6qdJv/jrd+5Mx2X+0qwg0NvleiyS9OeMiwAQkjYXHlYOcJvSYEhYOEPsv
	 qKKE6Ld3B2kHJC5ifKlCAiMjgKRSSqNxufK/q/ghUVN2HuHoHzwGL9mLKxJYaArWfrOKL
	 +XI8/N1oe02E9DJHW2lfqCE/MzZEw3d5Wa0ZHZQFt79g6wzf8+zD/68n8ajASKPRDH1DF
	 X/u31QbjlzHIhORzNB7y+urEbkiTX+pE2CNsJMTBpOdHoTZNgHBFRaEkx2PIUxS2NWaV1
	 B0KZ9XMuodizrNdkNAV3GomRvrSElfd/kuRywma0Y0CW5puHPyO/Atvrh7g9tnMsdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mtAYNXr9V5wnhUBr7NpIrTOsEu1HPPlnz68Buca8Bv4=;
	b=BkhxUTfw4a0iEkHdsOvPq769rEL7rCWDQBOlV5PVzwuNXn0K+eUwagTQpwELF6IgmXP6
	 KQ+MI8OKHUdei4S0rZL8dNfZI234BDF2Ew52kAX95AWw86rmpk1NmwL0yrE1PfiF6pK6o
	 KiC6qKvz1vyh618aIutRiWhHQheO+pyOgedguYG05UNpD2pLZdB92PKEeVA0ydfWqdzPF
	 17a5BnNuF6VZd5vuERMS+31T370pKTuOPBMMd7zYHw/CB06YYyTeD4ynGZ+Laj7XYBTRI
	 lgMDDp8vfCCH3RRKaOF2/J3x7awaD+XS1vwEh9J0GsmeI8EjnEvEM4SKuEQqiJ+EdaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POK5ir3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B3DC606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 18:22:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=POK5ir3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 806511F00936;
	Tue, 15 Dec 2026 18:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797358974;
	bh=mtAYNXr9V5wnhUBr7NpIrTOsEu1HPPlnz68Buca8Bv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=POK5ir3+/cEBA//Vu3BvOSpNE+7VHjRgWw3IQfGPaTWwFH5nRRCcufTtPvIZQ+zus
	 PzJS+KWgL9UzjUlQV2HRpceq0MiSexRDKGem+7NB8qO8aabCeMU/hk3aiZMzgxkrRQ
	 LSs8R7bbjHsUI+vOIBxc2RWaAGkQVj+ReLSHYo3Ns9pCkBLSsCnLOvW48kXTc2HgRc
	 MN45j4Eki+ucP6bJZP9qGBdfd7PYwHjO5e5lfz5BS8Flu81cxp+6JX3f5xpL5+t8Jv
	 +nKG/+HPbqUuprdgnMQ2JvFIqm4j4AnXrTwJJlPLJZGcxI9cq2nV4vr3NgdG8EDisp
	 Wc5qz+6bVVicg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Masanori Suto <suto@geek-masa.com>,
	London grad <londongrad@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000
Date: Tue, 15 Dec 2026 13:22:52 -0500
Message-ID: <20261215182126.1332448-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121542-erased-chevy-9ff1@gregkh>
References: <2026121542-erased-chevy-9ff1@gregkh>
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
[ sashal: Adjusted indentation in capture_urb_complete() to match the existing locking structure. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/misc/ua101.c | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/sound/usb/misc/ua101.c b/sound/usb/misc/ua101.c
index db9dd58b20322..2afef8d3eb33f 100644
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

