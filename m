Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798122916;
	b=XjUMhIs4zLsw5LwOvkXVWYq2tyFkKTXBt0mNXR0bYmhf0bSep7h5JDIiwBg80Agk6SrQ
	 5l542eLeKoEwv1Hoy0UXGufnxr3PS0DgfKXvk27r3XnkCQ34gfXuRV3DqJdnnBiGZbSeC
	 N039LHEErMGRHQ1PWxeTdD6bFlVVSguatsjKCvcY4E7JnnlOBJBULtfLXd25PWWoYQEAr
	 zsihk6MIBF0fXMDwE7H/7kyFkTfVdAHQzwy5aHqS3rNGKji9M+s8AIH3gfm4wFNFfg9v8
	 OR9ahwspmbcC7AFfT4BgHjg3dJPooTT1t1WyUINQ6812Zf18Vfj4RJRcqfgt8YmOArg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798122916;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
	b=x5LRkbPipuEhxr7PeGE3/mp2XgMo4zgK6fbH7hX/c1je1t/SJZQgNZauQ+PWN11PnQt9
	 cN0EWhnbBRSB1TgbgOlARHxM/ZQaXDRjsqzsA54JGiKkZ5tYauQd2LfAgRFF3HGHFsqnH
	 0kwsnqg5WW3J1aWXiVwPFeNh6tqboGrpMigiXp6fppCny8uKTdZMcPDT6+TakxUI1QnVu
	 fhNC6RlwqfStcMmgFaCYRRUDjYzQ6XS7+uWUQh3GYgFi9Ajdzzx1jchrKRcOvBekEj+5+
	 45f/ZLybHa5Ertd6fEHeD5RJcKpcmf1ctE6dOzUHfcuT0JF8eMdT8NsE6La+/E8Rc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tuxon.dev;
	spf=pass smtp.mailfrom=tuxon.dev;
	dkim=pass header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0655606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 14:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0655606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tuxon.dev header.i=@tuxon.dev header.a=rsa-sha256 header.s=google header.b=j4+tdXDf
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso20601335e9.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 06:35:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tuxon.dev; s=google; t=1798122914; x=1798727714; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=j4+tdXDfLe/kfw6umq/BBh5zQD5vlhuOmB+gI0fOM57esulvJzP8oMXor9ZR9JMmdN
         PfK4M2Gt1soPn9iwK1GN5QoLfVBqQ+afjMIHpGGYNNqzuY2XFjGvufay2cEZYRJO1w5C
         tWnxfEsu00Cj1DUHIT3GqYJSWWGE7HuH1nkYF9eehKWlJaqS7jLmdUXl+1t5E//kpg8W
         kVN1ncsj5u6V7C7XkbCLwpeeouce3l1dQdv1byOT/GhrhAbz4M1wwPp4CV1PPirYwhYv
         26BR2QeKXLgAjO4UNxQaavbAsDtyjewmJpH+TRsEcmVNcfU61uqVyae7UM3GSUxd1It7
         RcHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798122914; x=1798727714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gHfppwhMhSjJZtpMRt3Nn0yyojv9g4xJykqxoy1MTqA=;
        b=QAB3S27XhSB+zm1Izzb/gO2CvzFYPZ/DggcsXZMyB6ODVCTMUkbauWXiVqEdrXGBG7
         l2UI9TKCJKAupRxBWScSh7ftXXMCvKOD3Ppz0QWYBr7tVHR8hCovnleZaEnYr6lEIBBd
         xWBUeKwjZp0O05s40CSJxJemeYEUr2DJySs3It7se0+3tPQAK+xjFRqtDzrG0sUaM8JD
         YV/I1AD1rHv/JYOnBrhyQXeK4dd0EqbSzV3bMSCWxS6VZgjUKomAns+tH0GVdnPWRay4
         iP5tF4+yEE8Rc+I9Ed3jlBf2+nWgwEBNYexn47sk3EHODB4uDASMIfoofljLEggtLeaP
         1otg==
X-Forwarded-Encrypted: i=1; AL+hErHvWgTXR6vCmGppo16Sk9V4ZuO3gPOtaArzZfCdOUuXa5ZQlp7IY6lmtPQuFbIurJKTMtIzvVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwdBLngnSBnl1Ue12ahSmMoRIsBGmvaA4iiwRV7YZA3dYPWeYe
	HfrtSXfpzw8o8imWlRKGX3n7XSjvh67tW4RpQ4qGRgqGBTRYD6fiTpEGldn8EITYBdU=
X-Gm-Gg: AZFdTZfzhgblVsysTrRtRVAB8KbdO0NjS4NQO9HQu1hryVgnZP62ktfxGa2ITHUTIvC
	UsM4o1eCIL03dQIiKE9gjYn+ohEymlrxpyd6WpCN27UAaxCoJPXoQ9wWRSO2DyLZZ5pyrwRIYsi
	Ya+REVEbYx+WTmRdbJCZH9gQOtMXi+w5wyxmv0d6K34vd9Vd9pS9JWsVyDmjPa4Hy30E/uSluBG
	WhQNFr1duhm/8rGlEuPQaq8qxssk3m1zoPycBC5A9ZCKcpA/H5VQH72riQNcLjh2c5jbH57hZYR
	5o4xWQYR7yGIirlvLBVp+Yiar7knrS5c1uSlGKe6SIxjn4lQ9HcclQn2lAjG55Ycpms27+ifxCB
	X0BUDV7MT5s13I0IclzX5tlZH6wxcoCAvFw0Ot36iM6GeTY6PoZaZDuY4qF+xou7llO8Pfw2yp/
	x067rmJxL9QyYVJFmXaqjO17i0YZEUzAwnFJT/BLp6Z1+52hvmXnQ/vBp1WgGTlW+/DS8Vvwclo
	OfshB25q7eqfzJhvyISD9pPV+MAsXn2oN3dgKsElagX5SjjyN5y/T8OZt6C8WBTgFLctn8Vj7m4
	HtJIpcLkqn0Q57eUY5LJmyvUBhO34eHdXhFMO9yMBKAjOw6ojL46T93avdzqlZQll/d3e2Q7vvf
	gM90/88ZpLmASdr8CRck1DrpICBY=
X-Received: by 2002:a05:600c:4e08:b0:4bc:36a1:e30e with SMTP id 5b1f17b1804b1-4bdcf8bffbfmr146974555e9.31.1798122914205;
        Thu, 24 Dec 2026 06:35:14 -0800 (PST)
Received: from claudiu-TUXEDO-InfinityBook-Pro-AMD-Gen9.. ([2a02:2f04:6106:d400:dc87:53ff:bc66:8841])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm20929326f8f.54.2026.12.24.06.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:35:13 -0800 (PST)
From: Claudiu Beznea <claudiu.beznea@tuxon.dev>
X-Google-Original-From: Claudiu Beznea <claudiu.beznea@kernel.org>
To: biju.das.jz@bp.renesas.com,
	prabhakar.mahadev-lad.rj@bp.renesas.com,
	lgirdwood@gmail.com,
	broonie@kernel.org,
	perex@perex.cz,
	tiwai@suse.com,
	tony.tang.ks@renesas.com,
	kuninori.morimoto.gx@renesas.com,
	claudiu.beznea.uj@bp.renesas.com
Cc: claudiu.beznea@tuxon.dev,
	linux-sound@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] ASoC: renesas: rz-ssi: Fix period elapsed reporting with a single period
Date: Thu, 24 Dec 2026 16:34:43 +0200
Message-ID: <20261224143447.519469-3-claudiu.beznea@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261224143447.519469-1-claudiu.beznea@kernel.org>
References: <20261224143447.519469-1-claudiu.beznea@kernel.org>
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

From: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>

In PIO mode rz_ssi_pointer_update() reports a period by comparing the
index of the current period, buffer_pos / period_size, with the index
saved at the previous report. With a single period per buffer, which
rz_ssi_pcm_hardware allows (periods_min = 1), buffer_pos always stays
below period_size, so the index is always 0 and snd_pcm_period_elapsed()
is never called. The application is never woken up and its read or
write eventually fails with -EIO.

Count the frames transferred in the current period instead, and report
a period each time a whole one has been transferred.

Fixes: 03e786bd4341 ("ASoC: sh: Add RZ/G2L SSIF-2 driver")
Cc: stable@vger.kernel.org
Signed-off-by: Claudiu Beznea <claudiu.beznea.uj@bp.renesas.com>
---
 sound/soc/renesas/rz-ssi.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/sound/soc/renesas/rz-ssi.c b/sound/soc/renesas/rz-ssi.c
index 8bdffb48df4d..2dde30a20b5c 100644
--- a/sound/soc/renesas/rz-ssi.c
+++ b/sound/soc/renesas/rz-ssi.c
@@ -89,7 +89,7 @@ struct rz_ssi_stream {
 	struct rz_ssi_priv *priv;
 	struct snd_pcm_substream *substream;
 	int fifo_sample_size;	/* sample capacity of SSI FIFO */
-	int period_counter;	/* for keeping track of periods transferred */
+	int period_frames;	/* current frame position in the period */
 	int buffer_pos;		/* current frame position in the buffer */
 	int running;		/* 0=stopped, 1=running */
 
@@ -202,7 +202,7 @@ static void rz_ssi_stream_init(struct rz_ssi_stream *strm,
 			       struct snd_pcm_substream *substream)
 {
 	rz_ssi_set_substream(strm, substream);
-	strm->period_counter = 0;
+	strm->period_frames = 0;
 	strm->buffer_pos = 0;
 
 	strm->oerr_num = 0;
@@ -442,7 +442,6 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 {
 	struct snd_pcm_substream *substream = strm->substream;
 	struct snd_pcm_runtime *runtime;
-	int current_period;
 
 	if (!strm->running || !substream || !substream->runtime)
 		return;
@@ -455,10 +454,10 @@ static void rz_ssi_pointer_update(struct rz_ssi_stream *strm, int frames)
 	if (strm->buffer_pos == runtime->buffer_size)
 		strm->buffer_pos = 0;
 
-	current_period = strm->buffer_pos / runtime->period_size;
-	if (strm->period_counter != current_period) {
+	strm->period_frames += frames;
+	if (strm->period_frames >= runtime->period_size) {
+		strm->period_frames %= runtime->period_size;
 		snd_pcm_period_elapsed(strm->substream);
-		strm->period_counter = current_period;
 	}
 }
 
-- 
2.43.0

