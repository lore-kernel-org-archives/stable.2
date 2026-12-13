Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178574;
	b=1N6FjcA3AKchVG9G7k2RN+Hi/Mk9aYi6DDTPPVnK1v9Asvax4o1qd7x9SY/ETzFjve8P
	 Ekx9VF2sxfgTqJKLC3BpZOn66S79qK55Wei8HOSi2lMlvKepG99xp1Dz5B2dRpmxJ5EeG
	 9a0Rds+ZW0bqg7QBJIlFc/tsvy3zNNalJwdgmrGcB27Jp/C/QWRu2IG0qbu7AUy48noCs
	 NCQMZfcOrdtp4bAzouvDsqIBpMXinKD5c552WhJ4gHBp3qz12tSSOaMnEJk/ZeHcOsDn6
	 yz4/C347hy6Q4TlAbS/zMirtNfSExSwCaA6F8mgt4zoCOY+lpD1zvbXqx0fQqdAvQOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QDnIW79UV5kbHWPRml2P2SGFn/EcHr5XXx2Lxj1YF70=;
	b=FEKOHgzwOxbYTOQiIAhY1UHLWCPz2LaJOCYZh94Bj67I7UbCb2QvoNJCAqR+uugmTcNE
	 CwIDMnT2ET+4XsB9vIJBwFH5rB6lY2OmSgixfzlY4omo+drdvpkNQTp7+OpIMgwvUf5Ya
	 4Ziyd4P2rb6hV4PEOLgFbKWFejNHnHii1Jjq2hXym5M44DZSHKxx/gqmyHEb8mPwK0Kzc
	 aRn6aXEawv21uhrwsZxOXkMv+7WTR6okMp2uZv+q4VrwW98je7YB3Z0+Uds5ISeqQNplG
	 FTAiO1raY3LgytfU8pmilIAxuuzYN7m77rrKzWw0m75igfqD4D8lufSgycHCK2Og51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMnGu4Z5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DC58606A680;
	Sun, 13 Dec 2026 16:16:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UMnGu4Z5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F152F1F00936;
	Sun, 13 Dec 2026 16:16:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178574;
	bh=QDnIW79UV5kbHWPRml2P2SGFn/EcHr5XXx2Lxj1YF70=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UMnGu4Z5AsuDGiSP+Yc015NnGB/GPGBDKuuOnj/LW+QqSV/8sJLQnyVzScStwY7Dd
	 LZMr3URxxQxX4vaXLxviuUlJOR042du1E2bp7uV3lFnhuxk7DhyfTr32EpwSMWl2Hd
	 M6wKuSWHM21pEJez/SU/gkYXzGabZJdSU30aBoO5EIGH4fsSNN8lRoZ5kDUqSgXW+J
	 +JLRG08UWu4VYts2aV2qmBT5p8/nbZEjjJ9m240XtJxqYMROnystI/6nCKWTW6omg0
	 13lSbAFh/kCAX+dQVqJYdUL0wX8Bm7EWwwZbP8F/CDH1fwF3lzyBzrjZdCOVlXBXEi
	 hhj4tqVbjZwNg==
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
Subject: [PATCH v2 08/10] platform/x86: lenovo-yogabook: Request IRQ after yogabook_probe()
Date: Sun, 13 Dec 2026 16:13:26 +0000
Message-ID: <20261213161447.3225155-9-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213161447.3225155-1-lee@kernel.org>
References: <20261213161447.3225155-1-lee@kernel.org>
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
2.56.1.987.g2ec0ab4260-goog

