Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331406;
	b=EDcjmmfYyKyrMF44wVKvxVfzAgloy9m5Khwg/nAFTduRQjc1NTB7J/+b6LS0DQCzpE1B
	 2zsef+VGGCTp3Q0fa4Q7LHBGNYGaSD943E+Hu3/jY61o8b4KgZT+VY8QyjBkt8g5lX1oh
	 u3SY7wvHTzSOGjz5Pj3mGmA8xebvaodGEcqNErDJKw7kk7BWE+1BY95gC0obyxSNSTZD4
	 Og0uRcyjcBGGNbN3vSD29sXOHikVkVaMigvsbY9QrxNmottq7oiZZdLTyO3bnml+FxXRg
	 2gTu3MwKjjcgmAReHQcma2N4FW/ii9MY+gO7g6XcT0PjTAqjVfu6pq4BkZ1M/KcKUDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331406;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Dv7MoYd2av95bX2yATZmzEDm5hzGxE94Dj9TJWNT0mM=;
	b=LQLjLt222rGaJwQWIcWEJwTysvRpwKq1YKS1pniHWJltf/fy06bVkLCHO9J90Ir1kc1b
	 LeP9/yb/xV7EbQAE8N/uet86sEz5KXV3fb+4MmUQxmMgGOpI0YMrgHPi2vQwRV6ZSsSXG
	 AnPGbgup6HMCj6B6i5jkOp1/nJYO3MwF+kGq+xG+TkqubejnDeMvbFS8zeZooYcT1VovA
	 p9FJs/Tt/s3AUhK0kHwAIjjhcISDqd8mNUMuXHUTgVy+tuwvnjzbt4mvN5/kR3j2r434N
	 jqUTh5fio6C5AKA2VXEHPziVLEF6KeD4sOO93JIVD9Wf7fLgFVONJAOPDJR/iZHBiWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jahS3jNN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0C6606A322;
	Thu,  3 Dec 2026 20:56:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jahS3jNN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 965A01F000CE;
	Thu,  3 Dec 2026 20:56:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796331405;
	bh=Dv7MoYd2av95bX2yATZmzEDm5hzGxE94Dj9TJWNT0mM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jahS3jNNeoAOlzvjk5fC8SW14muHq8v4vY0XHTRoLbxywgQrT7UlyYUt7u4fRJgf4
	 WE9+WICRGYSavPCO45e7OhbIE2lv9b7J3jhnLHY7daGepgJ3LPuaRe0MJX+qgVgMfo
	 dDOCSot9MTmFx9nSZdnJ/Wi+x+obUXyIzOViZLKTIbbzRE+5c21jVqG9JgKZf/GJxz
	 DQ2e+SlTtgbV1uLi5yH9R8VXplkgpARsvuWO4GBN9gg7wapE3mig7DjBr09w5PqwFt
	 yFQfkxQDJT1NO43+I0Sidxrt75gbX/P4eGDrDzAd6gPa6sYnMmL9IiCKw6gNi7oF9I
	 nVoK6D2zYrsxg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Rosen Penev <rosenp@gmail.com>,
	Thomas Petazzoni <thomas.petazzoni@free-electrons.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Sebastian Hesselbarth <sebastian.hesselbarth@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Jason Cooper <jason@lakedaemon.net>,
	linux-gpio@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 03/10] gpio: mvebu: Clear chained IRQ handlers on unbind
Date: Thu,  3 Dec 2026 20:55:01 +0000
Message-ID: <20261203205606.3905705-4-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To: <20261203205606.3905705-1-lee@kernel.org>
References: <20261203205606.3905705-1-lee@kernel.org>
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

mvebu_gpio_probe() installs chained IRQ handlers pointing to the
devm-allocated mvchip structure, but neither sets suppress_bind_attrs
nor removes the chained handlers on unbind.  Unbinding the device tears
down mvchip->domain and frees mvchip while mvebu_gpio_irq_handler()
remains registered.

Register a devm cleanup action after installing the chained handlers to
clear each bank IRQ handler before the IRQ domain, GPIO chip, and
mvchip are torn down.

Fixes: fefe7b092345 ("gpio: introduce gpio-mvebu driver for Marvell SoCs")
Closes: https://sashiko.dev/#/bug/linux-de993bd0-1753-40e6-bd77-aa0fb133120b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 6c2bcc5d749c..2f0a6cecd52a 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -1181,6 +1181,17 @@ static void mvebu_gpio_remove_irq_domain(void *data)
 	irq_domain_remove(domain);
 }
 
+static void mvebu_gpio_remove_chained_handlers(void *data)
+{
+	struct mvebu_gpio_chip *mvchip = data;
+
+	for (unsigned int i = 0; i < ARRAY_SIZE(mvchip->bank_irq); i++) {
+		if (mvchip->bank_irq[i] > 0)
+			irq_set_chained_handler_and_data(mvchip->bank_irq[i],
+							 NULL, NULL);
+	}
+}
+
 static int mvebu_gpio_probe(struct platform_device *pdev)
 {
 	struct mvebu_gpio_chip *mvchip;
@@ -1370,7 +1381,9 @@ static int mvebu_gpio_probe(struct platform_device *pdev)
 		mvchip->bank_irq[i] = irq;
 	}
 
-	return 0;
+	return devm_add_action_or_reset(&pdev->dev,
+					mvebu_gpio_remove_chained_handlers,
+					mvchip);
 }
 
 static struct platform_driver mvebu_gpio_driver = {
-- 
2.56.1.911.g883d8bcb20-goog

