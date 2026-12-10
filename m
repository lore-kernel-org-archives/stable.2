Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893163;
	b=4sP0p4Y6KSouB8JLCa+NXR21agYYwNpE3QlNm5S4j5ulK1bcuMBlfBdMdOxu7ZjRCR+1
	 z92o7X0aaXHtf0FxVlIZuIyX8LUVdX+FotqsGwJp0r5bgYlKCpuzacmF0SEHHBbILdR4b
	 V6o6uUFIMR5Qc3SVNPSkSZr8NClGCcyx7tlQPPPtVg6MO3NCoxYKP8il1Bq3kxBG/c48C
	 wxDg5lnbCi1T61CPyxqGZYf7ah65hvyVWpKdeIMh1+2xQKuMSmA+KhrqSDdwUdRNQINsE
	 o+QrO5DJc4nBFTlCUh1zfvokAQYZjycSB4Dom+p2lzeU3n32X/eOtv8GCNNdazr2Zdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893163;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Az7GzahMZiuxWL16bfnwyJsxpMRCU/4w8etsrsjKU7E=;
	b=0klEw/Var6lnOeyzYwdNHmqBqeHbH+a/p5Xob34OfBYX9xCUA07i/rA8GVWb+c3xtAh0
	 3ow7RqcJvIRx+u4XbsV2S2hQQQgkjh9Ghpqyg20W2f9t5G1iPll5CBUwge/oGCOGYeH5l
	 uoPm8FYKgJh7DPPn4qqu2FH8doBnBA1xLsunwzDZ5osQ9VNkxIaICGZYn0MiEV9h7bw4U
	 5D6ms+EOZ/bzQmkvirJxvFuNVZorBAYawKA87S6STdEOGJKxOXjF/JtEB7oE1qlnBkPsL
	 mj89TODTO5j1EESB9BLMvJx6aWCHGGqJxKty8JMs+U/8bAaJ2hiK5/lINffgt0wJbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.194
Received: from out28-194.mail.aliyun.com (out28-194.mail.aliyun.com [115.124.28.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC646606A323;
	Thu, 10 Dec 2026 08:59:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC646606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.4156336|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00838483-0.00110918-0.990506;FP=16609269904436831397|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kKe1T8b_1796893151;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kKe1T8b_1796893151 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 10 Dec 2026 16:59:13 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	wangxiaolei01@kaihong.com,
	andrea.porta@suse.com,
	iivanov@suse.de,
	phil@raspberrypi.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and RIO regmaps
Date: Thu, 10 Dec 2026 08:59:04 +0000
Message-Id: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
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

Not all rp1 register accesses are made from sleepable context.
irq_set_type() runs with the irq descriptor's raw spinlock held and the
driver also takes its own raw spinlock around the register writes. On
top of that the GPIO chip is declared non-sleeping (.can_sleep = false),
so ->get(), ->set() and ->get_direction() may be called from atomic
context as well; they access the RIO registers through
rp1_get_value()/rp1_set_value()/rp1_get_dir()/rp1_set_dir().

Both regmaps are created with the default spinlock_t, which becomes a
sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
contexts triggers "sleeping function called from invalid context".

Switch both to raw spinlocks so the locks match the contexts the
registers are accessed from.

Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca33..1cc037e38eb4 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
 	.rd_table = &rp1_gpio_reg_table,
 	.name = "rp1-gpio",
 	.max_register = 0xb11c,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
@@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
 	.rd_table = &rp1_rio_reg_table,
 	.name = "rp1-rio",
 	.max_register = 0xb004,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
-- 
2.34.1

