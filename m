Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492097;
	b=NXYvk1T3udO8ORL++F4woembpkoFsDUXe8QptpuKx5jSIElvY9W+cf5nVHIJI1Yyybzh
	 6rALGKU0DtpI/de6X61ycXWc3FWE+kqKSqEYEtjwRmULKHPVnF0V2bQ2PE/8oZHAffc5s
	 wzWT5h3kDXdl8N233w2BAckRcuuhoOMhVkIL86V2iIz68BuHonvr8uYwscDQcorRe98ji
	 /SV5NgRwAmpH6MabBFTp9z92nUkHmaSVzzqeTMwWre8dKzLrZFOMdLaXbBQIeNwT/21UB
	 6zWFcW1kG0edv01fubH4JLsR6mDxUbE8OycRmCWzMbZXfSEN2xxFJhUfpWtE7vByGqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492097;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pwhdZQK6zjuspXVCyPkN1AJe2vFyZMLreaxAoqBRFZc=;
	b=fwTsudZyK/++0vxfd/trS9NDKlq7o9DHS1m2lUtxbbWZ6wWRPZz+p8sND3L+eb4rvto/
	 2C4YbYvqnOyXX87XVpSMHQAtFvg4R3tjSx0AksWp3MuBE61CMDiPuMMLdkGfHcNxVykCg
	 v13e1MnCuCT4E6+lR8F9OnsH7dt5khZPBavEqTJb6binkTti6AoSqQ5PVleADVrv1aKaa
	 Bx5lMTqdSYy9DyOnR093UK0U8C/ZHAD2V9FVBrc8qsRsmCPtyXsSRm6I9+v7AQvVOjPHZ
	 mSZM2Zx6XIJcFf2Zaqzqh1XD4UPgEdR2Sj/+hk8omnLt/3nBTXSxD+6tpZBDR7w4yGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=xiaopeng.com;
	spf=pass smtp.mailfrom=xiaopeng.com;
	dkim=pass header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aosRFbNK;
	arc=none smtp.remote-ip=115.124.28.73
Received: from out28-73.mail.aliyun.com (out28-73.mail.aliyun.com [115.124.28.73])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B9F9606A6AA;
	Thu, 17 Dec 2026 07:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B9F9606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=xiaopeng.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=aosRFbNK
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797492086; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=pwhdZQK6zjuspXVCyPkN1AJe2vFyZMLreaxAoqBRFZc=;
	b=aosRFbNKlGHMbKAkF1NKe65kQb3hl5sO3XG8Cy759tpVjO2cfWwfFnxMA9SErWSnTfNH/ZD9lgTETboprpFXYqD0q7Ol1eQflkgC4yiCpo5TeX/jTmJPhFGFynZ3ZvJEQDSh1fXqgJA1enmolNwR203cUjoCbKrbdChFXYpleAA=
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07718883|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_alarm|0.00196484-0.00120315-0.996832;FP=8754432518882215591|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=guozh23@xiaopeng.com;NM=1;PH=DS;RN=6;RT=6;SR=0;TI=SMTPD_---.kPxVAYY_1797492085;
Received: from localhost(mailfrom:guozh23@xiaopeng.com fp:SMTPD_---.kPxVAYY_1797492085 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 17 Dec 2026 15:21:25 +0800
From: Guo Zihao <guozh23@xiaopeng.com>
To: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Linus Walleij <linusw@kernel.org>
Cc: linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] pinctrl: starfive: check the pins of a group against the pin space
Date: Thu, 17 Dec 2026 15:21:25 +0800
Message-ID: <20261217072125.2323284-1-guozh23@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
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

starfive_dt_node_to_map() reads the pins of a group straight from the
device tree:

    for (i = 0; i < npins; i++) {
            ret = of_property_read_u32_index(child, "pins", i, &v);
            if (ret)
                    goto free_map;
            pins[i] = v;
    }

The number is recorded as a pin of the controller without being compared
against the pins that the controller describes, and the pin is later used
to address the pad control register:

    void __iomem *reg = sfp->padctl + 4 * (pin / 2);

A group that names a pin beyond the last one therefore makes the pad
control helper address a register that belongs to no pad, and for a large
enough pin, memory outside the register window.

Reject such a group while the map is built.

A userspace copy of starfive_dt_node_to_map() and the group config path,
given a group naming pin 2048 on the 4096-byte padctl window, is reported
by AddressSanitizer:

  ERROR: AddressSanitizer: heap-buffer-overflow
  READ of size 4
  0 bytes to the right of 4096-byte region

Fixes: ec648f6b7686 ("pinctrl: starfive: Add pinctrl driver for StarFive SoCs")
Cc: stable@vger.kernel.org
Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
---
 drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
index 37da176cad49..f941d3750675 100644
--- a/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
+++ b/drivers/pinctrl/starfive/pinctrl-starfive-jh7100.c
@@ -577,6 +577,11 @@ static int starfive_dt_node_to_map(struct pinctrl_dev *pctldev,
 				ret = of_property_read_u32_index(child, "pins", i, &v);
 				if (ret)
 					goto free_map;
+				if (v >= pctldev->desc->npins) {
+					dev_err(dev, "pin %u is out of range\n", v);
+					ret = -EINVAL;
+					goto free_map;
+				}
 				pins[i] = v;
 			}
 		} else {
-- 
2.50.1

