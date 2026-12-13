Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183408;
	b=sxPXC7S6vjIkoGru1xe8hdryB/lJv8Yjb6shaqNtFVX537VvURienNClgBn0Pr3Ut3/N
	 26JU9IJhbNCE9gsHItp2oaP8GjvKpX6he/5qZYzkID4IuaQG8fZ0PTrNzxKGLkFQtfy9D
	 icv5FnKlQJEDZ35HennZyErb9x1sFmVBG2sT3CeAVchiEZBBixXUi0SDjFlj3wB2BYRS4
	 HvEYJQTLnP7UAPaEG75IdPI6yv2C0Fr7XPjgZyyaqsRBhhudK8r7do02P9v6VU1HtfsXD
	 v2FK1ntBGeWCGsiinxRuY8EN1EG4N0PWW+DLjVQP10mV/GlmFfJqQg1knPTpG6nHMTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WWH19LmuT1ApnK7W+MAwoQg1tQ9w1UwtlZ/RB3Q6W4A=;
	b=oa9op8mZ7GQO8YBIxJuZCqQxGC6Io+NzAwnt8ihw27UVRJi+y+UBLlgEhKG8sEeev48f
	 54qFgP1h8m0SNuxQUqh2/QwthMlSIsGBS4Rfyeyv0lLduNszXgLiMbShltzUJbdzw5l7z
	 mL+kkpI7DUo7r4/BcIEUFdgwoW8SEgDdfe+vA0xPmZ/dDFQZT/gFCzSPMEuDhAMUKB1VM
	 zr4Dx+IeaadKDAAeZjz9KwZY1OqHxb98OEbq7+HRl59dLPaUQiA1q2CxwOl46Z+72/LTv
	 cN3JBkq6S0qL0zI7qmAbKPeVuJmgwNgkmLoeWEFnCgtnFXiuoc0HxeWMmLkMDYoyENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTgRK0wd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69422606A327;
	Sun, 13 Dec 2026 17:36:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nTgRK0wd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999A71F01565;
	Sun, 13 Dec 2026 17:36:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183408;
	bh=WWH19LmuT1ApnK7W+MAwoQg1tQ9w1UwtlZ/RB3Q6W4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nTgRK0wdqq8b+vdcGYnAMOUjDhPpotg7au/aUHq1A/ldvYEqx0JhRdqHdXAEZwZqR
	 oIlRKF0Kf3nmyc4Z9uedWtlUjw1ClpcGO6GKpCCuu5Rq1P0XCgBSiEqoTF7rb2rRaY
	 BEJUfPFcdtngNp20qJFdaOvs6TqAC8BnQoj83jNm1twnb2nYt4m31SNArQRpyGpMW3
	 jauZRafitnDX4JGFd6o1sMdnFAyNola5noTBeZm4k9Mr/6bHjSEHzZiq7X1L7GGEX/
	 5beOE2NfvrCmEO8RcHqZGuX0eOU9epEzvxhNqG+pshCUUMIOkopRpjjDPfeQl0gfpZ
	 BJIogMfOrO+LQ==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jerome Neanne <jneanne@baylibre.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 2/2] regulator: tps6594-regulator: Bind IRQ resources to child platform device
Date: Sun, 13 Dec 2026 17:36:19 +0000
Message-ID: <20261213173630.3569645-3-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213173630.3569645-1-lee@kernel.org>
References: <20261213173630.3569645-1-lee@kernel.org>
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

v2 => v3:
 - Rebase onto latest linux-next and split out from the earlier batch 2
   series (no functional change)

 drivers/regulator/tps6594-regulator.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/regulator/tps6594-regulator.c b/drivers/regulator/tps6594-regulator.c
index 82afb85d99b3..7453ac8702dc 100644
--- a/drivers/regulator/tps6594-regulator.c
+++ b/drivers/regulator/tps6594-regulator.c
@@ -543,7 +543,7 @@ static int tps6594_request_reg_irqs(struct platform_device *pdev,
 		irq_data[*irq_idx].type = irq_type;
 		irq_data[*irq_idx].rdev = rdev;
 
-		error = devm_request_threaded_irq(tps->dev, irq, NULL,
+		error = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 						  tps6594_regulator_irq_handler, IRQF_ONESHOT,
 						  irq_type->irq_name, &irq_data[*irq_idx]);
 		if (error) {
@@ -732,7 +732,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 
 	reg_irq_nb = desc->num_irq_types * (desc->num_buck_regs + desc->num_ldo_regs);
 
-	irq_data = devm_kmalloc_objs(tps->dev,
+	irq_data = devm_kmalloc_objs(&pdev->dev,
 				     struct tps6594_regulator_irq_data,
 				     reg_irq_nb);
 	if (!irq_data)
@@ -822,7 +822,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 			return error;
 	}
 
-	irq_ext_reg_data = devm_kmalloc_objs(tps->dev,
+	irq_ext_reg_data = devm_kmalloc_objs(&pdev->dev,
 					     struct tps6594_ext_regulator_irq_data,
 					     desc->num_ext_irqs);
 	if (!irq_ext_reg_data)
@@ -837,7 +837,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 		irq_ext_reg_data[i].dev = tps->dev;
 		irq_ext_reg_data[i].type = irq_type;
 
-		error = devm_request_threaded_irq(tps->dev, irq, NULL,
+		error = devm_request_threaded_irq(&pdev->dev, irq, NULL,
 						  tps6594_ext_regulator_irq_handler,
 						  IRQF_ONESHOT,
 						  irq_type->irq_name,
-- 
2.56.1.987.g2ec0ab4260-goog

