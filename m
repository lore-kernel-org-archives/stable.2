Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203982;
	b=t4Ptz9CwKMYilrrWf73X9hfqg3Qgwj6H3VFfGQFbSg4U+dl0Y4Bm3fPbEvfghLQvIvZB
	 CBtYgiRhe1MfaNJwhtQJv4JsDFSkgKJOzf03nOpAS7RMD1woXCTWcwPPeKANoz5aX+tPd
	 2uSsQGLAW9BMc/PrEGNQXkJU/Ul2WW6ZKGPkSWuuhKd6Fy1uboGEZIgILKWfuqIcR27F1
	 7/mCkCKTP+QceJewwshmrOrpSh0oNSmkr29OQ2Rj1+ajMFQJVigNtD2JgOihBrVy7A/CH
	 kRaFOI0i4bTJ+nXFYBj9bPlSqVQUE7vxz1mBu4RDYUyaHgZhdP1l8mrTkedb/CxrDdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=fCLkTwATtMpfXShH+3otL5R+nH3QlQSWcVqD9/8PveM=;
	b=HBaPocdUSOk9h7h5QZEFmj74lSXuqIA2tbCuM70Oad64nbU9tPTVQwaKpzgx8+8p5Cxy
	 Ni3wIupP+vr4q0HRZ5pMpLwkTX7zmQAfd8cgb08D3C5R+YqYI5jwBGWQOhGpd6P7RoXMx
	 /35zmjHOIuOJdyZM2/PPYDK+oggtenG8r0bcdtnonvVFn5BDHn9UqaR2lcW1XU0CpTYOH
	 2XGutd4NVqYOLNVJPw8naJcAPawiipjYow/ZoNW1m/4qnEL8jLI3ykGQdIw28sXGp0q4N
	 4qjLOO9RWK3k91Hgxp2BK37OyXWIOKSmP11k+QPv+Lu8u+gw+KUGx9D5PIvY1ORVheg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="I/n9QLHI";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DE51606A322;
	Wed,  2 Dec 2026 09:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I/n9QLHI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F351F0089A;
	Wed,  2 Dec 2026 09:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203981;
	bh=fCLkTwATtMpfXShH+3otL5R+nH3QlQSWcVqD9/8PveM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I/n9QLHITIFiPxgiVNGMNub9x2GVREInAoRnODm2xD70IyvMmLIHyMzZcFEb9egk5
	 T2YNUULbpCpVCZirmC/r+RPMw2t+wASKGB80oGNw7ExKPT3oT/yOpFH6WFbtBig6TN
	 gT5pRuORecrcEpbzr2To2ORBXm+A5RmNmm48kavX+H9CsGZoMYLUetfgRvV70M6WTD
	 6Pj76fZQPFcWe0pPbCjg9JzIDrX+stElmjitaEZ3/TKLAiJC463S1GpPP5RSZwCTDR
	 bxcQore8/22bWno6S1yOukGK1oKAO/GAC/fJXkJgFJItiMuf1doxEAiNzwVx2MIz8p
	 EvQrS93Eqo3Vw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Maxime Ripard <mripard@kernel.org>,
	linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 10/12] pinctrl: sunxi: Serialise per-bank regulator request and free
Date: Wed,  2 Dec 2026 09:30:04 +0000
Message-ID: <9d72e998077256a13f53fa28658a7bc7f6afa84b.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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

The pinmux core invokes pmxops->request() and pmxops->free() without
holding a controller-wide lock.  When two pins in the same 32-pin bank
are requested or freed concurrently, sunxi_pmx_request() and
sunxi_pmx_free() race on s_reg->regulator and s_reg->refcount, which can
result in duplicate regulator_get()/regulator_enable() calls or
addition-on-zero refcount warnings.

Serialise per-bank regulator acquisition and release in
sunxi_pmx_request() and sunxi_pmx_free() with a mutex.

Fixes: 9a2a566adb00 ("pinctrl: sunxi: Deal with per-bank regulators")
Closes: https://sashiko.dev/#/bug/linux-8e59d9d1-607f-4eba-a596-fa524b707d0e
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/sunxi/pinctrl-sunxi.c | 17 ++++++++++-------
 drivers/pinctrl/sunxi/pinctrl-sunxi.h |  3 +++
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.c b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
index bf4ec4665e2b..d20415b885a9 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.c
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.c
@@ -10,6 +10,7 @@
  * warranty of any kind, whether express or implied.
  */
 
+#include <linux/cleanup.h>
 #include <linux/clk.h>
 #include <linux/export.h>
 #include <linux/gpio/driver.h>
@@ -913,13 +914,16 @@ static int sunxi_pmx_request(struct pinctrl_dev *pctldev, unsigned offset)
 	unsigned short bank_offset = bank - pctl->desc->pin_base /
 					    PINS_PER_BANK;
 	struct sunxi_pinctrl_regulator *s_reg = &pctl->regulators[bank_offset];
-	struct regulator *reg = s_reg->regulator;
+	struct regulator *reg;
 	char supply[16];
 	int ret;
 
 	if (WARN_ON_ONCE(bank_offset >= ARRAY_SIZE(pctl->regulators)))
 		return -EINVAL;
 
+	guard(mutex)(&pctl->reg_lock);
+
+	reg = s_reg->regulator;
 	if (reg) {
 		refcount_inc(&s_reg->refcount);
 		return 0;
@@ -936,7 +940,8 @@ static int sunxi_pmx_request(struct pinctrl_dev *pctldev, unsigned offset)
 	if (ret) {
 		dev_err(pctl->dev,
 			"Couldn't enable bank P%c regulator\n", 'A' + bank);
-		goto out;
+		regulator_put(reg);
+		return ret;
 	}
 
 	sunxi_pinctrl_set_io_bias_cfg(pctl, offset, reg);
@@ -945,11 +950,6 @@ static int sunxi_pmx_request(struct pinctrl_dev *pctldev, unsigned offset)
 	refcount_set(&s_reg->refcount, 1);
 
 	return 0;
-
-out:
-	regulator_put(reg);
-
-	return ret;
 }
 
 static int sunxi_pmx_free(struct pinctrl_dev *pctldev, unsigned offset)
@@ -960,6 +960,8 @@ static int sunxi_pmx_free(struct pinctrl_dev *pctldev, unsigned offset)
 					    PINS_PER_BANK;
 	struct sunxi_pinctrl_regulator *s_reg = &pctl->regulators[bank_offset];
 
+	guard(mutex)(&pctl->reg_lock);
+
 	if (!refcount_dec_and_test(&s_reg->refcount))
 		return 0;
 
@@ -1609,6 +1611,7 @@ int sunxi_pinctrl_init_with_flags(struct platform_device *pdev,
 	platform_set_drvdata(pdev, pctl);
 
 	raw_spin_lock_init(&pctl->lock);
+	mutex_init(&pctl->reg_lock);
 
 	pctl->membase = devm_platform_ioremap_resource(pdev, 0);
 	if (IS_ERR(pctl->membase))
diff --git a/drivers/pinctrl/sunxi/pinctrl-sunxi.h b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 7c2f29e75519..1d8547e9492e 100644
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@ -14,6 +14,7 @@
 #define __PINCTRL_SUNXI_H
 
 #include <linux/kernel.h>
+#include <linux/mutex.h>
 #include <linux/spinlock.h>
 
 #define PA_BASE	0
@@ -187,6 +188,8 @@ struct sunxi_pinctrl {
 	int				*irq;
 	unsigned			*irq_array;
 	raw_spinlock_t			lock;
+	/* Protects @regulators */
+	struct mutex			reg_lock;
 	/*
 	 * Output latch shadow, one word per bank.  Seeded lockless at
 	 * probe before the pinctrl device registers, protected by @lock
-- 
2.56.1.911.g883d8bcb20-goog

