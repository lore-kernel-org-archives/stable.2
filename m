Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798478132;
	b=LGQTL5PKniop+FFqZSAjjFNL2Ps8xxPScpK4IQEtti/GnlaLgNDKKHdjy+JeOcKQPxXb
	 83QBTw9G9h4u+xNrh6mtupy6cAQI4kvXrskqzI68FrkelBYX74PpUIdO+9M3UUDab3/c3
	 4lUiOnEpFUlSGi8DYTq4H2Jz346FA319J9Z+hUKYORvf3VOX0MoN3kU9lk+E+fPj7SuTX
	 7bdI+0miSuxUCSpNzABxjyU5eccSjlBR1fPHzJhnFuwv9Thycpnsn1uAzHFti7VKlpbob
	 phroUVh9wRrWmPYvgNAwECe/Od1DAjJwqLSqBgoX5I4ZoL+QSSzCKO9Xt2ys54N+nXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798478132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VCWLkf0ZQxi/3GQVjF78G7Qn+kyi/OLycbFp2d33SUo=;
	b=oHJjrFVTUWF9lNETeNhmg23O+gIN56U/Ey7I/gKdKo5LlSdOt1jRP/jnchQvA+ROf1jd
	 YLd2LkIkstj8wq92dfhgpiF0jk15/LhpLpIyQ39hk5aYvqgXEmsuKnTGvq/ZDk1v1tpnE
	 rGy0VNw888Fnf5sBd7qHnul0iAvl1HEVDD1auihDW6WNWy6cd7wlC6HATAYIpKmuBtqVF
	 fAYx0FoFvCOBPEmFZu6MWK2mwzVnFK1dQxYrsWWS9HUiETxTY1tJ4TyVtOUn3aWdFJRtp
	 GorSohwkRYvSjpcPcvmwDdoAtC2c+CTIgJLydkRtchjJ39c8FiTEjDopJVN35xW3Q6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slt0yeuG;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6462E606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6462E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Slt0yeuG
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so36324505e9.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:15:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798478131; x=1799082931; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VCWLkf0ZQxi/3GQVjF78G7Qn+kyi/OLycbFp2d33SUo=;
        b=Slt0yeuG+e59/ZAvkX4n9ayEGKUSjlLjWYLDwoOyNWcusdK2s1UUJ5jQBTVxTAupQc
         7qx0tRu88ci2n8OcaPHz18ZSJ9FO8DEovT3cLiWhBtKlKzuzlqloFlZnGMZLYDA5rMyH
         OHlfFz1W1UprUi9pylV0cub1VmRK3VhckqGaAXK/OrN3Xx1NO7zjS243xqKVLgrRk6BJ
         nyHTxOI8RaszAb+RrW0EF3fG91U31mfCV/LKjLS2WYFZ0mHYgiQyAtFXYx7ODXRXaUkK
         bbEmReqvXaXu5mLqF39+3rq1gnPjq/XY4BPtvsg3ud7CfqvjxFL4dcq8BORPCVcUcPJ+
         uoXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798478131; x=1799082931;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VCWLkf0ZQxi/3GQVjF78G7Qn+kyi/OLycbFp2d33SUo=;
        b=V7juPgmtYg+xkii57FHp1YJAe+pQc9Nw8tzJJgy/Ff6U96UN/aI8ZQAVH731LjmUgZ
         sO3iW4Ab2N9p/SQqxxVWDWhPaquTh+ehtL2docA1pJBV4bnsky6Sw11fAPfhn3Nn4ZyB
         3RkiPo1cOMB88zCzBC76641JCk6lnmZeMsjhnxXMIP/cPdzdLI/dLRBw6vpLNpXMxTkr
         EXjUDs1ULNcr2CYL3h/hco0HIq/V76lx4aBaS6EqmjBGLtuRF54BmihUzKuaADLA3jYf
         9i0t6m2inwS6+IkCPbCFSmM2GRCm8xoOQoo6zM71qc52/JvrbTRYwLmOgOq7eb9OHVbM
         /Zlg==
X-Gm-Message-State: AB4q+uF9nvXm5oqnpf0pPSNQzcasRhXMqArFE4ecQqrmOTC5AbS09g4m
	UHFtyaNVU87hPI5Q8uTCiEvEz65hbnWtcPFmenHFp2Q8xNNsOGOPbVN3XbFIl1UgphM=
X-Gm-Gg: AZFdTZfs/O29M6PIGQXro2GteLIo0vwihFlhbRpUZHyK2qqJATBv7R6EVvPhhgJwz/g
	48hmuCdnahPciZEPuMM4E0sl8KjA0H4JrlqejyiIBLS94DYH0SVG2oBlBPAwcJ7QCRwoCgXejf7
	0q1OCCnLBPe3PWGuzwD6vVm+H6yRYgzAInVh2r1hfJrg3IXWYyrn+DkXmBohbaJtIXzZ+G/KIoI
	vu/y4YIOGpS/WewC2dBHcumrzVIzD/OvQe9D+Ell1+qcF/ieU5tVUYeH5IVbK5W9VGYvhHg1R8P
	ueFbfRxaGutodjlh8fe/laHRB1YheiPjznELAQQpslk7U+5J12KtW96Ht34OeBgiul7QuKm8tdv
	y0wWuUkU1JiuD8SEqMdKrm/7yibcojj6LaauFSoy0mmtPaHqNYKGy8qe6equ4G7Q67iHYNvBMeE
	BEtXSaV+2HLREjqMjYjLfoSuoWwn0H7/siunY2fzYljDjguJw6B1cFk37+eY8nSp86o3yEOHAOq
	gxMekPbaLiS1aukYzcsBPPh3zHa13xaocL+8TYirpXtvHPF2jW0Wi6Jyeaqs5UVquS7e4w6OwhR
	M+CW0tdnNrsb9Vvqxirt1S5wg4Ny3qvs3/mH/vGqV9YT44e9/RyoO8DjLkMnPoJDb0w4
X-Received: by 2002:a05:600c:3b9d:b0:4bd:ca55:7184 with SMTP id 5b1f17b1804b1-4bdcf85be56mr329324135e9.3.1798478130771;
        Mon, 28 Dec 2026 09:15:30 -0800 (PST)
Received: from localhost.localdomain ([2a02:810d:80b:7000:4753:7daf:a65e:5355])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm59211629f8f.58.2026.12.28.09.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:15:30 -0800 (PST)
From: Arold Ngoumkoue <raskteg.dev@gmail.com>
To: stable@vger.kernel.org
Cc: Bart Van Assche <bvanassche@acm.org>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>,
	Arold Ngoumkoue <raskteg.dev@gmail.com>
Subject: [PATCH 6.6.y] hwmon: (npcm750-pwm-fan) Allocate persistent IRQ names
Date: Mon, 28 Dec 2026 18:15:27 +0100
Message-ID: <20261228171527.195265-1-raskteg.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026121957-gauntlet-igloo-4d59@gregkh>
References: <2026121957-gauntlet-igloo-4d59@gregkh>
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

From: Bart Van Assche <bvanassche@acm.org>

[ Upstream commit d6353831588bdc225e0657a2c7b39e540c36dfa1 ]

npcm7xx_pwm_fan_probe() declares a single stack buffer `char name[20]`,
formats `"NPCM7XX-FAN-MD%d"` into it on every iteration of the fan
module loop, and passes that pointer to devm_request_irq(). Because
request_irq() stores the `devname` pointer directly in `irqaction->name`
without copying the string, every loop iteration overwrites the buffer
and returning from npcm7xx_pwm_fan_probe() leaves all eight
`irqaction->name` pointers dangling on reused stack memory.

Reading /proc/interrupts or /sys/kernel/irq/<irq>/actions later
dereferences those dangling stack pointers and exposes corrupted stack
bytes instead of `"NPCM7XX-FAN-MD0"`..`"NPCM7XX-FAN-MD7"`.

Remove the stack buffer and allocate a persistent per-IRQ string with
devm_kasprintf() inside the loop, returning -ENOMEM on allocation
failure. Because devres releases resources in reverse registration
order, devm_request_irq() frees each IRQ before devres frees the
corresponding devm_kasprintf() string on probe failure or device detach.

Fixes: f1fd4a4db777 ("hwmon: Add NPCM7xx PWM and Fan driver")
Cc: stable@vger.kernel.org
Signed-off-by: Bart Van Assche <bvanassche@acm.org>
Reviewed-by: Tomer Maimon <tmaimon77@gmail.com>
Link: https://patch.msgid.link/9307d0c76cbe589db9a28c05e30162533dda9d28.1797287344.git.bvanassche@acm.org
Signed-off-by: Guenter Roeck <linux@roeck-us.net>

Backport note: 6.6.y declares `int ret, cnt;` in one line instead of separate
declarations, so the hunk context differs. The code change is identical.

Signed-off-by: Arold Ngoumkoue <raskteg.dev@gmail.com>
---
 drivers/hwmon/npcm750-pwm-fan.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/npcm750-pwm-fan.c b/drivers/hwmon/npcm750-pwm-fan.c
index 5c46afe41..37660fbc1 100644
--- a/drivers/hwmon/npcm750-pwm-fan.c
+++ b/drivers/hwmon/npcm750-pwm-fan.c
@@ -917,7 +917,6 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 	struct npcm7xx_pwm_fan_data *data;
 	struct resource *res;
 	struct device *hwmon;
-	char name[20];
 	int ret, cnt;
 	u32 output_freq;
 	u32 i;
@@ -969,13 +968,18 @@ static int npcm7xx_pwm_fan_probe(struct platform_device *pdev)
 		mutex_init(&data->pwm_lock[cnt]);
 
 	for (i = 0; i < NPCM7XX_FAN_MAX_MODULE; i++) {
+		const char *name;
+
 		spin_lock_init(&data->fan_lock[i]);
 
 		data->fan_irq[i] = platform_get_irq(pdev, i);
 		if (data->fan_irq[i] < 0)
 			return data->fan_irq[i];
 
-		sprintf(name, "NPCM7XX-FAN-MD%d", i);
+		name = devm_kasprintf(dev, GFP_KERNEL, "NPCM7XX-FAN-MD%d", i);
+		if (!name)
+			return -ENOMEM;
+
 		ret = devm_request_irq(dev, data->fan_irq[i], npcm7xx_fan_isr,
 				       0, name, (void *)data);
 		if (ret) {
-- 
2.43.0

