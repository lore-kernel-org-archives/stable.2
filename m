Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744018;
	b=VieeBzL1T03e+YF2aPvOcajmqThrmPbIPtesMqPxYjvi7XKpGT5ZA4tT3Q/9nzaR5RAN
	 b8Vd8oVdIOTMWc4Q+0BQ+sInrrLEbcDOuwmZxVJL2qiAo4bllmqvBWfV3MXsGFZn+eEp6
	 co7vfuxWYeQ2TgVRRm1DMltVJxMgGsPZ08PLhH7HQ7LB9oMNzUN0SS2QibeQFVtt2srkN
	 CXBehh5XhxMrHQgJaBlnkBb6c0KhoX55zN+MgYpWpNO0F9vjvk5yfJPMGSGer047qXIjz
	 jgaUx+pqiQLON8ih59q+FSui4TE98w4sNFd51pdGdKMkuQkUTYftlT0uW932ONZdXEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=L164ek8MiTInkL/4vlZwpX74vD9kUduCUvsoZ9aaIWw=;
	b=XcF3DlAgveH5ZkqU0SSPbrQGyMNKuCd/M8tRsQGrjsOg0osCgDGGVnnM/krfTx8WDjyx
	 UwBsDY3fS0wGY9gxRoWkiiQZis4p9xu/DVqXqwgRbwZD4095dLjsBOcN5ddGSONmpGENN
	 Y7xRN55iqvPtofL/zi0hBrPT0tXRRMQSXgsFofklngtBu1RGMt52d0qqzTM+PPOHIZ98U
	 mB2W3mXDLD0kzeGpx92Z/3HgH7NHxv5wHAtBb7RBCG3haNDn1LjH6u1VKhUbWP0lLWqNF
	 NsOdeQKLRqbBdYtJeI8Pdo3UeskPo5WjcwrjJjOvoio5b/UjAt3EBEXDiAQm1VpjStQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiwHauX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3A9606A330;
	Tue,  8 Dec 2026 15:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiwHauX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 403E11F00A07;
	Tue,  8 Dec 2026 15:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744018;
	bh=L164ek8MiTInkL/4vlZwpX74vD9kUduCUvsoZ9aaIWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EiwHauX48lmIy1k8AiL0PTveNIHhfftKpkYLZLEREp42cndceZnGoCR7fJL/go6SR
	 zPe3q+KIr4ca5f1CNOQS541/xF9q32foF0yba7t0vrnDA9CppvMTh4mJFY0wbiwZDZ
	 0VdXQYdLeHTm1GRLDLq1k+jlZSCnuNyoXHrRrpxlriSsjb6pPaIpdKBi2C+ylNkcvN
	 NvH5hAsORzyeFubejpYgFA8W2Je7iEV4AyEIvB8D/KLTekn7cwnLe/Jzwc67LnkkpL
	 kqhyKXKpp+W+lVTFasDA6pPsx/qbCkxc/c9ZrHxC/J1hBMpyFQ98FxAOi8Mo0eQig0
	 uIb+u2687CE/g==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Gregory Bean <gbean@codeaurora.org>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 11/11] pinctrl: sx150x: Register threaded IRQ after adding GPIO chip
Date: Tue,  8 Dec 2026 15:30:25 +0000
Message-ID: <20261208153145.1241156-12-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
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

sx150x_probe() calls devm_request_threaded_irq() with IRQF_SHARED before
devm_gpiochip_add_data().  If a shared or pending interrupt fires before
the GPIO chip is registered, sx150x_irq_thread_fn() passes a NULL
pctl->gpio.irq.domain to irq_find_mapping().  Because devres tears down
resources in LIFO order, this ordering also removes the GPIO chip and
its IRQ domain while the threaded IRQ handler is still active during
probe failure or device unbind, causing a use-after-free.

Move devm_request_threaded_irq() after devm_gpiochip_add_data() so the
IRQ domain is created before the handler can run and torn down after the
IRQ is freed.

Fixes: 0a04d767af8c ("pinctrl: sx150x: Use irqchip template")
Closes: https://sashiko.dev/#/bug/linux-a189ae4f-4985-46ad-acce-6092c69d60e0
Cc: stable@vger.kernel.org
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Collect Reviewed-by tag from Neil Armstrong

 drivers/pinctrl/pinctrl-sx150x.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-sx150x.c b/drivers/pinctrl/pinctrl-sx150x.c
index 76c37c0c2407..4e1c8c2ad520 100644
--- a/drivers/pinctrl/pinctrl-sx150x.c
+++ b/drivers/pinctrl/pinctrl-sx150x.c
@@ -1165,7 +1165,7 @@ static int sx150x_probe(struct i2c_client *client)
 				     I2C_FUNC_SMBUS_WRITE_WORD_DATA;
 	struct device *dev = &client->dev;
 	struct sx150x_pinctrl *pctl;
-	u32 irq_type;
+	u32 irq_type = 0;
 	int ret;
 
 	if (!i2c_check_functionality(client->adapter, i2c_funcs))
@@ -1289,7 +1289,13 @@ static int sx150x_probe(struct i2c_client *client)
 					"unsupported irq trigger type %x\n",
 					irq_type);
 		}
+	}
 
+	ret = devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
+	if (ret)
+		return ret;
+
+	if (client->irq > 0) {
 		ret = devm_request_threaded_irq(dev, client->irq, NULL,
 						sx150x_irq_thread_fn,
 						IRQF_ONESHOT | IRQF_SHARED |
@@ -1299,10 +1305,6 @@ static int sx150x_probe(struct i2c_client *client)
 			return ret;
 	}
 
-	ret = devm_gpiochip_add_data(dev, &pctl->gpio, pctl);
-	if (ret)
-		return ret;
-
 	/*
 	 * Pin control functions need to be enabled AFTER registering the
 	 * GPIO chip because sx150x_pinconf_set() calls
-- 
2.56.1.987.g2ec0ab4260-goog

