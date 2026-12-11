Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994602;
	b=pYr6rks+Im5mZZR729Er/EA4pk+YMjO+LadCmbrJpooHzH7QCg5WYhdQS93gDEk9WcTD
	 L5kXPlvi5iaMQR3pnAm7Kn84P6uddGAQ4mxgDoOYJyBeKxE5PBoDV3yJF6AXdQdVcJLMg
	 vjjA/W5mPxZFcI/jyrIwf6cQulxnX37CJetPyN7PdoofKGRvReGWMhTFOvRHy7tJwvhL3
	 RT8fn/qP6mA18epkOZjzCwvYH8ERgkYPAlU1fvjp/N5L0UA5FI+0ie2a5MLW5sxbLLXKl
	 cU/1cfKy/6+RaPTfVSbNwQS/mOrJTHXJm6QVgobNjO2d9/IuOKHOg1OzXKaYKxDnijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=02D4/7jDXy7DzZiBHxq3HUEBhvG48ElXexBnZwgpzUk=;
	b=4opKxMjRCnRLu8jgTVyVDrA7Z9nH11fh9A2UkwQ2jbTuxWM4JBsHeoWSt80ZDPgeNlC/
	 qD3lDI9+DlTXEzQ3twtJzoMxHU+tMMKvPcor+uHBrCfxSzuTf+TsknQzjH08/iviv5HIo
	 ZaFCX2SIqqO/R9agGbG4XCq9Czlq08XAQW54aSXhouN+PSpJdt1NB4n5PflaxUWLmKbGr
	 kKJMOWP3GGqcq4Nj6aBVBFbR7wIA1NBypzzR58Ery8mNRbl6TpimoGguJnLSCSmJ0jMv3
	 DM7zGFGIMJDOc2gVv0Ldr154Ujzz3lUQPMHWaqHA5tHbL3QdtrND4oikWRV6YNTxFzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I//hExm3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E195606A31D;
	Fri, 11 Dec 2026 13:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I//hExm3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1455F1F00A1A;
	Fri, 11 Dec 2026 13:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994602;
	bh=02D4/7jDXy7DzZiBHxq3HUEBhvG48ElXexBnZwgpzUk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I//hExm3eCvgcdYBkxnAfPRR5+oyhqL5uUv+rKyfH8pxwGeq9cW33bDQYadxyadwS
	 h6gZwNwPuZVOsRiIzND8VIErUbpP8kxl54td3z2V0Q1kYSOb1ejqy88fczj3GZ2aIL
	 wl/aJLN7JscNrjrNQj8CEVbQeSzCkpcDs2v6wSjiB4OpGwfRXO8HEEGQeq3KdQpsNK
	 sVuesbm5E/+2z82FHtSh+ZjYjx9MCHSJlmOB37jZ67a3uCf0NLbCWaiPjgq2crzcY9
	 GwtfEo6jpFwI7dx8ccelT1KymA2hd9oHZU23dqiqhY5448LDinORpU2DJyNSouxipl
	 xVyFrU/fEQTmQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Ricard Wanderlof <ricard.wanderlof@axis.com>,
	linux-sound@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 09/11] ALSA: usb-audio: Account for tx_length_quirk headers in playback URB bounds
Date: Fri, 11 Dec 2026 13:07:18 +0000
Message-ID: <20261211130835.3757133-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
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

When tx_length_quirk is active, copy_to_urb_quirk() prepends a 4-byte
__le32 length descriptor to every isochronous packet in the URB.
However, prepare_playback_urb() checks only (frames + counts) * stride
against ctx->buffer_size, and snd_usb_endpoint_set_params() computes
ep->maxframesize and ep->curframesize without subtracting sizeof(__le32)
from the packet size.  This can overflow urb->transfer_buffer.

Include the per-packet sizeof(__le32) overhead in prepare_playback_urb()'s
buffer_size check and subtract sizeof(__le32) when deriving
maxframesize and curframesize for tx_length_quirk output endpoints.

Fixes: e05704467736 ("ALSA: USB-audio: Add quirk for Zoom R16/24 playback")
Closes: https://sashiko.dev/#/bug/linux-60ca13f3-f542-4896-9868-e58da10da191
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 sound/usb/endpoint.c | 14 ++++++++++++--
 sound/usb/pcm.c      |  6 ++++--
 2 files changed, 16 insertions(+), 4 deletions(-)

diff --git a/sound/usb/endpoint.c b/sound/usb/endpoint.c
index 02f0049cacf3..4e92c4db9c48 100644
--- a/sound/usb/endpoint.c
+++ b/sound/usb/endpoint.c
@@ -1421,8 +1421,18 @@ int snd_usb_endpoint_set_params(struct snd_usb_audio *chip,
 		return err;
 
 	/* some unit conversions in runtime */
-	ep->maxframesize = ep->maxpacksize / ep->cur_frame_bytes;
-	ep->curframesize = ep->curpacksize / ep->cur_frame_bytes;
+	if (has_tx_length_quirk(chip) && usb_pipeout(ep->pipe)) {
+		unsigned int maxpack = ep->maxpacksize > sizeof(__le32) ?
+			ep->maxpacksize - sizeof(__le32) : 0;
+		unsigned int curpack = ep->curpacksize > sizeof(__le32) ?
+			ep->curpacksize - sizeof(__le32) : 0;
+
+		ep->maxframesize = maxpack / ep->cur_frame_bytes;
+		ep->curframesize = curpack / ep->cur_frame_bytes;
+	} else {
+		ep->maxframesize = ep->maxpacksize / ep->cur_frame_bytes;
+		ep->curframesize = ep->curpacksize / ep->cur_frame_bytes;
+	}
 
 	ep->packsize[0] = min(ep->packsize[0], ep->maxframesize);
 	ep->packsize[1] = min(ep->packsize[1], ep->maxframesize);
diff --git a/sound/usb/pcm.c b/sound/usb/pcm.c
index 4d35c3e4211e..d4db7ac8bcf0 100644
--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1548,6 +1548,7 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
 	unsigned int frames, bytes;
 	int counts;
 	unsigned int transfer_done, frame_limit, avail = 0;
+	unsigned int extra = subs->tx_length_quirk ? sizeof(__le32) : 0;
 	int i, stride, period_elapsed = 0;
 
 	stride = ep->stride;
@@ -1580,7 +1581,7 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
 			 * never carry more than the whole buffer.
 			 */
 			if (counts < 0 ||
-			    (frames + counts) * stride > ctx->buffer_size ||
+			    (frames + counts) * stride + (i + 1) * extra > ctx->buffer_size ||
 			    (frames + counts) * stride > subs->buffer_bytes)
 				break;
 			/* set up descriptor */
@@ -1605,7 +1606,8 @@ static int prepare_playback_urb(struct snd_usb_substream *subs,
 						transfer_done = 0;
 					}
 					i++;
-					if (i < ctx->packets) {
+					if (i < ctx->packets &&
+					    frames * stride + (i + 1) * extra <= ctx->buffer_size) {
 						/* add a transfer delimiter */
 						urb->iso_frame_desc[i].offset =
 							frames * stride;
-- 
2.56.1.987.g2ec0ab4260-goog

