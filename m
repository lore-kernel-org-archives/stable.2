Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796121055;
	b=JJ/CUDtjVvfqFD28fQDgA3W9ctgZh547XRSHqWuX3jbBCAQvmElW7DIfng+jedreaOnj
	 oyOcnysxrtv1uLUMRLJA2/Nl9T73J5EdgtTZW/FpCkRIRMdYQKwgJDmYKW8Xb3BWDQFL3
	 uNHDXUV5k6qWin6r3fHCmS9qe3kd4CkiK8IsE+ypNynpLyoYQ3IsfKwEZ4BQUotqU2xgr
	 Uk9LB6JFmn9bGB2P07ZVSopYeft4odHby5xDXB4mV7Om/39imB9avWQWVl6l37PjP+dgy
	 0hqWgMxvwaIAgpT47fS2GMXTJ1yeu/xrWgMVgdNlhBNRHPoryM2pHzBtNWMm/n7wjqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796121055;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K2+WISazeVm/Pih/tv75pXfZGC3g7n4PocAfladlJoE=;
	b=nbcI2Fs6vFNSO0FKbu29zeY+rH+WnPjJgSY5M2NyF5sl6QB12ggEOfTFiCjdovWHxgUc
	 +qL/RvDyt7gvMC1rvoSRI/DzjSfYKpMQcWBAfgQyjcNWHhn8Kjkor+rSHdRj1UVeodDSX
	 9afNlTqHib30piDnodn1jqZ+zNv36vehuMsy7dnuYTYbOWODJY7tmSu1KWRjtFw2iAEJz
	 6PAKxNZh7WJXQkEBPX0ADgcR3JPEN4GNxD5cNexCYHbW4r1PuvRjdyKV44JyR/OyM/iTX
	 +C1MCICbuUoIjHwGmiQIDWXuOTofMNlxvnK5YeMqLGMkKdcuOXjlSoJpm39+DT+Fvtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcFa5UOE;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A86C5606A32A;
	Tue,  1 Dec 2026 10:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bcFa5UOE
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796121055;
	b=whwXDcQvbtR3y2E8OXBHy3Ccb16evCujyaM3IeDmXVUximY3MNuIg05U52l1u0wl8FYr
	 bzjoNyiyfKrMi6Qq+KvWxXBsneE8VNcEzqKeYwQclaUe1zXzWWn7vXVQDqrNNalQ9JW6x
	 JX71q7YXmoo7bBZc0ybC3jVbLx1SPTJLmt9qg99+UrKGrvT+6Ic+md6RysoqRGCM61G8e
	 3DZW1Zm68lICJQRlgCXwV9VY8g5Rb75wqdnHX+n/sLTZvajJP2WW6pHR3+D6dqlah3pN5
	 TLGqyFKrJThfoF4OlmoL3FpUHB09Yu8QYtHHjf/mLQxIjFJmUTH2gQQiYdGZJvGWRjw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796121055;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=K2+WISazeVm/Pih/tv75pXfZGC3g7n4PocAfladlJoE=;
	b=WJKiZYzDB+T8A1qdmxoO3pPjzZPk3vy/KeLLfIY+F5fIwoIi4IjjF6XehZOUz/HPusbD
	 ZzzYoxt0pmQCSIosj1HKKx3n+Rqh0td2xLv125Qx/8YxysrGkVDcPFo2FAFqoJKwk3YYT
	 VjIDKtmTYWagxeYWwLt2LfXInEBvoesmluNnAtvD/gx0nJYh47t3lUWDcjyPUd8b2UZji
	 ijy28UnpaMvIDCfQu0vhSHdspid34Wq2cKpRA3aLVnduXULkU+267fommvH7uKWfncLT/
	 7cFY21m6YXr7FWv7fdzh6s4bqsUYK92yoMhl1cb4CU2wSWojLdEDkUdJy9tdXNH9HDg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 813A51F00893;
	Tue,  1 Dec 2026 10:30:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796121055;
	bh=K2+WISazeVm/Pih/tv75pXfZGC3g7n4PocAfladlJoE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=bcFa5UOEL9iZ1++wa3HWqFAc4SDxnkAgMSwlesilW88hvrRNb+o6vgcapphwWG41n
	 Ni1mzEbcWuhRhn/4211+iF/qB2NG+z6WnUFwQZd1Jw5NJnAqUWrx+467dIdwn2BxfE
	 tsSFiJGjWST8xaotdFV5gYIrVbhr0XrkkTSmtjqtJ4MX6MX2BnTCDhXUolacGXVHRO
	 5MjpW0I65bA00cTM8NkfuiWI/SCvmLENpeW2onf2I9N/2ey8Ik/jeavQUKwsPPax62
	 gCI1+U/Hh+bu+b0JITgwh6h1lgmW+MTL1R+C7BAkIvzMOnOiUHWNNF8QQnQ4xlozMo
	 6t0OI9xvILRIw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0D23E4ED1E;
	Tue,  1 Dec 2026 10:30:54 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 10:30:54 +0000
Subject: [PATCH v2 2/2] media: rkvdec: Stop the VDPU383 core on timeout
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-rkvdec-wdt-stop-v2-2-0f2662ea15e8@gmail.com>
References: <20261201-rkvdec-wdt-stop-v2-0-0f2662ea15e8@gmail.com>
In-Reply-To: <20261201-rkvdec-wdt-stop-v2-0-0f2662ea15e8@gmail.com>
To: Detlev Casanova <detlev.casanova@collabora.com>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Heiko Stuebner <heiko@sntech.de>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Alex Kazinsky <a.kazinsky@ideco.ru>, stable@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796121053; l=3069;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=weUMj08AR7XkkWquheXZZtJfiFLwjQv5AhaUv2nCiSI=;
 b=6zRFItsiJlgSiEkKxvQ+TZo0zBnSAnBuja94C4G5Anjm3Pb/g2x7qTX/RjG/Wol4Vg/pTSmjT
 O9TadGmTE7qCmLpPEX5GjmMAgleWvflZmZ/7xTSKxwDQE5s5bXTkoyt
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The watchdog's RK3399 register write does not stop a VDPU383 core
either. Use the IP reset, as the Rockchip BSP does, then reprogram the
IOMMU, which the reset leaves in bypass. No reset line pulse: on RK3576
the DT lines are the BIU resets.

Compile-tested only.

Fixes: fde24907570d ("media: rkvdec: Add H264 support for the VDPU383 variant")
Cc: stable@vger.kernel.org
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h   |  4 ++++
 drivers/media/platform/rockchip/rkvdec/rkvdec.c      | 20 +++++++++++++++++++-
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h
index da46f8601fcce..bd742af9d6f38 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h
@@ -33,6 +33,9 @@
 #define VDPU383_LINK_DEC_ENABLE		0x40
 #define VDPU383_DEC_E_BIT		BIT(0)
 
+#define VDPU383_LINK_IP_RESET		0x044
+#define VDPU383_IP_RESET_EN		BIT(0)
+
 #define VDPU383_LINK_INT_EN		0x048
 #define VDPU383_INT_EN_IRQ		BIT(0)
 #define VDPU383_INT_EN_LINE_IRQ		BIT(1)
@@ -40,6 +43,7 @@
 #define VDPU383_LINK_STA_INT		0x04c
 #define VDPU383_STA_INT_DEC_RDY_STA	BIT(0)
 #define VDPU383_STA_INT_SOFTRESET_RDY	(BIT(10) | BIT(11))
+#define VDPU383_STA_INT_IP_RESET_RDY	BIT(11)
 #define VDPU383_STA_INT_ALL		0x3ff
 
 /* Reference read cache, in the "cache" register region */
diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec.c b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
index 3d40f5f059c33..d6cc88a79f70c 100644
--- a/drivers/media/platform/rockchip/rkvdec/rkvdec.c
+++ b/drivers/media/platform/rockchip/rkvdec/rkvdec.c
@@ -1667,6 +1667,24 @@ static void vdpu381_stop(struct rkvdec_dev *rkvdec)
 	rkvdec_iommu_restore(rkvdec);
 }
 
+static void vdpu383_stop(struct rkvdec_dev *rkvdec)
+{
+	void __iomem *link = rkvdec->link;
+	u32 status;
+
+	writel(FIELD_PREP_WM16(VDPU383_INT_EN_IRQ | VDPU383_INT_EN_LINE_IRQ, 0),
+	       link + VDPU383_LINK_INT_EN);
+	writel(VDPU383_IP_RESET_EN, link + VDPU383_LINK_IP_RESET);
+	if (readl_poll_timeout_atomic(link + VDPU383_LINK_STA_INT, status,
+				      status & VDPU383_STA_INT_IP_RESET_RDY,
+				      1, 200))
+		dev_warn(rkvdec->dev, "IP reset failed\n");
+	writel(FIELD_PREP_WM16(VDPU383_STA_INT_ALL | VDPU383_STA_INT_SOFTRESET_RDY, 0),
+	       link + VDPU383_LINK_STA_INT);
+
+	rkvdec_iommu_restore(rkvdec);
+}
+
 static void rkvdec_watchdog_func(struct work_struct *work)
 {
 	struct rkvdec_dev *rkvdec;
@@ -1802,7 +1820,7 @@ static const struct rcb_size_info vdpu383_rcb_sizes[] = {
 
 static const struct rkvdec_variant_ops vdpu383_variant_ops = {
 	.irq_handler = vdpu383_irq_handler,
-	.stop = rk3399_stop,
+	.stop = vdpu383_stop,
 	.colmv_size = vdpu383_colmv_size,
 	.flatten_matrices = vdpu383_flatten_matrices,
 	.config_cache = rkvdec_vdpu383_config_cache,

-- 
2.55.0


