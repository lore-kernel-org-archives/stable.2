Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797853733;
	b=QGLOHm97d4SnM9b24sMp50JRQEyREu8WvAKs8DPKzru0B3iC/vPZXdi6ycftSOhG3Mpm
	 exHUA42n3JMTbN2mFI7WwLnmpSTb0PQ2cc2iphW2zuxHdGnggR5cozDXp5pdYbWjimWnk
	 yUUqy1FsY5pXORzeraoWaV8sJdzGA1cTnaeO/jv+yoJ3Wr7Anw+up+FCIICj0qwHlNwXZ
	 zhjMXvS/KJCo/tLv7by3PG1xX85aFdEZS4nH7hdRNrzEaXT2KdB6Dah+bcIuEo6sqUN0P
	 UGgPdpywTLj9TVsVlncvf8GhpccE3vI0zFBzHiB6h0aniCWhwqIR+3puEHiIwWXLc3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797853733;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
	b=P00kk8UL2tpq8iSiqfE566yS1olM3++/Bv2zT+F1ULVjkQso7geHuy7H0evIjJDLliMP
	 KWRPHinal847nZhfumrIzxjtCigbqjIaqiXkgowtWImv+VaCrs01V99W0Ai7agVOpQtnK
	 2fql50qwvYR+mktJgMxtGCj6Cy8OyBHIK34wXeDQrCBelf9LUjxKjFoZgv5fIULup/Wv1
	 tgJSoFjkF9eJDFIpW4d7tLR5CJRbJ1D8V3LrL+o5UpoMZuQdT6TI20rtU76eljM3pInc0
	 mBgFGD0/rm1wT/tpnOuXTCEh7UgWces3Y0vMAaVz5MYKzpJy7bnCinl4fX7aF44VUWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="nsczE/Ue";
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5AC6606A334
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 11:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5AC6606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nsczE/Ue
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1525052a1so1651498a12.2
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 03:48:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797853732; x=1798458532; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=nsczE/UefO0qIrZiHuTJHHjMaZzsdg+hjiGVz4KwP0yd3lDGyX8j4WCnorNjR4ICf7
         2wM0vIkZX1+fNINZGvR08FfedSseymcbQe/nbb+uoNtjM42keZqaMS+qAlOgMhpC6WO/
         yCk1ECGmGKPi6aGxwt7oqGqxm1D7ldmbBRYl9S5ovhqxqi40fgLKuhWGyQx/r/1YptbA
         4UlAcW5PF6RjdoBUIabZRWZ8a2BSj0GSLI/G/n2D6u/3fmBLJG6oWEF8rufWjH4VbYr6
         OwEdENucGdsiTCNxHEyPoG+49IxhAfciKcyHAfarX0JRxsH2mq+g7UCScCtutEJw0Xr8
         B03A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797853732; x=1798458532;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mQapT6Xc41Z+8UshLGYHg+HUe5OFbvYbUKoHpFV1DrY=;
        b=xEHrD9UchKa1x+vb3MHojnz4blTkMHlGLgyToNCx1Y9eQynGcEOk0PV5Af3Hnk4urw
         swIepKEf2SpZua+5y3yHwtAKYZnAPm2ic5nh0fzaddaEce+uuYMwrnFAiYNrgbRF7vaf
         KTF8eNrvN+8GmH+lR5lNxeQjUQkrlueZlRwLD4SPbVCSAaTl0htPetzo0mdkVmnCN0Eq
         CD39HefvmlNY+QqtOe/L4qIBwkGpPGZAcxL45rtwBeBzEK6I4cDCwJMxLpEgGgdj7kfZ
         G+cvqJm5OZIWO+Dg/xY/DXTXie57US4GXPU9bh8K2fhHxWp2mV30xku1AEsGZWkErnft
         gG9w==
X-Forwarded-Encrypted: i=1; AL+hErFoIniGlkuKv0iey/OKtfs6SmqN9qmKIeXbtnRqw4i+R0gXT0SxdLdxVJ8Z5GhNHoM+lGnUN04=@vger.kernel.org
X-Gm-Message-State: AB4q+uHei3VBD73RqaoPXt5uLK+3DU/N6fq1QdmuT3NqQobo+AOjDKBc
	0RJJPf2KSEr/kEqX3xRt/2SWn6SX42RigXf1v8rglXN1t5DtWGHkVIXwmHGU
X-Gm-Gg: AZFdTZeEFbRl7OBj1iuHKTDXTdlrC2JIuh4VJ7YfMSumeAWLKshYe4I5GWFK4j0iKjy
	gjrbXeOKDCf7icDiEvvhjDkoV2bNlJn4J4cBM96fYz2htOHUb+pzyQMlreCPPOaPre6KfqhhhLK
	W6aa4LdPT8ZcQOT4JlMsLHxqtLp2dV8+EOD7GnKouroIDsYU9hP4/qzwLNdjQ9V/UQnELHrmaPi
	Vef3ZKfVNrBsjfa1z4z4FznJHZ4QAi1eU53qNvKlqzpvinGJRabQHnh/x3u5DzERbsXBb0y9KzH
	IUhdyvGIdO3wh1IGWOQd/iR6KlbR2TeG/Ox1+PevIeM6dvs8219lo5JQfuvwjFR+4t5DAcNN4b1
	bspO8qM3wvz2DERALrEQPhELCgAPOqf0ZkZKCjGpksnEqnfqbUSaM315KM00YQokfu1HN7rkvkO
	oSOxLKutr+q/Ewt77Q5WlBX0S0F6/MOnYh5s9hul/F6vv+9eHlQLEJhVJfzB7D+PO7OA0r2taaZ
	+LuvBjagQXGFEuS+EqlrSbQHw99t9TECj0jn1JtX0PlDiMwo4fDqiBIw+V9PeELDV4x3VhzFXFl
	Grfl6ED87CQrANYmAm//E30lEUg3e6g76x7e1Is0bo1TUMfSU2DXJb6c09DEoSRqfL6hd++sHaK
	q+BZpPefAQYjEPKU1GVgq6WWK+axBE1rXWBc=
X-Received: by 2002:a05:6a20:7f9e:b0:41c:2370:1961 with SMTP id adf61e73a8af0-42cb797ea14mr5334097637.75.1797853731900;
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:896f:a0a7:24c0:52b7])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fbcfsm5604312a12.25.2026.12.21.03.48.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 03:48:51 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Jarkko Nikula <jarkko.nikula@bitmer.com>,
	Sen Wang <sen@ti.com>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-omap@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ASoC: ti: omap-dmic: Don't put the clock returned by clk_get_parent()
Date: Mon, 21 Dec 2026 19:48:45 +0800
Message-ID: <rc-900-20261201-vc-412-4fdd91e4168d@gmail.com>
X-Mailer: git-send-email 2.50.1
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

omap_dmic_select_fclk() gets the fck mux with clk_get_parent(), which
takes no reference and returns the parent's own struct clk, and then
calls clk_put() on it. This drops a clk_core reference the driver never
took and frees the struct clk that the mux's clk_hw still points to.
It happens on the first DMIC capture after probe on omap-abe-twl6040
boards, which any user who can open the capture PCM can start. After
root unbinds and rebinds omap-dmic, the next re-parent passes the freed
clk to clk_set_parent() and puts it again: a use-after-free and a
double free.

Remove the clk_put(mux). The mux is only borrowed for clk_set_parent(),
and the !mux error path already does not put it.

Fixes: 573eda59c772 ("ASoC: dmic: Fix clock parenting")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_SND_SOC_OMAP_DMIC=m (object only, no new warnings).
Not runtime-tested.
Trigger: the first DMIC capture hw_params() after probe on an OMAP4 omap-abe-twl6040 board (any user who can open the capture PCM); the use-after-free needs a second re-parent after root unbinds and rebinds omap-dmic.
Found by our LLM-integrated static analysis tool under development.

 sound/soc/ti/omap-dmic.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/sound/soc/ti/omap-dmic.c b/sound/soc/ti/omap-dmic.c
index dc54162f2d6b..12ac311ee970 100644
--- a/sound/soc/ti/omap-dmic.c
+++ b/sound/soc/ti/omap-dmic.c
@@ -345,7 +345,6 @@ static int omap_dmic_select_fclk(struct omap_dmic *dmic, int clk_id,
 		dmic->fclk_freq = freq;
 	}
 
-	clk_put(mux);
 	clk_put(parent_clk);
 
 	return ret;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
