Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614689;
	b=kyfwFRPrdePzCKXfPXtlLBrTONbXjVR2YrlMyZkQmU4OL27HTQWZDgOMRGg8FGdecl8q
	 6U2nX16yMLNon/KyM9xTsnaBLfyKFO2UMKnDNuAZ/VfVnoUg8qJ4eeA2EJyT7fQjaCzfW
	 aXRj1umu4NSv+IPo/aalv8y6E9Pl9prAGkrfGV3NglbUxkmijQl5j3esNek0ws/QlBKaQ
	 YApRi/guOrzy/NV4ArBTJOggodKILNZ/gVhHor5ZBF0JvIfdEXL7IdOcRsI2zNFqglQTA
	 /m8a6SSM9SV+Sd512IuhtZPp3R51cS9NLHmyc/aitMt1ZlYRkpwXtoetFxfOg1I6WUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614689;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z+6k/Jujyp6YUGlhrE48PGtul2psm+KWF5amzG0QdoQ=;
	b=HtE8s0w/nv/jDjyLRs6WYKm58WQpEA2aY6xLlmsEecNBBpHaxQWNmqwplWR378IQi3Tj
	 VgwG/iBsCmXZcmyU0895CACw5KfkYaUndD/dyFcHPEZrcyJw4ZMQ1vLTIFacrrlL04LJM
	 MRqqTnZtGS6kOw41N+fssIG1nejgcz3cssaU2I1gi3q0Mel28ebuLjGMhjhRbiPB8zEXl
	 n6RWAnSeVjhvSudNVhGL0/o/3q4LI7S1naseInzi667hFqqdWwSs1MzZnwy4pZfTapRZT
	 OgHW4uPIak1IKMXdWXqES9Wz5lpbtBko+AKkbEdUvrw7kimGyrSOfXFWA6Btf2jaT8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbJ3hyAx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD3F6606A687;
	Wed, 30 Dec 2026 07:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CbJ3hyAx
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798614689;
	b=hUYiqp12PafkveISUmz3j0wfkOoJB0vpQvE206DiEzQMkxvoankM4k14sc9LscmforW1
	 LlCusOUrPmGRpkS7aPNbCAlPxMv062QG4dQMT+TIXiSXpGMes42cZnXJVeRJH3BNm7CS0
	 C6AciZRsrPHyDOw/BR4QNz0S+LaoIWDsXqbwlcV6BC5aBP+7zB2VaMXn0NUvcQ1uAESdd
	 H+UXy800v+8W87alI7rd9mqr/LVPPUJmBdtOEgXv2vO+9m3LxRTdPmwMMC3OdqbHZNd8k
	 9PzICldtKwi5tre7P+FOoOyyJrBUUQe4PvRY0rm+84RqZFL34jc83JDlOcfMcjiaWXw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798614689;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=z+6k/Jujyp6YUGlhrE48PGtul2psm+KWF5amzG0QdoQ=;
	b=VhFWM4R0AClpqjFg+PGWJ8WPIVUmqt42VG1+rWIiWVXx9x8kiu3JXew239dlv7Cobd2r
	 lbhDU3l8FY1fwGnwQdmC2/g7HrflZl2NrYashG//h6ZBWSscKLwhtCnZx5HxGFHMHj5o8
	 D7jaZ47qz4wDBIUyur4UhCPu9yJYzxpgL3oQ6/675Y//57xPeQr4Y0x+1hTl0olyt06p6
	 DQw2XvT10/1NnJj7lmTcX21jE5izvK0d1AZTDduy+rDXbMhj6BWxfjBCOGPbOBvIWwULV
	 6+1nJZdXFEa0++4dDajhWkrSxQ3WNIuetlp0Jd/AX7tnqZTfdvE8VZyfHAmpmRzniww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 04D3A1F000DA;
	Wed, 30 Dec 2026 07:11:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614689;
	bh=z+6k/Jujyp6YUGlhrE48PGtul2psm+KWF5amzG0QdoQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CbJ3hyAxzqOPKS3yrJ83FWqnIV7SWQn1y/H4Cfqm+3RhbXDXrUTL3c6R0kbybrkyM
	 XnEbNXIFWWFarn/k6U6My0qq/utuMFoSr8TD1HKKjkuUTGlw8FnUdBX3wlhThvtbGZ
	 7RRq7u6mTJZn3f243w6n9Ieyuqp/FbOB8dlWyE90mbt3DCgAJYNp0uTpOd9zDWtDsF
	 GNGeU+huy4wCAvP9XT6k/8gHrVoRIBjEFvC+Hnh7YXtSNeC3tSMWi81dIF0/uUMx/k
	 TeC8WaMeFDM5iSufIMXuzGJW76oftyE16j+aDc0aNRnuC/KpW9NtX/D24Q/9HiPQKp
	 9TbZgczggWn4g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8393D58A23;
	Wed, 30 Dec 2026 07:11:28 +0000 (UTC)
From: Yongzhen Ren via B4 Relay <devnull+yongzhen.ren.0423.gmail.com@kernel.org>
Date: Wed, 30 Dec 2026 02:11:25 -0500
Subject: [PATCH 1/2] ALSA: usb-audio: Add CTL_MSG_DELAY_1M quirk for
 ThinkPad TBT3 Dock Gen 2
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
Message-Id: <20261230-lenovo-tbt3-dock-gen2-v1-1-92ace57bc860@gmail.com>
References: <20261230-lenovo-tbt3-dock-gen2-v1-0-92ace57bc860@gmail.com>
In-Reply-To: <20261230-lenovo-tbt3-dock-gen2-v1-0-92ace57bc860@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Yongzhen Ren <yongzhen.ren.0423@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798614688; l=1996;
 i=yongzhen.ren.0423@gmail.com; s=20261228; h=from:subject:message-id;
 bh=uQ6h7ivKSPpgBqvmc41fIm8TjTeewpNDNBt6CBIlPZE=;
 b=cNeP2ltITp7BUSxeQPvfTRdkdNF8ZAcfH76vL1KQ8BBsop4noNcrzkm0Fp38cj872ahKrR4Cd
 URhucHrN9cuChh8sorqb0cUh7HZ0VynbAjnPSqpR9bmr3CceQdtTGfR
X-Developer-Key: i=yongzhen.ren.0423@gmail.com; a=ed25519;
 pk=CRKAQZmSd7CkvlmfBRdisfFN44IjL3u1USea610e/V8=
X-Endpoint-Received: by B4 Relay for yongzhen.ren.0423@gmail.com/20261228
 with auth_id=2031
X-Original-From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
Reply-To: yongzhen.ren.0423@gmail.com
Content-Transfer-Encoding: 7bit

From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>

Lenovo ThinkPad Thunderbolt 3 Dock Gen 2 (USB audio 17ef:30cf,
"ThinkPad Thunderbolt 3 Dock USB Audio", bcdDevice 0.95) intermittently
STALLs (-32 / -EPIPE) on back-to-back UAC2 class control requests,
producing kernel warnings during probe and playback rate/format changes:

  usb ...: 37:0: failed to get current value for ch 0 (-32)
  usb ...: 2:1: cannot get freq (v2/v3): err -32
  usb ...: 2:2: cannot get freq (v2/v3): err -32

Direct usbdevfs probing confirms the firmware implements GET_CUR on
Clock 39/40 and Unit 37, but needs a brief delay between consecutive
class control requests to respond cleanly.

Add QUIRK_FLAG_CTL_MSG_DELAY_1M for 17ef:30cf. CTL_MSG_DELAY_5M works
equally well; 1M is the smallest effective delay. IFACE_DELAY alone does
not help, as the probe-time mixer reads still fail.

Tested on Linux 7.0.0: without the quirk, 5 USB re-authorizations and 50
rate/altsetting switches produced 39 "cannot get freq (-32)" and 4/5
"37:0 (-32)" errors. With the quirk built into snd-usb-audio, 20 USB
re-authorizations, 500 rate/altsetting switches, and a suspend/resume
cycle (+ 25 post-resume switches and playback) all completed with 0
errors.

Cc: stable@vger.kernel.org
Signed-off-by: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
---
 sound/usb/quirks.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/sound/usb/quirks.c b/sound/usb/quirks.c
index c6dbe5457..992c62bc1 100644
--- a/sound/usb/quirks.c
+++ b/sound/usb/quirks.c
@@ -2767,6 +2767,8 @@ static const struct usb_audio_quirk_flags_table quirk_flags_table[] = {
 		   QUIRK_FLAG_DISABLE_AUTOSUSPEND),
 	DEVICE_FLG(0x17ef, 0x3083, /* Lenovo TBT3 dock */
 		   QUIRK_FLAG_GET_SAMPLE_RATE),
+	DEVICE_FLG(0x17ef, 0x30cf, /* Lenovo ThinkPad TBT3 Dock Gen 2 */
+		   QUIRK_FLAG_CTL_MSG_DELAY_1M),
 	DEVICE_FLG(0x1852, 0x5062, /* Luxman D-08u */
 		   QUIRK_FLAG_ITF_USB_DSD_DAC | QUIRK_FLAG_CTL_MSG_DELAY),
 	DEVICE_FLG(0x1852, 0x5065, /* Luxman DA-06 */

-- 
2.53.0


