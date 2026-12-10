Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921315;
	b=lHf52jdQZ8q9lnVu/m7AUDAZPxhACNE07W25QYYNZ0NuL61pkB5lxnBrLKzoTWdOChPH
	 TdUB1ihIqhjNAlxt2zpb2DRbKhsWCzvs99alpHbHby1d1FD2Dv44uzzrCN10ShhUoaaan
	 F6THGJyngfRT9QJEUPmHyKFRH5GFvnZVn//OJ/YPMdhHqDqweYlTopYs3e1iScuk/2Qf/
	 W8IamqA+lk+rEIXnRdsgvz+rnBTSFxHDpNfUpUeh18RA2N/w8wx5UKJJqYODo4eof76EJ
	 Dl4Of9QRPXVoFX0xLJeGij+QLAeUujKKaSQXx4stiqIJ8o+HCvtP1eJ42zU0eKWyCOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921315;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=g1WB9NeDVdBm5Wzyiz6frT8MWfzOavRPopj034WFyz4=;
	b=Q9W6Ak7Oob0rWlUR8pwSc0q4/mZDkAxAWTN1IkOeiuFjvj8kRS6cFWGalU5XWXSPhaog
	 POKn98fel1Kbnf+116ceKdWp1boh05w2PTrYsU8Ks5OfdFe9GbmwYrVk9HQYbV/+iRyxA
	 Kq2D+DdXedgC3zk7zihAVlfXUabPBxslHftL8fX9T6orA54DsQWZv20P7FQJA0C8XJqi3
	 juyPQJqc7m2DT+M5deKI6s0QOLe+/A2IQvUv01ack8S8u5Uhs54+N4b03NY+ypIkWr+KD
	 x0LR6eiEgf/8mv2JAmY7swz19ICBSFk4QHmGSfGXP07WMIlehpTPyYrgYKpUBFAFzMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h5gkiAK1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qj7y0UcW;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8252606A327;
	Thu, 10 Dec 2026 16:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8252606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=h5gkiAK1;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Qj7y0UcW
Date: Thu, 10 Dec 2026 16:48:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g1WB9NeDVdBm5Wzyiz6frT8MWfzOavRPopj034WFyz4=;
	b=h5gkiAK1MPKisKfkcQ1YkQKyKGGwBSAkDoWaj85m5T3VT5fLmsCMJ8HanLoSDlFuz9JU8Q
	SSS1bx2u+XX5YEITzpdMgdHvcZ5k4HhjjcfQgcyRSTaG+YO5gOI8AJvF9lpE0G9+puS34V
	3WbW+YquOtrQsRm6Fra9wXaijEPs4ga3DFg1ljp6lS9YEomdzv2s6BNjDf8vUFsAmxBcYH
	KE/b0O370fXpy1MXDjnj3zrG/JkTYNVDwPnTwBPdFtXZNkHrw6TDmTYASyIFeLRK8a8WVp
	aEtvzOvU4DQHYzZgTO9eyYPJdT9qsp06XYSdj+l5rucW8yNUcrw9pslsSeAtKw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=g1WB9NeDVdBm5Wzyiz6frT8MWfzOavRPopj034WFyz4=;
	b=Qj7y0UcWDVHj06Wa8es3lrWL8oANwRzWkYKp4k6xKC+UuPQB0eNdelokX98GHbBc/Ro1a8
	sKXSIyZo3YKTEwAw==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Retain the ITT when device
 invalidation times out
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
 Sascha Bischoff <sascha.bischoff@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-10-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-10-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131262.3158169.16457094645870626036.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     967f573e53e626fcf75512d9ab69bfb9d24c8f65
Gitweb:        https://git.kernel.org/tip/967f573e53e626fcf75512d9ab69bfb9d24=
c8f65
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:03=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:02 +01:00

irqchip/gic-v5: Retain the ITT when device invalidation times out

Device registration publishes a DTE pointing to the new ITT before
invalidating the ITS device cache. If invalidation times out, clearing
the DTE in memory does not guarantee that the ITS has discarded a
cached reference to the ITT, and hence the hardware could still try
and access the memory. Freeing the ITT on that path can therefore
leave the ITS accessing memory that has been reallocated.

Device teardown has the same problem: it frees the ITT even when the
invalidation issued after clearing the DTE fails to complete in the
specified timeout.

Retain the ITT on either failure path. Continue returning the
invalidation error, and free the ITT during teardown only after
successful completion. This deliberately retains memory on hardware
failure because a timeout does not cancel the operation or establish
that cached references are gone.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Reported-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/r/20261112145814.853424-1-fuad.tabba@linux.dev
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-10-1adf97b363aa@a=
rm.com
---
 drivers/irqchip/irq-gic-v5-its.c | 29 +++++++++++++++++++++++++++--
 1 file changed, 27 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index e6b3994..59892cc 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -11,6 +11,7 @@
 #include <linux/iommu.h>
 #include <linux/init.h>
 #include <linux/kernel.h>
+#include <linux/kmemleak.h>
 #include <linux/msi.h>
 #include <linux/of.h>
 #include <linux/of_address.h>
@@ -165,6 +166,23 @@ static void gicv5_its_free_itt(struct gicv5_its_dev *its=
_dev)
 		gicv5_its_free_itt_two_level(its_dev);
 }
=20
+/* The ITS may still reference these allocations after its_dev is freed. */
+static void gicv5_its_itt_not_leak(struct gicv5_its_dev *its_dev)
+{
+	unsigned int i;
+
+	if (!its_dev->itt_cfg.l2itt) {
+		kmemleak_not_leak(its_dev->itt_cfg.linear.itt);
+		return;
+	}
+
+	for (i =3D 0; i < its_dev->itt_cfg.l2.num_l1_ents; i++)
+		kmemleak_not_leak(its_dev->itt_cfg.l2.l2ptrs[i]);
+
+	kmemleak_not_leak(its_dev->itt_cfg.l2.l2ptrs);
+	kmemleak_not_leak(its_dev->itt_cfg.l2.l1itt);
+}
+
 static int gicv5_its_create_itt_linear(struct gicv5_its_chip_data *its,
 				       struct gicv5_its_dev *its_dev,
 				       unsigned int event_id_bits)
@@ -540,8 +558,9 @@ static int gicv5_its_device_register(struct gicv5_its_chi=
p_data *its,
=20
 	ret =3D gicv5_its_device_cache_inv(its, its_dev);
 	if (ret) {
+		/* The ITS may still have a cached reference to the ITT. */
 		its_write_table_entry(its, dte, 0);
-		gicv5_its_free_itt(its_dev);
+		gicv5_its_itt_not_leak(its_dev);
 		return ret;
 	}
=20
@@ -570,9 +589,15 @@ static int gicv5_its_device_unregister(struct gicv5_its_=
chip_data *its,
 	its_write_table_entry(its, dte, 0);
=20
 	ret =3D gicv5_its_device_cache_inv(its, its_dev);
+	if (ret) {
+		gicv5_its_itt_not_leak(its_dev);
+		return ret;
+	}
+
+	/* Only release the ITT once the ITS has discarded its references. */
 	gicv5_its_free_itt(its_dev);
=20
-	return ret;
+	return 0;
 }
=20
 /*
