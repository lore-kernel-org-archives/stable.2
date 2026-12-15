Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351246;
	b=RKQbd0WwT9Pcv2XcuqLCVF6TmXJM8XxqSjoeWSzG289UN7G+Ef/YzxBvcfP3ctc/o4HE
	 S7o5BYNlK0j1SiIoqC55+Ezmzbc5vbWdvFciukzf6p3VJgmcZtv7k5dXAKejIBhTUagDW
	 3ei2MykzC7xkuytoydMiJglC5TYldukQQ3z3vgXTd/37apXui75AgzUgomPbswr4nv3HH
	 ifzLhVBYAl/BkayBCYKTrqtV1KacGTjGnZxKVnlsEyFw2G3TUuEJZedrPxv1jXb+w1MyT
	 +7ouOiFSevs+te8r3n2DCSjhpwf8RRZmlAyEKNbUMHjF9L4nR430DJcE+NKCdN1f2nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351246;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=w2fVZ6CGbNFZnCkNrHlRlBx18TtIewhkgsi3e+EZIkg=;
	b=e0cVugIVl4Mzp7RUBmrFEWConm6GnpMeI0od9RNuByPfrO/cHbCTvi4LugwrHb3XMXnS
	 T/ZdGV25zxf7Xo3SQv8TdvHX1/XyOi8y0WITtk1pMjLz8dFbniApCJMwY98x5ydZrzK9o
	 kZ7Djb8FEnbDDWym+X1cQfl7DDb+cOxGTP2aFsbDaJRXcTFJCiG8QXEx35TjRI/iU5JpG
	 IViymN2au6O0hcCy4YWBzkKLedZ8XbZq9PyJSvDSDRXs8xT9idxFgu39zi+WJHfoWrLfc
	 VlnS7AWJWwC88va+TYVcIH/nd+UPnWCJZegRRXnZq6qvyDDAgaxl42130N5j6BdOiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vincentlarkin.com;
	spf=pass smtp.mailfrom=vincentlarkin.com;
	dkim=pass header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=v4UQgzgY;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=TlPyDHS+;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B306A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B306A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=v4UQgzgY;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=TlPyDHS+
DKIM-Signature: a=rsa-sha256; b=v4UQgzgY4Su3NM4ESCBRcU3puq7cyorJmEPmWer5BRp7XZuyEcElOUcmJc+6Sn3tgQeMR8mOyauTYGqKFf7kotJVdW1Y1gmo/hANQNSZV6sV8ogfmXnO3bHy2k2LaosxMZ7Z7jBUISXiuFmuhfsJN6ZA3EtW5BuCE+vGHpI5dCcAU2vZXKbfZhJLEOYFbrp6a9CTlal0AvC0K0JLOCZ1DDfrv7Cl7J6iNM/1CkpuvItj2iH6lQJVJF92o/8BWv2vuYB4/eZ0aWFr1L4/7FldNRr8CueNt90blNtuuQGfEa6mysHE06yGMagRKqJbiSUHanjDzqnRwdSAku3SFUJvdA==; s=purelymail2; d=vincentlarkin.com; v=1; bh=yDwDByIxER7A9ks9hBC8HzY/ASZym4GPIxMeWEat+bM=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=TlPyDHS+tmTB+nv1mt7pIcyLaixp4qGDbAOvkBPuCWo4PiBnUnTLHDQ5taDclPa92PViWClB3QMB0cJGP7voaNSgJCDWYXph0pbSLJz/RSjUiB4DEgyRShbGoSRq09EAHvpQ6D8Dq2VtPBJBmo2Wl033i5D5EDhthjxIFhjmgeywhfKu7V3vVmSMHsIShZBx6laYD6UhHkKTl1MnX7b81T6RGs4t3NFQIn8gaqrElolCyixg+Mqv1B8u/r7tAMjmWpApYXkoR7X2j0FJev/xp77N+FlOVQGjEbQq28HxXZrMEIo3+OwzKpFNg/ND2E1Atxh157FR5KGfHQf13EUr3w==; s=purelymail2; d=purelymail.com; v=1; bh=yDwDByIxER7A9ks9hBC8HzY/ASZym4GPIxMeWEat+bM=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 378115:29859:null:purelymail
X-Pm-Original-To: stable@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1422892390;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 15 Dec 2026 16:14:00 +0000 (UTC)
From: Vincent Larkin <vincent@vincentlarkin.com>
To: stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18.y] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
Date: Tue, 15 Dec 2026 10:13:50 -0600
Message-ID: <20261215161350.22942-1-vincent@vincentlarkin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121550-remake-discount-1e4d@gregkh>
References: <2026121550-remake-discount-1e4d@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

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
Link: https://patch.msgid.link/20261129025538.1177602-1-vincent@vincentlark=
in.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
(cherry picked from commit 052a737e3ac2ec487f8e85b08f973779354b34fe)
[ Context adjusted: the neighboring N930W (3443:930d) and MOONDROP
  DAWN PRO2 (35d8:011d) entries are not present in 6.18.y; the new
  entry is placed in vendor ID order ]
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index 139efeb95..2c2471016 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2415,6 +2415,8 @@ static const struct usb_audio_quirk_flags_table quirk=
_flags_table[] =3D {
 =09=09   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 =09DEVICE_FLG(0x339b, 0x3a07, /* Synaptics HONOR USB-C HEADSET */
 =09=09   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
+=09DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+=09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 =09DEVICE_FLG(0x413c, 0xa506, /* Dell AE515 sound bar */
 =09=09   QUIRK_FLAG_GET_SAMPLE_RATE),
 =09DEVICE_FLG(0x534d, 0x0021, /* MacroSilicon MS2100/MS2106 */
--=20
2.56.1

