Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798689213;
	b=uon0UdzK1lvtNiqrlVHoFsgf656wpeEHh2EYTd0AnwLspc6KHd6+peLifhiMlM93rUEi
	 VpR9+bBiU8C3mjfLoaOTiS9Df5XkhbNNznYnWMabjuha+wQx90TMUWco7k3ytHdcohwq+
	 HTYZCAfMAG3LjD3/XJnd3zVEZTGkDotUJi/DJ/HCeZprgi/IGo3KoggQa3bFt+6XdLRxf
	 RvmkfL4BC/eTjNnahB2CDGdnH+v/ZaK0/cvvio2OaIfcb5UQa5iQ2YkwYGIIQNqCMSTdT
	 uUK6bz6S6mt1o3OlV2pGWK3uSEsOuayAAMXs8Q1GAWEQUmVS95ZKw3FJUvLSBdgXmuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689213;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mtshk8UL90hMwH7DJAmtrtZVmwcJCitXrH6YZfWTaTs=;
	b=aU89eFGsTVy2qK4ZrSLdRjtmBT6deMsXQEKF1KNs2+bEynLejdvKFXYk7Aj+tBA8OD55
	 hvi4aTOyKN0pR/QfOlb4fCm7HjbPGrIFjt3wHTLVRPnDF31DM9AaPXGcf0Xg7eRjOgkzn
	 lPRpuGXFHe5DMKyq2uBykplg5U2bAxlvgNTiS1SB3Di3kthovYOKrG97UgExlEDrE3C7S
	 sslgYAfPOQxX4WSd6EZQdxtY+lEOf4EerwOLivCMyCHt46eIpNVu31s9UrK8m7pOZYkTO
	 QjxkEAMqPj4YwquRSILcjb4mzoyN7mSWBLvUizIyZlJHW3irolNPmlj9DXTgKd9q5eQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah9wAkze;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE1AB606A31F;
	Thu, 31 Dec 2026 03:53:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ah9wAkze
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798689213;
	b=OH5xcDvYCQv5FYNCciJqXvFpiVGHtJrVxSNGPKdM/c3o6h+3RV/g9pN1u5xHsNae99w1
	 FAEhhafmRcJ80f289CEt58A/LsFTEaxGUMP6Kmy8rQsjyudfXAYhGHBCBeZYbm1oQKKDZ
	 BhYrbo0xps6JC4NkvNKEO74Q/+ozfIukCviV3LVlrDUmp6PXuUBwyvWV8X8GGOjJQw/Yo
	 LabQ3TzS6j9RmfsAXmbGJdWZKdvcGijzyT8UowJOee3NG1HbCclfw1HXy5Jtf9D+Uq5XA
	 QSue15v/lfOAo7U7u2gLdghFdcC4/4Twe1BTb//aZCUW6t+uPTfnOm1Vp6TB1oz23mQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798689213;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mtshk8UL90hMwH7DJAmtrtZVmwcJCitXrH6YZfWTaTs=;
	b=MU6vF3N5Nln6EqNfZ3ZfGb3Otvca/X/+t0n5IDSw7fTOw1WLifaviVKk7JFUsyCTjOyk
	 bE1jasO8A9L8FAMZ3nHci7biUJTJy6rwnX3d1iTAT+V1KC9DrWivj0/xfBphhR/aP6md+
	 NB2z4TCZVpJNSM2inizpSgktML4r0jC2tLvD78E633+UMvwD9FfF3Q3r7yDZcJUs2Tzmw
	 WB+li4VaiTqrUWfaKV9QsgOJXyJuG/gXwDff7iKJ6dRec5XvNjXNXG9qeQNltiFrgkb2d
	 ZP6iC2uPeKXgOJwYhknzlRhNI2tMjUrF7iGGjnEN2MQjkSZgm0azzr5glBm6EFyQ7SQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D1B321F000DA;
	Thu, 31 Dec 2026 03:53:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798689213;
	bh=mtshk8UL90hMwH7DJAmtrtZVmwcJCitXrH6YZfWTaTs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ah9wAkzeNe1AyXeKOVp4LSQ/1Nbw9kFglx6QypponANjSQljr1hmZb7eLH8kzWaQ4
	 hT3/0E1UYBmZnQqjqdWa8DMOfW83QwLsVoEFZNpqhUr+PtwBRSKFe7z+phVdE0g1bg
	 i08ORqbtxAHZYmF06VoqgQclfyfY7JcyRiKBXT/2claZsI1ZGrBFRdsZZZQiAX5XJe
	 twdFdGtGy3himL2Vmsq8J/dY5krrZyGu3/Zq9ZX3spVR7M6CY9s+NFaf5Z8Sqlbz/4
	 F1e8OGgVxSeoKP++SKLspEHjWqpC+R8dxKUzTHJAnKncrnzfsEHvpYXNL3pXCu2rts
	 aoBVffLM27abA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 374CA58D3B;
	Thu, 31 Dec 2026 03:53:32 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 30 Dec 2026 21:53:32 -0600
Subject: [PATCH] ALSA: usx2y: Release the URBs when the format or rate
 changes
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261230-kbug-v159-v1-1-6fd0b4b3ab8a@illinois.edu>
X-B4-Tracking: v=1; b=H4sIALvRNWsC/yXM3wpAMBSA8VfRubbaJsefV5GLjYNDoQ0peXfD5
 a++vgs8OSYPZXSBo4M9L3OAiiNoBjP3JLgNBi01Kp1IMdm9F4dKC5EZk6JExCy3EPrVUcfn96r
 q3363IzXbO4D7fgBuyZFTbQAAAA==
X-Change-ID: 20261230-kbug-v159-7aa56066678b
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798689212; l=5150;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=heeF0ojWBwsb00Ye0wZ7d2LDTciM0driVFIZi5f9OMM=;
 b=S9LZhLQwXHrFkvO+BTav/8+d/9jt6U9r66HGajcTBLZC88jOFCo4GI1o3KDnkB22bsJD1TPXU
 gskoTzaPco/Bnxw1z7t5o5ba1jDNFQMKkFsLU5RSLrnrTDZjr/ThxOu
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

snd_usx2y_pcm_prepare() applies the format and rate only while the
capture pipe is not yet running. A second hw_params without hw_free
leaves it running, so changing S24_3LE to S16_LE keeps the 6-byte stride
for a buffer now sized at 4 bytes per frame, and the capture copy writes
past the PCM buffer.

Release the URBs when the format or rate differs, so prepare reapplies
them against buffers that fit. Kill every URB before freeing any, since
one direction's completion may submit the other's. Re-check against the
running substreams first, to reject a conflicting request rather than
tear a stream down.

Found by a formal verification tool (CN) and AI-assisted code review.

Fixes: 1da177e4c3f41 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code),
then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1), no new warnings;
  checkpatch.pl --strict clean.
- Tested under KASAN in QEMU with an emulated US-122: the S24_3LE then
  S16_LE hw_params sequence without hw_free reports an out-of-bounds
  write in usx2y_urb_capt_retire() without the patch and is clean with
  it. Playback, the rate-only change and concurrent hw_params were not
  tested at runtime.
---
 sound/usb/usx2y/usbusx2yaudio.c | 73 +++++++++++++++++++++++++++++++++--------
 1 file changed, 60 insertions(+), 13 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index ef24c3ec690f..af1269c307c2 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -417,6 +417,38 @@ static void usx2y_urbs_release(struct snd_usx2y_substream *subs)
 	subs->tmpbuf = NULL;
 }
 
+/*
+ * stop all substreams and release their urbs
+ *
+ * A completion of one direction may submit an urb of the other one, so kill
+ * all urbs once before usx2y_urbs_release() kills and frees them.
+ */
+static void usx2y_urbs_release_all(struct usx2ydev *usx2y)
+{
+	struct snd_usx2y_substream *subs;
+	int s, u;
+
+	for (s = 0; s < 4; s++) {
+		subs = usx2y->subs[s];
+		if (subs)
+			atomic_set(&subs->state, STATE_STOPPED);
+	}
+	for (s = 0; s < 4; s++) {
+		subs = usx2y->subs[s];
+		if (subs) {
+			for (u = 0; u < NRURBS; u++)
+				usb_kill_urb(subs->urb[u]);
+		}
+	}
+	for (s = 0; s < 4; s++) {
+		subs = usx2y->subs[s];
+		if (subs) {
+			usx2y_urbs_release(subs);
+			subs->completed_urb = NULL;
+		}
+	}
+}
+
 /*
  * initialize a substream's urbs
  */
@@ -775,24 +807,19 @@ static int usx2y_format_set(struct usx2ydev *usx2y, snd_pcm_format_t format)
 }
 
 
-static int snd_usx2y_pcm_hw_params(struct snd_pcm_substream *substream,
-				   struct snd_pcm_hw_params *hw_params)
+/*
+ * all pcm substreams off one usx2y have to operate at the same rate & format
+ */
+static int usx2y_check_params(struct usx2ydev *usx2y,
+			      struct snd_pcm_substream *substream,
+			      snd_pcm_format_t format, unsigned int rate)
 {
-	unsigned int		rate = params_rate(hw_params);
-	snd_pcm_format_t	format = params_format(hw_params);
-	struct snd_card *card = substream->pstr->pcm->card;
-	struct usx2ydev	*dev = usx2y(card);
 	struct snd_usx2y_substream *subs;
 	struct snd_pcm_substream *test_substream;
 	int i;
 
-	guard(mutex)(&usx2y(card)->pcm_mutex);
-	dev_dbg(&dev->dev->dev, "%s(%p, %p)\n", __func__, substream, hw_params);
-	/* all pcm substreams off one usx2y have to operate at the same
-	 * rate & format
-	 */
-	for (i = 0; i < dev->pcm_devs * 2; i++) {
-		subs = dev->subs[i];
+	for (i = 0; i < usx2y->pcm_devs * 2; i++) {
+		subs = usx2y->subs[i];
 		if (!subs)
 			continue;
 		test_substream = subs->pcm_substream;
@@ -810,6 +837,19 @@ static int snd_usx2y_pcm_hw_params(struct snd_pcm_substream *substream,
 	return 0;
 }
 
+static int snd_usx2y_pcm_hw_params(struct snd_pcm_substream *substream,
+				   struct snd_pcm_hw_params *hw_params)
+{
+	unsigned int		rate = params_rate(hw_params);
+	snd_pcm_format_t	format = params_format(hw_params);
+	struct snd_card *card = substream->pstr->pcm->card;
+	struct usx2ydev	*dev = usx2y(card);
+
+	guard(mutex)(&usx2y(card)->pcm_mutex);
+	dev_dbg(&dev->dev->dev, "%s(%p, %p)\n", __func__, substream, hw_params);
+	return usx2y_check_params(dev, substream, format, rate);
+}
+
 /*
  * free the buffer
  */
@@ -858,6 +898,13 @@ static int snd_usx2y_pcm_prepare(struct snd_pcm_substream *substream)
 	dev_dbg(&usx2y->dev->dev, "%s(%p)\n", __func__, substream);
 
 	guard(mutex)(&usx2y->pcm_mutex);
+	if (usx2y->format != runtime->format || usx2y->rate != runtime->rate) {
+		err = usx2y_check_params(usx2y, substream, runtime->format,
+					 runtime->rate);
+		if (err < 0)
+			return err;
+		usx2y_urbs_release_all(usx2y);
+	}
 	usx2y_subs_prepare(subs);
 	// Start hardware streams
 	// SyncStream first....

---
base-commit: 48f4c2276a92de7f89ecd1dd1c6609bd20658ed3
change-id: 20261230-kbug-v159-7aa56066678b

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


