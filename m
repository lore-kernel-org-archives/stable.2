Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914564;
	b=wpmUaYNfRl6BZRtArraLL1h51Yc6+NYHpNqK4l60qX1CPm8XWeE6LX9gWhOpLy6DtXSl
	 ZjMHpxxNs152tes3d3HCYwo7tmRsB5SerodImxtzl0Cz0tO+aoS3B4qeMjdBYIaIxClY3
	 d3yY1hhZJleBdHLiJkhTeqgLDUn0SMMjWFAMQT3MskXPPCm6Eanot++nHQ/7uot85NLOQ
	 dmEqpXkek4vOIeQMZT7RNMdB0griNxEXnmpLfuHflBbYG9x0ta2K+3fgnr2XYReE3Cf1T
	 SKgqvC229j6xNyW2xBjf/i2Dpas/6L0e0MZEvHEojlHAi3Z4aoAQqfzlvwlN+K/5rUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914564;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=FyhAxtGUIa5qlxuJrZ0sO0rX7ZkRYAKXJ4ssQd/6W/8=;
	b=0hkivHreQG+dSWnj/uEcc/E7ja/i9jMhPmEcakUiE0YT4BzZiwkcrfBbKC1vNKAFKnG3
	 d/20Y9jDD8vpJVIpBVV/NzeMP5OGxT1fbC2uyDvkHK5ztFYmlBnSoEtsFGMWixDjFVZD0
	 aOcaMm/A9YMdm3ueqi4bOluwrwlwdg2WYp40oJFnseyUfM6NQmoD7XqfZKXShuMRvpi43
	 XjgeLZ44lGxv8UnsIXzd5mrvmMG2rfWMzrIfVMoPdHk42JAFcpONS2slqy1+3qh7dGBsr
	 eksteudYuoT+LiPDiJtjnWzW6Pl9xvsbs/lH0l4jSWIQpcNAO+kXIIaN46C+VoLRoxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiLSvvUO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5730A606A327;
	Thu, 10 Dec 2026 14:56:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MiLSvvUO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD0AD1F00A10;
	Thu, 10 Dec 2026 14:56:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914564;
	bh=FyhAxtGUIa5qlxuJrZ0sO0rX7ZkRYAKXJ4ssQd/6W/8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MiLSvvUOtBwkcapMKwwCMkTDJn2XMLH38wFErezFyTvo+WBdvdFJ7YgscGxzOKCpG
	 VsFz4PpcWP/jlpcdC4D9jwyqXzhM8zPZEOgdz+zULQsbUJad6Sq8+dXWx+/7+/ZbFJ
	 46hsSUuuyunpF+VwRs2F0DfoUwJLIO1sjje4NeoVbxHuYPMUCZTEb/j8FxolG4sl4L
	 uQPLTa6J+s7AoJoABSl7oAKRL+SG/oCu7Q3nqi0f+o7a1KAsis1wGqd+yCj/FpvDN4
	 8TGHwSr19LCr5yde5gYiw/MKyeXAukeiUfA/LNHkYBb7Uzu8iPrJXsrDzf6wOYhd67
	 TrWIO8CxdP/FA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jerome Neanne <jneanne@baylibre.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 6/9] regulator: tps6594-regulator: Bind IRQ resources to child platform device
Date: Thu, 10 Dec 2026 14:54:21 +0000
Message-ID: <20261210145513.2606807-7-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210145513.2606807-1-lee@kernel.org>
References: <20261210145513.2606807-1-lee@kernel.org>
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

tps6594_regulator_probe() and tps6594_request_reg_irqs() allocate IRQ
data and request threaded IRQs using devres attached to the parent MFD
device tps->dev, while registering the regulators with &pdev->dev.  If
probe fails partway through or the regulator platform device is unbound,
the regulators are unregistered and freed while the threaded IRQs remain
active with dangling rdev pointers and block subsequent probes.

Attach the devm_kmalloc_objs() allocations and devm_request_threaded_irq()
handlers to &pdev->dev so LIFO devres teardown frees the IRQs before
unregistering the regulators and freeing the IRQ data.

Fixes: f17ccc5deb4d ("regulator: tps6594-regulator: Add driver for TI TPS6594 regulators")
Closes: https://sashiko.dev/#/bug/linux-5557312d-1058-44ee-a8e4-cb48dab3566f
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/regulator/tps6594-regulator.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/tps6594-regulator.c b/drivers/regulator/tps6594-regulator.c
index 1dc20aedeb64..ab7f3ba942a2 100644
--- a/drivers/regulator/tps6594-regulator.c
+++ b/drivers/regulator/tps6594-regulator.c
@@ -550,7 +550,7 @@ static int tps6594_request_reg_irqs(struct platform_device *pdev,
 		irq_data[*irq_idx].type = irq_type;
 		irq_data[*irq_idx].rdev = rdev;
 
-		error = devm_request_threaded_irq(tps->dev, irq, NULL,
+		error = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 						  tps6594_regulator_irq_handler, IRQF_ONESHOT,
 						  irq_type->irq_name, &irq_data[*irq_idx]);
 		if (error) {
@@ -739,7 +739,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 
 	reg_irq_nb = desc->num_irq_types * (desc->num_buck_regs + desc->num_ldo_regs);
 
-	irq_data = devm_kmalloc_objs(tps->dev,
+	irq_data = devm_kmalloc_objs(&pdev->dev,
 				     struct tps6594_regulator_irq_data,
 				     reg_irq_nb);
 	if (!irq_data)
@@ -829,7 +829,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 			return error;
 	}
 
-	irq_ext_reg_data = devm_kmalloc_objs(tps->dev,
+	irq_ext_reg_data = devm_kmalloc_objs(&pdev->dev,
 					     struct tps6594_ext_regulator_irq_data,
 					     desc->num_ext_irqs);
 	if (!irq_ext_reg_data)
@@ -844,7 +844,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 		irq_ext_reg_data[i].dev = tps->dev;
 		irq_ext_reg_data[i].type = irq_type;
 
-		error = devm_request_threaded_irq(tps->dev, irq, NULL,
+		error = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 						  tps6594_ext_regulator_irq_handler,
 						  IRQF_ONESHOT,
 						  irq_type->irq_name,
-- 
2.56.1.987.g2ec0ab4260-goog

