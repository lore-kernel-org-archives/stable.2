Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798614689;
	b=0iQcMogEznVh1i83fj9/HFCqeKK6DiVHpkF42XB0xBximF2dLy/nq3VuZrkYZyyhKPV8
	 HM1WW8VvQ1XN02EpTwTvG06HTb0d57NVL4E4vWWmUixCa102sgdT53L319zlUTahTcNLj
	 jj5TJablGSoPe7tal93xAN/linGTbLUGp0jIgaac837vZatIK38u49636EszbfAmAZ0OJ
	 TUeLNfbkQR77ilEc+nmL3FNhD+XSvVQ/Hhl7cdFFe/QtvwEi7y8EZrYxJ1ZQQ9tbcYBOA
	 WLOZlccz5XnhGYcBdj1AEmkfK6bXPiQzzVNfu6uaH4qW6xE+OwNiIdx7dF4TqCg7vKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614689;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=tAx6JFgmgeca3K0AuyV8WRgYwM2pCO9YAVk69ubLH1c=;
	b=QlEDb5YTl8AIkC/r0so2jhV2l7kh7r4qRUlfTv1Gok/T9pUlV1LXy8RrZ2qfvRtBtpAS
	 dU4T5/wri2OILNjjCkh1RjExm9V1nuPgP05ruyu5TwxHUPDzk1NoO+LE7FLojrvyVFKwJ
	 qcf0L/vLEVHKw2Xa4VXr4R4UlZ11VBhVIXbW0A//+6SNuKSt/7D9PN4V57UDDaJxWEIKX
	 iH9qjv0O2MC593JPvMM4MtlO5hNkcPhZAogfYX7aBn9SVeZ8PDNc9OYi6+dGXORHn+kwb
	 DAEsSeeQi3wMnm7fGQxl/x6nQmRz+0rNL1XaYTMWE/74tHmuKgPnsVXVn5ak1Gzw9EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ+GeAfu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5AE606A689;
	Wed, 30 Dec 2026 07:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ+GeAfu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798614689;
	b=Z4lxGGFJE1OWs5oTygdcvIF6cxEivLioamDWx1WA6zEyN246UJIipatDJbhuVYznVWqo
	 ujsUj+uDKbWuS25tjkCQKfoHf1S7cJVYXHWJCA5ADA0hiMoMAJkwEQJwZtBmYfLkrALs8
	 nD1sYuVQoP9nNjQWqmUN4XIlGAc1sc2kWBCpeNhV7C81tzuNeXLuloCq7WhTUuGbg551+
	 4Y0Bnt2o9DIwKUt5qkjuf0JEEEzZGr5HuCPJNu5K6kK4817X26etb6u+HgHCtaE22Mv2u
	 +JCjDOMLeA+asV1WgYUGewaXZ83H7OVSTx2ZIhD3Mh2xNqoxN66J2V3WEQeQd27yWYQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798614689;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=tAx6JFgmgeca3K0AuyV8WRgYwM2pCO9YAVk69ubLH1c=;
	b=MMSoaf7dqsvTi7rMvkY3Z8MlehHHT5HGQL86dnK37GqdcboFoajDfRnHpVB8jah1Gzlk
	 7fDp695zJVPEu82UZX/odoJB1pM7ickRsp+9Kuu4ua+V0hj2qu8wmfRNk3OJx/2+tXQpx
	 DuAu7KTIHDvqWJgm0O/MjyLSA93VSAN/AHNbCX5IMvGE/CjI9wtKuDezZcc5Tye+KaK36
	 V6zYE0BqiArFcSwzLyBW5KglaNZYmy+DxSeo18xsO/7qz+K8jANB4ygHrj6v1ZYG7cX+I
	 8dRQ4RAbZiOOFqg558vOCj3KaLYg7InznbISDth4CP9HRWbKlo7SkWEh+IWJoOHcXoQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D2D291F000D9;
	Wed, 30 Dec 2026 07:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798614689;
	bh=tAx6JFgmgeca3K0AuyV8WRgYwM2pCO9YAVk69ubLH1c=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kJ+GeAfucs2WokGhWjrtiHk+Q7I1rFZg5ojWepCgTROtmH8+HbVH2Jv02jYimQ94b
	 J05PESD9mHYKrUIJd9OU6PE/d9z60Mp6zzu8fIaaY7c2gbhKjJDVb/2hpYedOKjPlF
	 EZEhTXZBIxvklJckzarcgPhseBPY/k5af8gVevIFf9MUY7eGYCson/0IMpJvIMtUth
	 oAgo28nTv2/6WeQmpUL8RfHQdXYlUq8YUL9q6wau0qokU5wJw4vqJx49gY4vp5TUY2
	 nuRVOgRndGSLvX8D3TG4a7VkPkGioMfu0BjPeiRtziC+SQUE7Dte16m7Z93J70HoN5
	 kj5Fruwxi7GRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3FE4958A24;
	Wed, 30 Dec 2026 07:11:28 +0000 (UTC)
From: Yongzhen Ren via B4 Relay <devnull+yongzhen.ren.0423.gmail.com@kernel.org>
Subject: [PATCH 0/2] ALSA: usb-audio: Fixes for Lenovo ThinkPad TBT3 Dock
 Gen 2
Date: Wed, 30 Dec 2026 02:11:24 -0500
Message-Id: <20261230-lenovo-tbt3-dock-gen2-v1-0-92ace57bc860@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MTQqAIBBA4avIrBvwJ6K6SrSwnGooNDQkiO6et
 PwW7z2QKDIl6MUDkTInDr5AVQLmzfqVkF0xaKkbpY3Eg3zIAa/pMujCvONKXmM9WdlZ1VjZ1lD
 aM9LC9/8dxvf9AO2MvBJnAAAA
X-Change-ID: 20261230-lenovo-tbt3-dock-gen2-4ba09a16a084
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org, Yongzhen Ren <yongzhen.ren.0423@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798614688; l=3292;
 i=yongzhen.ren.0423@gmail.com; s=20261228; h=from:subject:message-id;
 bh=dEmqFoKjGM7cnLLGQXDeOcuro4w5fMyKi0TZ1gF37Do=;
 b=GneFvqojwR4MbHdcL10ciN/zLprDcrOe4xVW/xaNuLoodYvRSsZpzf/ZKIGaaed5Oh0+LkpM8
 SgEwYEstoqKBLx53bX0zMyoGeeHUvzbK+mLKyc1f7lCbhskGVcTlunN
X-Developer-Key: i=yongzhen.ren.0423@gmail.com; a=ed25519;
 pk=CRKAQZmSd7CkvlmfBRdisfFN44IjL3u1USea610e/V8=
X-Endpoint-Received: by B4 Relay for yongzhen.ren.0423@gmail.com/20261228
 with auth_id=2031
X-Original-From: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
Reply-To: yongzhen.ren.0423@gmail.com

This two-patch series fixes two firmware quirks on the Lenovo ThinkPad
Thunderbolt 3 Dock Gen 2 USB audio interface (17ef:30cf,
"ThinkPad Thunderbolt 3 Dock USB Audio", Full-Speed UAC 2.0), tested on
the latest dock firmware 3.1.82 (CX20985 audio firmware 04-0E-95,
bcdDevice 0.95):

1. Back-to-back class control requests intermittently STALL with -32
   (-EPIPE), causing probe-time mixer reads ("37:0: failed to get
   current value for ch 0 (-32)") and runtime clock queries
   ("cannot get freq (v2/v3): err -32") to fail. Adding
   QUIRK_FLAG_CTL_MSG_DELAY_1M eliminates both errors cleanly.

2. Playback Clock 40's UAC2_CS_RANGE appends two 16-bit truncated rates
   (30464 and 60928 Hz, from 96000 and 192000 Hz) that output complete
   silence and break 96 kHz fallback negotiation. Filtering those two
   rates in parse_uac2_sample_rate_range() restricts playback to the
   working 8000..48000 Hz range (matching Windows 11 usbaudio2.sys
   10.0.26100.10248 on the same dock).

Verified on real 17ef:30cf hardware on Linux 7.0.0 with both patches
built into the module (no 17ef:30cf quirk_flags module parameter):
- Dynamic debug confirmed the builtin table applied CTL_MSG_DELAY_1M
  for 17ef:30cf, and /proc/asound/card3/stream0 listed only
  8000..48000 Hz on both playback altsettings.
- Stress test: 20 USB re-authorizations, 500 rate/altsetting switches,
  and an s2idle suspend/resume cycle (+ 25 post-resume switches and
  audible playback) completed with 0 control/clock errors.

Hardware measurements (17ef:30cf, firmware 3.1.82 / CX20985 04-0E-95,
bcdDevice 0.95, Full-Speed):

Playback Clock 40 CS_RANGE (wNumSubRanges = 7; Capture Clock 39 has 5:
8000, 16000, 32000, 44100, 48000 Hz):
  [0] 8000  (0x00001f40) -> audible (aplay S16_LE)
  [1] 16000 (0x00003e80) -> audible (aplay S16_LE)
  [2] 32000 (0x00007d00) -> audible (aplay S16_LE)
  [3] 44100 (0x0000ac44) -> audible (aplay S16_LE)
  [4] 48000 (0x0000bb80) -> audible (aplay S16_LE & S24_3LE)
  [5] 30464 (0x00007700) -> GET_CUR=24000 Hz, silent (aplay)
  [6] 60928 (0x0000ee00) -> GET_CUR=48000 Hz, silent (aplay)

Direct usbdevfs SET_CUR/GET_CUR & isochronous playback:
  48000 Hz  -> GET_CUR=48000 Hz, audible (16-bit & 24-bit, 0 URB errors)
  96000 Hz  -> GET_CUR=96000 Hz, silent  (16-bit & 24-bit, 0 URB errors)
  192000 Hz -> GET_CUR=96000 Hz, clamped (exceeds 384/576 B max packet)

Control-message delay comparison (quirk_flags, 5x re-auth + 50 switches):
  baseline         -> 39x "cannot get freq (-32)", 4/5 "37:0 (-32)"
  CTL_MSG_DELAY_1M ->  0x "cannot get freq (-32)", 0/5 "37:0 (-32)"
  CTL_MSG_DELAY_5M ->  0x "cannot get freq (-32)", 0/5 "37:0 (-32)"
  (IFACE_DELAY alone still fails 37:0 probe reads 5/5 times.)

Signed-off-by: Yongzhen Ren <yongzhen.ren.0423@gmail.com>
---
Yongzhen Ren (2):
      ALSA: usb-audio: Add CTL_MSG_DELAY_1M quirk for ThinkPad TBT3 Dock Gen 2
      ALSA: usb-audio: Filter truncated sample rates on ThinkPad TBT3 Dock Gen 2

 sound/usb/format.c | 9 +++++++++
 sound/usb/quirks.c | 2 ++
 2 files changed, 11 insertions(+)
---
base-commit: e98de5351ed1f153c653cd434b09554201607764
change-id: 20261230-lenovo-tbt3-dock-gen2-4ba09a16a084

Best regards,
-- 
Yongzhen Ren <yongzhen.ren.0423@gmail.com>


