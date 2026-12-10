Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=CYSNoMX43CxgJorYv9Z2w256YsKdPq/orjGZAIe3uyfeESFdHgJ4Cy4aaL/GRCQb5+/U
	 Ob+DVHsfrbddroEimmCejzpdDm69eaft/ZmkxDrNF2TopIxnbDJYGQTlRh0HJqauaHFDf
	 P+dEcyGS9hkDDdROrckQhVv9ftpnqDbTHvDUYdeT8FFhMS4X2a6xKc4LIu+NXOdeL7fzJ
	 ZAXm8oRGUQ6vUDL/kritOWrb0+M/9hsZyKi5jNPeMqSq8k9MePN9q5xVhgJlSYAWr89o1
	 afRGhsoqVd1TMrr8/nTOOBa780kDa9Sd1ZKBPOtv3CCV+zHytdujSNRW5sYyK12xSWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=TcCEipT8dGZgnYBk+pz4nO1YgxjrbyVg7EOtBemP8ig=;
	b=IzyfmxpZ5p3KjSwOWFFZmT+ceXEPeJJLmni8gTID/ApVZzkFym601yPVqliZpKf5nQbe
	 FTHIjBsPJ/AEbmIIyfEwJ+kNgunI8TV++YeZC0p6gyq53qQgqyf0xWEjwls1gKgbXqF39
	 JDcfcd6znpgqK2QQRh1QAPQK8QCBym5Q2N1O0Tysz2KNmUnmbGMBh7t0ZWbK+0PnSaqX6
	 AuotU4Z5MPylvldYWNM33Gwpxh37XpiJMcSvBHAMyjI3kjDTFlDPUWsLms/CBoEBPgkXL
	 kAUaT4S0wwq1cbkYiJu8LbRcMsw5y1HAnHBX4J4THtbazvBxYWsGFiZihwgoYLW5eKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="KIosgi/z";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="nsiS5/+U";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9EB5606A6A0;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9EB5606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KIosgi/z;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=nsiS5/+U
Date: Thu, 10 Dec 2026 16:48:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TcCEipT8dGZgnYBk+pz4nO1YgxjrbyVg7EOtBemP8ig=;
	b=KIosgi/zR5HYUEO6p1g2MWPCGNPy2dySrC8Q+wlnh9/P0eQdZJo6KKe8DgrYgU9gxNXVk2
	DViNKBytnDPunzdUKbR4tAcz7bvaMFFyxWZ4nRwP/ElMTSgjWiQ0mfYF53ggiyH4JYTYTZ
	ANM+rIOjrtXTfng/YW8bpWVgA2gAQ8LjUjFOKpQFTj7twsiSwF/TegbMDadBfJMiAdE7ZQ
	TElFUigqSTGk1HOVWhM3Fhh5PcTM3N6xe08FXUuIkKs6ketGiYiowG2QDY/UckkK/fDF8y
	S6rKSo+Wv6QKAZYkzsfkw6IR4KtRsMYp07gvf5NCfl9shj9y+zs9j0cMyakYWQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TcCEipT8dGZgnYBk+pz4nO1YgxjrbyVg7EOtBemP8ig=;
	b=nsiS5/+Uso6ZNX0mUm/VQgNznoBRa0vQpdIPDdhQQAJxrMLXjeD/xKtoqkRYqGCRZEtBfV
	fy5Y/WB29x0cIYAw==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Honour ACPI ITS noncoherent flag
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-5-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-5-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131397.3158169.5372046436523616145.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     29001b4394084440d516f606dc665c972a4403fa
Gitweb:        https://git.kernel.org/tip/29001b4394084440d516f606dc665c972a4=
403fa
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:58=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:01 +01:00

irqchip/gic-v5: Honour ACPI ITS noncoherent flag

The ACPI ITS probe passes its noncoherent flag to
gicv5_its_init_bases(), but the common initializer checks a DT
property instead. For an ACPI ITS, this always selects coherent cache
settings and skips the cache maintenance required for its tables.

Use the noncoherent argument, which both firmware paths already
supply.

Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-5-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 866c238..c5d057f 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1135,7 +1135,7 @@ static int __init gicv5_its_init_bases(void __iomem *it=
s_base, struct fwnode_han
 			goto out_free_node;
 	}
=20
-	if (of_property_read_bool(np, "dma-noncoherent")) {
+	if (noncoherent) {
 		/*
 		 * A non-coherent ITS implies that some cache levels cannot be
 		 * used coherently by the cores and GIC. Our only option is to mark
