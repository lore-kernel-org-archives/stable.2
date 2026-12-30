Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622951;
	b=V6otDF12Q7MxA22hFPvqCvRj4u/BTkch/eetMpxfr/MjpmJCT6EGS9dQKSkrlZ52NpRD
	 ssYRlLGmVpNQW1oJLve2Xb4y1twEFHtUB0X8oGRzd5SajOwC4j8s5ne0RsPgHeaOCa827
	 sIsw56YgTdZpEFDNCMdpZUG/EQpVjZDdIy8HBcP2yZjF5jbhsYZrrS8DRWGCTtjLBd3OL
	 +VNDmmWfHm2cp/1pVwj0nOHnrVYkcyX72LsjMlkoXcYaZgGPTmSRu3x0vZt0EJ++XxUFF
	 K74Z47NNy3fn7cKcjXDrfNeiO3IMrqHJjjOCFOraUZc+xPCYiRQojkVPH1PlmSvQAXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622951;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
	b=Yt7ror8SlH6bZ/2eotA4uvkLxx34vV2NiRAt6FYLODaTH4zmiYEOReaP1wmG+tGNhy56
	 RG+tgE1fp0XZRj6IGWg1sdxTjmcP74dXEuvMbF+4ibEK12Yo8Pbu2efqWlPw5kaSUIOtv
	 I2UVmkscGNrTsJwnf3b//4Z3FBtl8QloGKnUoov8k4tDJoJwbh8nA7k5AnkxsBPmUO/LL
	 SAeZlej8AnCL/v4LofW8dNXwdg0HwlBHSiRGL5dl94ZwhokKOzRZxxql9ij0WeGHtX1YO
	 Q7GPtZH7VAhiBfAHZ5RDm6OhfdSGzI8/tjcWaxwEDhGVJuaorW60sV1E0qPN8IYrtMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SztYjLMD;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F84B606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 09:29:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F84B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SztYjLMD
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce3cb325425so2812042a12.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 01:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622950; x=1799227750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
        b=SztYjLMDUCYT8U7kFoeeuPlKC9dEnsrZvKWKMTBEsIm9PPD4UmpmbxZ3ZV2VFDlCt8
         DnT/HWiAHP0bJQWr+10nEQTeav+xwkbChq6qEck88oWTwGSJ+kKP8Bfqs5IisBHHa/sD
         BHqkuqgj05O4mbUNVp5YRK5tXHhztjA0sv6VlVOUXgoj9mizKDtCseX98qfb5OBhw3dd
         auyGEMvgH5pOlFrswFNyR3dPnAMtU6MFGqrS3aZtDl6LaLnZf2YSInaLc8sdbSVUzEZ+
         ZPQJtqT2XLwVXhhaw2kAVyK3AMT0MJBElfwPwvaIsDhVytkjanZ6BzLzHnaBu7HG5SdY
         K/dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622950; x=1799227750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=max/IjgjrvJCGv7salNJ8D3NpPjwxODRf3u3vW74g0s=;
        b=aVC8ztlmGquruh+TQ0IRTIbySq/qAcYwUFedjLqP8EUFxan85rEdGhQ1NkgphdMrTC
         ZBBm+EgXjnQ27ir391ViHPfb3ITVqh0jwtaXGVpyYFsrhPU3DrkvJmEEPJuaAl86XZdj
         LcSLzC4rUc7RU2bQ2nbElPUlSWd/4lklAKZsRNxYx/h0GG03ma/SBHz6pWb3F4V8/o+5
         iQPFm4VTWS9W9yIzOddwRGhIzzyuZQHKVEAogoc24xErd5wbWG0Aw4hyceqdXdDTSX9p
         ADnJF0GdJ1/BPNFZ8NM/ZW5Q87xF7z87GuksZjFRTcDbdV+C8UK07UJNCBqc50fq5KW0
         4T3w==
X-Forwarded-Encrypted: i=1; AL+hErHjcIm+vQ/khf2PjWgaiHvq/GqBfxqyZxfInky8f88e2hVGq9v8laOlhsNwdwb8Di01oKsYTwA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJFpgWtwhFf9uhcfvpaTH4O+W3aP1pBugns4ibxDGnwg5Q2dIr
	Qqb6ffqylqr6c+6rKvDaYzwpL95WX/LQZhta+B2+zROhMKUSDew5LMum
X-Gm-Gg: AZFdTZeXHuqQYok4PInuq3oBZFMQKjfAq1RpxfPxJ6Qj4xnl2jRsSMjdXcUcxB17nA1
	9BHE0Vjfb+o4KGNupK81K3pZlwN/Exp8bdgj2JxL1CZJ3hv+b0wtIlodgVqxfYAyj40zSJ1LkqZ
	QQs71Tnyi451q1UO/ltkwhGZWFnwiT86+oTLz1r0wJKnUoPScL32t58kpVXPyKwjPJapcrrTQCN
	Vnppno2pH9uhYtG9Uv5xN6Glv2eB8ejvruRo5bpgP0Qwt5LamJ2VvNJNFI1UREhw9E/WRNnbJFu
	A11Wu9ywu+916kjqLU1/Wi4zhQGd/qMsZdgJR5aOJXRXSyR5/mO1zHFN9m9q7Y6mbMTUHXabdUT
	5e4pHajRW34eZhXqPz5ULDD3ydEhTJgvjgP5W0dgqkq/iKmOX71srQhzS8JacWXHgu9sp0akhMu
	v8ffR87g00lVMrYHwW+QtToe/aVXNTBmSRS8941lL0SRoZjLqrgLjbk7TD2ajGm2MhiPXKntMwH
	n7eQbgys46c6dTAEOHH1yqd/4YbsXAI4ufsweQz1w6s+EpyXJN1yB6s8Nd+Nucu4QyTgZraXU5U
	TzEPBwv/27gD+XcHgLf/WOw4HoG75nQG2E3ATPFBQIaE2eruotGdW71n1w==
X-Received: by 2002:a17:90b:4a89:b0:3b9:be45:8265 with SMTP id 98e67ed59e1d1-3bbbb4a3bdamr20619526a91.35.1798622950123;
        Wed, 30 Dec 2026 01:29:10 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm10163171a91.1.2026.12.30.01.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:29:09 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v3 3/3] wan: wanxl: disable and free IRQ before unregistering netdevs
Date: Wed, 30 Dec 2026 17:28:52 +0800
Message-ID: <20261230092852.1505970-4-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230092852.1505970-1-0xbeac@gmail.com>
References: <20261230092852.1505970-1-0xbeac@gmail.com>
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

wanxl_pci_remove_one() unregisters and frees every port's net_device
before calling free_irq() and wanxl_reset(). Because the interrupt is
registered with IRQF_SHARED and the firmware enables PCI interrupts in
PLX_INTERRUPT_CS, wanxl_intr() can still run during teardown and
dereference freed card->ports[i].dev pointers.

Keeping free_irq() after unregister_hdlc_device() also leaves two races
even if free_netdev() is deferred: a cable interrupt toggling DCD after
unregister_hdlc_device() can still queue a linkwatch event on a
NETREG_UNREGISTERED device that runs after free_netdev(), and an RX
interrupt arriving after detach_hdlc_protocol() clears hdlc->proto causes
hdlc_type_trans() to dereference NULL in hard IRQ context. In addition,
free_irq() on a shared line expects the card's interrupt output to be
disabled first.

Mask the PLX9060 PCI interrupt enable bits in PLX_INTERRUPT_CS and call
free_irq() before unregister_hdlc_device() and free_netdev(). Because
wanxl_tx_intr() can no longer run after free_irq() and
unregister_hdlc_device() clears IFF_UP via detach_hdlc_protocol() before
unregister_netdevice() runs (skipping wanxl_close()), unmap and clear
port->tx_skbs[] entries before releasing each TX descriptor in
wanxl_tx_intr() (and clear them in wanxl_close()), then unmap and free
any remaining in-flight port->tx_skbs[] after wanxl_reset() stops the
card. After wanxl_reset(), ensure the PCI interrupt enable bits remain
cleared and acknowledge any pending doorbell bits in
PLX_DOORBELL_FROM_CARD.

Note that this closes the hard-IRQ hdlc_type_trans() NULL dereference
window; any ETH_P_HDLC frames already queued via netif_rx() before
free_irq() can still race with detach_hdlc_protocol() in softirq
hdlc_rcv(), because unregister_hdlc_device() in hdlc.c detaches the
protocol before unregister_netdevice() flushes per-CPU backlogs. That
core HDLC teardown ordering issue affects all HDLC drivers and is left
for a separate hdlc.c fix.

The original free_netdev()-before-free_irq() use-after-free was found by
static analysis and manual code inspection; the linkwatch, hard-IRQ RX
hdlc->proto, PLX_INTERRUPT_CS masking, and TX skb drain issues were
found by the Sashiko reviews of v1 and v2 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings). The cable
interrupt and linkwatch teardown paths were verified in an x86_64 KASAN
QEMU guest with mocked PLX and SRAM BARs (reproducing KASAN
slab-use-after-free unpatched and with v1, and passing 10/10 iterations
with 0 KASAN errors with v3); the RX hdlc->proto and TX skb drain paths
were verified by code inspection only. Not tested on physical wanXL
hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 68 +++++++++++++++++++++++++++++++++++------
 1 file changed, 58 insertions(+), 10 deletions(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index 20c05a4..e998d14 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -36,6 +36,8 @@
 static const char *version = "wanXL serial card driver version: 0.48";
 
 #define PLX_CTL_RESET   0x40000000 /* adapter reset */
+#define PLX_INTCSR_PCI_EN	0x00000100 /* PCI interrupt enable */
+#define PLX_INTCSR_PDB_EN	0x00000200 /* PCI doorbell interrupt enable */
 
 #undef DEBUG_PKT
 
@@ -179,9 +181,12 @@ static inline void wanxl_tx_intr(struct port *port)
 			dev->stats.tx_packets++;
 			dev->stats.tx_bytes += skb->len;
 		}
-		desc->stat = PACKET_EMPTY; /* Free descriptor */
 		dma_unmap_single(&port->card->pdev->dev, desc->address,
 				 skb->len, DMA_TO_DEVICE);
+		port->tx_skbs[port->tx_in] = NULL;
+		/* Order clearing tx_skbs[] before exposing PACKET_EMPTY to wanxl_xmit(). */
+		smp_wmb();
+		desc->stat = PACKET_EMPTY; /* Free descriptor */
 		dev_consume_skb_irq(skb);
 		port->tx_in = (port->tx_in + 1) % TX_BUFFERS;
 	}
@@ -443,11 +448,16 @@ static int wanxl_close(struct net_device *dev)
 		desc_t *desc = &get_status(port)->tx_descs[i];
 
 		if (desc->stat != PACKET_EMPTY) {
+			struct sk_buff *skb = port->tx_skbs[i];
+
 			desc->stat = PACKET_EMPTY;
-			dma_unmap_single(&port->card->pdev->dev,
-					 desc->address, port->tx_skbs[i]->len,
-					 DMA_TO_DEVICE);
-			dev_kfree_skb(port->tx_skbs[i]);
+			if (skb) {
+				port->tx_skbs[i] = NULL;
+				dma_unmap_single(&port->card->pdev->dev,
+						 desc->address, skb->len,
+						 DMA_TO_DEVICE);
+				dev_kfree_skb(skb);
+			}
 		}
 	}
 	return 0;
@@ -479,6 +489,15 @@ static int wanxl_puts_command(struct card *card, u32 cmd)
 	return -1;
 }
 
+static void wanxl_disable_irqs(struct card *card)
+{
+	u32 intcsr = readl(card->plx + PLX_INTERRUPT_CS);
+
+	writel(intcsr & ~(PLX_INTCSR_PCI_EN | PLX_INTCSR_PDB_EN),
+	       card->plx + PLX_INTERRUPT_CS);
+	readl(card->plx + PLX_INTERRUPT_CS); /* wait for posted write */
+}
+
 static void wanxl_reset(struct card *card)
 {
 	u32 old_value = readl(card->plx + PLX_CONTROL) & ~PLX_CTL_RESET;
@@ -496,17 +515,46 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
 	struct card *card = pci_get_drvdata(pdev);
 	int i;
 
+	if (card->plx)
+		wanxl_disable_irqs(card);
+
+	if (card->irq)
+		free_irq(card->irq, card);
+
 	for (i = 0; i < card->n_ports; i++) {
 		unregister_hdlc_device(card->ports[i].dev);
 		free_netdev(card->ports[i].dev);
 	}
 
-	/* unregister and free all host resources */
-	if (card->irq)
-		free_irq(card->irq, card);
-
-	if (card->plx)
+	/* reset card and free remaining host resources */
+	if (card->plx) {
 		wanxl_reset(card);
+		wanxl_disable_irqs(card);
+		writel(readl(card->plx + PLX_DOORBELL_FROM_CARD),
+		       card->plx + PLX_DOORBELL_FROM_CARD);
+		readl(card->plx + PLX_DOORBELL_FROM_CARD);
+	}
+
+	if (card->status) {
+		for (i = 0; i < card->n_ports; i++) {
+			struct port *port = &card->ports[i];
+			int j;
+
+			for (j = 0; j < TX_BUFFERS; j++) {
+				desc_t *desc = &get_status(port)->tx_descs[j];
+
+				if (port->tx_skbs[j]) {
+					desc->stat = PACKET_EMPTY;
+					dma_unmap_single(&pdev->dev,
+							 desc->address,
+							 port->tx_skbs[j]->len,
+							 DMA_TO_DEVICE);
+					dev_kfree_skb(port->tx_skbs[j]);
+					port->tx_skbs[j] = NULL;
+				}
+			}
+		}
+	}
 
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
-- 
2.53.0

