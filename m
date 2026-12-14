Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214592;
	b=lD/fNM5lKEbPd6gVljWmQ+p1PCcqT3gc75bnSc46tnniMzxZk5F953y8/ixRoREIYRkz
	 Bv6CUtNgBF59x4KMaihibJKCIuVgRifZe0/9zHydd4pEFZQx+JC27ciTReIASWJF/F91Q
	 HfBSw80DTOFuqB+tMMiYskAHZBm0Q0DFwfqdawdVGpBJk3c7zc6PLslK6/HePRnHp5hpW
	 yK3WiejEoPtSwSkYAgJlabw15Or4Bph3Lhm7Uy9izFhf2xFFkV3644KaAWYothXT0VatD
	 Gj6fTsy9CoOxtD/FG2cB0bLWYHl6rQv7cH8CJ0WdnRWdajhvI+NilvftiJ/17HpWgyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214592;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mAHObxreDHCUhUGNZ0yc5XGouyxzhqetwXHNljIgx7Q=;
	b=hy4Jra4jjtYTY+5VUGp8TkhbEYdOx2Iago80Bd4EuuR18h9mJ4KAhrCqBukqcXm6qp6o
	 +VPBpnyXlXp9lmg3aEHfWYdvLlwZBWHOuBw7Sl84tCsfzxJTS0IZQE1AO3M25yVXHDeL3
	 vHkXfjXVFlGzwBGeKPKa0gkvyXrbOJLzIXpw+o7DKvBp+9KX/OlB5DUY1T+sjwr4uesVC
	 oP6QPWt9EsQsDa2I0CkN0mOtqNEWaY/D7ZzD5zmnxt4nNauPAEtNqHIRDMTm22HrePXK1
	 C9Dia2h748eaCm7A0bprFafcNdazpzullWUP4ufbS/nyxbxF+HDJGe2qORKWIm/fo4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.218
Received: from out28-218.mail.aliyun.com (out28-218.mail.aliyun.com [115.124.28.218])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39552606A327;
	Mon, 14 Dec 2026 02:16:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39552606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.2593471|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.00762284-0.000535142-0.991842;FP=16582238924652226469|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam011083006203;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kNCzOL0_1797214581;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kNCzOL0_1797214581 cluster:ay29)
          by smtp.aliyun-inc.com;
          Mon, 14 Dec 2026 10:16:22 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: andrea.porta@suse.com,
	linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	iivanov@suse.de,
	phil@raspberrypi.com,
	wangxiaolei01@kaihong.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] pinctrl: rp1: use raw spinlocks for the GPIO, RIO and pads regmaps
Date: Mon, 14 Dec 2026 02:16:15 +0000
Message-Id: <20261214021616.959177-2-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
References: <20261214021616.959177-1-wangxiaolei01@kaihong.com>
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
irq_set_type() programs the interrupt registers with the irq
descriptor's raw spinlock held, and the driver also takes its own raw
spinlock around the register writes. The GPIO chip is declared
non-sleeping (.can_sleep = false), so ->get(), ->set() and
->get_direction() may be called from atomic context as well; they reach
the RIO registers through rp1_get_value()/rp1_set_value()/rp1_get_dir()/
rp1_set_dir(). ->set_config() may be called from atomic context too,
and rp1_gpio_set_config() forwards it to the pinconf callbacks, which
program the pads registers.

All three regmaps are created with the default spinlock_t, which becomes
a sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
contexts triggers "sleeping function called from invalid context".

Switch the gpio, RIO and pads regmaps to raw spinlocks so that the locks
match the contexts the registers are accessed from.

Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
Reviewed-by: Andrea della Porta <andrea.porta@suse.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca33..507c6005ed53 100644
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
@@ -1711,6 +1713,7 @@ static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
 	.rd_table = &rp1_pads_reg_table,
 	.name = "rp1-pads",
 	.max_register = 0x8050,
+	.use_raw_spinlock = true,
 };
 
 static int rp1_gen_regfield(struct device *dev,
-- 
2.34.1

