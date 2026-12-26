Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798309804;
	b=A+hQwikiFkmVwQJFQKaD2fRNyIQukqL7gVQgY9D7axXvq8RfThItKizEwtcLG3TF91Rx
	 KPRQw2aqIm9ZMtBDYWeRaYW9aBAJmFwbKhU366tfv8dLPPPlnwZVGeHGa26FKQaFIXj7J
	 41YhFZtqXVoyHP2RUUNkKSpOIyzogH06UK+d43QoJGrePgyVgiziWKvulE2tngGf53pjG
	 t7OJOv64NHxME03E44ytC8Ri4yO97DfDANQJUudnjuX6XAN4HJUZDN+ep9k1ONPnEccnA
	 29kgECHUfOyrDNjvDh/Z10O5C6GWGusDkkvEI0SRVbgwLgy67KOjNweU+mFtx9fnUdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798309804;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=uvz0pcQTTvrwOcpCa46wjS1qJCYKdrQff4BCEFHt3YF8/vXweqsrf0EbfSCTa3ABLGv7
	 AckFJRqiwOpsad3UwlCH/7HkDdriDyxWyPeeQfD/pPQRzGJ8ggsMk3F3lxnfg55VmC5bV
	 SVjdl7WvEvJ6fozNRlZLIzfihc5kIxHB/FlibFE+SGEOI47AfijJjbP4Z6EeD+fEUWeFg
	 xW7c1Tjknhgvqz7I3g5xsSrTMxtK82PnjNGoaFvzyZl37YCMTXYper4mcIq1l2ko8n7Tf
	 s9d6OcU2fDZJisJ9B8Cc8MmQBFXWULpEa/W4Mqg1xEXCZQxsUbXecYHkOmWpLMqTonw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncpO+cOw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55E54606A31F;
	Sat, 26 Dec 2026 18:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ncpO+cOw
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798309804;
	b=YxXHed3irXqqm/l8s7JWuTHI0ebd0HZFKCDEOkxTnRl8N6GPRBwnCns+i1lEV/Kt+xd2
	 becHSwn0h7xXhi77tmiZyQjXNzmum3VjRhnKbTDu3iWuLxnjO7UWke+VGy7bCH+1/VXex
	 z7akcEUpaMGVfOK/72fgctM1kkzfrrj9SNXyYmgC2MaEkJTbzuw3TbrG2NMwcnnJqMiCO
	 cO+IjrPyy73SoTsyYLNE/B1jAcvx+IX1J66iTEs4m1CeLP+A2vAF5jmu9QtF44iydoDNf
	 OhRm0YozOenKIK+4wQx4NyTnRqTTXB4zh8KlzGNqPYxiEr0Cm0JhextNedVtU91FMNQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798309804;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	b=BbwuzeHSh7cbviB3KXVm2+54CUH2EhRyPjJEBIPlevRD+xUzhQf4D7MLrVthvimoatKI
	 MyLA+OhcUjRaY8VT9GCu/YbOSq10zvt2mYRCbxriyiQ7yIcSdPzOc8uThtc4r9YyzTfSJ
	 Ef2FdlW8LRRSxNL11acv43Wq/xB62wISfscE77mbcK4DjtivQ366xdq8aNUgbjLUxrWNd
	 /F4eDV3rLVcCrteIX0Cr2Wc4WkcMDFlb1juWOH5R8evB3U6TC4bjyglm07Heude29sfCM
	 EMZaIQHUe/g0cmDPx5E72jDiE9fRnqgNVgSj2WX859ScdHHNfv/JQx/eYKNSM7aCw+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8BB3D1F000DA;
	Sat, 26 Dec 2026 18:30:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798309804;
	bh=DN4MetjqjhLS8KyQ32V30b7pdfokgYC9vrKki4rJ64g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ncpO+cOw5vh8eCtkAcYZICjNDTPB8bsYNBwxd8UvU4BQlIBkj1She0X78hCJ7JtdF
	 jYLwhBIrQTJxgAcANUtLEH2d4f2ESd/U+a5gA9z8xrlt1oNGTI8f0txiGdXIfBlOUX
	 kWfERYx4BTa7gths3Tea/5GdzoL+fMk9O06pcOVfM53JYraanfRuGv+aT7g7a2/E+w
	 UkDnOL1jU6pShCL6EnTNd0zN0/AwKJlbbdnKrX3kElViN3lYhGJFgjbMQfpupxUDp0
	 6YaUGwyI+FCI5A9vc/41/dd1+Q4QMH0U+UiLpL7MV1yseJKLFXKU5j4XDg+v+NYugf
	 mzXMDBGaKxpGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B04057DF1;
	Sat, 26 Dec 2026 18:30:03 +0000 (UTC)
From: Bin Kong via B4 Relay <devnull+0x200kb.gmail.com@kernel.org>
Date: Sun, 27 Dec 2026 02:30:00 +0800
Subject: [PATCH v2 1/2] soc: qcom: spm: Remove bogus DIV_ROUND_UP() with
 zero uV_step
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
Message-Id: <20261227-lumia-07-qcom-spm-fixes-v2-1-777c60a4705f@gmail.com>
References: <20261227-lumia-07-qcom-spm-fixes-v2-0-777c60a4705f@gmail.com>
In-Reply-To: <20261227-lumia-07-qcom-spm-fixes-v2-0-777c60a4705f@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, Abel Vesa <abelvesa@kernel.org>, 
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org, 
 Bin Kong <0x200kb@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798309801; l=1332;
 i=0x200kb@gmail.com; s=lumia-b4; h=from:subject:message-id;
 bh=21jm3NZAno1rTUZtA1kSj8tT6uLYCAuh6yMnog9YqOc=;
 b=FO4R30QgQzrDECXLPyYFlF4Af46Uf873AG10JnNb/QYRQo4pNFopDVmcQeJAypGrScXSSIwQ/
 KOCon9ykyfdCLSPbfp69FJOUGAjcj+FQRwtwADxaOzuOC8qbBYxGZA9
X-Developer-Key: i=0x200kb@gmail.com; a=ed25519;
 pk=JxrXstI7t0Ch0PtgQy9T7B6frkqCxfLPD8H4RK9kxxU=
X-Endpoint-Received: by B4 Relay for 0x200kb@gmail.com/lumia-b4 with
 auth_id=1779
X-Original-From: Bin Kong <0x200kb@gmail.com>
Reply-To: 0x200kb@gmail.com
Content-Transfer-Encoding: 7bit

From: Bin Kong <0x200kb@gmail.com>

spm_register_regulator() describes its voltage table via
rdesc->linear_ranges and leaves rdesc->min_uV and rdesc->uV_step at 0.
Executing DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
rdesc->uV_step) immediately triggers a division-by-zero before the next
statement overwrites drv->volt_sel using
linear_range_get_selector_high().

Drop the stale DIV_ROUND_UP() calculation.

Tested on Nokia Lumia 1020 (MSM8960 SAW2 v1.1 CPU regulator bring-up).

Fixes: 6496dba142f4 ("soc: qcom: spm: add support for voltage regulator")
Cc: stable@vger.kernel.org
Signed-off-by: Bin Kong <0x200kb@gmail.com>
---
 drivers/soc/qcom/spm.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/soc/qcom/spm.c b/drivers/soc/qcom/spm.c
index 9da52c255..8247ccc33 100644
--- a/drivers/soc/qcom/spm.c
+++ b/drivers/soc/qcom/spm.c
@@ -451,8 +451,6 @@ static int spm_register_regulator(struct device *dev, struct spm_driver_data *dr
 	 * Program initial voltage, otherwise registration will also try
 	 * setting the voltage, which might result in undervolting the CPU.
 	 */
-	drv->volt_sel = DIV_ROUND_UP(drv->reg_data->init_uV - rdesc->min_uV,
-				     rdesc->uV_step);
 	ret = linear_range_get_selector_high(drv->reg_data->range,
 					     drv->reg_data->init_uV,
 					     &drv->volt_sel,

-- 
2.52.1


