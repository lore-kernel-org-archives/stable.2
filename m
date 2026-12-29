Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519813;
	b=OJJBpp85Q3Cf8TOy+mmosPnRoy+NMWrIjP2qMZSlkIV163/uo24FgORdgxX1VkuU9ojA
	 ULtL07WwDU9f7M5nXdTxHJy2+OOjb5qCtbZ3xLkjJPv2DvYhj8L6WNwxhnJDdnimEyDnl
	 B+tvmoDNEmALSQ1+45EQjr4AqFiO0Fp2vyQvT0UyfttKWJ08DX8zvaa4Bq6Au13jt2MPM
	 aaB8NYSdRrzuq1VWCV8DZG6XThbO7B+OgQ5ry/Vmb3qqvjgfWUpXf6hqAoR0u4TDSygGQ
	 kZUcNiyPxJM81e+0W1RCrwzBRXjt1apDFR2QSIriSY563Uca11oJGgon+HQUjcEEYKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519813;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
	b=It2MIB2icpgnmHf6yQ0ytX5VmG6GrDA6D9yMzCtxTjDu4uaYDDKn+F6Ji/kI2JG1Ia1m
	 a3JMr8DsP3ohJ+frfvNUkgtkvMvNKza7sWfrH58RT8P2JrcBjjShJg6+aFJkv7z4Y0Kbp
	 PUSc/VLOP02Nn5kAcmkayQ6yaf5PkIEb3vN4xR6UGH+cDRmouox/4VmpKZ2HjBTJ6TZjs
	 5jixRu0GgoQXMuTu/Qb1RrhSU4lZuoq7+RVYUuo4l0oz1H147eoL+WCkfPm/MCy/Z093y
	 wNkvi7+teYHyIQQNEgw0GGPEqYotMGYi4hLw2ZCGjKsTMrv6z11vkLk5JKUAQ/BTHEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A14606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 04:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A14606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=utl4KTsG
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8f2468a852dso2501146b3a.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798519812; x=1799124612; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=utl4KTsGU892TOKXgc9I1R8z2UlTz/SQtFRcAxMNwhVVN2nfqiShqCUUf2tmDS7vjI
         j1JVHvFP81TFCLitu0bMhffPIeQNNHCARF1yUTI7y97LOpkxKXr6g/9cMYBfy7VjGwlj
         ziV9de1SUbn62xjaZXdnYAKqNT8xxrLSgocqg6hSjBH05UptMfhW+pRJv7qqDt007FWf
         fIY9Cb/tSoiDrK9fAdrdjDBtM++Hd+DpaBkurKUfM/nOSYyCAQpZ30aTgCTawSASfB7j
         zVxfmEDGzekkYEjxatORXhUjjimCEqUs+z+eaisAo/MlLmrkocCs3chbXSK93Ov3/6f5
         cj6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798519812; x=1799124612;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LU7K6PynsHb4wuI12bI87HlesVyMbHcPy45iLpGcBB8=;
        b=QP+Gnsb9TBmfq+I7uqWJz1X6XbtfZlznnAAovARe2q1pIxrxyOm6iWuimOrIynRZYt
         ijtnV1wMHOEjkaGXh3ELGg68U0kwKNTCA6bZptreliW81unZ0zcliowOPHMQpsiIwRPS
         /TJCxqgPVBk0Hywe/Gf2rOmBtTlTRuHhzZLkTZm7LilKufa0sTl0w2RkoKAFdMcZvZj7
         O6uPfegUJnkQBNlSMTd2Nyi6vKdoKWaiQwwgHRrG+Km23hqFPLhvHikNcZOrpWCzaVg3
         LJ19SnyPeO9gEESAtv/gTeiAp6QRoqz9pKkMXthD0nfMqzbERTTOchm42H8Z6M9f0nG0
         xyQw==
X-Forwarded-Encrypted: i=1; AL+hErFg2IbT2dNf7U2mUi7jPNuFeFCaKHCPWvb4BDPVyRNesWSQf6VKJjK5DhuQoWo9zCKhjbcvNpw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzoLs2QVQgYctOoF5CNruS7rjI7aBX+5FMQ0MfE8rr/vugkWmH
	0HHgVVqviVBtlQuQIYf3drx/s0T5Z4yAp8If1NM4fcIMQiVbGfgoQaU0
X-Gm-Gg: AZFdTZdAXjl76NAfOqwMw+IRMzFa0Mk/oAlsIJAn9bCfwMOq1KSsk0MEqMV1ASkvtuV
	w8mcotusKtVf1T3WMEMxLg0dAaywNxZNIQDPq6FmHMZP2ylMN8YpIVeR3vOu6x0TMAz4wZpBVmy
	PKbR0jQ7N3op4kn149IFQOxK2nLd+XxE9FcTtdB9la0HEeRbDMtPAv0KtFaSnnOYRVZkqNWkTVD
	axQGmDFscjwxvr2YBxqXqtio1qrWvsZHUpMD4eAz2FWQRn7+B5j6XTmCbWF2KDCg4WUIiFnyAmW
	ZH7gQ0M3lsG2dmW66k8HCUwS+8g30S3geiL+LfBE7HAeo0F6HkVt7L4vRODU7fDlmICeCXcke1A
	IimN5Yf5nHn+L/jN1nRGT2vwczmKgVngFiz/PA7fykTefnc6QvaiwKHSmq06fICyRfy+zbbNnqX
	zhf3uJwNzKJG2OXOLLyOsPPv3iQmgEmh31TPbKNndMKsGsUoXsOaRl1/HbGQph8zNuLRotc2fSd
	X4u/2bHRsqpT8NnI3AyCrnmdLKk7lAQGzxtP6yJhBzNoaMOy/+71aQk+N7g3BK3rF1XTssQ90G6
	4bDtOUuFplDQDyB6Vb8TxFwnf/n8/GfG1MUWDMwibz+IuLLnVueYLnpciBvQ8eTdOmee+umMQQ=
	=
X-Received: by 2002:a17:90b:3fcc:b0:3b9:59e3:55ad with SMTP id 98e67ed59e1d1-3bbbb7c6b85mr16589722a91.63.1798519811943;
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
Received: from dell (p79656a1e.kngwnt01.ap.so-net.ne.jp. [121.101.106.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc453f585dsm19497886a91.7.2026.12.28.20.50.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:50:11 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] net: macmace: free IRQs and DMA rings in mace_close()
Date: Tue, 29 Dec 2026 12:50:03 +0800
Message-ID: <20261229045003.2619124-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

mace_open() requests dev->irq and mp->dma_intr and allocates mp->tx_ring
and mp->rx_ring via dma_alloc_coherent(), but mace_close() does not free
them. Instead, mac_mace_device_remove() unconditionally calls free_irq()
and dma_free_coherent() for both rings.

Removing a device that was never opened frees unrequested IRQs and NULL
DMA buffers. If mace_open() fails to allocate mp->rx_ring, its error path
frees mp->tx_ring and both IRQs without clearing mp->tx_ring, so
mac_mace_device_remove() later double-frees them. Re-opening after close
also fails request_irq() with -EBUSY.

Move the free_irq() and dma_free_coherent() calls back into mace_close()
and clear the ring pointers after freeing.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/ethernet/apple/macmace.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506e6..fa44c8ac8 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -417,7 +417,8 @@ static int mace_open(struct net_device *dev)
 
 out2:
 	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->tx_ring = NULL;
 out1:
 	free_irq(dev->irq, dev);
 	free_irq(mp->dma_intr, dev);
@@ -437,6 +438,16 @@ static int mace_close(struct net_device *dev)
 	mb->imr = 0xFF;		/* disable all irqs	 */
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->tx_ring = NULL;
+
 	return 0;
 }
 
@@ -742,18 +753,8 @@ MODULE_ALIAS("platform:macmace");
 static void mac_mace_device_remove(struct platform_device *pdev)
 {
 	struct net_device *dev = platform_get_drvdata(pdev);
-	struct mace_data *mp = netdev_priv(dev);
 
 	unregister_netdev(dev);
-
-	free_irq(dev->irq, dev);
-	free_irq(IRQ_MAC_MACE_DMA, dev);
-
-	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
-	                  mp->rx_ring, mp->rx_ring_phys);
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-
 	free_netdev(dev);
 }
 

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0

