Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319211;
	b=LEWY65eedlvKhdHx0KkgtQcz8/AQhMMldbn6DrGkgUCXwFATLIiLvKSKML85COC3gzMZ
	 rOW71SS5ECdZPrURMCt7IBJ0ZgfoFvFmCOrk7W2ZrPdE80LFL3+HJwzp5nKGa+2hlMgwZ
	 MASSCzJN4odLdHUvcMo5kOTnm3LpfZEpxuugYl57TbhlCc/09HIwM724W3smZZPnAU4Hd
	 yjOZy3VmoYwbwsQkZm8D9bjLP3LWvcRdlmrSaf8eG4fJX7h/xHTaxtlQPbIfvuKOetIqo
	 RBNCF1xQxBlA+i11eIJYZsrn1RlZcuXGPwkYD6ijirwm0PFEatEIKbv5NB4V1ukR7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
	b=0MVfNik/gHRaVm/7NQCreKu03oyvWugQLTTYv7NcfVAgPUzhlWxr4sVRKavXwkucwy+s
	 5Y07Yq9pHMz1uyhcHThXuv2/1BW+DPo4cw/dBlhrXoLKcGK9s0h4d1xQkiZeT6xWhcnsG
	 KrHridvx9hAkDed7ll0gPX3ZNgqrFOY66fiZ37ZeGXoZCXU8iXH64fn2l/WcqsKlUWzue
	 xCTpRu/Sx2DJheHyw9e+5zdeeFp3nRnaz2ULKhf6coF+GQLjUBuiIS3EIQ6KtOcReZT2R
	 4XYySpHSkwg7zhB5yjRnaOWnrIvxw51bUOAD5ZJ/x5V82/IS23t0TI7RfsdLsu865iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 561FE606A33A
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 17:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 561FE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qLG137DS
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso159995e9.0
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 09:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796319209; x=1796924009; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=qLG137DSfTq0JCqQpHyryb5zqpthYHyWPrsEFUYf5mCC2FZer5IJ7dc1l0Rw15LzaL
         vR8VRwVWNxipPrzHMFqwrsCubM8C5S7sYXXf2KY0I4RvZkFkTsJc4gJSbCsY7D+kqLzU
         WnKp1sxYw/iyPu+g+WKCAswP0a1w5wlRYX0j7x02UgCXk/QkwuUfnYpZnF4T6yniDdQC
         2Ff0Ct1VnyhXFX4Ozf9mVM9IvPx/uGdvMV3QDv3SIFwwlgBqBO7srACTNfxLq60sJyUQ
         HY/7vZfn6qbFBAFJ8Cra6tZBGtEMzX+Y1ZVvF0Of/vn4KksBxQ9oDPR9xq1ByM6sVivU
         bshg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796319209; x=1796924009;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e10Z48WF9KtvvbzwEP/96ZpzF1ZC1E7izlS/X2LPvKI=;
        b=A47wv2N2s3y15+c6dyyWCOvaRguDGKxc5yTP4VkDWDtPnvNlICEQ5heqQAvTUxhMj/
         lforxVdg57C9hzcGx/tdPd6YPujaDiJMrPMXnL0smfwfoDJvUDtZtUj8klLzncrRivYn
         h7TAWOH5hRrHdrDb2sshBLfI9HaUQr9VhYoSMAeznjRLZQvRpTOWFTlYY2VrevSDvdmd
         ce6d3hqpom7bdV/TPwAYsAt2fQo1KmdHF4e/QWmHpGvZkc2fi7jPU3P31Ni0vRLfyjbI
         SDLRYWNSxX+P9GVZolmUEzSF4Ll2EjDA8TpOBOtiqfqQcqTcDKKcO8xLmkXwbwNlm7LH
         7IhA==
X-Forwarded-Encrypted: i=1; AL+hErFjFSFPCtEUzFkK28HRqamdDq+eIWPIZqtTpZiQkbypJHFBf2pyKG11yHiDihLo7bahQpcSBek=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+q3cYUK+hdyGBJMYUJ22D08KXrmi8BGG9cy1SaCq9Po3eVO9J
	5/OEYvnf9zB/aD5RlBF0uhik3gSa79ovHBTcZqqqPfQCR8eVxUR1HuOA
X-Gm-Gg: AZFdTZeO19EUPFvb6dCwSj+ZK5Ug0av/ptQLSJT8MQJE25WwTsblZM1/U2/JP1ocBqy
	EzelcugT0mAyZKT4gfPLnVHFJaV1DIjEmPITR4UEN4MPE1MiHxC9yDv2nlgr7k/xK1b7CQjidBW
	LfLugqPLLrmR1sRLVRPi5EoEk70xg2RDFS7MJEXc7NPSweon2ZnntqL0fOQdmftHaBjlrwSYiXq
	/HFXZL7wlR75wu4vM5wZEoOVE8aV8b499i68MzgN2rbD+PRJS+Ff2nz7OrEStTwRVpSUF/EsCR7
	gUXxJnYC2NOz6sRckNjQS4UcHMBFzHmorM7LB97GwT1662XtWeCcGt+xeOfm/Y+lR1xNYB5aEn9
	qMyfSv4owHVGQTMCN5MTZ9XV8D0KQE7qgMxnERZ/yL6UiTKsm4wm8Mu4irGyEHDuxTG0KlJEgsw
	CFct6RDHCzRnfl12P9Zrt/e8YdkAu6wG7ih8JILl2FggyyEbJf83BfaMUbwFQIUD35Ri6ynNL9c
	1UaA5dmsJn9JrYq0B4hnUwY1urDPaQYblDCUmgvWLWB9WEbjZsl9vmr1zu1ZXdUsg4wNCuwVTTQ
	qDp/BD7uMkptYdVzbnzBLwCFeADOuYHGcoafLr1CNeEbDEyJmutarqS9ybpgyZzsdDLyMOJWLg=
	=
X-Received: by 2002:a05:600c:3b91:b0:4bb:7e4e:de53 with SMTP id 5b1f17b1804b1-4bb8881059bmr1041516295e9.12.1796319208829;
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
Received: from [192.168.100.235] ([154.182.95.194])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0066657sm74447655e9.11.2026.12.03.09.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:33:28 -0800 (PST)
From: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
Date: Thu, 03 Dec 2026 19:30:05 +0200
Subject: [PATCH v6 1/8] iio: adc: at91_adc: skip unpopulated triggers on
 teardown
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
Message-Id: <20261203-at91-adc-v6-v6-1-bfa754299f54@gmail.com>
References: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
In-Reply-To: <20261203-at91-adc-v6-v6-0-bfa754299f54@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Nicolas Ferre <nicolas.ferre@microchip.com>, 
 Alexandre Belloni <alexandre.belloni@bootlin.com>, 
 Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
 Maxime Ripard <mripard@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 u.kleine-koenig@baylibre.com
Cc: linux-iio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, 
 Abdelnasser Hussein <abdelnasserhussein11@gmail.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796319202; l=1574;
 i=abdelnasserhussein11@gmail.com; s=20261130; h=from:subject:message-id;
 bh=BS0VtuiFpj1Uwdgp+X3wlICtTcH2yRDZh9XZislx2/w=;
 b=bfnvOOlfluHW7A05d0sU1MKI+oMaa7K/2LxTaaSCyEcTo3U0a7hr3pqOA985lWzytfAMt/rEM
 QOosYT9mSZcAuFF+qgL236++2trk4LphzJYhW/BoHCHyGXTP5BSiAR7
X-Developer-Key: i=abdelnasserhussein11@gmail.com; a=ed25519;
 pk=Dmo6Edgd8J/+KWpQVKEL2K7SRVNAVmPL14Bhmt3tWrY=

at91_adc_trigger_init() and at91_adc_trigger_remove() iterate over all
st->trig entries.  External trigger slots remain NULL when
"atmel,adc-use-external-triggers" is absent, so skip them in both
teardown loops.

Keep this as a minimal stable-backportable fix; the devm conversion later
in the series removes this teardown code.

Fixes: 0e589d5fb317 ("ARM: AT91: IIO: Add AT91 ADC driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Abdelnasser Hussein <abdelnasserhussein11@gmail.com>
---
 drivers/iio/adc/at91_adc.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/iio/adc/at91_adc.c b/drivers/iio/adc/at91_adc.c
index 0ac74ad92fca..a4b1d08e8081 100644
--- a/drivers/iio/adc/at91_adc.c
+++ b/drivers/iio/adc/at91_adc.c
@@ -660,6 +660,13 @@ static int at91_adc_trigger_init(struct iio_dev *idev)
 
 error_trigger:
 	for (i--; i >= 0; i--) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}
@@ -673,6 +680,13 @@ static void at91_adc_trigger_remove(struct iio_dev *idev)
 	int i;
 
 	for (i = 0; i < st->caps->trigger_number; i++) {
+		/*
+		 * iio_trigger_unregister() is intentionally not NULL-aware so
+		 * unregistering an unallocated trigger fails loudly.
+		 */
+		if (!st->trig[i])
+			continue;
+
 		iio_trigger_unregister(st->trig[i]);
 		iio_trigger_free(st->trig[i]);
 	}

-- 
2.56.0

