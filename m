Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796203994;
	b=cdGu96XLv4ymyFlIVzwsy7HlP9U8dS/Y50VO8WYJE4jRy68DlY04J3ObrNH/xDB2w0qK
	 +RyrPVsPEMJS35/VEQMBoEUb7oZK6qEYtf8m3Kgz8+HTg2G6tG65KQ6a59inIws+QfYMU
	 Oqo23Azu8R5vdyo3AMLuL1Ms/bx9NHRv3Pt3EBmNjzmhpsKXLvumnAcMHNpmflIxrEPOr
	 WYjnvELOeuZhMzVj4UmxI6iSu11mPg2w/QJnHZKsJHoQGZV+Gz3/B6l6aaDDT0hjy0btB
	 Yph22hKLC1i3PIzi4vl5FpUHCUySiD6utrS6kXrvIjlDt+BWhGiQbbiZ+azyUlu7r7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796203994;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xyN00PnNe/hxv+wqNc8EHFGr86YaY+AclfkByeD+cxQ=;
	b=gq4rx7B+Aokjzs476alH8T8Re5yCuLxRwQTSkueYF4DwEg/oMVAfD3VKsRQYKeYSyvUx
	 qenWXAajZUffw3dN8Vt/tx0JvtBAftHzY/y52tDgZAj5wMU6x9/NgV6MmtMfeYOKTDIVT
	 oLOMeo+XVKA7uMz4bOP9uuh24luAoaOx1gKfbsM8ecxiRCtwB/5lJLBaE24yYduDnLEfu
	 +JkUKQFtu82Ix+znTnTrwQrdEtndj1Pv0udPChmFFYFRe818j015sSn3la5JflLSBkO2i
	 fBijDPvAkUzRjOgjcx8SKoyb5WVOLjpYAOE9aG2tgCOIl6OG0zj33BBVE2bnR35EaPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atcDDNLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0B89606A322;
	Wed,  2 Dec 2026 09:33:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=atcDDNLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30BD31F00919;
	Wed,  2 Dec 2026 09:33:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796203994;
	bh=xyN00PnNe/hxv+wqNc8EHFGr86YaY+AclfkByeD+cxQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=atcDDNLRrz+L+H1P6Ut+n7jI9e5cKxy4xPvz2myiQt9u96d7jTLsSDvwBbY+kSrFt
	 2zbGIEeMJSlh8w873wOL8HNJvg8MONiNdce1dKcwjYWG60S4Z9nzc8EsT67nM35jUI
	 Jv/oew/2f0x/cpTNQTesAj5sOl11K2kP5iQQ8JT/1K58fNHggo3kaJ/44FugJEU7c0
	 kJDe1cSIOtIWk21eXpE6rDqZsrUBjzRkOE1J7LeXMrkwy1Edq38wR1FCnnKjDpBcSy
	 caQg6aKQJUPsOnAUuI3tLsu9PudKQQxzXhCRRO+2oznQBku30Z/sPPG8LV6885OCVS
	 BfhUhV7rCV6aA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig=20=28The=20Capable=20Hub=29?= <u.kleine-koenig@baylibre.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Gregory Bean <gbean@codeaurora.org>,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH 12/12] pinctrl: sx150x: Register threaded IRQ after adding GPIO chip
Date: Wed,  2 Dec 2026 09:30:06 +0000
Message-ID: <8870b35b8eb43112b7aa44e401ec92970520178e.1796203691.git.lee@kernel.org>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To: <cover.1796203691.git.lee@kernel.org>
References: <cover.1796203691.git.lee@kernel.org>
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
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/pinctrl/pinctrl-sx150x.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/pinctrl/pinctrl-sx150x.c b/drivers/pinctrl/pinctrl-sx150x.c
index 0cf68fe22f89..bbc8c4f1f44a 100644
--- a/drivers/pinctrl/pinctrl-sx150x.c
+++ b/drivers/pinctrl/pinctrl-sx150x.c
@@ -1164,7 +1164,7 @@ static int sx150x_probe(struct i2c_client *client)
 				     I2C_FUNC_SMBUS_WRITE_WORD_DATA;
 	struct device *dev = &client->dev;
 	struct sx150x_pinctrl *pctl;
-	u32 irq_type;
+	u32 irq_type = 0;
 	int ret;
 
 	if (!i2c_check_functionality(client->adapter, i2c_funcs))
@@ -1288,7 +1288,13 @@ static int sx150x_probe(struct i2c_client *client)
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
@@ -1298,10 +1304,6 @@ static int sx150x_probe(struct i2c_client *client)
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
2.56.1.911.g883d8bcb20-goog

