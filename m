Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441612;
	b=XeLcYY5ehshhIU9xTAfPCSkNlBGHc2rFY5gABaY3xr/wN/P9UeZUtzgqG/rciHGCd84U
	 ii/dD9JoD6qtqvLwi5xLaspVUreNA+Ow9mim9KrnkX2c0Gultk5MLyDt1lqQoi+dzhbbY
	 zCmpDNKyLvvDBGdBq13gCDXcddXZthsqkX6yvdwCj9UcZXXzvDiXuqYrnVmJyYAZwd2jG
	 U+2hvjUPtp2qVxr7A4bSfFoWSk5YPCqSJc1ikAHziDK3LZP9AR98YjKGsj0GT3uev5yTL
	 LJunV2KKD698YQ+KsqkellnDZJsZH2OPMzJdFcuvzUtoZKLpEt8hkIIUeC4wHEDpGUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
	b=wjdXiryJ6iQV0i3uaMRBl+NDlaaG0zvzJ+l6UOUBwWYSV5OjEE5D1m7SLkw7UHcZnOn2
	 IVMvnaaAFMA+8F6GIhfm5Z0mG8y4UH/XX4btlLEI2i9gCxy7PzFlosPw6DTlTYrS+PidI
	 GGe8h5GfaclXvF4LkUtYgpDPKTIneXn03qL02XIWQak35m5AtoB4ah1znHveqqwBmfHp0
	 1RDIuNEjw53x6fgzQZCKDtSSD5lQjOBfBSAwIq7Bb5tnk/eSIaQ12E5BvfQKgZzAZ7Jqu
	 iZpgPhW79+/sahdEHfLis9pt8kwfWTHgAigHbiqBjp7OfAST96Tr99KRYXQNPiLyCwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Fpq/wxrp";
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A9B8606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A9B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Fpq/wxrp
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso2686623a12.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:06:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441611; x=1799046411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
        b=Fpq/wxrp/b7GigL8o1j1EMRTq2U6/vTekllf/IA9lWHU/l5+glg5Rzq1qaiKqmN26J
         L0mWkfs0bAMyu5mg+unoV85B8l3KXBS6AspWgyhS5DE8mmZiPmjgbmNA5bzXeUvKx0MI
         Qdyw2lGXvvazl2c2cz2+DKc3Dl1VWgy4en048xvPhDOWifacRM58otuhSPYdQi10GF81
         mu24y8B5VHP7QLUSzRqbZh7kZcQIhmcwXvMvY/GZFfKEbbx6RFpvy5KCBtPJmoA0oTRw
         bNdOFbjwkAzXG/Lw3LVGZjt5G3/IhgWb1Xbzmqw7/k5JHR4xZBWI58j9cQ1t5tiZRS3W
         NCIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441611; x=1799046411;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j1RzMS5d0z4QBOg0YT1i1x3h2ZuxyD9aVd8BV9BKH9c=;
        b=juHrAGmny0h3vmXZgT6p2WmpeDUDIylI3haidrZ+YQoMB9hTaDLFmR5w6+Lw3yQITq
         l65owRgFxNbGUw5U+zWMGtbx63aMZESS6LMW9T45yYRyWcJccdaAluY81SpJ+eL6JbXO
         eycPJpnFEpWIiuYODeADgH5egT+xy6zdLK8ZqSglcr6ltDF4S4vYT0vY++Mq3OL6iLLF
         I30ua/abMxBF0w56pYAOjoIUuXnrT/z5eOApEBwRzUI71bln6+c9NIvF5mnEFqobLFkq
         wqpXRBF4cc6pfvQKwt3OUNoAWiwKwcIsB1bU61NZAgKtVHVXkl6QH4Fbr1BuZYXIJ8Rz
         rubw==
X-Forwarded-Encrypted: i=1; AL+hErHgTwEJC2kQFD9K2gX9NT07LwgwF92rZELC2YsVqprQDFjvH726Vd1JtXTQURgb3l+wogGf5pk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEuQkydNGOXx1OMqTNKg8HKt5MUy6ZgFBv8HI0nOh+TDp0NpCI
	cRlDGDgTjVWxOH03rBO7zzN02jpkL144RYfyECtnnqxGTzwnEcVD4mbL
X-Gm-Gg: AZFdTZfY5md3+hcSJ7/0NwzqMz+P+JkVM1Zldkd3JzNk79qkFB6hM9nkrpFxQcthuYI
	1nIdamhsQK+0yVqiKgBeSAa/vUrxS1zELnBZISwHFKmpmp8guzVACW8wdNIcvzswrjdl2pDB4W1
	elJFU6SdKuxQ37wcyMVit93uw0km7iUpnnCPvko2RhkuQo8gt1iNSW1mX+m+joxCjbwVMYnSOIp
	BJ2ivskXC5j6R6VXnNjbYA3qFZXdc75A8PYq2DZdqdLFhzSgnHIrso0lArMh4VlSLbakffl/0DV
	JLxh0V1eNMZZpmsk5cFQpOhaBSAd/P/HPZFw1UDg5YMoH7lU1UmwmqkHTZRSxUj/zjX05bKZqFy
	XBRJ+l7Aa5cDHqXQG23UTWfK7s7p3mnwW9X3a6fwukpGPEgoniyTVC2a7owUp8/PhEDMYdK310t
	oUjGXM/KqUp0xFM8k+CZWJn8TMVKZ3b13KeuTO5fCR5s0r9WQ/+xFTURjzKyb1YtEJF8hzlPKy+
	wVgxW4E/6C0fzktvB4JHOoHnXcx8owTlfscAPM+kp0MtAFUa6F6qQSJjxCCHd0PcS+mJGMTsqH2
	fbmcw6l8eBvneXd84Dzr1gzsJOA2AdTKKK3X
X-Received: by 2002:a05:6a20:c786:b0:42f:2215:ddc7 with SMTP id adf61e73a8af0-43067ae65bamr13494950637.7.1798441611454;
        Sun, 27 Dec 2026 23:06:51 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc6csm19310342a12.23.2026.12.27.23.06.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:06:51 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/3] wan: wanxl: widen card->irq to unsigned int
Date: Mon, 28 Dec 2026 15:06:33 +0800
Message-ID: <20261228070635.1922244-2-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228070635.1922244-1-0xbeac@gmail.com>
References: <20261228070635.1922244-1-0xbeac@gmail.com>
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

struct card stores the registered IRQ number in a u8 field, while
wanxl_pci_init_one() requests the full unsigned int pdev->irq and
truncates it when saving card->irq.

If the platform assigns an IRQ number >= 256, card->irq either wraps to
0 (causing wanxl_pci_remove_one() to skip free_irq() completely) or
truncates to an unrelated IRQ line. In both cases wanxl_intr() stays
registered after the card and its net_device structures are freed.

Widen struct card::irq to unsigned int so free_irq() always releases the
IRQ that was requested.

Found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings); the
IRQ >= 256 truncation path was verified by code inspection only. Not
tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index c9873f0..a1c6d2b 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -66,7 +66,7 @@ struct card_status {
 
 struct card {
 	int n_ports;		/* 1, 2 or 4 ports */
-	u8 irq;
+	unsigned int irq;
 
 	u8 __iomem *plx;	/* PLX PCI9060 virtual base address */
 	struct pci_dev *pdev;	/* for pci_name(pdev) */
-- 
2.53.0

