Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433091;
	b=N0hR5e4LutuZ7pQVZKd/DTpd4+WMFnXgOpejTOaiHRwls4lL8iwiAbNPLhZSPBHnpdJ7
	 mNZTfq8WkhtL7nCgyz7LLcr2ek6oaRU1T/JPcw8MgtOjMd5inJW9q3JNXTt4/LgbNBAnr
	 49YrcZfgBL0eHbSzINClCxfND4eLxQlNKQf9dBCRXqhO/aBqnWfPMYrSetU866QJS5P3o
	 yraxiR9iNmsgTRgGA+f2kfEK3s1yJTSzO//BbJI4IH+IJ446g3r3ygdjL+9pakqO0gbQM
	 41CA8ABYRFbxbO6VXhAjEYUSrEQaSbka8GicJco8dR+awoQYphU5/YBzkp7QeYlSl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433091;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=mWqmYluX1olT3iGDMAzd6QVJCK8TPz6OsBSfuVrRHA4=;
	b=Ci/AujCNkaD/siys9GS7V+kIR2AcrJXpFPc79KOgOy9n7sTds3EXRmc3FGGKJ6EeLKK2
	 9r3qp00dFhCbsxRDPzzyX6KzFnPy1kwCwNBgUq3kMdpxfwWTVj+pJflKVrJOa/IgY5X1L
	 XJJYWqAriOVvJlwPg5Z6Gaj97Xk2oRPb4cI4sRzHBjhcF0Q5sYNgnbfjjmfEfMztbrSHD
	 k91GDlmpKeyhFKKkAV5569J7mdmPOaNP6TqJUCSv1alSzisonM+hpUDz9OdCmluYEtzIV
	 OTmEoByUV6inAGB2PrH2QMP1fne9+RfqFJkKojnethLlfD6lzL/9aYr5odI/kRp4ZAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHoXsz9A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB47606A680;
	Wed, 16 Dec 2026 14:58:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fHoXsz9A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E5D71F00936;
	Wed, 16 Dec 2026 14:58:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797433091;
	bh=mWqmYluX1olT3iGDMAzd6QVJCK8TPz6OsBSfuVrRHA4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fHoXsz9AYL5VjVq5ERStOxs8AJi6a1OA7uUHOJyYAKSn/pXYiRrKXgVfq2gupNMy1
	 Hb4VfkGtDDnIQEDvDiYKWjBPboasiKwhIyRyfElGT7m/9kVI0GAAVxXxnUgKo/vv1S
	 dDeu96iO2Kxil336Z7BKqsE7UNF8wNLQHPGVNe3fkzodnhu8FUZnOjaVunaPvS81rK
	 A5Qj/XBgaMJ9kUSK1EhgNJjsG+ZvdUZafSR7UG+YAgTJufwqp3jODcP2UoI/tZzh/o
	 yuZ9U7MaZCdsIica7cxtrCZHBut3GEJNSj/3ctDcRrQtMqLy0zzJQiOyTFJg7bWbOO
	 uYtPHzyyVz4ZA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Mark Pearson <mpearson-lenovo@squebb.ca>,
	"Derek J. Clark" <derekjohn.clark@gmail.com>,
	Rong Zhang <i@rong.moe>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Muhammad Bilal <meatuni001@gmail.com>
Subject: [PATCH v3 08/10] platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
Date: Wed, 16 Dec 2026 14:55:50 +0000
Message-ID: <20261216145656.2305738-9-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261216145656.2305738-1-lee@kernel.org>
References: <20261216145656.2305738-1-lee@kernel.org>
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
Reviewed-by: Mark Pearson <mpearson-lenovo@squebb.ca>
Reviewed-by: Rong Zhang <i@rong.moe>
Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Fold Reviewed-by tags from Mark Pearson, Rong Zhang, and Muhammad Bilal (reaffirmed/given on v2)
 - Keep v1 Reviewed-by tags (Hans de Goede, Mario Limonciello) dropped following the v2 rework
 - Rebase onto latest linux-next

v1 => v2:
 - Move yogabook_remove() into an error_remove: rollback label as
   requested by Ilpo Jarvinen

 drivers/platform/x86/lenovo/yogabook.c | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/drivers/platform/x86/lenovo/yogabook.c b/drivers/platform/x86/lenovo/yogabook.c
index 102f078f168d..871c9921f98a 100644
--- a/drivers/platform/x86/lenovo/yogabook.c
+++ b/drivers/platform/x86/lenovo/yogabook.c
@@ -496,24 +496,23 @@ static int yogabook_pdev_probe(struct platform_device *pdev)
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
-		goto error_put_devs;
+		goto error_remove;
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
+error_remove:
+	yogabook_remove(data);
 error_put_devs:
 	put_device(data->dig_dev);
 	put_device(data->kbd_dev);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

