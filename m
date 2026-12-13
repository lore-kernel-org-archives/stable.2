Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183401;
	b=0fvj3uoEHsNDRhStNC9DpFpovl/6aimsg+C1ecTXk8I0W09MohnETIUXn671RaX5NUi4
	 Fzru2Cf2r/KJyeklmBkcSwu6OakmPRpub4yZs2KKTL/vtk1bx2pwOgvsw4Eb3fV+wmRB0
	 vyf52/+akksnk8VzXpb/A9DxBIReygPiikW6W1TyJhNfX/kM6xmj+/Wh0OI3db5z3KL1R
	 /hpytr/4oylHAY+Kk1ovcEtAhCKNhTkvZYMBzaySRKDCiz3uxMilfDuQ9nuXkcyS3vt2f
	 LKr4Xnn1GRK5m4NzEdV6bIRoKAdZlfimQCr8oMr2MbFdqsgikzCsdxUvSd6LuK4k+zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ugIvNAl4tXSzfpYiF+H+aoAdH0FOgRGCZtiYU6iO+mA=;
	b=BJTp82j+4woRh6w02QvJ2yWIu4r+BvxEXZQpHAeM6f0OuAqiJp3R0oFGK8H3/JxsNtpO
	 vJOAPU0oURI4I7vvG2f2MnMOrCGqiWMf9Pp7CWIfEhinAe2qGIQnMTHG4IQJ/XHGKeqWc
	 ZlYL6mjh0LR90GYfDfRPv0O2B9x8ZX9ooYWwvY2bFERnGDvs54G3dadHY65IbwLJjQIuQ
	 5A5klFYuNHFsAjyPB8vkmIX8l051dygVw0jd5Y5T9YNiH0itILSOKTS2WmoEMZJ3ytzrU
	 eGYZ0JQG6LyxB8lsJkcD6E86p6R1dxvhwh0X9MVu46AO3ApMkqM85Fse7c9pckABppg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkeLWSzY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A92606A329;
	Sun, 13 Dec 2026 17:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RkeLWSzY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6971F01562;
	Sun, 13 Dec 2026 17:36:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183401;
	bh=ugIvNAl4tXSzfpYiF+H+aoAdH0FOgRGCZtiYU6iO+mA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RkeLWSzYNx0GZaLJmI4n40IPiuEBwUXI0OvWg05Pk4NWMmG4XO2AMFRl/Sk6LpwSd
	 v/2m+L0Yq4vaZc/I4v09yHSO2f2JLuoCCP6APb623xsCAqnhQJ4DWZBillzQqSZxAw
	 taYHmSv+mxwp4E9gQB7NdKmenGZKrj1HVlvXYYbXyc2AHA78wGE8Av+BWo7rsO1r5w
	 EhjiZai+mf48V9WjepCgA7P5thaSPgzh/jWgCjct6LWsi0WV1ucLSTUeVjoWD7ZPmx
	 gHmM/OEROIJO0yVJ4xoWSuL4r7WeGVvbCCuw5gCNCzgfHE+jcpROWi/t7uEGUFs5i7
	 fXJBDDwogBN9g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jerome Neanne <jneanne@baylibre.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v3 1/2] regulator: tps6594-regulator: Use dedicated handler for external regulator IRQs
Date: Sun, 13 Dec 2026 17:36:18 +0000
Message-ID: <20261213173630.3569645-2-lee@kernel.org>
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

External regulator and VMON interrupts are registered with a pointer to
struct tps6594_ext_regulator_irq_data, which has no rdev member, yet
they reuse tps6594_regulator_irq_handler().  That handler casts the
pointer to struct tps6594_regulator_irq_data and reads irq_data->rdev
out of bounds before passing it to regulator_notifier_call_chain().

Add a dedicated tps6594_ext_regulator_irq_handler() that operates on
struct tps6594_ext_regulator_irq_data and logs the trap without calling
regulator_notifier_call_chain().

Fixes: f17ccc5deb4d ("regulator: tps6594-regulator: Add driver for TI TPS6594 regulators")
Closes: https://sashiko.dev/#/bug/linux-e6806c5e-76ed-41e2-924e-7110aa9f7d58
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Drop the unreachable event_name[0] == '\0' check per Mark Brown
 - Split out from the earlier batch 2 series into a tps6594-regulator
   series

 drivers/regulator/tps6594-regulator.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/tps6594-regulator.c b/drivers/regulator/tps6594-regulator.c
index fb61a63c77b1..82afb85d99b3 100644
--- a/drivers/regulator/tps6594-regulator.c
+++ b/drivers/regulator/tps6594-regulator.c
@@ -510,6 +510,16 @@ static irqreturn_t tps6594_regulator_irq_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t tps6594_ext_regulator_irq_handler(int irq, void *data)
+{
+	struct tps6594_ext_regulator_irq_data *irq_data = data;
+
+	dev_err(irq_data->dev, "Error IRQ trap %s for %s\n",
+		irq_data->type->event_name, irq_data->type->regulator_name);
+
+	return IRQ_HANDLED;
+}
+
 static int tps6594_request_reg_irqs(struct platform_device *pdev,
 				    struct regulator_dev *rdev,
 				    struct tps6594_regulator_irq_data *irq_data,
@@ -828,7 +838,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 		irq_ext_reg_data[i].type = irq_type;
 
 		error = devm_request_threaded_irq(tps->dev, irq, NULL,
-						  tps6594_regulator_irq_handler,
+						  tps6594_ext_regulator_irq_handler,
 						  IRQF_ONESHOT,
 						  irq_type->irq_name,
 						  &irq_ext_reg_data[i]);
-- 
2.56.1.987.g2ec0ab4260-goog

