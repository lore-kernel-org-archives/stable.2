Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797180960;
	b=yp7usV7TXfYnzz/FFODCTrdFOUQd08BFFJ7crHR+YWhdEqa+aQrPQpry+kOSKoQS+LrO
	 tgu/R5y7uCxLciW3D21Az1vPgwrVWjrbpz0R8i+Qpkqy0GeowhwAEZ4aeOAgFnPSb222m
	 wmR4WcgqiDIiFipGMKpV3+2qV6MP9wjrkoUQ6iXicS57eIm2MMIvtr+07x/uCJAf/87gO
	 b6w2GJg9ZB9mmv4DPDQDFjFCGCzxY+p02CIwRFj1MMUY75BKYS88Jz1hqw6EFPMZaeRCa
	 NShUu6TZ7a8tCh1lX+kEduMzufWKoEUPEeL4y6j5l8ApE8P4xpa/8GAdTb8zg9OcN6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797180960;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BU4fOLswq/JmKJ+DBU7RQFPd1OqC3JOZs/1EYP1/cuU=;
	b=THzA75vbL4FYLxlAP+0KlvQv4psrfprzQgKiLdgto4+QpE7Ii45Ik9Lt+GsV5OWXV3a6
	 icF2MMtskinPy4UQunOg3uTt08poxVTOKvRAvFQKykwCXcAcWlBz3psoFv7/DvUlE5Pm6
	 N2uDQY2+2m4fcYdDVLRF78Faa7fTYlMYaGY1HCeitNsDFLG4g71oY5b0Tx5fkF4JrW93x
	 JP+8dltW7+c5ySXFC+QQi26kViYOu3wWgWbaR/admFRnWQe/KUrhyV82Rl3XIDqHFit+v
	 xipRx6rUOIvsuUThUjq8q0+h1/+v01xMAPGJ/RoURXGmnPTvlTllQ5zmXw9dmSGFulQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To+wp2iz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03EB9606A32D;
	Sun, 13 Dec 2026 16:56:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=To+wp2iz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52E0B1F01562;
	Sun, 13 Dec 2026 16:55:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797180959;
	bh=BU4fOLswq/JmKJ+DBU7RQFPd1OqC3JOZs/1EYP1/cuU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=To+wp2iztnIqFPdA5ddQQXDrsz8T+e7qxltodjCvoZcyhyWaCaf5O5DBTUgGXp5sY
	 e3DdE6pD/Es4Eyr71ekzXzdTdCLbmqswaL/2ql5mjRN/c0ajZzakBSPsxL21QFw5Cl
	 bUkYkPgSaHNMWPta8kP7ZvXiALhm9J4Us0Fj9YNKcbioHSgJ7ac1KS2zEzJWJcKqs/
	 31zSUlarQ+xPhTEBsXd68UuOKsXDO5gD8xCbstXJH4V18S7PoOgj1Z8q8o1YcYbKP/
	 STDC6QmoXDTT1uF71xwaMq3XjX4t+0ZWkXcTU5Nb5MC8Pm+dawuCEqvCEXMh35+aFZ
	 Cpn5rbjOHoN+Q==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Vinod Koul <vkoul@kernel.org>,
	Frank Li <Frank.Li@kernel.org>,
	Peter Pearse <peter.pearse@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Joachim Eastwood <manabian@gmail.com>,
	dmaengine@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/9] dmaengine: pl08x: Defer OF DMA controller registration until slave setup
Date: Sun, 13 Dec 2026 16:54:41 +0000
Message-ID: <20261213165545.3432049-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213165545.3432049-1-lee@kernel.org>
References: <20261213165545.3432049-1-lee@kernel.org>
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

pl08x_of_probe() registers the controller with
of_dma_controller_register() before pl08x_dma_init_virtual_channels()
initialises the slave channels list and before
dma_async_device_register() registers the slave DMA device, and
pl08x_probe() does not unregister the OF DMA controller if subsequent
initialisation fails.

Move of_dma_controller_register() after dma_async_device_register() for
the slave device and unwind slave device registration if OF controller
registration fails.

Fixes: aa4734da6674 ("dmaengine: pl08x: support dt channel assignment")
Closes: https://sashiko.dev/#/bug/linux-4e233fb9-3b0c-4442-b601-c6706c9f5aba
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Guard pl08x_of_register() with !dev_get_platdata(&adev->dev) && np so
   DT platforms using OF_DEV_AUXDATA platform data are unaffected

 drivers/dma/amba-pl08x.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/drivers/dma/amba-pl08x.c b/drivers/dma/amba-pl08x.c
index e2bc7d5b2f31..3ba5ec5dada3 100644
--- a/drivers/dma/amba-pl08x.c
+++ b/drivers/dma/amba-pl08x.c
@@ -2676,6 +2676,12 @@ static int pl08x_of_probe(struct amba_device *adev,
 
 	pl08x->pd = pd;
 
+	return 0;
+}
+
+static int pl08x_of_register(struct amba_device *adev,
+			     struct pl08x_driver_data *pl08x)
+{
 	return of_dma_controller_register(adev->dev.of_node, pl08x_of_xlate,
 					  pl08x);
 }
@@ -2686,6 +2692,12 @@ static inline int pl08x_of_probe(struct amba_device *adev,
 {
 	return -EINVAL;
 }
+
+static inline int pl08x_of_register(struct amba_device *adev,
+				    struct pl08x_driver_data *pl08x)
+{
+	return 0;
+}
 #endif
 
 static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
@@ -2942,6 +2954,15 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 			__func__, ret);
 			goto out_no_slave_reg;
 		}
+		if (!dev_get_platdata(&adev->dev) && np) {
+			ret = pl08x_of_register(adev, pl08x);
+			if (ret) {
+				dev_warn(&pl08x->adev->dev,
+					 "%s failed to register OF DMA controller - %d\n",
+					 __func__, ret);
+				goto out_no_of_dma;
+			}
+		}
 	}
 
 	amba_set_drvdata(adev, pl08x);
@@ -2952,6 +2973,8 @@ static int pl08x_probe(struct amba_device *adev, const struct amba_id *id)
 
 	return 0;
 
+out_no_of_dma:
+	dma_async_device_unregister(&pl08x->slave);
 out_no_slave_reg:
 	dma_async_device_unregister(&pl08x->memcpy);
 out_no_memcpy_reg:
-- 
2.56.1.987.g2ec0ab4260-goog

