Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340901;
	b=FClwfW5tJaYRlMcM1CbJRXK6e9mXnuHBGKyO9CljlQPox8gY60zfkunG95vUCT2pH5FX
	 Fz1bn1hbon+QeZaFydE/fYDUeTXEohJGsUnxTr9Gp2R9u5ac17lnDOSMr+KT0TIm3k1g5
	 g2usvTCGqVSSuWdQOU4R2a9HA0rcQa9+CysAkRrMoC2JScXyWTWIjDcfMVY//DC47pvOV
	 XqIVALWiYQ5hYoh/T1lKL26KuN4AVYJuiIxesI46hqFbMLheg13fkU9qbJ4d1n+MrUGYT
	 b6/zimKBbR8YxEtYjozqYyeqVS1OqFK6q1EVhyLEAlBRuK1ULhY24dPQApj3Pv5nMmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340901;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Gb/1+9fuEEFFlBEVZEMqo/JiRITKufINAJOiG386NF8=;
	b=YW/dTJPnunvUAEBMVG3mm2QtCT5F/um/xRlx68r6mcR6owRhMfTLwfNN6oV9VwBN5XXW
	 6cztEAK3LkdKTKffNltefz0MVE2RDHwZoD3o0L5A8ZNvuJveuTUx/7GPC1pmDIQXU3BxU
	 YpxFWN25YzZrR+Xg0dNybK92AxzlnF3hB6D16Q8ZH/wMQHnXTb+fG/+HtVjpWN2Z8Pyi7
	 zLOKFl1b8c5AtGW4jwApMo2+tIWDUGgHpOnrzPJeWfh8s+7VleESpRTzCInZm4RW0caTG
	 O0c9Px9skPeK4nec6BZ4yRlhMtlTAVxQKj33OTNCGMGxhPLobKkcrrgYhtMFGvmgdWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fe9sfK+Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE8FB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Fe9sfK+Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 238FF1F01564;
	Tue, 15 Dec 2026 13:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340901;
	bh=Gb/1+9fuEEFFlBEVZEMqo/JiRITKufINAJOiG386NF8=;
	h=Subject:To:Cc:From:Date;
	b=Fe9sfK+Q9WL2bnM6ff8bSz9m1oRrK2nIde3X5nzskR74pBQJ36Qa87ZYOz13q/Z2q
	 JZQFFzc3f3tBqNuFPCgJN61LTTdkQ7Lt8CVvwoXda2RlS/abHs1hw/GUnaZPMusWvc
	 n5Whb5TYRM7g2bmwgAphjVTfCDJSADBYzezI6xOU=
Subject: FAILED: patch "[PATCH] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite" failed to apply to 7.3-stable tree
To: vincent@vincentlarkin.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:13:50 +0100
Message-ID: <2026121550-eggshell-ditto-8757@gregkh>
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


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 052a737e3ac2ec487f8e85b08f973779354b34fe
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121550-eggshell-ditto-8757@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 052a737e3ac2ec487f8e85b08f973779354b34fe Mon Sep 17 00:00:00 2001
From: Vincent Larkin <vincent@vincentlarkin.com>
Date: Sat, 28 Nov 2026 20:55:38 -0600
Subject: [PATCH] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite
 webcam

The NexiGo HelloCam Lite (USB ID 3443:e972) exposes its microphone as
a UAC1 capture device, but every captured sample is zero. The stream
runs at the expected rate and the mixer controls respond, yet the data
is pure digital silence at every supported sample rate and volume
setting, with or without video streaming.

Applying the same flags as the sibling NexiGo N930AF (1bcf:2283) and
N930W (3443:930d) entries fixes it. Tested on 7.3.4 via the
quirk_flags module parameter, each case after a physical replug:

  no flags                                         -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE                       -> all-zero samples
  QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16 -> real audio

The resolution flag is the one that matters here: GET_SAMPLE_RATE
alone does not help, and unlike the N930W this device never logs
"cannot get freq". MIC_RES_16 alone was not tested; both flags are
kept to match the sibling entries. Re-enumerating the device in
software after changing the flags was not enough; a physical replug
was needed.

Cc: stable@vger.kernel.org
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
Link: https://patch.msgid.link/20261129025538.1177602-1-vincent@vincentlarkin.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index bd00db820719..c17ce0ed842c 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2856,6 +2856,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 	DEVICE_FLG(0x3443, 0x930d, /* NexiGo N930W 60fps Webcam */
 		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
+	DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+		   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 	DEVICE_FLG(0x35d8, 0x011d, /* MOONDROP DAWN PRO2 */
 		   QUIRK_FLAG_DSD_RAW),
 	DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */

