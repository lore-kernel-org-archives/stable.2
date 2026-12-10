Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933489;
	b=049Xrrs/eZ5wlJY7FbkbSTCYtWCJySO2Z/fD5SKqP/pPcbev1UREPZkXbl+dV2gE/72d
	 CLIz2kQVTGNuc/n/2Ce2o9pBaQhdC9UGIiqPE96AjimHjksRXd66cooU+tx1ZQ4hGB/sk
	 T6/nYfZDKknWweMub22myMLMaGjwtrFFZkwlweyBm6hAcS2zEOOV2ln+kvTMmy6l1YGA5
	 7DpvqHN6N6BJfvQBVLFlDeY960BF0UhscN0shOGbGVQO/j2u+j3xrScefg79dulycz8yy
	 zsAxksoWD5FTW2xqhQBgyj7qEBhz0pk7Kt1WK/uSAB1kMF/mi9ODEeBL0AI/tRsBgCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933489;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=J6jsDmfevUTNALka4tyoUseZ0qh5lceDZwdowHKGaeE=;
	b=1fsjatau4Rkpom8ClV5PBXH+DysgNAwgR78hH6IFKQNJvKtUAGDAh/MVrzCV56FnKiYi
	 P3YyVGZN1jlHtaYPIG0uDsa7/2pT5NuTyAiipZ+pKjOhQ40XweKmFa44wo6Aivf0ia+xQ
	 KERzCvLCpYCQfzf+2L09U7TODOfVBHXrJmVylMEas0hZglqwB2+ToMkb83A6s/UDn+lKq
	 lOELZbEgrZESKd4sxIB7u1K9DUgLEWQR9VSaJxJHAUMpmuzYpselxv76+7+ykKuS6woe9
	 7PAteG8uvy8bvF6GJkQFZ4qU7LeHH+iW3X/9aUY/6VGnR627GEKNGB53EV10sqWGmcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqZZ266c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E524B606A687;
	Thu, 10 Dec 2026 20:11:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AqZZ266c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5FD541F00936;
	Thu, 10 Dec 2026 20:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933488;
	bh=J6jsDmfevUTNALka4tyoUseZ0qh5lceDZwdowHKGaeE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AqZZ266cSNtezBl7shb9ge4NTrX3BzLIb8bjkY9bD+NOtvGVyljxva2Jr3JjResbv
	 2YZ6fHcx0OMCKFogdXv79/Quky4Yq6DfLdQsfMq3yZ7cbZNizpV0igxWyWpasMtu68
	 0wpbHBD7meHLWkDbCiV5ZD9UrIMId/Tc2XhHyTenSKmUo5QhPS8nLZuPVECRAGZiRz
	 ZSKHov1vof9oKn9dqgxdG9rJXOued6OMaYTgiBdMPBp/ECSHEIand8P9CGLPaSRu9/
	 EXd3Gqm6oh1GdEreE8+Wr7tdw0oLytbJa9TTK9RFBzbxnWbS9VmaEG64dy4GJpuJCT
	 5KINVJglSEbFQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Shawn Guo <shawn.guo@linaro.org>,
	Thierry Reding <thierry.reding@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	linux-pwm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 1/5] pwm: mxs: Return early when disabling and fix error-path clock leak
Date: Thu, 10 Dec 2026 20:10:43 +0000
Message-ID: <20261210201114.3564859-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210201114.3564859-1-lee@kernel.org>
References: <20261210201114.3564859-1-lee@kernel.org>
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

When disabling a PWM channel (!state->enabled), the PWM core permits
state->period to be zero.  mxs_pwm_apply() currently falls through into
the period and duty-cycle calculations even when !state->enabled,
causing do_div(c, state->period) to divide by zero when state->period is
zero.  In addition, if the requested period exceeds the maximum divider
(div >= PERIOD_CDIV_MAX) while the PWM channel is currently disabled,
mxs_pwm_apply() returns -EINVAL without disabling and unpreparing
mxs->clk.

Handle the !state->enabled path upfront and return early, balance
clk_prepare_enable() on the -EINVAL error path, and check
pwm->state.enabled directly rather than calling the consumer helper
pwm_is_enabled().

Fixes: bf29c2ff82fd ("pwm: mxs: Implement ->apply()")
Closes: https://sashiko.dev/#/bug/linux-710f863f-6964-4e4f-990a-e5043dbc1a87
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pwm/pwm-mxs.c | 34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/drivers/pwm/pwm-mxs.c b/drivers/pwm/pwm-mxs.c
index e1a3df6549fc..768401b23dbb 100644
--- a/drivers/pwm/pwm-mxs.c
+++ b/drivers/pwm/pwm-mxs.c
@@ -56,20 +56,25 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	unsigned long long c;
 	unsigned int pol_bits;
 
+	if (!state->enabled) {
+		if (pwm->state.enabled) {
+			writel(1 << pwm->hwpwm, mxs->base + PWM_CTRL + CLR);
+			clk_disable_unprepare(mxs->clk);
+		}
+		return 0;
+	}
+
 	/*
 	 * If the PWM channel is disabled, make sure to turn on the
 	 * clock before calling clk_get_rate() and writing to the
 	 * registers. Otherwise, just keep it enabled.
 	 */
-	if (!pwm_is_enabled(pwm)) {
+	if (!pwm->state.enabled) {
 		ret = clk_prepare_enable(mxs->clk);
 		if (ret)
 			return ret;
 	}
 
-	if (!state->enabled && pwm_is_enabled(pwm))
-		writel(1 << pwm->hwpwm, mxs->base + PWM_CTRL + CLR);
-
 	rate = clk_get_rate(mxs->clk);
 	while (1) {
 		c = rate >> cdiv_shift[div];
@@ -78,8 +83,11 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 		if (c < PERIOD_PERIOD_MAX)
 			break;
 		div++;
-		if (div >= PERIOD_CDIV_MAX)
+		if (div >= PERIOD_CDIV_MAX) {
+			if (!pwm->state.enabled)
+				clk_disable_unprepare(mxs->clk);
 			return -EINVAL;
+		}
 	}
 
 	period_cycles = c;
@@ -101,16 +109,12 @@ static int mxs_pwm_apply(struct pwm_chip *chip, struct pwm_device *pwm,
 	writel(PERIOD_PERIOD(period_cycles) | pol_bits | PERIOD_CDIV(div),
 	       mxs->base + PWM_PERIOD0 + pwm->hwpwm * 0x20);
 
-	if (state->enabled) {
-		if (!pwm_is_enabled(pwm)) {
-			/*
-			 * The clock was enabled above. Just enable
-			 * the channel in the control register.
-			 */
-			writel(1 << pwm->hwpwm, mxs->base + PWM_CTRL + SET);
-		}
-	} else {
-		clk_disable_unprepare(mxs->clk);
+	if (!pwm->state.enabled) {
+		/*
+		 * The clock was enabled above. Just enable
+		 * the channel in the control register.
+		 */
+		writel(1 << pwm->hwpwm, mxs->base + PWM_CTRL + SET);
 	}
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

