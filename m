Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797340898;
	b=O/t4qWdn9PWoAAxZ25yDZHXV31PI6K97sz/H0+7OEMDcD73B5WM1+gYrUg0cvvxm0aai
	 /ibrRJyBOT1CP9sFHlMlJBx/LpgzpfQCp9a6886+thtL1lS2ctg6FuZK26I9JhBEdCzGE
	 0Zgl7WEWJAsT/lJKHwsVp0ZnxJvd9kg0Zf4T8YZM+rNsFd4qHtx1FnE0qCQBrAxisfDpR
	 IkAbkXh3EkP5vZht9dg2cRlZLSYylDBFrHCSPuPJo25RpZBCYzXn+oU7mvt6IjD3C22m3
	 VDZT8f/AEgXTAqEmkKPFAHhCIJ7EEKHkTBbftlEvMuNOhig1TYNl3wRLNKtSBbk5Rxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797340898;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=v/wdHLuuNib6nfJ552UqWN5WLPAReGa0vJAwuetduF8=;
	b=v0iiCMdO+R3Oja5bC8iXpmjBtdi1FF3iriYfiqFQfUyvNwKx+RSbpHShAMfRR8Ej1V/a
	 ox2DBNckk+0p88kuZjL/dUw/QlBU/SmHp+Kya1H2EJgOdqfhGKFVxzK1Us8lnx8NOkDUF
	 z8TkYLTxZ6/gouTRu02HGtpKw8jh0uXcr1rsC9zen5DjXIQNf38VVJadXYgOvK4XokMOC
	 zyRmF4jZRfFMFAT6QC5TZ7yKm+MLGM/pTEJayUeGjJ2gEuqJd8aXG9K6VoZP1BGAeaRjc
	 pb3PdUk4bhd3ZasfxybU9KwgNd3niYakVgZGfYNKNmnex71nhT6375V/0fJ4DIIylDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="qJX7r/1S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED78606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qJX7r/1S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 276951F01564;
	Tue, 15 Dec 2026 13:21:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797340898;
	bh=v/wdHLuuNib6nfJ552UqWN5WLPAReGa0vJAwuetduF8=;
	h=Subject:To:Cc:From:Date;
	b=qJX7r/1SHu91VEImqxi6wGZgn0k/PEh7YG02SMRPJb4mGzzQbFWDD+R0Jnc/hjNvi
	 f1k4dPekeYlXEUkNIbTY5Fc4kfCN7ieUOnw49FEKK7YMNOcoWKeGq7s5N2J2vZpAEg
	 zaXJeWLnbNIjMZhT/q2kIs31I+k1H+zG1LflGEb4=
Subject: FAILED: patch "[PATCH] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite" failed to apply to 6.18-stable tree
To: vincent@vincentlarkin.com,tiwai@suse.de
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 14:13:50 +0100
Message-ID: <2026121550-remake-discount-1e4d@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 052a737e3ac2ec487f8e85b08f973779354b34fe
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121550-remake-discount-1e4d@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

