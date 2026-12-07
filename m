Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662566;
	b=CGp/QCLjlvHoaxn+cs/WoHzh7vfMTL4eVuSV0XKHMRW51dPcksFCU/WRPZoLWAYxpL6P
	 3B/ipjnCaS5+8UIffAuvrtEME4Q2ZtyJoBFhYn8FXKej8Y3uiNXor3CRp0DJJUKB8wUu4
	 qqLft+xr+EAnm0/0CsrXEXfOEFvsL7gDjqkoRgV1POjz78m0Q6KO3ZkzYSVVVY3INz4uo
	 lAZmtoqNJJMhALMaurMSzyMOEdBqlu2cwjFkzFHxUL+GsqrunSR3sbZu0aFDy/e5tIUyk
	 /2fvhh/umcyls6Ce/x3nHvZuhophox/9LHeRctQNCPmL4/eZMjRYk/TmjpzYQacYG4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
	b=HcNH4kfrf/SwIkLzTN2TtzOG0LByCpdYJaq6tXggJ5xkZy8grE2NuCrbfRcvjst3KQ8J
	 A3Fjf5lUWz0QypNI04CH1HKC4YfoGjuRwP4O/3qo1w3P/cArxXYRKDXpif+hCMX/1lyvo
	 8+a/mGBzFrlODZhuMyoQOYaUFiemglBDsr4XhL+TH4udKpKJBNj23W3yICyH0X2dPkYhJ
	 RxB2hYExh5RFfue9WRBpTGajztAdOQV6zemJnx8YEWR2q2Yr69K02wdhRXqu0S4Ivn8d6
	 aEd1otNaXZfGAP3hiY1/mDcVKEPYSoJYC/NFK7MiKWyqL40AnfzAng+3EXK0zu4shPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcRkyIGj;
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D79F606A32F
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 16:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D79F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dcRkyIGj
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f01ca4b3d9so1024439e0c.0
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 08:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796662564; x=1797267364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
        b=dcRkyIGjZelWjVDBotwwdRkWsZv3vvcX7ytQhFAGP5IGVcAIgDf7QajYOJ+ok85uSr
         oHgK3iQvXLJPoDBdY6a2pUD8e7uG+1jVhh/phHJ/X7F6lz1+hCho2glf0u6sJXSpsgj+
         s4Mgy+2U6puoKmpzZJUeeotr+Kil0dMZ2hElynZ4L9ClmYJ0OV+5DxrDOeVzqBa2rtns
         jrWI48J/3P5XTalIO6D8GUXPGbIodx/SJuaEJS7wBwi7UFPiFAmIFzyNH8YMd9gIfoY6
         nVsywE6oeeNsKqqHVddRW2VcRhFF9rR4NCRvqGj/m1mS17CbG+b6SCi6bESvHY3ZDLP5
         O8ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662564; x=1797267364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eAhgIJpsD/Zgu0KwFSjqCXHWVjIcthjIQXdCxL1i5SY=;
        b=uohj3r7R8OpOvGvMY/K6h5rtU+cDaJi1RNiJB+9TT7TbUZyLa+UA7cAqmoUdNF/3iy
         33Ycvhuyje6NE+DW36Y98U1bzDeAyt4QrtC4TdsJw7MtDQmucLW1WinZAyXyeL7MnjAA
         qjB6pt1ZaQCBHoLBwPp49+iiXVSDv2xY++p37pxKZ0AB7KTtDXxNmVvHQd04MP0NSDg6
         COnsukFwNf/1Gpx+x15hOhrxeQZfgal1q09XaYm57xB3yRcBYSsYx0DyMzgejBt5baM9
         JtD5G18rab5VI9ylvU3CyOYbSSr4yc+DpPiPPfKGtnXpDh20mk9v0c8/YpLeUl7hCONW
         zCOA==
X-Forwarded-Encrypted: i=1; AL+hErHanEEaPxJdDJoUEh31w+qkqwwUDJdjvXHm8yoZf2gdD3NPtRyoniaj7XWTapQVZgMnOd2Pfuk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpo43KYbPei4iNjOHcV95tbPUbgMbsEV6ZMzauRVLt3ane2Clr
	F2q2atH+sAkmdzqlmI9d2JgJzZnGIeahkiEL5Am9z623aTE5K4UbO17B
X-Gm-Gg: AZFdTZe126B0H/UTx3WQJaC/cIv0F4AaAIpSwdBgEJ3Cd4HvUPOxpCCflazmGIfyDPD
	1E7xkGtywmX9LzDIyGCWvrTLXwpVs9RzFhyjsdPG+JJ5hAuvTkfxbmfH6jAhepZqmIMVbPh3h4H
	VImNgDh3XA3czIvuLaNC29BoPjLpQlR5YHFV5au6PeDYj/KXQQ9J8zlh6gioVr//4Cgb0OkVnOk
	4zcxl8O7QO686rxp4ZUmS3dYQ5SMy+yC/hR1kNOlbIvfaTpQcZzKbsm5EWXUUfRQRukxHS/gBrj
	wI87fxQOASYzM4lW/Sz8W/mUrrgmlOOi16PcBGpZ670BpJONYlsm8bqrOmdVvg3n15d5y+rkcgW
	oOXyKJ+v2U6h+lQmr8yjVVHHAOguWMYkcljtjJERo9wyHuyWS9rQH9MpAdETUi9wvNJH6Fzv0Lr
	WlZwvxeNCqEdWtHCIeDyDPfcMCMRLIkVadNvuskI4EQPtrpOQEumP89JEIZZHtuzebuCCRvA2g0
	jF2l6M2wbRn59MJz3vVTRLKAAPtRJXW6SlN2EEOFTiY2GLCbG1wnuBa+4Pj67nn6uXCzn4vlPa1
	MD/ZjVWj9z6ESFvYF16EfeTDNvtJlI4gZxqxfda9AhHfqnftqM8fgChnZln0cc9h1s1cDPf7yQe
	tmOwfQztYOMWsle7W0BYHsE5T+Altp/Y=
X-Received: by 2002:a05:6122:4204:b0:5ea:d1c4:7cbe with SMTP id 71dfb90a1353d-5f01d103ee9mr9227266e0c.23.1796662563849;
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm6195567e0c.10.2026.12.07.08.56.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:56:03 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Skip controls of UAC2/3 mixer units with short bitmap
Date: Mon,  7 Dec 2026 12:55:48 -0400
Message-ID: <20261207165548.334403-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Since commit c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer
unit matrix evaluation"), parse_audio_mixer_unit_v2() returns -EINVAL
when the bmMixerControls bitmap doesn't fit in the descriptor.  The
error propagates to the feature unit that takes the mixer as its
source: parse_audio_feature_unit() returns before building any control,
so the whole output path loses its volume and mute.  Before that
commit, the parser stopped at the overflow and returned 0, and the
units after the mixer got their controls.

The Creative Sound Blaster AE-X (041e:32b6, Realtek ALC4082) has two
such mixer units, 36 and 42: 3 input pins, 2 output channels and
bLength 16, i.e. no room for the 1-byte bmMixerControls that UAC2
requires (bLength = 13 + p + N).  They feed FU 29 (Headphones OT 21)
and FU 30 (Speaker OT 22).  Since the backport of the commit above
(v7.3.6) the card logs

  usb 1-1: invalid channels for MIXER UNIT 36: input=3, output=2
  usb 1-1: invalid channels for MIXER UNIT 42: input=3, output=2

and has no playback volume or mute at all.

Treat a missing or too short bitmap like a mixer without programmable
controls: parse the sources, but create no mixer controls, so the
bitmap is never read.  Unlike the parser before the commit above,
which stopped at the first input pin, all sources are parsed now, so
the feature units on the other input pins (on the AE-X, the mic
monitor mute/volume units 35/38/41/44) get controls as well.  The
limit of 256 matrix entries stays a hard error.

Fixes: c01fb2ed90c0 ("ALSA: usb-audio: Fix invalid UAC2/3 mixer unit matrix evaluation")
Cc: <stable@vger.kernel.org>
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
Tested on a Sound Blaster AE-X: v7.3.6 sound/usb reproduces the missing
Speaker/Headphone volume and mute; with this patch they are back and work
(volume steps and mute measured through an analog loopback).

 sound/usb/mixer.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/sound/usb/mixer.c b/sound/usb/mixer.c
index 37850f34c..84a689eb5 100644
--- a/sound/usb/mixer.c
+++ b/sound/usb/mixer.c
@@ -2539,15 +2539,29 @@ static int parse_audio_mixer_unit_v2(struct mixer_build *state, int unitid,
 	struct usb_audio_term iterm;
 	int pin, och, err;
 
-	if (input_pins * num_outs > 256 ||
-	    mixer_bitmap_overflow(desc, state->mixer->protocol,
-				  input_pins, num_outs)) {
+	if (input_pins * num_outs > 256) {
 		usb_audio_err(state->chip,
 			      "invalid channels for MIXER UNIT %d: input=%d, output=%d\n",
 			      unitid, input_pins, num_outs);
 		return -EINVAL;
 	}
 
+	/*
+	 * Some devices have no or a too short bmMixerControls bitmap.
+	 * Failing here would drop the controls of the units that take
+	 * this mixer as their source (e.g. the output volume), too, so
+	 * treat it as a mixer without programmable controls: parse the
+	 * sources, but don't create mixer controls.
+	 */
+	if (num_outs &&
+	    mixer_bitmap_overflow(desc, state->mixer->protocol,
+				  input_pins, num_outs)) {
+		usb_audio_info(state->chip,
+			       "MIXER UNIT %d: bmMixerControls too short (input=%d, output=%d), no mixer controls\n",
+			       unitid, input_pins, num_outs);
+		num_outs = 0;
+	}
+
 	for (pin = 0; pin < input_pins; pin++) {
 		err = parse_audio_unit(state, desc->baSourceID[pin]);
 		if (err < 0)
-- 
2.56.1

