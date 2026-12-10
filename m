Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933496;
	b=vVjCzZEH14nfjn2yzrJhdnbs9ATpO6YSHKjOGvfDMPBhURQkY5zAap9Z3yrQ9Jwm+Sub
	 Gtw8Z+azZV+hdb5vsYXejj1lgEqwR2C/XxQyOiCxn8b5SR2WEWJuRXFLGb5ouldycDaCv
	 khAY3DjeoZP+Iv1MQpc1hOhjvRe1zZeuAoEROOp7JrnfSRedUISStnrFGiTvqqDwDTbOV
	 nz3M6NbCMqy3Oheh6jUJBR8uRv/cNWOkqWt7+jQfjzZc3apcibXdn7xeI8NrL+AWMK4pF
	 lXvNuXplb1bkU0IFJafgZg5qnFWm1ULH0Oq2HYrjpMRcgGcCLFms5lFQriXiSHo639g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933496;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=oY29VhZRCEwa1NUo0P4LOZA7825ewnybRgCsQTY4ZVw=;
	b=EayvPpKMNrjoCgpWXAD7Wroeb5FuKrX3XMCl1Dkw+QNBUpzcgEaz9vrEYC/VKoeOm/PU
	 YrL62r9JHe5vvaGs2Dx5aWWg/cJsQ/+pG+hDDSsE9Bwbp5GyTrNRNeV+CJQMbStod9d08
	 AWRY+HPL6NG/B3OaZVXkmlxv/GtkLdLcqXR9p5zGzqNzmX+9j2TxOzs3KYWwWzDkwAZOT
	 52T9Q/CQlQWWJS3O3fONolabhwCWpv3T2Qs1XVer2dT1fHLTDdOG9D3CjZVkrHaT18AmY
	 4zzMM7fqHMPi9ljBSLvJEJlI4Nxs+pAUojGZpSCW6fCscDn6chRvJtyYecYawyRGN/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsuPFLc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B6F606A31A;
	Thu, 10 Dec 2026 20:11:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqsuPFLc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 662E81F00936;
	Thu, 10 Dec 2026 20:11:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796933495;
	bh=oY29VhZRCEwa1NUo0P4LOZA7825ewnybRgCsQTY4ZVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GqsuPFLcXIeJErDoo4tkog+dMi+mjDiqY6r1pgbfLUV4h0lf70OjjxB2K1FZmWzvV
	 IeJUGoKaPxWNEeVjiMQwDVGLtYxZvWVd1kuSv+jDgsU4sZw255amwKEecH8UKtj4kM
	 NWnby+DvSTvRoBPZCqpqJMEoNmPzGDpSmW/gywMNS6nhV4zdV/kr86OJI7ytlbQuFH
	 YvjyX9QO2ypKoqRrnoqBPRcVRj3fyHgGPfKbq4kBNJ06qet8RqtJiYSTlbjo21TQX2
	 uUfPg7r0mWp2t0wRCMMQiyx6VOrMJTAoJH2coHWYVjV8JdSUdCFarwtaoxMgRcDpyC
	 KXc2DcLwJf7dA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
	Xiubo Li <Li.Xiubo@freescale.com>,
	Thierry Reding <thierry.reding@gmail.com>,
	"shenwei.wang@nxp.com" <shenwei.wang@nxp.com>,
	linux-pwm@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [RESEND v2 2/5] pwm: fsl-ftm: Enable ipg_clk around regcache_sync() during resume
Date: Thu, 10 Dec 2026 20:10:44 +0000
Message-ID: <20261210201114.3564859-3-lee@kernel.org>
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

On SoCs with a dedicated IP interface clock (ipg_clk), register accesses
require ipg_clk to be enabled in addition to the ftm_sys clock managed
by regmap_mmio.  In fsl_pwm_resume(), ipg_clk is only enabled inside the
channel loop for channels with PWMF_REQUESTED set, so if no channels are
currently requested, regcache_sync() writes to the hardware registers
while ipg_clk is disabled.

Enable ipg_clk around regcache_sync() in fsl_pwm_resume(), matching
fsl_pwm_init().

Fixes: 82a9c55a2bb0 ("pwm: fsl-ftm: Added a dedicated IP interface clock")
Closes: https://sashiko.dev/#/bug/linux-858851cf-55a9-4776-883c-69c05f3961f2
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pwm/pwm-fsl-ftm.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pwm/pwm-fsl-ftm.c b/drivers/pwm/pwm-fsl-ftm.c
index 35406b2e1925..a73cea34dd82 100644
--- a/drivers/pwm/pwm-fsl-ftm.c
+++ b/drivers/pwm/pwm-fsl-ftm.c
@@ -501,6 +501,7 @@ static int fsl_pwm_resume(struct device *dev)
 {
 	struct pwm_chip *chip = dev_get_drvdata(dev);
 	struct fsl_pwm_chip *fpc = to_fsl_chip(chip);
+	int ret;
 	int i;
 
 	for (i = 0; i < chip->npwm; i++) {
@@ -518,10 +519,21 @@ static int fsl_pwm_resume(struct device *dev)
 		clk_prepare_enable(fpc->clk[FSL_PWM_CLK_CNTEN]);
 	}
 
+	/*
+	 * regmap_mmio only manages ftm_sys, whereas register accesses on SoCs
+	 * with a dedicated IP interface clock also require ipg_clk.  Enable
+	 * ipg_clk around regcache_sync() in case no channels are requested.
+	 */
+	ret = clk_prepare_enable(fpc->ipg_clk);
+	if (ret)
+		return ret;
+
 	/* restore all registers from cache */
 	regcache_cache_only(fpc->regmap, false);
 	regcache_sync(fpc->regmap);
 
+	clk_disable_unprepare(fpc->ipg_clk);
+
 	return 0;
 }
 #endif
-- 
2.56.1.987.g2ec0ab4260-goog

