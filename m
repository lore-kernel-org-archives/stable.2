Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523219;
	b=213U3qVm/8UkI/P8lWXjB3itMGzkC2SBc2fjJCXC9G6KIcE95ceXRJavf/2d1Fv0cWG2
	 nPX/JlqRo9Kq0xbgFofR0er2T/Pof7KOki9fhWdn39EqXG5lAaI2BCrNpADHo6wmrY0tC
	 VDryNZ5wOHWnf1oHaGo6Bbfngb2uEmWZWA98xwu9bjHeXy2vBb040L7Smg2GABE28NQ9F
	 ev7OPwUJA4eTiHEUWv3hB6Y8ErFpmM9H1eFvC61CPTAzf6fXw0crUXpO1aSVnPzMXwuuT
	 7cArQwesP2xq1pi+seQhxOokY/G4iDM3NFTT5j5WPBDoZznvJRz7BD14PMvIh9fLvTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523219;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Received:X-Mailer:To:Cc:
	 From:Message-Id:X-Original-From:Content-Transfer-Encoding:
	 Mime-Version:X-Lms-Return-Path:Subject:Date:Content-Type;
	bh=danMuQD6+dLUahAAExDB/q1RoRKH4FhRytheox24uBo=;
	b=acbGGXYY9T/W6HiPFDKyKRwJ7x0cfS2iBOeonIwIyA70NBTcfELEHll+0WMUJEo/Yg/2
	 wtYpeiiTegMyNQ2DkaCIGG28Zj8uhkq+ct86vUCOlH5o8gjVqDH+szGkN32LZ294dkGKI
	 eIFCbzPpylZI059sGaoIkJjKR2gmk/fycV8oBjU4C+oZ0drVXR4Ax7ZggswHyg3ezjk5Y
	 dhDZBOLfrg1ioWIxmG/yFq3SrlomPPOr8B9s/pVVuOWC/WuFpo59kgfG8nJX2QfM0MZyp
	 Y2VG//bVoPc5k5XjAcH+k767PW+iWKjP448qcV6Oqm8T7u3/ysS165oltFeBEQMnwWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.136
Received: from out28-136.mail.aliyun.com (out28-136.mail.aliyun.com [115.124.28.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0718606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 05:46:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0718606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.06542327|-1;BR=01201311R371S53rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00487188-0.002552-0.992576;FP=18023298022156938938|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037006180;MF=zhangjiaqi@kaihong.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kYLcq28_1798523207;
Received: from localhost(mailfrom:zhangjiaqi@kaihong.com fp:SMTPD_---.kYLcq28_1798523207 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 13:46:48 +0800
Received: from redroid-ThinkCentre-M920t-N000.. ([112.80.34.38]) by smtp.feishu.cn with ESMTPS; Tue, 29 Dec 2026 13:46:45 +0800
X-Mailer: git-send-email 2.34.1
To: <zhangjiaqi@kaihong.com>
Cc: <stable@vger.kernel.org>
From: "zhangjiaqi" <zhangjiaqi@kaihong.com>
Message-Id: <20261229054631.3411781-1-zhangjiaqi@kaihong.com>
X-Original-From: zhangjiaqi <zhangjiaqi@kaihong.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b334945+91c152+kaihong.com+zhangjiaqi@kaihong.com>
Subject: [PATCH] pwm: sti: disable clocks on enable error paths
Date: Tue, 29 Dec 2026 13:46:31 +0800
Content-Type: text/plain; charset=UTF-8

From: Zhang Jiaqi <zhangjiaqi@kaihong.com>

sti_pwm_config() enables pwm_clk before enabling cpt_clk. If the
second clk_enable() fails, the function returns without disabling
pwm_clk and leaks a clock enable reference.

sti_pwm_enable() has two similar leaks. If clk_enable(cpt_clk)
fails after pwm_clk was enabled, pwm_clk stays on. If both clocks
are enabled and regmap_field_write() of the output enable bit
fails, the function returns without incrementing en_count, so
sti_pwm_disable() never runs and both clocks remain enabled.

Disable each clock that was successfully enabled on these error
paths so the enable counts stay balanced.

Fixes: 378fe115d19d ("pwm: sti: Add new driver for ST's PWM IP")
Fixes: d66a928dc08f ("pwm: sti: Supply PWM Capture clock handling")
Cc: stable@vger.kernel.org
Signed-off-by: Zhang Jiaqi <zhangjiaqi@kaihong.com>
---
 drivers/pwm/pwm-sti.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

diff --git a/drivers/pwm/pwm-sti.c b/drivers/pwm/pwm-sti.c
index c1beacb26b4d..f36a37c8e82c 100644
--- a/drivers/pwm/pwm-sti.c
+++ b/drivers/pwm/pwm-sti.c
@@ -189,8 +189,10 @@ static int sti_pwm_config(struct pwm_chip *chip, struct pwm_device *pwm,
 			return ret;
 
 		ret = clk_enable(pc->cpt_clk);
-		if (ret)
+		if (ret) {
+			clk_disable(pc->pwm_clk);
 			return ret;
+		}
 
 		if (!period_same) {
 			ret = sti_pwm_get_prescale(pc, period_ns, &prescale);
@@ -256,13 +258,17 @@ static int sti_pwm_enable(struct pwm_chip *chip, struct pwm_device *pwm)
 			return ret;
 
 		ret = clk_enable(pc->cpt_clk);
-		if (ret)
+		if (ret) {
+			clk_disable(pc->pwm_clk);
 			return ret;
+		}
 
 		ret = regmap_field_write(pc->pwm_out_en, 1);
 		if (ret) {
 			dev_err(dev, "failed to enable PWM device %u: %d\n",
 				pwm->hwpwm, ret);
+			clk_disable(pc->cpt_clk);
+			clk_disable(pc->pwm_clk);
 			return ret;
 		}
 	}
-- 
2.34.1
