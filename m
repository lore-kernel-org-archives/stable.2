Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630877;
	b=x3y6Y/DGZRHHhCQm8Ffin4GQxhWZMKBvNBEqBBotNTzo5bi6qVPEqiWHwultZ+ubcRz9
	 NVRvE8mfgdFE+heHeUnoGcIEkwqnKRgcJYo/vH3hjfwku0fTZ4DtrIDpzE2aw/XA1P9PP
	 NxREykjfcvAKLURMKgHJAGOuWJAX0BEvdxJg8VcjGl5C4F1LSJoI7jzZscsoFo25e6+2F
	 Vafl0ow4uJR35e0CC9XsklpYYZeAe2Y0EwlpW1ukdUNZ07TTsV7yFlbwkA7cZQ/pTCAVJ
	 rCE598OH+68/GsRi4C6AB/gSXuHPMI6LAe9XKCYertsrhHUaB47SfiZ1R9kWm4EzVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
	b=Hs/qtvB9jzhqTvhmHNeYVCbZNW+3y1gOxPSwxUDV+QMDQgs8uWk/sCJUtYg40WKnYl0D
	 mNFLUyIqrOMvKhHyxtoaoy1umOzZArZuZgSq1LwBYhXN4hhwWbCAqaBVGc7DlytxqbbD5
	 FqSamQiDLOirtR5wD91UaxrJkMMk0qREzrg0U9EnpnsVgiJL2GFmSW04lAd30GEza55yj
	 JmOsmKr03S/pCibnHWw3UwtgTOAJVdcNmisBY44shqL4AS68C9t33ar0bwH5tlktjfcfX
	 m1QcF1cyLsscGZ19XHQMusRFE3OsMB0ataD6GG8vHb+K7By1jzciNGIV14r3DMQh2kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KV/B/ATU";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDACF606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 08:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDACF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KV/B/ATU
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8d1aec63541so1272191b3a.3
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 00:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796630876; x=1797235676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
        b=KV/B/ATUpIu3Jpn07sPE+s6BPDIB2eTreFdHM8GE5lB0wWM08wdTlyy2VbmcY6ID00
         GEqUjxxsNw9P3f4r/hRV+QMKMAS+CmZVSVHyUS93V7WzBvD5HJ7jSaBMWNcdQVPpT394
         MOl+wqG5AR5rrgs42Kjis1KVx13Fd7t6LbkhERXWhUOZ0vCTqVPj4hyMeFD/sTFiEWde
         Ypcjz8Dw+7eaSyz9k0jxUiQOknoIcoj4lVHkzCTB3a7L5MDbxSUKWsbczoNYGnES0eLK
         zEbBPC6ReNNVH6U+Z1u/U6Y19WZLc84aRvBsgXwwHmlyAtld8J6OhI10OPLx3CDBkUnU
         4RbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630876; x=1797235676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4vX/Aud7197yc4sKlVIFC7TromUjm/gEf6weo7R0QSE=;
        b=AoKbLUPbnclJIvlifw2UieilCkYNET5RFNN/SQuRM+DM/xDOg7INx7MklBfatWfXtR
         DgvLO7K8/VB505GVIAlDNE6tkUYOhjECEkleB99+uNe3BeH4PdXE6pE/l4CGmTS6srbP
         riL0oCken1RWx4FtHVU34VpsUDD1akljmY88QhTAVJCU9Az4isUstBKiY+GpB1giu3lM
         smNtBUNA7eUGk9L2UiOB2cF2X79DUBO7sTXCsk4nzO+ETD/qgcHr/cDbI7HSy5AdWUJw
         7WGuQiI80xLAhrusMCOZEUvoAGGBDXO1kchH7o1vVRlqxrsOaVG0Y3Fhhstz0jPMETaq
         VGhg==
X-Forwarded-Encrypted: i=1; AL+hErHwslFpWTrUP0C2Ln6tVbXSmnfMgiVsM7+M2267b8KNima35Og9IWxPGWbCiQmxBmRQ5J0K2hA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+xiSQaQ7JKsVDSv4nnayrbhXQNC0rG4d2ebAiMKVy7e2NCYShA
	sgEiKNVO+xPYr9quKMamm93k8hJca/a/PGYeQreSErbRVjyWVlPiD0PK
X-Gm-Gg: AZFdTZdtaUrbRWGHmnFFKvMB1OwhqRhE/1eVLBkwJfr4uMInTLTE5lW97ctOS7u6pBO
	xxltagTLerhGlO94fxIEnd+CZSTu5hTVHli5j14HTTvIn8ymc+4eMehddMmNMajm9GBkusLTuyh
	vyjuxmWnK+Lzz88wrhup5Umlgne5kKW1huVQPzD0QRQZRrhanKN4bgvOS/lixWJD53KBXJJ8szG
	ZlAj0TNqhySYMnvZsnKriIFkmu3VJ79V3ltPHxkw8KGFoWZXdx2+PZAmp0siyo+we1qWCLHC0TV
	wfvnV+U0DzLSAuC9NAHHh7Gc3nlK7baOzyLsai+6yPwG1rYoIPChhwT/bKnnwj5j66jtd/pip7+
	bo5O1eeOuJdd+W/Y2Ng8X/pKeIFkUga4FdoL6njOX5cRZtS0XxT+ITaX8as1Ey1ik4cyXfUihum
	WAH6CCR9k3I/i4lNKddGXZrqI6Y2jiaaISM4GAoY8yjKGz6Eq7Ajmnzrt5jkXzwBtNF6y93eEda
	BRgUK8sjfnT/15gnIIytYJeXSCmXFFCslrGLluCvwjeV2E/DGPt7N8hubA6x6YHm7vBXzZ9ybRL
	7Fb6uZk9LLMgxAwFxv/XgRxXRegMUTrSYV7IhzFW3mKLW5xJj2IVlw==
X-Received: by 2002:a05:6a00:244f:b0:8e1:ee85:22e3 with SMTP id d2e1a72fcca58-8e1ee852971mr2113784b3a.44.1796630876074;
        Mon, 07 Dec 2026 00:07:56 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0c77eab9esm1968438b3a.11.2026.12.07.00.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:07:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Ioana Ciornei <ioana.ciornei@nxp.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] dpaa2-eth: defer freeing S/G table page until after Rx processing
Date: Mon,  7 Dec 2026 16:07:48 +0800
Message-ID: <20261207080748.3315082-1-0xbeac@gmail.com>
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

For scatter-gather (dpaa2_fd_sg) frames, vaddr points to the RX buffer
page that holds the hardware annotation (fas, ts, fapr) and the S/G
table. Both dpaa2_eth_rx() and dpaa2_eth_rx_err() call
free_pages((unsigned long)vaddr, 0) right after
dpaa2_eth_build_frag_skb(), while later code in the same functions still
reads that page or frees it on error:

- In dpaa2_eth_rx(), if dpaa2_eth_build_frag_skb() returns NULL,
  err_build_skb calls dpaa2_eth_free_rx_fd(priv, fd, vaddr), which reads
  the remaining S/G entries out of the freed page and frees vaddr a
  second time. Otherwise dpaa2_eth_receive_skb() accesses fas and ts in
  vaddr after the page has already been freed.
- In dpaa2_eth_rx_err(), dpaa2_eth_dl_get_trap() reads fapr from vaddr
  immediately after vaddr was freed:

  BUG: KASAN: use-after-free in dpaa2_eth_dl_get_trap
  Read of size 4
  Call Trace:
   dpaa2_eth_dl_get_trap
   dpaa2_eth_rx_err

Defer free_pages((unsigned long)vaddr, 0) in both dpaa2_eth_rx() and
dpaa2_eth_rx_err() until after all annotation reads complete, matching
the existing recycle_rx_buf lifetime order. Also guard NULL skb from
dpaa2_eth_build_frag_skb() in dpaa2_eth_rx_err() with
dpaa2_eth_free_rx_fd() before error unwinding so the S/G fragments and
table page are released safely without double-free or NULL skb
reporting.

Fixes: 27c874867c4e ("dpaa2-eth: Use a single page per Rx buffer")
Fixes: 061d631f7de2 ("dpaa2-eth: add support for devlink parser error drop traps")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.o with W=1 on
x86_64 (0 warnings, 0 errors) and verified on v7.4-rc5 in an x86_64
KASAN QEMU guest via dpaa2_eth_rx_err() receiving a dpaa2_fd_sg frame:
before this fix, KASAN reports use-after-free in
dpaa2_eth_dl_get_trap() reading fapr from the freed page; after this
fix, 10/10 iterations complete with 0 KASAN, BUG, WARNING, or DMA-API
diagnostics.

 drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
index bb3c55d84..d7793d175 100644
--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-eth.c
@@ -626,7 +626,6 @@ void dpaa2_eth_rx(struct dpaa2_eth_priv *priv,
 		dma_unmap_page(dev, addr, priv->rx_buf_size,
 			       DMA_BIDIRECTIONAL);
 		skb = dpaa2_eth_build_frag_skb(priv, ch, buf_data);
-		free_pages((unsigned long)vaddr, 0);
 		percpu_extras->rx_sg_frames++;
 		percpu_extras->rx_sg_bytes += dpaa2_fd_get_len(fd);
 	} else {
@@ -641,6 +640,8 @@ void dpaa2_eth_rx(struct dpaa2_eth_priv *priv,
 
 	if (recycle_rx_buf)
 		dpaa2_eth_recycle_buf(priv, ch, dpaa2_fd_get_addr(fd));
+	else if (fd_format == dpaa2_fd_sg)
+		free_pages((unsigned long)vaddr, 0);
 	return;
 
 err_build_skb:
@@ -681,18 +682,24 @@ static void dpaa2_eth_rx_err(struct dpaa2_eth_priv *priv,
 		dma_unmap_page(dev, addr, priv->rx_buf_size,
 			       DMA_BIDIRECTIONAL);
 		skb = dpaa2_eth_build_frag_skb(priv, ch, buf_data);
-		free_pages((unsigned long)vaddr, 0);
 	} else {
 		/* We don't support any other format */
 		dpaa2_eth_free_rx_fd(priv, fd, vaddr);
 		goto err_frame_format;
 	}
 
+	if (unlikely(!skb)) {
+		dpaa2_eth_free_rx_fd(priv, fd, vaddr);
+		goto err_frame_format;
+	}
+
 	fapr = dpaa2_get_fapr(vaddr, false);
 	trap_item = dpaa2_eth_dl_get_trap(priv, fapr);
 	if (trap_item)
 		devlink_trap_report(priv->devlink, skb, trap_item->trap_ctx,
 				    &priv->devlink_port, NULL);
+	if (fd_format == dpaa2_fd_sg)
+		free_pages((unsigned long)vaddr, 0);
 	consume_skb(skb);
 
 err_frame_format:

-- 
2.53.0
