Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914549;
	b=XMwpBLazLjJFh4vXBce0lYq4NIENg5w7jC4oC5OAtgX5Q0/4GsurRkHMn28STb3Z/QIy
	 XkXk5iqbAJBQC7af9kU2ayUZ8KOgDlSJOWd8sZ2WtZ4iufrNN+ukB+PnyNlql48pt7VSG
	 cJ41+MIRnzPMZu9nZZX8+8mVMKK/jEImjyPJOAQkM6JlNgyfNS+99PV0EmJOD8oeVpVy4
	 kexLLMyRIACKhudfqNeVMDZiBtpDIIFQOT/xuZK2aYLpKtNUgBsXFKelz9n6nNZWPlZ3F
	 XOweh8RwbwQVvS4M5ycduxKLTkNcTnU+RlRiaAFsPoACZanOsGaLyDdGMpWlmFyQ+Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VTD0zZk0JF/6ARXCQPZ2mGJ6Kx7P7WjERPTCe04gYZ0=;
	b=Sb4QpK0MhWnplqDZOQBaAwIUts6qN0rh4rN97Rn8eULdU7+OprfB6evPBidYgBlFf7AT
	 YETKgxs1lVwz8fiUUqs9B7NVdC26LE5RyvMzvcDlfzAls3X8lB+FoiJmsX6o/AO62mOF8
	 nvuI3s39y5mCF+9DWNPwqgmbQYMaWUOfadx/g932ZhEPXWpzd/bbiAwKMJf4lCW9idPjy
	 uviDXYYEbiXH5AE3WTccUQkcHqU+X7mkbf+IxA0IOaiHIn8ymfj7sk7RZmVDGFWCzoz7L
	 r19obt9xmnZ1nKhawbT+ATAEUQv5+0oaG9M6c1D1EeE6qV5/u8c0nBXOVPzemoU4n+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMFM9uyD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94D66606A331;
	Thu, 10 Dec 2026 14:55:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMFM9uyD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD6AC1F00A12;
	Thu, 10 Dec 2026 14:55:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914549;
	bh=VTD0zZk0JF/6ARXCQPZ2mGJ6Kx7P7WjERPTCe04gYZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JMFM9uyDb++RTk1tHt8cyOORG4q6qqPlsA2bNoF7JJnzP7Ey+C4GwzRcr7VIsmT0+
	 b1jZryHAAueWdZku1X3EAwpDv7O6Nvt4Gi6wjkogYnR0di0On7dld8pXOKincZ4o6V
	 Z0PRsKyeVcAKL5B5f4WVIMF9jkvf2/SUkmWM7TdCln8jywQSJXkqMWOej+6pqsO8bR
	 0LRaIE3+zp1jJMqaaCWJLZ192nsBneZBcSEyKd6pYphPu3MLJJQnA1JZd/X1wkfOqx
	 Z5orV1GIRLuBI7HfyvjKR7XllwWsplrdfigqxgV8vJQmx/q9G/5fbeVdG259D/Z4jS
	 fxk0KKMIi3HKw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Jerome Neanne <jneanne@baylibre.com>,
	Mal Nadar <m.nirmaladevi@ltts.com>,
	Esteban Blanc <eblanc@baylibre.com>,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH v2 4/9] regulator: tps6594-regulator: Use dedicated handler for external regulator IRQs
Date: Thu, 10 Dec 2026 14:54:19 +0000
Message-ID: <20261210145513.2606807-5-lee@kernel.org>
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
 drivers/regulator/tps6594-regulator.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/drivers/regulator/tps6594-regulator.c b/drivers/regulator/tps6594-regulator.c
index fb61a63c77b1..1dc20aedeb64 100644
--- a/drivers/regulator/tps6594-regulator.c
+++ b/drivers/regulator/tps6594-regulator.c
@@ -510,6 +510,23 @@ static irqreturn_t tps6594_regulator_irq_handler(int irq, void *data)
 	return IRQ_HANDLED;
 }
 
+static irqreturn_t tps6594_ext_regulator_irq_handler(int irq, void *data)
+{
+	struct tps6594_ext_regulator_irq_data *irq_data = data;
+
+	if (irq_data->type->event_name[0] == '\0') {
+		/* This is the timeout interrupt no specific regulator */
+		dev_err(irq_data->dev,
+			"System was put in shutdown due to timeout during an active or standby transition.\n");
+		return IRQ_HANDLED;
+	}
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
@@ -828,7 +845,7 @@ static int tps6594_regulator_probe(struct platform_device *pdev)
 		irq_ext_reg_data[i].type = irq_type;
 
 		error = devm_request_threaded_irq(tps->dev, irq, NULL,
-						  tps6594_regulator_irq_handler,
+						  tps6594_ext_regulator_irq_handler,
 						  IRQF_ONESHOT,
 						  irq_type->irq_name,
 						  &irq_ext_reg_data[i]);
-- 
2.56.1.987.g2ec0ab4260-goog

