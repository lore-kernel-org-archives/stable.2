Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797152981;
	b=31accS0VCCrzKNDU5sTaLiv+qpbrNZpNTTdij6WZWl3hYeqwFXb+UM9LbvLJGmymdxWR
	 naSXQNpGGhaYmUJHvdcOx10LeVdeG2U7zLmuLpjFLFxkUlTFYvkAocT1RqXmpd6EAjLCn
	 CvAxLZ923DQaSx4IIizU5YnwKz/rai1VyIHZv9FS14EcGHspKlY12cfkqQxWix4dloWD0
	 +s96gSYs8eaExpKXU7NrNh9Zzflf1aPbYBv/Kl0x9KMN+wFWzFJolN73JBS4SZacNiTzH
	 qi797M3y/xVMCDQsvLv2JPbXpJEHatLkBNP21bDnjeFWzhTB7PUs3cXZeNopsA2PJhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797152981;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=loAHF/eJ/7oO7bKTt6OuXZ1k/BG535Y/1cMbPh7oXkg=;
	b=AkoGx8/Yc/W4tglmL+9P4hNHhv6+CifE2ZvzooLP57pN0TOk5PSH6vDepU3geqDz9LTd
	 YlQMcrJNh+qFbrAXkO7keokXHmuOOfls7HvlgQ5Pb1x+f3JZd1ajSXnG2o8vFBD+A5VHR
	 ICNCm2KAYoxl3k+vb9UrWxSJy5rl7ru9diANNNLOwlEE9C9qtz+7pbVTbgnRbe9GMlbdR
	 s7zFn7kOf1LZDqjKJBTkY5kABUbFK8e2Ki2OondPEjCcCdGUZHQznlviJys6eO1VHHfI8
	 jKJB7HGfj3U/YMKCJH8La/e4dKZcadobsm4bhme4g35ywk/CrZMvtBwDvYoSF5McPlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Q7CHZg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854BB606A327;
	Sun, 13 Dec 2026 09:09:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z9Q7CHZg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797152981;
	b=eykvlkhaGhttAyllNIwH/yrzKdpDkSqQxIaXz9woAh4OCEJrWbOaXpebno5FuU5WrKKM
	 MZrLvU+qG123d0j9m4kOOhdTLJ1/AZHG8YcATOX3PgehxeUC5UhDjWlMhVX9WRFei+Z3j
	 FdBIRxBItcZodgyTyEl3If0Ru73pMP53zc30v8/W4Fa75TCeXmBYwrBAynW8WZjCDfhl6
	 Y4y1pngQ2jhd4jmk5w96CgToQCnQhVG9nWv1TRBz8LioRi6G3oYendTLGVrUJNwvBEpe3
	 8ghg/GZcYEoQ8s4Zu2aq1RQ/ug0kNn5zx6IHh/1zDhPiiZBoLH+sLpfjxdCJT2yR69g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797152981;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=loAHF/eJ/7oO7bKTt6OuXZ1k/BG535Y/1cMbPh7oXkg=;
	b=TgLTe9Hth9fxXJxhmPvSNzDleVTBKfUfzUPgEmH7K+LTiM5ZoWaHDKX3B4ue9vUtSsrb
	 rFkXu1W+gZI70/8vz6O5+4wDYyH2aPOGY7kSUTu6u3LSgTGNAA7fG4dBThSz/Xc/iVi8I
	 bG2KwusYmQvMoA0VPGJdFuCNwN7IWh0SgFA2R8jk0glUV7f7pF//1ctUnbTWO4Yt+2Cs3
	 McXAmkwzjFuacLWqi0/I4lDL45t2hpSu6OvfHgKe9fagTtjci02xwrlMgxER72HeFbs7n
	 rjM0xFCFudoifadq/urOQLa+X30ISw3hLNKxpVPmygAVGF3w3/UCvUnwggg7hE2EUpw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 728041F00936;
	Sun, 13 Dec 2026 09:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797152981;
	bh=loAHF/eJ/7oO7bKTt6OuXZ1k/BG535Y/1cMbPh7oXkg=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Z9Q7CHZghbI5SJkb5Od20mYCkdR7CKJ/n5pl4fEnk3Z2NAnrrBXpTZRYf16tQYxBB
	 PLzzfzCI4em086SZt9ocEuZyPy3F7j0wc0k6p7oH5rIfvl9qWRpzxuzXaYZJzzzMs9
	 tNpt/vgKy9vPvmneV396VI1v8RWhPmqQ6JSDHoy3rIgnQRjlNZtglCAGmkuFPLx9d0
	 0x+3j84NhR00vix8bIMUHk6Cr5RTBGCWfq9XojuJowCek7KFicjv+Pd8aZ+HC30Nbz
	 1cakSxZ7Y4+DvjRZ82aIIzdWdJXOjmXBUz5gxaukrZ2SkHRsVRI1B5YHe35yakXxub
	 4Uqb7NsXDTrhQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C7EDF533FD;
	Sun, 13 Dec 2026 09:09:39 +0000 (UTC)
From: Wedge009 via B4 Relay <devnull+wedge009.wedge009.net@kernel.org>
Date: Sun, 13 Dec 2026 20:09:25 +1100
Subject: [PATCH] ALSA: usb-audio: Add capture selector quirk for ASUS Xonar
 U7 MKII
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
Message-Id: <20261213-xonar-u7mkii-v1-1-9a59c2654bd8@wedge009.net>
X-B4-Tracking: v=1; b=H4sIAMVgHmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Nj3Yr8vMQi3VLz3OzMTF0D89RkI5MUy0TTNAMloJaCotS0zAqwcdG
 xtbUAQAvbnV4AAAA=
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Wedge009 <wedge009@wedge009.net>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5270;
 i=wedge009@wedge009.net; h=from:subject:message-id;
 bh=CM7caG1nsa/sdHgZaU4SWR+bgIYQ4rPdEzf3vilohJA=;
 b=owEBbQKS/ZANAwAKAdiI4ql4YxMRAcsmYgBrHmDSl4l6DuQdSBAvTzp+deP9lngjwycZ644XZ
 qAddL5DTr6JAjMEAAEKAB0WIQQ7S9h56E47GAAB3JvYiOKpeGMTEQUCax5g0gAKCRDYiOKpeGMT
 EfTyEAC84cVqcrf2hjzBK+3kG3D/R4f0xBDhXWai26NclbPc3K3Ky2HIlnJe2D0NWXkxEixCXhE
 OQqjXd0keVk+yUrQ6oWd9ic6qRQ9Q6sqXEJGSgXeXQrZ3oPKoL2lnLi5kQ+AZOakjUPGwGWnAN2
 FPbaGc7lJtzwppYj9lD1+1ZrPFcc4lnGPZVm2jo4533R76/V0i9Bcgwh2FUarnuqIku0VxHRpK5
 LXvsUe6NrcjuqlsPWQ1C5PHQoeOKTnzE+p3Zw6iaMWmB816S8u6ofeWW77v/QFTPdOr549qIPLy
 L3dC1LsDLdyJBC+kpOpA2K/7zHt4LapJoNBlZh+GHH8K46yvEBGQJz5PQ/etCs2qsLUkmIEfzj/
 HaNhCa4IAF69h/MgxtxRbyNSfppov0AOoP6V/jk0f4xoOHat0mlx8M/SOEMmBAt2fa9axDndFks
 1wg/y3lkCTMdC9jTQ9QWpHjJSv5iyHrDUqHMd5soXTelKUudzqDiKD1zH9EdWoV4PS/OjRRGIIm
 fBBMHn5wiotuW2Bdemzv/XR5zrTgcMsBK3oRznzfM9LJUg0a7I11saKbP+ZhV7Dgro6+SNCXCy5
 icNK/6B2b7nW7/LhPbtD0xg3ULXnpWokiLObAAhKXpv2dNsqgFlQTDrx7JUcIaLft4DPmVnNlxO
 28BBKHo59TakISQ==
X-Developer-Key: i=wedge009@wedge009.net; a=openpgp;
 fpr=3B4BD879E84E3B180001DC9BD888E2A978631311
X-Endpoint-Received: by B4 Relay for wedge009@wedge009.net/default with
 auth_id=1860
X-Original-From: Wedge009 <wedge009@wedge009.net>
Reply-To: wedge009@wedge009.net
Content-Transfer-Encoding: 7bit

From: Wedge009 <wedge009@wedge009.net>

After power-up the ASUS Xonar U7 MKII (0b05:183c) records silence from
its microphone input, even though the "PCM Capture Source" selector
(UAC2 Selector Unit 20) reports "Mic" via GET_CUR. The device only
starts routing the microphone once it receives an explicit SET_CUR on
the selector.

mixer_ctl_selector_put() skips SET_CUR when the requested value equals
the value read back with GET_CUR, so restoring "Mic" (alsactl restore,
or a sound server selecting the mic port) never reaches the device, and
capture stays silent until the user switches the input to "Line" and
back. The device keeps its state until it loses power, so the problem
shows up after a cold boot, after replugging the device, and on boards
that cut USB power during a warm reboot.

Work around it by reading the current selector value and writing the
other input followed by the original one, both when the mixer is
created and on resume.

Tested on Ubuntu 26.04 with kernel 7.0.0-48 (7.0.14). Without the patch,
a 4-second recording made straight after replugging the device peaks at
-75 dBFS while speaking (silence). After "amixer cset name='PCM Capture
Source' Line" followed by "... Mic" it peaks at about -22 dBFS. With the
patch, capture works straight after cold boots with no manual switching.
It also works after an S3 suspend/resume in which the xHCI controller
lost power ("root hub lost power or was reset") and the device was reset.

The problem was diagnosed, and this patch and change log drafted, with
the help of a LLM coding assistant (Claude Opus 5.5). I reviewed the
code and did all of the hardware testing.

Cc: stable@vger.kernel.org
Signed-off-by: Wedge009 <wedge009@wedge009.net>
---
This addresses a long-standing bug I've had with the Xonar U7 series.
I believe the MkI has the same problem - and solution - but I no longer
have a reliably functional unit to test that with, or confirm the USB ID
and selector layout.

This is my first attempt at submitting a Linux kernel patch. Please be
gentle.
---
 sound/usb/mixer_quirks.c | 55 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 55 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 6ab868182..70f9ef425 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -5205,6 +5205,55 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
 	return 0;
 }
 
+/*
+ * ASUS Xonar U7 MKII
+ *
+ * After power-up the capture source selector (UAC2 Selector Unit 20)
+ * reports "Mic" via GET_CUR, but the device doesn't route the microphone
+ * until it receives an explicit SET_CUR on the selector.  Since
+ * mixer_ctl_selector_put() skips the write when the requested value
+ * equals GET_CUR, restoring "Mic" (eg alsactl restore) is a no-op and
+ * capture stays silent.  Switching to the other input and back works
+ * around it, so do that at init and after resume.
+ */
+#define XONAR_U7MKII_SELECTOR_ID	20
+
+static int snd_xonar_u7mkii_set_selector(struct usb_mixer_interface *mixer,
+					 u8 val)
+{
+	struct snd_usb_audio *chip = mixer->chip;
+
+	return snd_usb_ctl_msg(chip->dev, usb_sndctrlpipe(chip->dev, 0),
+			       UAC2_CS_CUR,
+			       USB_RECIP_INTERFACE | USB_TYPE_CLASS | USB_DIR_OUT,
+			       UAC2_SU_SELECTOR << 8,
+			       snd_usb_ctrl_intf(mixer->hostif) |
+			       (XONAR_U7MKII_SELECTOR_ID << 8),
+			       &val, sizeof(val));
+}
+
+static int snd_xonar_u7mkii_init(struct usb_mixer_interface *mixer)
+{
+	struct snd_usb_audio *chip = mixer->chip;
+	u8 cur = 1;	/* 1 = Mic, 2 = Line */
+	int err;
+
+	err = snd_usb_ctl_msg(chip->dev, usb_rcvctrlpipe(chip->dev, 0),
+			      UAC2_CS_CUR,
+			      USB_RECIP_INTERFACE | USB_TYPE_CLASS | USB_DIR_IN,
+			      UAC2_SU_SELECTOR << 8,
+			      snd_usb_ctrl_intf(mixer->hostif) |
+			      (XONAR_U7MKII_SELECTOR_ID << 8),
+			      &cur, sizeof(cur));
+	if (err < 0 || (cur != 1 && cur != 2))
+		cur = 1;
+
+	err = snd_xonar_u7mkii_set_selector(mixer, cur == 1 ? 2 : 1);
+	if (err < 0)
+		return err;
+	return snd_xonar_u7mkii_set_selector(mixer, cur);
+}
+
 int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 {
 	int err = 0;
@@ -5350,6 +5399,9 @@ int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 	case USB_ID(0x0bda, 0x402e): /* Dell WD19 dock */
 		err = dell_dock_mixer_create(mixer);
 		break;
+	case USB_ID(0x0b05, 0x183c): /* ASUS Xonar U7 MKII */
+		err = snd_xonar_u7mkii_init(mixer);
+		break;
 
 	case USB_ID(0x26ce, 0x0a0b): /* ASRock X870E Taichi (Lite) */
 		err = taichi_es9219_controls_create(mixer);
@@ -5424,6 +5476,9 @@ void snd_usb_mixer_resume_quirk(struct usb_mixer_interface *mixer)
 	case USB_ID(0x0bda, 0x4014): /* Dell WD15 dock */
 		dell_dock_mixer_init(mixer);
 		break;
+	case USB_ID(0x0b05, 0x183c): /* ASUS Xonar U7 MKII */
+		snd_xonar_u7mkii_init(mixer);
+		break;
 	case USB_ID(0x040b, 0x0897): /* Weltrend XiiSound (Redragon H878) */
 		snd_xiisound_init_fu_pins(mixer);
 		break;

---
base-commit: 443056e0eb0c52be46f7a54fc0e436d6cbbde09a
change-id: 20261213-xonar-u7mkii-07ec24d9a5f0

Best regards,
-- 
Wedge009 <wedge009@wedge009.net>


