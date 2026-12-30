Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798614763;
	b=LQksGeaAGivt15vkQsDmF3fA35pKKehJNXyXUfETGL9d3IYX0xYMf/QDdfZJjlyFx1/D
	 rQ0vdAQ8hV1bMzp19omZAOza9/9CKpOT/MLk0B3J75L/NM8YyDa3BiVK6FdczsU86D9HN
	 gl39lQW+uuGlotThyleEL2AzOTPnbHp6GGTnYQNIwGHGnEPsYnpKwWogG4Jlnqj+E1ASs
	 a9aGCecP6hW2TXAMjE98XZf8OVM7BJfzc+2AS7wXYCcd4hKmUgmBLyWLY6re4zWDojbeZ
	 sHwgmhdQ6v10c71UrjYMxPpxQ09J1x7T90U9oVNBmYd4zTBZjlrZd6uDkBsrTTSHcoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798614763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
	b=Qh5OUSvBhOaStEjAYH8ahYO47cmdxSGENMPPiXVhwBp6jjwaozI2+PwTe5dzU8T5z4KX
	 P1B36fgQsIaPCPaeqVRg5UJ/6s3i+rJk0UuqKtfN+AEYPWuA+iB/UQaA2xPYOAvHey9iF
	 KfsQbRLdgb491thz4gBb2P3ur2qFPQySgRLn1Q43Sdi46ip8gbI9Ob5FsmgPivoVbnxqG
	 cTuApg1ywbiJB8cjhMQTw2YtbtsXYB9327xX5RY77LYSCZKuH5wKKNDlQeVgrmR3SezIN
	 nFRcXC6IT+ngawmCI3CV+PykRwedSqc1rtdWbcnvPVuun79rb9p30NKifg5Ff0d4Gog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpZeuAdk;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574BF606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 07:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574BF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bpZeuAdk
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc3322c126so1726620a91.2
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 23:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798614763; x=1799219563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
        b=bpZeuAdkJ7LypZ9BVSQUht1deI9w3IeKiABU6WrKGH7iKqqA/YkEHuE1O2aTvCaUK2
         mui200hoLW4UF19nSOLuqAttTm0kG4lloF8UNwhVDLoBJUNTj3xXJ0pJqIgfUr4HfE0O
         YNuY4qS1SHvxUnE2patYbZsSSurk1tz6sEQE1VU6UMC1bjqFN5QxlWWtRV1Mc5z39zlS
         zCHtejM1YvyHV0wPSA4zwKvF+CbpbOdRgJhTcQwMtF+vym32T826qDZh3mma2RJ7nz8N
         +ExBC8HdFvLk7UMOptrH87WRrvRgxybBemR+hipb1aedoQBaNx75t7QeCHzQ1OHW2v1C
         Nxwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798614763; x=1799219563;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e3UtXBhIUobZpRrMU1PS5pVk2REXG/fAWah9VLPHavw=;
        b=P/Q/ThSbF/n/FFc5p5DQPhi+5fkgQwDyO8uDklyVkaIgeUeb97ubqOY6MBe0jfnM/z
         c7Mb6RiyxgGKvV3f8+6i1ZAmn1mwMc+povL4M3VCrWsmwdh90qAQ/rgl2gooot1yfAvd
         9G5lN+e1Z7/AN3o+EkU3fBQn8RJMqPO+lEsiqc24k3KD6fx3eYscwbJp/TAaSToATbvS
         qIIHFcGI9uhrh1NZRRLkqOmZp9U2nk27ut7swZcJJPejlnndSzKalgCnQH/owF3exhkG
         TTuAaWNstWLXYfmF2Jy2re044wM9eIcnblsWBztzCznGNMCHjzrQCjhKaS5OYz0KYcJA
         rGCw==
X-Forwarded-Encrypted: i=1; AL+hErH0mCUPzzrjB6xrQidQuhTYnIP94GjPI3NNLX1z+60WzEGdto2DPcO4XZe/I4DU8srVMOF+Nz8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrmzPc7rDLO9m+4H5pO4QvGIDyKnjMUcgx+0xAW8m3iYaavZ5U
	NVKiQeJYQkbwzFjNXR1X+02fhDzjrgi+FherTjh9pW3QUCnghtpArMPA
X-Gm-Gg: AZFdTZdFQmhsGubOtBO1n2DVwlcQ/naDBI0YBF5fdgr7G6MfqhmblxrdxR1IvBsT46/
	CXk/W6vSJLPSkW1pLjGpOO/xnq9t3RRHsO0oCDZOZuPI4h63NnkTxlHdxUJMNstPc0JStS/6s7F
	TNjXQlHwIWqhf7DcSufz82iK/whJmcP+MSic6Z4sumlCkoADQEqyfvauGqZ0SkTrtP+z0t9Yu0L
	lpRx+LSKTTSBmaKVfw7i4AnFOXBmUQRYIgxGogRdYMGOKFkr+l0VwsGZ61wMoQbgeOMYoIbkcPB
	emZLYb48qqH0Vmjd0T5YS0WdZIhqtyMTcbwyYOtRRr7rLBaqJdxeyWRe8RrzykE0EusxRbPn7rW
	2gHfd9sJAFzh/l4t/bjGka62t5EXQcGP0kLzquJUTotVqSZ8dcJnM46/QmtkPpPtFUj8ILdU4bR
	BUvkNQXWNJsIVbU0OYj72CM3inaci+wzxXcM2dv3o8Kn6ZqXdYZeHre2pEUtwAuwoU6JVx2W+2q
	a45OFSylYZXuM0Na+PQGGJ8QjLsqHryEA8z6PUubgL8TG9Bi/wNbi7jej3ZX7p+dk68J98UJeJ5
	btuCXl9vKKOmPsTBR7pFTgevaxAwVj7YY/0=
X-Received: by 2002:a17:90b:5628:b0:3bc:be52:4255 with SMTP id 98e67ed59e1d1-3bcbe52441amr2667511a91.62.1798614762559;
        Tue, 29 Dec 2026 23:12:42 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm29012300a91.0.2026.12.29.23.12.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:12:42 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Finn Thain <fthain@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>
Cc: netdev@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: macmace: free IRQs and DMA rings in mace_close()
Date: Wed, 30 Dec 2026 15:12:35 +0800
Message-ID: <20261230071235.1412991-1-0xbeac@gmail.com>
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
and clear the ring pointers and DMA addresses after freeing. Allocate
the DMA rings and disable PSC DMA before requesting IRQs in mace_open(),
and call mace_dma_off() again after free_irq() in mace_close(), so an
in-flight or early mace_dma_intr() cannot access unallocated or freed
rings or re-enable RX DMA into buffers about to be freed. Also pair
netif_start_queue() in mace_open() with netif_stop_queue() in
mace_close() so the TX queue does not remain stopped across reopen if
closed while a frame was in flight.

This issue was discovered by static analysis and verified by manual code
inspection; it was not dynamically triggered. The fix was compile-tested
with m68k-linux-gnu-gcc 15.2.0 using mac_defconfig with CONFIG_MACMACE=y
(`make ARCH=m68k W=1 drivers/net/ethernet/apple/macmace.o`, 0 warnings),
and was not tested on physical Macintosh hardware.

Fixes: 8b6aaab8c8bd ("m68k: macmace fixes")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
v2:
  - Add m68k maintainers (Finn Thain, Geert Uytterhoeven) and linux-m68k
    to recipients.
  - Disable PSC DMA before request_irq() in mace_open() and again after
    free_irq() in mace_close() so mace_dma_intr() cannot leave DMA active
    on freed rings (Sashiko).
  - Allocate tx_ring and rx_ring before request_irq() in mace_open() and
    clear *_ring_phys on teardown so an early DMA IRQ cannot see stale or
    NULL rings, and unwind in reverse order on failure.
  - Call netif_start_queue() in mace_open() and netif_stop_queue() in
    mace_close() so the TX queue is not left stopped across reopen
    (Sashiko).
v1: https://lore.kernel.org/netdev/20261229045003.2619124-1-0xbeac@gmail.com/

 drivers/net/ethernet/apple/macmace.c | 82 ++++++++++++++++------------
 1 file changed, 48 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/apple/macmace.c b/drivers/net/ethernet/apple/macmace.c
index 8989506..b8d46da 100644
--- a/drivers/net/ethernet/apple/macmace.c
+++ b/drivers/net/ethernet/apple/macmace.c
@@ -369,36 +369,38 @@ static int mace_open(struct net_device *dev)
 {
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
-
-	/* reset the chip */
-	mace_reset(dev);
-
-	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, dev->irq);
-		return -EAGAIN;
-	}
-	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
-		printk(KERN_ERR "%s: can't get irq %d\n", dev->name, mp->dma_intr);
-		free_irq(dev->irq, dev);
-		return -EAGAIN;
-	}
+	int err;
 
 	/* Allocate the DMA ring buffers */
-
 	mp->tx_ring = dma_alloc_coherent(mp->device,
 					 N_TX_RING * MACE_BUFF_SIZE,
 					 &mp->tx_ring_phys, GFP_KERNEL);
-	if (mp->tx_ring == NULL)
-		goto out1;
+	if (!mp->tx_ring)
+		return -ENOMEM;
 
 	mp->rx_ring = dma_alloc_coherent(mp->device,
 					 N_RX_RING * MACE_BUFF_SIZE,
 					 &mp->rx_ring_phys, GFP_KERNEL);
-	if (mp->rx_ring == NULL)
-		goto out2;
+	if (!mp->rx_ring) {
+		err = -ENOMEM;
+		goto err_free_tx;
+	}
 
+	/* reset the chip */
+	mace_reset(dev);
 	mace_dma_off(dev);
 
+	if (request_irq(dev->irq, mace_interrupt, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", dev->irq);
+		err = -EAGAIN;
+		goto err_free_rx;
+	}
+	if (request_irq(mp->dma_intr, mace_dma_intr, 0, dev->name, dev)) {
+		netdev_err(dev, "can't get irq %d\n", mp->dma_intr);
+		err = -EAGAIN;
+		goto err_free_irq;
+	}
+
 	/* Not sure what these do */
 
 	psc_write_word(PSC_ENETWR_CTL, 0x9000);
@@ -413,15 +415,22 @@ static int mace_open(struct net_device *dev)
 	mb->maccc = ENXMT | ENRCV;
 	/* enable all interrupts except receive interrupts */
 	mb->imr = RCVINT;
+	netif_start_queue(dev);
 	return 0;
 
-out2:
-	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
-	                  mp->tx_ring, mp->tx_ring_phys);
-out1:
+err_free_irq:
 	free_irq(dev->irq, dev);
-	free_irq(mp->dma_intr, dev);
-	return -ENOMEM;
+err_free_rx:
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->rx_ring_phys = 0;
+err_free_tx:
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->tx_ring = NULL;
+	mp->tx_ring_phys = 0;
+	return err;
 }
 
 /*
@@ -433,10 +442,25 @@ static int mace_close(struct net_device *dev)
 	struct mace_data *mp = netdev_priv(dev);
 	volatile struct mace *mb = mp->mace;
 
+	netif_stop_queue(dev);
+
 	mb->maccc = 0;		/* disable rx and tx	 */
 	mb->imr = 0xFF;		/* disable all irqs	 */
 	mace_dma_off(dev);	/* disable rx and tx dma */
 
+	free_irq(dev->irq, dev);
+	free_irq(mp->dma_intr, dev);
+	mace_dma_off(dev);
+
+	dma_free_coherent(mp->device, N_RX_RING * MACE_BUFF_SIZE,
+			  mp->rx_ring, mp->rx_ring_phys);
+	dma_free_coherent(mp->device, N_TX_RING * MACE_BUFF_SIZE,
+			  mp->tx_ring, mp->tx_ring_phys);
+	mp->rx_ring = NULL;
+	mp->tx_ring = NULL;
+	mp->rx_ring_phys = 0;
+	mp->tx_ring_phys = 0;
+
 	return 0;
 }
 
@@ -742,18 +766,8 @@ MODULE_ALIAS("platform:macmace");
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

