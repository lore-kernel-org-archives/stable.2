Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798523936;
	b=uHhPpDb3NZVvsNx+967EqwASTj9T1NZPoyamQ185VMLqn9OMUbX2tRknkfKg8IoLDEph
	 DNhJA6+kiP8y5pCkBNIJCyI/Jw0yxKOZOK4od97boXRosh/arrc+WIX6SrvBDVZ7uwFKy
	 CiFbIzyc4HQZ6r3GI+8cuth/SUlW/Pqg5e4NMRfhP7WeJwoi/0ybCeD6cT6UQ4wyA1aOd
	 BxkPtAQkVjF+s66cITfjPRGajNIfgy6v9b4OTW3APPwcBqX8WLoJAyyE4CKc+fFCNtamK
	 Y3D9K1be3upst9kFvjyz0+V2QGOS9QoX35zzmq2MIVcVF1yFF8n2b0M06uA43E9WKRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798523936;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Content-Transfer-Encoding:
	 From:X-Lms-Return-Path:Subject:X-Mailer:Mime-Version:X-Original-From:
	 Content-Type:Cc:Message-Id:Received:To:Date;
	bh=danMuQD6+dLUahAAExDB/q1RoRKH4FhRytheox24uBo=;
	b=zM6u26Y7tkKKpWuprANySXPJ7UK7sON++wlTtVlJebO3wxpeVYbAAlesZRFlmjc9fBHE
	 7ZDKV3xBGHiIiJJGg+XNg4x175DEGszO1KJZprVHxG544MEWWRJ918INO9NE5O+5Wy0l5
	 a43Rdxa+OxxcF0aN+VsLRqyp9kd9tDGTgKptQMqL6nF1PPi9qhI0Ubv+uerlhgjfcl1tN
	 erVS5PZ5oGz/9Tc75EzH/iKgpf4pvB5nM82AyD9oIqgW1DBs1r32cumYzHC/1muVSAPJj
	 R0AM4T6dAwymO0wOxsryTMQj3E6S8lKiZCnEzLLp0pgm15FDkdQCDNYvoP7PAlqgV0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.128
Received: from out28-128.mail.aliyun.com (out28-128.mail.aliyun.com [115.124.28.128])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 320C1606A335;
	Tue, 29 Dec 2026 05:58:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 320C1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436535|-1;BR=01201311R161S59rulernew998_84748_2000303;CH=blue;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00487188-0.002552-0.992576;FP=18023298022156938938|1|1|2|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=zhangjiaqi@kaihong.com;NM=1;PH=DS;RN=4;RT=4;SR=0;TI=SMTPD_---.kYED.BZ_1798523925;
Received: from localhost(mailfrom:zhangjiaqi@kaihong.com fp:SMTPD_---.kYED.BZ_1798523925 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 29 Dec 2026 13:58:45 +0800
Content-Transfer-Encoding: 7bit
From: "zhangjiaqi" <zhangjiaqi@kaihong.com>
X-Lms-Return-Path: <lba+26b334c13+e70c86+kaihong.com+zhangjiaqi@kaihong.com>
Subject: [PATCH] pwm: sti: disable clocks on enable error paths
X-Mailer: git-send-email 2.34.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: zhangjiaqi <zhangjiaqi@kaihong.com>
Content-Type: text/plain; charset=UTF-8
Cc: <linux-pwm@vger.kernel.org>, "Zhang Jiaqi" <zhangjiaqi@kaihong.com>, 
	<stable@vger.kernel.org>
Message-Id: <20261229055839.3417715-1-zhangjiaqi@kaihong.com>
Received: from redroid-ThinkCentre-M920t-N000.. ([112.80.34.38]) by smtp.feishu.cn with ESMTPS; Tue, 29 Dec 2026 13:58:42 +0800
To: <ukleinek@kernel.org>
Date: Tue, 29 Dec 2026 13:58:39 +0800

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
