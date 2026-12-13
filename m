Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797165917;
	b=tJuVYWHpNEhRBY9KAdL/T4x3ufHEvLITJQeLR4TCqgx7KE5gvoZrGt4oEDIJd7Ep1D4k
	 +6mHf+NE//hzkL9d/+ypb3j5b0MoPIe3hlLyKQMZnEtZJH2NHHjMt/htAQQhplQJXTHUe
	 Ct0nCqbIJtdFGsRiMhaEDnR3sFSLxXBlCfmcdtTSmyFJyqjUaIEFmwLPaP2jspa//AD+6
	 XedA960H2B9+/MOSd/ToIFTf/ITb5wz8fw8PMRdjnPjj6Pa1l78ySG9drQKIqS0w04nMA
	 yL4vAzY/i0gSus57xSDNnMVRr4UAj8bO/+WJqSq4/Vh/5hUVEsPuZcRvL0R+o3kWVsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797165917;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=mlrhy+Zerbi4KgMPza6/wAfugHEfmlDkpPwPfaZdK4k=;
	b=VXpAY/tc+IRzgeLcqGhjpsK1M7w7YG6h0H/h+IL8ksrN/DRnivmbIe4JnSCFqLjsVrPY
	 Bhlx03RETLQzxlyShGiBLoaotXqUAtv+TxuR2yLx6xQF068Ed0LcLou9AJFPsvKB3rBKB
	 km+noZ4yZjw5paY9f6BdRt9LCNMw/8BpleHFCJDJ3JHlaOI+/5AuTBrDEehVg/xtPcKoP
	 dZqqW83PR1Uvqlsmfyj8O8x2lkIFhGhGJkgPs+5mc1C6/citwm6YKGJDtH27Ud8SsoyGI
	 RE6gY39pprRnZfnWZdkYioO9R3hF+p7cAEWKbkp4xxCq307reIol94V65I3VcYw+2cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUz9KqyA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A973606A327;
	Sun, 13 Dec 2026 12:45:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fUz9KqyA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797165917;
	b=R2+NcE77siMp8JDunjsIfY4y1Tvq4pCHyZ+2RKf7EeVTQiucZ45s+cizNd/f1McBi1r2
	 fK8FL5PkKgF0wbeyTX2Ti3fzC0klKfLeGtxY5vzRf2RWx/DrbenpMg/iXcHmHwKnLLoeW
	 bRHHiOGsaLFFJIwgxrJtX2R9r1JEax+bB+ntFrvRAzRJ+q8srsxlVWgil8Mnyfw5jXZib
	 uRxr6/XRFHBaYb5zeLRAhdXsFz7hy1gG57U6tlAU98/ITEtqm5yxx6pSAzMvod7FnxcL7
	 zTRFP/2PAQbxL509/Co27RoMG59iQgHd+l74GmPjf/3Qh/qDmp22dqAwI/y2VogdHjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797165917;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=mlrhy+Zerbi4KgMPza6/wAfugHEfmlDkpPwPfaZdK4k=;
	b=2HBHGHfQjNUUyTi8/C41YyqwyM8pzjrfjm1zxMuebbj4uqe/hMxm87Pu9QUvh8xS4jLk
	 ubahPnsovUtJkPesDoBOvf0R4CgXZRYfBr7i3ziaI4aC4ttrFeE27VZrhUKetZcecJX6b
	 59LhHA3uvNRwPbX1H7BIbTC/Nbf7jCQ992wH1cx4ucE1XWaXsyinDRjp6vrB/NAcD9eka
	 Q6hg2zPv4w17tSNcuZ5EH5ZtyzpYuZYAqgv5zuvv4aXYoLkHSG0wULmaR2x6tKrx1JE+v
	 CDb68v9aTiZ00JdAGqVEXpXOBkdH6IdGeJLvfBaCN9Zw049hdbIEefDAztjA1vokVaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EF3E1F00936;
	Sun, 13 Dec 2026 12:45:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797165917;
	bh=mlrhy+Zerbi4KgMPza6/wAfugHEfmlDkpPwPfaZdK4k=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=fUz9KqyAIk76Rejf1MHYwtGuPioNBKX7ljMW6KnC0WnOUUHHiA6GUvXihnxKGtZsk
	 uV9bSpmrN5mAJ5C4ncXF5nPlvb5/tRaKVbnJhlDnmSWgrcJzlshXeirtuca/4Z/n+M
	 8fMlowNjm6N4AYPGsM0sMkvR7XhZVTvu1MODD8nFdpiqm6EFCF3y5iCBPaNMXxnlbR
	 OimoIDTIc9PruWbv1hRv7EExdcFDe6mz1HRanx4iwulfcEt0QPcZ28Sqm0jZb9WusC
	 0YgPTHA1ITb+8Qfozn25fmIxn9HOSqlAGF+73fp+Ei+JlQoa9z8+l8szPatoOh/Gr8
	 4fHXLrr2Y5Utw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AEE9E534AD;
	Sun, 13 Dec 2026 12:45:15 +0000 (UTC)
From: Wedge009 via B4 Relay <devnull+wedge009.wedge009.net@kernel.org>
Date: Sun, 13 Dec 2026 23:45:01 +1100
Subject: [PATCH v2] ALSA: usb-audio: Add capture selector quirk for ASUS
 Xonar U7 MKII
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
Message-Id: <20261213-xonar-u7mkii-v2-1-7fe5ee55f743@wedge009.net>
X-B4-Tracking: v=1; b=H4sIAEyTHmsC/3XMSw7CIBSF4a00dywGsA9x5D5MBwi37Y0RGqhY0
 7B3sXOH/0nOt0HEQBjhUm0QMFEk70rIQwVm0m5ERrY0SC5bIcWJrd7pwF7d80HEeIdG1lbpZuB
 QLnPAgdadu/WlJ4qLD59dT+K3/oGSYIIVRhnZNvXdnq9vtCNyro4OF+hzzl+Kis+/qwAAAA==
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, stable@vger.kernel.org, 
 Wedge009 <wedge009@wedge009.net>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6455;
 i=wedge009@wedge009.net; h=from:subject:message-id;
 bh=p3TMEqFxJRxbYfwm8atO6xNm7MXVitwfGyBEh6mpVnE=;
 b=owEBbQKS/ZANAwAKAdiI4ql4YxMRAcsmYgBrHpNa1r9p5Oy5h5GmrkUeaCmQVZAkLg751YYCk
 fv0UBVzgEyJAjMEAAEKAB0WIQQ7S9h56E47GAAB3JvYiOKpeGMTEQUCax6TWgAKCRDYiOKpeGMT
 ETLYD/0TpGDuFVBjWPTngIvVITsbqHa+bdPWVB8jyLBCTJkee91PQW8EOeD8rgfPmPGIIvtnbJ4
 4UUG76wKgroqS2207he5BmIuwafdQ/xuN3ozocdIgde9o67BBbKUV6LSMkpksRhR967cKaCzIlj
 beYGFAJ0DCXN3Ks4TrLVynfqP+/0HQJ46jvIeudH31/RxpGhEIi74cfhvdT9R7TEZfwx00Z7TwW
 taK96IhrDVOJ5lM9XyZNzOM7Pwan4R9BcZCTYC5ar/e3cH8oCdBKoWsgx8S0qSSRCwJvphL4K/F
 6APt0XcG5JdZ9KmWr2cIY/lXZxImAMsrgh41ZhVTpgsIo+Maiu8UU4Xu8EVT/4qCBfdcuNYtzcg
 WYyikLVmHbmfIKf7cAl3SXyWGJ2jFo9KnBtmxtKc/hjNjM78PKp1yRi5canaM418uUt66KjjCYh
 D5pKGmQtQBpA74bPilo1RkY37xlWAhMiKhBeht33fo9E6PXvBdEa2NPsxyyYxwpkAZq7uwYgahD
 auBAgHnsVjedGwMkbczquMKiEDlc+r4sGzPri3dw6jvx89ytovc3JvCU+M6e9NzpollosbSCp+D
 cpWht6w4P9c8kayQ4KlVuolVnoGu+pbf+GXXSB6RGfq7Xi/s8pT9QVxP21/J3SIn0IVoInQ69HY
 lHNJGwtV4jbz/bw==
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

The sashiko-bot review also pointed out that a run-time resume can race
with a concurrent capture source change. I have only tested system
suspend/resume, and USB auto-suspend is off for this device by default.
Would you prefer the toggle to be limited to system resume?

This is my first attempt at submitting a Linux kernel patch. Please be
gentle.
---
Changes in v2:
- Don't fail the probe if the selector can't be read or written;
  warn instead, and skip the quirk unless the mixer is UAC2 and
  unit 20 was found (sashiko review)
- Link to v1: https://lore.kernel.org/r/20261213-xonar-u7mkii-v1-1-9a59c2654bd8@wedge009.net
---
 sound/usb/mixer_quirks.c | 75 ++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 75 insertions(+)

diff --git a/sound/usb/mixer_quirks.c b/sound/usb/mixer_quirks.c
index 6ab868182..c219cf7a2 100644
--- a/sound/usb/mixer_quirks.c
+++ b/sound/usb/mixer_quirks.c
@@ -5205,6 +5205,75 @@ static int snd_gsx1000_controls_create(struct usb_mixer_interface *mixer)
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
+ * around it, so do that at init and after resume.  A failure here only
+ * affects capture routing, so warn and carry on rather than failing the
+ * probe.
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
+static void snd_xonar_u7mkii_init(struct usb_mixer_interface *mixer)
+{
+	struct snd_usb_audio *chip = mixer->chip;
+	u8 cur = 0;	/* 1 = Mic, 2 = Line */
+	int err;
+
+	/* Only touch the selector if the driver found it as expected */
+	if (mixer->protocol != UAC_VERSION_2 ||
+	    !mixer->id_elems[XONAR_U7MKII_SELECTOR_ID])
+		return;
+
+	err = snd_usb_ctl_msg(chip->dev, usb_rcvctrlpipe(chip->dev, 0),
+			      UAC2_CS_CUR,
+			      USB_RECIP_INTERFACE | USB_TYPE_CLASS | USB_DIR_IN,
+			      UAC2_SU_SELECTOR << 8,
+			      snd_usb_ctrl_intf(mixer->hostif) |
+			      (XONAR_U7MKII_SELECTOR_ID << 8),
+			      &cur, sizeof(cur));
+	if (err < 0) {
+		usb_audio_warn(chip,
+			       "Xonar U7 MKII: cannot read capture source: %d\n",
+			       err);
+		return;
+	}
+	if (cur != 1 && cur != 2) {
+		usb_audio_warn(chip,
+			       "Xonar U7 MKII: unexpected capture source %u\n",
+			       cur);
+		return;
+	}
+
+	err = snd_xonar_u7mkii_set_selector(mixer, cur == 1 ? 2 : 1);
+	if (err >= 0)
+		err = snd_xonar_u7mkii_set_selector(mixer, cur);
+	if (err < 0)
+		usb_audio_warn(chip,
+			       "Xonar U7 MKII: cannot set capture source: %d\n",
+			       err);
+}
+
 int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 {
 	int err = 0;
@@ -5350,6 +5419,9 @@ int snd_usb_mixer_apply_create_quirk(struct usb_mixer_interface *mixer)
 	case USB_ID(0x0bda, 0x402e): /* Dell WD19 dock */
 		err = dell_dock_mixer_create(mixer);
 		break;
+	case USB_ID(0x0b05, 0x183c): /* ASUS Xonar U7 MKII */
+		snd_xonar_u7mkii_init(mixer);
+		break;
 
 	case USB_ID(0x26ce, 0x0a0b): /* ASRock X870E Taichi (Lite) */
 		err = taichi_es9219_controls_create(mixer);
@@ -5424,6 +5496,9 @@ void snd_usb_mixer_resume_quirk(struct usb_mixer_interface *mixer)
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


