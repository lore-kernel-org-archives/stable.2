Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442534;
	b=uwVvxBI4pGuHhdTdG+zKJjDcjdPuvVy6F8ciH3dE4nz7rtubc0/lBIF/Zdytdac8bpO8
	 8kfowrLMMBVI2KG6yQONWNW4srv6Wwjvc6OhLSkQ3GOcP3XAY8vRlelCX7fZ7jXkDA+na
	 Sx/853i5f4gIfkBQVSfjeTdlZDttPkOgkAzmrPbG/iGaaZ9jTp22DF34+p3rP1NjNj2OJ
	 ziDarnJuDLEaxXvmAXftms5XevZVx6NHpFafawtxSeZZ4ZZJMzKTLwH4sskUGC5zHeWjr
	 gPNVxlsivKWRBM0Ihaf3VM4XVLah8RB/eTvOtbpRI4H70H1eUwlWQcbTmhKHKD2VJpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
	b=EZDsU6jl79efHCga6JjS6LrEmeXXRWa+s5xTxUZ66g1j3RCmbWo6oyC2ID9gZkvfqs/p
	 vFD47Fq+DLdPHozzPH3SMHupl7f/h/rhHBHZgN2t8cMRQF3BjbhUVY1l05ozcF5nLJWxZ
	 3yQWIRdUY7sXi2PqJhdAgZ+uqHNaCKcAXzI+0njdtd98ykd+CK9kg+RSpnuzsl88lr8jl
	 qQZoJ5i2+beF2bIjvDWenVY1qoVr54M/3r4RWwW8/ou1ljmK8C+iM+J6e4s4QkCq/bxXq
	 F0jquNQjLhHvdQHsfqyRAqvL7D+5cSlYcDQPJ3jpLb6Xo/sIK4T1y727V+38eiN+5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc+gl8TG;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51C5606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:22:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C51C5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hc+gl8TG
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd60c5da24cso3069202a12.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:22:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442533; x=1799047333; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
        b=hc+gl8TGTtSyfzUvd9bhJOz0ttZ92V4YnqRfU3dP0B4FPKz0B4Gc6jrqJggsqTXswT
         eHGy+t8qg3O1HszICx5a9+rkGomlUrP+37OUMq7uP/EZGcge/lMQjBAS/FILj2dUi03N
         KHwdmhrcs0P8w4d+c8DF0zxZmveFbHeCuzDBA4bLPMCYXqmjmiUHIjZg4WtuPXABXYIR
         PcXyY0LDQPaQLG3udTiUIDJEPDNMjiPYaKNI/6Bnd1vFvS4ou9bG3DJzdKbdcry4dFN3
         h3e4LuJfRfbDKwR5yTYhiKzx1NPn4AIXC+cI8JEwzw9C+Bt3/F7aoonjN0xSlk3ZkUWG
         Uz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442533; x=1799047333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aAalQL+NxxeTIeEA1F+Mar850JMpE58uZsjcnWm4H7Y=;
        b=qjNpY3G/WCXn5Sj9vs7TW1irNpx50SjELqEossjKoV/rtLYF8rZim68CINV9bvFmk2
         pzK7d4Vmc8V5SGdgQQ860xz1c+XqduA8N+bPIq0eAI7SFYiVEZy9VWRcDcgaBOKKpJ//
         bRhNcRYFf9BZ5gCkfnCNGpDlk088bpN0U3Dlfq40UqWDdo/NPdXiTffZTlPRVpqAOJDT
         laS/TB3H0qMjtWdBueP3nUKGCk6XMKCCHeryr7w11H3eB6OjE55TUmIa8dOlWjC+L+iG
         OXVDjGPeAsg7gPQU/5OLszpdHVpuhRcxdzeJ9GrqcId5BBfrkvXY8EqEL2mOzLy/L5Y2
         kHVw==
X-Forwarded-Encrypted: i=1; AL+hErG4WkqPPSp5WYfY2TlxgCP0rhtq9D5+MXS4+9bR4A+elnyoGHWV7ElXLqOnwd2s75yRhWyX7+Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHIdDLrjhkxYA++/0H0rr2/ZQlBrpeiKwdRI71qLrUhppaJdTSi
	5iBgnoTCV0YE3Gi2KEleolajdzpHnc3xnQuVajEAImHqRiRt//lCpCj9
X-Gm-Gg: AZFdTZcjgV4UjSU8DAg2J12747wy77fiGUzA36fK8ut8crX4E1WtcPqMVSGR25bMw+Q
	/B5LnQY4wKDFK1xtIelQcfg3d7MhuNlMJ7/KkzzwxD+WD5VFgS1gsMiLi0XFfkmPdoBBOpM/Mu6
	4JeVdcdN/2ipwarKQBwf0xo5GjJVSEY2fTKJXbKUn5gATPGCMmoQdGc7kG0AIPFjVOnqslSNLL1
	UGI6mxzlmSEJY2P2iTRIS1pbWgWUrIY/s6ReLOMTkFvdc8LraRTiDnE8QXpmdrEee33Rb9VIx9q
	Z5Lgibj0rRncTltqCn/1CKr38EzWnQMY613qSjNF6YT542XKXp57q1RgLURgD5s5WjP7zjaM+ig
	f3qG72gmisLW5C6tHTjx3pNGKOXoOV8+IE+yOPk9adgxSQZdwp6RvSf5vKS1+Sie9d4APPkiLLR
	dwZKVmoKeKjSt9tALU6FhL1w1PGszSQQMnJP4ePZQIdeYuZWkOx70FOppcwgsobpZlD17ZFrMEJ
	uZX5NzHOxhUdD/j07NB72s0mwReNsLG3RnPd+o+vQCkDBi0u1hQIqJETDDeDwG+Ezr9kc+cLyXm
	VUC12oz4/kRJH9C3F4bqYc3ABkhl3pNh6PPI
X-Received: by 2002:a17:90a:e187:b0:3bb:fd48:efe8 with SMTP id 98e67ed59e1d1-3bbfd48f09amr12321836a91.26.1798442532952;
        Sun, 27 Dec 2026 23:22:12 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460988aasm19437847b3a.1.2026.12.27.23.22.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:22:12 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Krzysztof Halasa <khc@pm.waw.pl>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net v2 3/3] wan: wanxl: disable and free IRQ before unregistering netdevs
Date: Mon, 28 Dec 2026 15:22:03 +0800
Message-ID: <20261228072203.1944073-1-0xbeac@gmail.com>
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
free_irq() before unregister_hdlc_device() and free_netdev(). After
wanxl_reset() stops the card firmware, ensure the PCI interrupt enable
bits remain cleared and acknowledge any pending doorbell bits in
PLX_DOORBELL_FROM_CARD.

The original free_netdev()-before-free_irq() use-after-free was found by
static analysis and manual code inspection; the linkwatch, RX
hdlc->proto NULL dereference, and PLX_INTERRUPT_CS masking issues were
found by the Sashiko AI review of v1 and confirmed by manual code
inspection. Compile-tested with W=1 on x86_64 (0 warnings). The cable
interrupt and linkwatch teardown paths were verified in an x86_64 KASAN
QEMU guest using an out-of-tree test module with mocked PLX and SRAM
BARs that toggles STATUS_CABLE_DCD and raises a shared cable interrupt
right before free_irq() during removal (reproducing KASAN
slab-use-after-free in wanxl_cable_intr() unpatched and in
__linkwatch_run_queue() with v1, and passing 10/10 iterations with 0
KASAN errors and PCI interrupt enables cleared before free_irq() with
this patch). The RX hdlc->proto path was verified by code inspection
only. Not tested on physical wanXL hardware.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/net/wan/wanxl.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/net/wan/wanxl.c b/drivers/net/wan/wanxl.c
index 57816c3..c156868 100644
--- a/drivers/net/wan/wanxl.c
+++ b/drivers/net/wan/wanxl.c
@@ -35,6 +35,8 @@
 static const char *version = "wanXL serial card driver version: 0.48";
 
 #define PLX_CTL_RESET   0x40000000 /* adapter reset */
+#define PLX_INTCSR_PCI_EN	0x00000100 /* PCI interrupt enable */
+#define PLX_INTCSR_PDB_EN	0x00000200 /* PCI doorbell interrupt enable */
 
 #undef DEBUG_PKT
 
@@ -471,6 +473,15 @@ static int wanxl_puts_command(struct card *card, u32 cmd)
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
@@ -488,17 +499,25 @@ static void wanxl_pci_remove_one(struct pci_dev *pdev)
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
 
 	for (i = 0; i < RX_QUEUE_LENGTH; i++)
 		if (card->rx_skbs[i]) {
-- 
2.53.0

