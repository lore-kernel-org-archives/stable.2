Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351202;
	b=cs+rYodn8olB/T1WZNJu4mP4iRj53a7IqrfxivjdPR6BCb60pymcwOmzxlURMF610X8e
	 +jHnYCwm75oVW4JKVh002GUsQC/n9LdlYinuSuDxQosipGKzAmC1GOIQ0UjYtOtvZZO1q
	 EnnL80Sf+Uv9GbGXW/furqypQc8SuqXRYy4Qk+qIfgFQkxWfvphc/AJuwlfpeRTAUieAY
	 ecwku/a+76v50kf/3243Lw8NNLvCL/qAiyfjNSCSiTVQ7v95c8TzCLTO/ygeC8jdPhgRl
	 8Hkr3+IuAk7dC/AozyWpKASPy4nsRj3qQAJah/kdkqgu39NgMuqJFnmusHDBXcMQ62Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351202;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=CBfUtOs2AgiaP82q7zI1DJR/fZCQhed+S+dggRIDgvM=;
	b=sFXjDRiwq8tc5dPEkOhga6ZApg5/AjJoa/iSRgvPbvqlYZGEpYSz3+FikhJEQlKoUpYi
	 zI13BNBHCCmCVHu28cvERUZPnQ4l686g6TBrjCVWcb1iOvODAhGaAqQtA30RGvEm+iGCU
	 TvGKR88RRsY1IQ6VDwyrMDJ/sP7IVsPzj983vD9eS/HOdafDPkZerpimtLdrKWfZ5jYFX
	 GZ3/S6X5Xh0LLqjm0sSx6mHsSxtdPwPXxpw0Ys/EHUnCUALmJDPPlN3WtZm6LqNUNFEcV
	 PCuPmK73tYZ359ABI2yv6cXxD7yBYV+wZCJ4NtN2E1fj/dj99RdbQu/ef76SIx8ZTvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vincentlarkin.com;
	spf=pass smtp.mailfrom=vincentlarkin.com;
	dkim=pass header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=WJOB+D71;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=uN2JDP+n;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF078606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF078606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vincentlarkin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vincentlarkin.com header.i=@vincentlarkin.com header.a=rsa-sha256 header.s=purelymail2 header.b=WJOB+D71;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=uN2JDP+n
DKIM-Signature: a=rsa-sha256; b=WJOB+D716Dacxx0N9yyO1Db8JOIfphBDaud7NHKC79nXz7wmMrDXgLhO4hdHi72bdO54vV/YIKL25sD9hthZoSR/x4m1uCZnXcl2px2PpF8wjAvf1j4hA0+caFR6HwsK6ej+XppmAG/cUqMITIFjJnmflbZDg8LSGOCJ4nuXPk07JdxPGQCByP/5dzLcStEE+lDcOCFTpBFevjD+JYQ/T5IkKQLDe8PxLgqZbkkJXQ3Q0a8FkTJHOQe0uoKQTEJaiYSEMcXFw3xzSrCrqhshW0Ix0bZp8OIUgvbeI+TlbplaCuF7UxuTXgF21Xw8vrZL+s3SfC8ru0fbcxuOVvhmOA==; s=purelymail2; d=vincentlarkin.com; v=1; bh=vQZ5SKBVW4QBnd+MhkBW1YJK0Ql6a4/yG2miSZ1kdxs=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=uN2JDP+niDSkwfHbX6DVAYFci6jZoCnxoBKfMwLXSJELe3Jk3GmDcXuLNvfdLAiXBdOAHDXAe3xIncxSpibGNAfwjRmK/RYV0MyZidd+IKm8l0yKMczAMN5NYlKzr5amxkRPCmBzLHVhFVoPnSWmGGyB9nLHvD/aKyJ1Dqd9Xhc59GfymlH9okQacUJ6mncIz1eFh0wCa0PqFAw27QnA7UvCDqIz0k64hNfKuKyxQnvJpWAO/R+uihWVJbI3eFQIHAugG2AyTxgjktBDRdyLWTdFbU1ZpL/txlHfVsN1sYbZtkOQi/xn1tMWl2ev+dBHEBzmzC2GvqjIgRobLQ59kg==; s=purelymail2; d=purelymail.com; v=1; bh=vQZ5SKBVW4QBnd+MhkBW1YJK0Ql6a4/yG2miSZ1kdxs=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 378115:29859:null:purelymail
X-Pm-Original-To: stable@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1082298841;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 15 Dec 2026 16:13:14 +0000 (UTC)
From: Vincent Larkin <vincent@vincentlarkin.com>
To: stable@vger.kernel.org
Cc: Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3.y] ALSA: usb-audio: Add quirk flags for NexiGo HelloCam Lite webcam
Date: Tue, 15 Dec 2026 10:12:57 -0600
Message-ID: <20261215161257.22889-1-vincent@vincentlarkin.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <2026121550-eggshell-ditto-8757@gregkh>
References: <2026121550-eggshell-ditto-8757@gregkh>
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
[ Context adjusted: the MOONDROP DAWN PRO2 (35d8:011d) entry that
  follows in mainline is not present in 7.3.y ]
Signed-off-by: Vincent Larkin <vincent@vincentlarkin.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index ee08b4dfb..a3e6415aa 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2571,6 +2571,8 @@ static const struct usb_audio_quirk_flags_table quirk=
_flags_table[] =3D {
 =09=09   QUIRK_FLAG_MIXER_PLAYBACK_MIN_MUTE),
 =09DEVICE_FLG(0x3443, 0x930d, /* NexiGo N930W 60fps Webcam */
 =09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
+=09DEVICE_FLG(0x3443, 0xe972, /* NexiGo HelloCam Lite */
+=09=09   QUIRK_FLAG_GET_SAMPLE_RATE | QUIRK_FLAG_MIC_RES_16),
 =09DEVICE_FLG(0x36f9, 0xc009, /* XIBERIA K03S */
 =09=09   QUIRK_FLAG_FORCE_IFACE_RESET | QUIRK_FLAG_IFACE_DELAY),
 =09DEVICE_FLG(0x3c20, 0x3d21, /* AB13X USB Audio */
--=20
2.56.1

