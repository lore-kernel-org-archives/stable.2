Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235175;
	b=LtY47pGB4AGNuMjMupQ3h8D+L1tcpzphWC26dEVt0PWP+tDE1UZCuvWOfOg8KZ3AfsUt
	 dAG6o9opl5k2oTZEX8T7Lw0vWRKWR7ENJKWAFs9NvKersjRLYs8Kwr9mLF+P/34sRGncJ
	 I1Ex3WpLlopt6VN+b8m6SHxUW2ZCZiKNCc5KSrGDV0Ir0flxqaVPs4QBUqbHB5nJhFmeK
	 BGgzDZ6DArKDNk9CR1tXeESU8gutedLcW0Rqxlnh9GqiATk6lBOolzc0+ebq751aqG2b3
	 O0/82hhNmiViRGKKTvo0v9fLo1joNpKF6L+HD19jGQwKpv4m5x1mf1cHuG4UgGritFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
	b=DNKq0Cw/vWDPOyriyhgQlt5ftp1ABAzzUX3dq2BLVGXNj5WKjLohagKk3BangkPDjtNC
	 jDTiV9R/F7v49UihHl3Q/2NCiirvPH3BHRSzP5KvegCm/jHasAoO1lERoEWgyWHX+vi1L
	 gkYr8ClK+dUoyTqPYvodL8YLYNpyHB/V8qaciz0mrHZ5lMs1xwEo8/xejEq7pSXhWa48g
	 c9/4y3xf4WLEZHnEvpFNvGCKGAhwhHaymwia5B0nSzUfpuo2I0wgRRhb559v63Tz/2gez
	 8C0Qejzn3Sw5suVOodVxTr82+SZhxxF0J6y77BRkboGcCc1gSEUSLxXnCxzHbWmPcOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmA5PdhC;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 336CF606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 18:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 336CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hmA5PdhC
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so8583242e87.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 10:12:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235173; x=1796839973; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
        b=hmA5PdhCWZbIUDYKZYD6uRxuJwfcu/0dpM1J1d33QiEfhNJ7KrOojtg34S+nJXJSrH
         7S9wa6vA8tT8VJeJXVomzHb1Vb6KPvQQ+cMk+7u90Rzzn/kMuwsqpnrPFCkDYxTDcAs3
         tHANwxffVL05SchrO2r8VsDcd4yev+Tetm7FmLFukqfCtm5STpNXL9N99oZK9Cf5reHq
         tGmSZMbjPLZzXg/wn3GwZXXxRPWekyzTEJ42EoGz0tt0ZJhDJCr4xNgr+ISooAkX6iJ3
         eEa29xJToeIxMraPyPv3Bm//fVobjgJFSYNKMrtMc6PTVJVuHutsrWzo7E/RblVL/l6n
         GEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235173; x=1796839973;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sGu6WoGHrvVNVSwz84VTF5CWasrQwx5NyRQkXRHgtPY=;
        b=fnpsnsAM84GiesBx51krnzPeuyXRfXOO0OVopQHenJRp7KVNsNaZb1TXs1eZb9p2iQ
         XgCo3rbgvSwxi/KQjXBrRT/duPUJXmIvd1QZ+JOj1Gp/dxa5/R/Bfmy4VMGZ1IfYYQA8
         AqK8+g9rY/trzciz4UA7qOTjtd5OI0MFN5ARYD+JP6UQSnXvC7N//OSbmTbfi4A5eFfU
         QizKO1Jl7cnE4pHWrmcneMzX+cO09GQ2H/tmJ36ERsHkd6bzZh7R6ACZKneGvV2kO/GN
         gA2vBL7/HLDpc9pA+7vOmaY3Q1bTOaq3fhoqIWkorTwsXGwEj3plab5S3lt9HyDauOmn
         p7VQ==
X-Forwarded-Encrypted: i=1; AL+hErElSys3PCRUTS1+0pCfMfiCQn1JohY0yukhWOBK3fYlCfttU53BLgERStKm5/qlltaZ9sVcLhw=@vger.kernel.org
X-Gm-Message-State: APuU4Z81eZttdQtJGmcUhWrTW89O/4Gcl8xxb7mSajO/YGWf6SfDu30w
	Bu3Hkiumt2R5ul9V5nAO1aLCB7Ru0Z3SBgdkKxhxYVjOlOqj0V692gHU
X-Gm-Gg: AZFdTZe/R7LUWEInoT5tEJSl+DeFKkxzQL+YENbiqDIJgEMKBJRhIGwzkN97BsBXyOO
	33J8j+a7J70udyTsh/X7sQogxIKSdPn06dBK1kdZQkN8ERTnqnwFdw1nI6LcKXCT7VHoDjx4kSE
	+qF+F5mRLWDGrwXCl3aLRzOhczqZUcX6DeTc8kZir6ilMIkQ/uJr9qptF2ysWDcK7o2+q2uEF7G
	losoOEB234BwCvvSM3TAO5WUW8Aw0y1Sh+df8M4VmFltZwuTmzOPVe7yn5fe5jVVwfXNy5pojS4
	pRrAtzcRN6awZdaSmpp2YaxRYpkAFn9moYMAPrelDCeMic+B+IwGSWtiEobyYD6HTFsdmxtDdOj
	QeDxqdomfeE4LlkHdb1O971nuYu7xSLDvV+Jn9UWtJcDR13FuvUlZHUcAwwf7SEbVVDit2nWnoX
	G/vgly2ut9cGHOx/MYk+J87bFPKvdHOa9glokCx+qsQZzGI4sR3fRkSnG8VG6t0+mbxhFKIzvB3
	8AyeiiDGpH1xJ72sr9qWkpUPMgh7BvmuBQ2DLV4W6Z++oIb2M9uY3lPjUZ2GBRaB+Z5/FWKzbY9
	62LytTipDwCKWjU5o9bYjQz2vPBSNEYFVxBQKivl2MMvTMZHpGz6ZVCQYdmOpr/G5g==
X-Received: by 2002:a05:6512:3c8e:b0:5c0:c5e:3ca with SMTP id 2adb3069b0e04-5c1bc7f974bmr13066039e87.37.1796235173355;
        Wed, 02 Dec 2026 10:12:53 -0800 (PST)
Received: from v-nix (static.209.21.27.37.clients.your-server.de. [37.27.21.209])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c36b51dcffsm850790e87.55.2026.12.02.10.12.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:12:52 -0800 (PST)
From: Lee Volkov <voilthuman@gmail.com>
To: Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lee Volkov <voilthuman@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] ALSA: usb-audio: Reuse active sync endpoint format for implicit feedback
Date: Wed,  2 Dec 2026 21:10:13 +0300
Message-ID: <20261202181013.145045-3-voilthuman@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261202181013.145045-1-voilthuman@gmail.com>
References: <20261202181013.145045-1-voilthuman@gmail.com>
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

On devices where implicit feedback shares a capture endpoint with
multiple altsettings (such as Solid State Logic SSL 12, where 16/12ch
capture altsets support up to 96 kHz and 10ch Altset 3 supports up to
192 kHz), opening capture on a non-first altsetting (e.g. Altset 3 at
48 or 96 kHz) and then starting playback triggers a failure:

snd_usb_find_implicit_fb_sync_format() scans subs->fmt_list from the
first entry and picks Altset 1 because it also matches the rate and
channel-agnostic check, ignoring that the shared sync endpoint is
already open in Altset 3. snd_usb_endpoint_open() then rejects the
mismatch in endpoint_compatible() and fails playback with -EINVAL
("Incompatible EP setup for 0x81").

Look up the live sync endpoint with snd_usb_get_endpoint() under
chip->mutex first; if it is already opened with a compatible
cur_audiofmt, reuse that active audioformat directly instead of
selecting a conflicting altsetting.

Fixes: 5d15f1eb4560 ("ALSA: usb-audio: Choose audioformat of a counter-part substream")
Cc: stable@vger.kernel.org
Signed-off-by: Lee Volkov <voilthuman@gmail.com>
---
 sound/usb/implicit.c | 24 +++++++++++++++++++++++-
 1 file changed, 23 insertions(+), 1 deletion(-)

diff --git a/sound/usb/implicit.c b/sound/usb/implicit.c
index bd4d569a8..56fb87345 100644
--- a/sound/usb/implicit.c
+++ b/sound/usb/implicit.c
@@ -3,6 +3,7 @@
 // Special handling for implicit feedback mode
 //
 
+#include <linux/cleanup.h>
 #include <linux/init.h>
 #include <linux/usb.h>
 #include <linux/usb/audio.h>
@@ -16,6 +17,7 @@
 #include "card.h"
 #include "helper.h"
 #include "pcm.h"
+#include "endpoint.h"
 #include "implicit.h"
 
 enum {
@@ -462,7 +464,8 @@ snd_usb_find_implicit_fb_sync_format(struct snd_usb_audio *chip,
 				     bool *fixed_rate)
 {
 	struct snd_usb_substream *subs;
-	const struct audioformat *fp, *sync_fmt = NULL;
+	struct snd_usb_endpoint *ep;
+	const struct audioformat *fp, *sync_fmt = NULL, *active_fmt = NULL;
 	int score, high_score;
 
 	/* Use the original audioformat as fallback for the shared altset */
@@ -475,6 +478,25 @@ snd_usb_find_implicit_fb_sync_format(struct snd_usb_audio *chip,
 	if (!subs)
 		goto end;
 
+	/*
+	 * If the shared sync endpoint is already open in a compatible format,
+	 * reuse that active audioformat instead of picking another altsetting
+	 * and failing endpoint_compatible() later.
+	 */
+	scoped_guard(mutex, &chip->mutex) {
+		ep = snd_usb_get_endpoint(chip, target->sync_ep);
+		if (ep && ep->opened && ep->cur_audiofmt &&
+		    match_endpoint_audioformats(subs, ep->cur_audiofmt,
+						params_rate(params),
+						params_channels(params),
+						params_format(params)))
+			active_fmt = ep->cur_audiofmt;
+	}
+	if (active_fmt) {
+		sync_fmt = active_fmt;
+		goto end;
+	}
+
 	high_score = 0;
 	list_for_each_entry(fp, &subs->fmt_list, list) {
 		score = match_endpoint_audioformats(subs, fp,
-- 
2.55.0

