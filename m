Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514843;
	b=LVgsNtjcJzM8DDR9sD1OS0WUPrplrlIvqL/JQpZIPmA/mlPhNpz2X7sOptb/WHIsSbOj
	 RH3ZmjSvr5ScItaYssIRFo7h8dbgGH9cHpyqZCwLte42NX6hQ/hFCB5ccQITouVODLP+Z
	 GqwQuRGHFcsmAvcysTIWyNJHcI8An62hiIClPfISEgpjsSPdeydvHS9SPu0HcxPJ//exW
	 liMoEdRELNAO01DP8jL9iVq6/HbHLG0frUn3NaQY6RH3Bj/dCdn5ord0WBjxalSZVv55H
	 jFI3aZs1NRVV7zuZqHXUt9OVS5mfJ7XbruhsODEIOhb4qUtAwfkAazwv7CHwXV24Lxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514843;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=m8P3Xe0KNoIQ9rQHRLsSZ3KBeTePLu+h4yeSKFNtthE=;
	b=IXu/lTpCLb7IZkd9o31F+EJOiWspaPmEnxyQJs4/PLxyMVZ7nJvMMVSuJxreZ6fGTXi7
	 H2fpL+XzRQ1KqHdLEhVXyPJ8xOss+gCIkNU9f7RO6UECFcI+iv86+85db11t0KHZIr/V1
	 u6IIrhke3SDpsLX4kOTwgS1VCVHheZ25CgYt+w1nFyE46Yz7ElODwX4mOB8abRdcNJCJB
	 rjK7LRBYeBOyBwfCw6hZAYwm3F+0DVEkYk/xdAZy0RoyWqvgFZxHfr/oC1KwJ+uwq4XFY
	 fGNxdUfdLa+HBeYX3t7/IYY2GSdgs2VQs/iORWD44RPrPQCPT1ppZOznkAAwiAhnXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCu01hCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AC54606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:40:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VCu01hCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BCCA31F01565;
	Thu, 17 Dec 2026 13:40:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514843;
	bh=m8P3Xe0KNoIQ9rQHRLsSZ3KBeTePLu+h4yeSKFNtthE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VCu01hCHs2j6P+mV5dD2I2DC0yQ+WN1tQWRtDcF01ouSs3RR1dQbvk5CMHZ08db3V
	 uWELGSjyGYrFfrZfPwJmNGv/EcySOtgnXPUaPaHvuG4kFKpxRc/OHw1etTj6lUdftX
	 Xi+pdvM3kPN7G165h7wjXW/hKAOpwk0qQKs8ApM78oFqs2jh28CZ1+3yuRcHRnbGtM
	 e343XvkUWUJ364KgFqf1lIFiS1N1/1ed5+XEpHIZN1dsqtRupb8TQXDKMh/g12L/mr
	 m1F5eSg9aXdSD9K7owZk2Z1f2VdNckem6WaF/ajDD4JAQRa344sISZZnkXHOZnX9/1
	 HAi5gAt9nLQZQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/6] Input: ili210x - use guard notation when disabling and reenabling IRQ
Date: Thu, 17 Dec 2026 08:40:37 -0500
Message-ID: <20261217133856.2802590-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217133856.2802590-1-sashal@kernel.org>
References: <2026121625-compactor-unusual-9cc5@gregkh>
 <20261217133856.2802590-1-sashal@kernel.org>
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

From: Dmitry Torokhov <dmitry.torokhov@gmail.com>

[ Upstream commit 7c459517252ebbad515a0b6f972454962ca549e2 ]

This makes the code more compact and error handling more robust.

Link: https://lore.kernel.org/r/20240609234757.610273-3-dmitry.torokhov@gmail.com
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Stable-dep-of: 08de403f0d57 ("Input: ili210x - widen the firmware address types")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/input/touchscreen/ili210x.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/drivers/input/touchscreen/ili210x.c b/drivers/input/touchscreen/ili210x.c
index 92aab64b299ef..34ad6c8a9170c 100644
--- a/drivers/input/touchscreen/ili210x.c
+++ b/drivers/input/touchscreen/ili210x.c
@@ -860,19 +860,17 @@ static ssize_t ili210x_firmware_update_store(struct device *dev,
 	 * the touch controller to disable the IRQs during update, so we have
 	 * to do it this way here.
 	 */
-	disable_irq(client->irq);
+	scoped_guard(disable_irq, &client->irq) {
+		dev_dbg(dev, "Firmware update started, firmware=%s\n", fwname);
 
-	dev_dbg(dev, "Firmware update started, firmware=%s\n", fwname);
+		ili210x_hardware_reset(priv->reset_gpio);
 
-	ili210x_hardware_reset(priv->reset_gpio);
+		error = ili210x_do_firmware_update(priv, fwbuf, ac_end, df_end);
 
-	error = ili210x_do_firmware_update(priv, fwbuf, ac_end, df_end);
+		ili210x_hardware_reset(priv->reset_gpio);
 
-	ili210x_hardware_reset(priv->reset_gpio);
-
-	dev_dbg(dev, "Firmware update ended, error=%i\n", error);
-
-	enable_irq(client->irq);
+		dev_dbg(dev, "Firmware update ended, error=%i\n", error);
+	}
 
 	return error ?: count;
 }
-- 
2.53.0

