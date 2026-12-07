Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666636;
	b=NQnR7lmQ/McS1k1b6sj9SDZovyq+msxOzzNcwDVsyuWZVUcZUUi2CJg2ptS9O3QETwur
	 HNSA9ESHVkC8TrpjAgxS3KjTU5zNKB2DnmWYK/2vaIuXos8eJGt33M88ri+GEa6wufwbk
	 dXJWujtw3nLmEKrsJ8NKxaG/tE/wQoW61BiPMMUZJfECOvipXlwBPzSyU5TwWy2f7MZYl
	 d5IeX6VPFq2ASr5eKcUronMdq0aH0KzJf4Dv0Fb6+wK5jmSdMhQwGTkv9wu4umpNaqlmB
	 NS6o20zC7FdBKCatuNDYpOiyf3aHeGTauR9QLII99vSPxFmg9U/cu/Ov1giGfSbK/3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+41lnQ0HSWqvcTK3Acd+8S3LSvEsBaIiWOV7vZfxE+Y=;
	b=A+4hyoqEWu8QcUv44xJe1Ea4jgRQ3/hOvIPzui4jQvcJ/VjImNWZBdaMyU4nogE+q+yI
	 sBvMUuSXioxHsk3T0EksAiBUNw9km0lfXCUFRlOXyduxwb/ChkKBv0PxE+f2rpbJbfyBi
	 g5E4PWqOmy4/wvo+BSbqTGeSKl2CdLiQcCfDX5BTbEFu1VhCfI9GykrLcanCRbk6lt6X0
	 EyBCYVjSo0spUCQE+FyqSikvBSJ9ZQoe+ZAwAF817dwxnViYeSMDme3EWfOTAF1XYaLFs
	 0Bs/v83ly181rLY7qR7B5KawgxrRf6FA2ptfsZ1ZATURjufskL7Q+jTOGbYPf8AYDkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDYouoyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB252606A336;
	Mon,  7 Dec 2026 18:03:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDYouoyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA9A41F0093B;
	Mon,  7 Dec 2026 18:03:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796666636;
	bh=+41lnQ0HSWqvcTK3Acd+8S3LSvEsBaIiWOV7vZfxE+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IDYouoyS6WkSvHBpHreqgtyLICWh/MD9QSXu1O6xTLpoI+zv2BSO8wd12hdZ3vsbB
	 b5kLCuvO4i5sMMEgf9vTZ9QATbE8WKWchq8slt51i8yT4RVtXG0xEj6CPOdTu5dU1d
	 qZYnYypO9iNI6c6XxItswSktHj04Ns6ARvEqkDrh9u2xgF4P0v9HdO7w4wCyBu2Rn7
	 siLDT7GRjoQ8ujdNQw5oG9hJUBuF58lhWGh6LeNH8y/RknPAjD5wrfTk7NiuUxSOGs
	 /Hj9jcXBis3G2LejO7RRhXAE3EwU8DrRobkY9zYuIGCmWBjNw1wp83Y10G1Dicfeck
	 xgsVXNJrlmPAA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 08/10] platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
Date: Mon,  7 Dec 2026 17:42:55 +0000
Message-ID: <20261207175250.1097664-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261207175250.1097664-1-lee@kernel.org>
References: <20261207175250.1097664-1-lee@kernel.org>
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

yogabook_pdev_probe() requests data->pen_touch_irq before calling
yogabook_probe(), which initialises data->work.  If the interrupt fires
before yogabook_probe() runs INIT_WORK(&data->work, ...),
yogabook_pen_touch_irq() calls schedule_work() on an uninitialised
work_struct.

Call yogabook_probe() before requesting the IRQ and unwind with
yogabook_remove() if request_irq() fails.

Fixes: 6df1523fa0b7 ("platform/x86: lenovo-yogabook: Add platform driver support")
Closes: https://sashiko.dev/#/bug/linux-6e425505-27f9-4ff2-a77c-95aac646b6f5
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/platform/x86/lenovo/yogabook.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
index 102f078f168d..877cf9c07fce 100644
--- a/drivers/platform/x86/lenovo/yogabook.c
+++ b/drivers/platform/x86/lenovo/yogabook.c
@@ -496,24 +496,22 @@ static int yogabook_pdev_probe(struct platform_device *pdev)
 	}
 	data->pen_touch_irq = r;
 
+	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
+
+	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
+	if (r)
+		goto error_put_devs;
+
 	r = request_irq(data->pen_touch_irq, yogabook_pen_touch_irq, IRQF_TRIGGER_FALLING,
 			"pen_touch_event", data);
 	if (r) {
 		dev_err_probe(dev, r, "Requesting pen_touch_event IRQ\n");
+		yogabook_remove(data);
 		goto error_put_devs;
 	}
 
-	data->set_kbd_backlight = yogabook_pdev_set_kbd_backlight;
-
-	r = yogabook_probe(dev, data, "yogabook::kbd_backlight");
-	if (r)
-		goto error_free_irq;
-
 	return 0;
 
-error_free_irq:
-	free_irq(data->pen_touch_irq, data);
-	cancel_work_sync(&data->work);
 error_put_devs:
 	put_device(data->dig_dev);
 	put_device(data->kbd_dev);
-- 
2.56.1.915.g69d5ec7298-goog

