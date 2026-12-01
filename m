Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796116071;
	b=cORI/kM2JqsD3GmfF5X3TVPUM8unKclbGallmUvVkDCaecHZFceCpgISQeE6ehNgMw+Z
	 EkyLwZtt2fyND38Zb2tLnGoDSQ/Zsbx22waYoxBxmFqxoRVftoiykj0OikSOCNmMRlG42
	 LUbSvOF8lWDLPsQzdHBFwr5mZg6t6GRjrXoHXU1c6E/Nt46DmiYmugJF1sub8lPO+e4JC
	 B9kZZotG83/PHElmDke+hiLxF+zsB4xlbbVGYCpDKQb4Em5RT2ZwkNk4Q/gzczNy0FTZW
	 3aKxMPkzLXORBpDq3Q+o+O1dHDI+SucOZ3r7rNRkHouC/w1W4ZshBn2G6QajUvUqk3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796116071;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6Ho/EBOZe4Txulc6M5BRXfygZqp+Ybf2w4LTd0U3T6k=;
	b=D21xItvQq8m2/ktd5YgqLCSs0MCHZnRF3crwuyjg76E7iJ7tAcCpdLtYeHUNYngmKFLP
	 f+6E4U0FD+8PqzcrVNfntMzcU1Eb3/i2qYR9lySoGuJqLkADH2dqo3b0c5YOvhJ1jnaDN
	 LpArYqh7hkJrxsGwD631vQFxbXEG7GPImFTVSRLN21fdr3cEYi11G4wFKMkB/CzG+o0RI
	 Jx9j7wOegACTGx9cu7MfHQ7hMbgmDtVKth5gKvWjGsFs/TI7ngo7AXc+o/0O/RKggj6er
	 bwDt+LeUOcSzk8BBkYW8nu3SDVr8wCExAxg0zpVrTQdaToxAYKr6OVgH6g2OpkZWgSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.101
Received: from out28-101.mail.aliyun.com (out28-101.mail.aliyun.com [115.124.28.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3EF0606A32C;
	Tue,  1 Dec 2026 09:07:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3EF0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.1293539|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0101656-0.000535806-0.989299;FP=16590024859856888869|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wangxiaolei01@kaihong.com;NM=1;PH=DS;RN=13;RT=13;SR=0;TI=SMTPD_---.kE5VdgD_1796116057;
Received: from nj-vm-261.pxvirt.local(mailfrom:wangxiaolei01@kaihong.com fp:SMTPD_---.kE5VdgD_1796116057 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 17:07:41 +0800
From: Xiaolei Wang <wangxiaolei01@kaihong.com>
To: linusw@kernel.org,
	florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	daniel@dragonzap.com,
	wangxiaolei01@kaihong.com,
	iivanov@suse.de,
	andrea.porta@suse.com,
	phil@raspberrypi.com
Cc: linux-gpio@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
Date: Tue,  1 Dec 2026 09:07:16 +0000
Message-Id: <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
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

The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
is called with the irq descriptor's raw spinlock held, and the driver
itself also disables preemption/interrupts while accessing the GPIO
registers.  On PREEMPT_RT, however, the gpio regmap is created with the
default spinlock_t, which becomes a sleepable rt_spin_lock.  Writing a
register field from that atomic context therefore attempts to sleep and
triggers a "sleeping function called from invalid context" BUG.

This is reachable from ordinary userspace: requesting a GPIO line with
an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
so any application using edge-detected GPIO lines hits it on an RT
kernel.

  Call trace:
   __might_resched
   rt_spin_lock
   regmap_lock_spinlock
   regmap_field_update_bits_base
   rp1_gpio_irq_set_type
   __irq_set_trigger
   __setup_irq
   request_threaded_irq
   edge_detector_setup
   linereq_create
   gpio_ioctl

Make the gpio regmap use a raw spinlock so its lock matches the atomic
contexts the registers are accessed from.

Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
Cc: stable@vger.kernel.org
Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
---
 drivers/pinctrl/pinctrl-rp1.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
index dd0e85c2ca33..99566a25ecb4 100644
--- a/drivers/pinctrl/pinctrl-rp1.c
+++ b/drivers/pinctrl/pinctrl-rp1.c
@@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
 	.rd_table = &rp1_gpio_reg_table,
 	.name = "rp1-gpio",
 	.max_register = 0xb11c,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
-- 
2.34.1

