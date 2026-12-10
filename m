Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921315;
	b=vdnlI80Jnch8ZGoGehzwXlDDXLjsB5SqGTcYSqyl0RXnDlIrn+LZxkz1o6QeJ5t1hhPy
	 vsY8IPYIKieVi1MbWmysJ3Qf6CGkKTFAI3/6ELqOY8a0zamlwfaVKcd+kkvMZqHRIZnj+
	 XVjS8Sfuqzu1vZUOcyGGVWcpCJXX1o+yfJMsNQNpTHCkDI2igfxCzgukeTGSZRMUNBUDr
	 p0owArbjrzQb+zyKeLq1oQ4t/LMyNnx1EzZEOfL/KXDNSx97oFLZlbCXUrHOMOFGDj6PS
	 hNvIWlYeV6R42FlnmCYPug2YhyFtSh0FjPdF7w8JBit6sWt4PZSg2BPeLDv5xo3v9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921315;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=QGoaNAM/4/Hht3FKmSgysYMCtox24qeMFVEN02bdtV0=;
	b=JQi4kl3BouSXEl7iMTB3vHOb2o19jeEeKV3C9Mq3hV+hUrc5YtME9++W1cZY+r8fnzr/
	 I5/UZoFvSJrQSiXclHncZneiaTPg2x0Yz/k/WQpXAMovYT9sQnhwf5aQ6U9iM/0ne9bWC
	 txOtYh/h8HImmzoAbRWzVEgE6jyPb4nik2i/iEl44ynEml9FeENYeOlcc5eY5aya/Ff9Y
	 ChsQakgYRtXtE4WIq2LcXJelLrRnHJNbEmZv9iY275sZBX0V998ehUBpJqQswxFyYT58s
	 yPH2SMSSDuwfblQuN8fbJknoUxrFZ92m5caSBnNfFGAz5Qjn5un4tFIjcL9xbZOdIXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pKhuUym8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7Um3Defy;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A332D606A31A;
	Thu, 10 Dec 2026 16:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A332D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=pKhuUym8;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=7Um3Defy
Date: Thu, 10 Dec 2026 16:48:32 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QGoaNAM/4/Hht3FKmSgysYMCtox24qeMFVEN02bdtV0=;
	b=pKhuUym8QDnSdqvq5XTRKmVwU++g5+HQtKMp/tOFMN1J3K5hrZc6cMn8epHSGmRSfuJQW6
	AX20BxoAcjNfsJ5aKLGeJc7rU1QCv0QUJ6UbJrgJY2OR/DxdCOLvSRv+1J/kLgpq2D656N
	MNhqMXViVWilmnVuIIzT7E8QPA9qgtp0K9Vgv7GVde9TV5OPlBqstosWq4FKHi7l/ArvcQ
	nZwecjPqL3SvSA535p32wyph4WcRXyEZ6AwB2NkEcMBT1/Pu8ZQw6lt97rmIr82MDNqqhF
	p4pZAIiGIvsoO1uqugeSSY3z2pl14KbSABDrehxBlv6+J/ufAf3y1QGWi5p2UQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=QGoaNAM/4/Hht3FKmSgysYMCtox24qeMFVEN02bdtV0=;
	b=7Um3Defy/a+Noe3/5/LIxxXZJqcjCfnAs2YBmxmmmjQRPV20XI4lFfS9u7p+G8DJCDAg+p
	nQa6jgDAhDGPs6CQ==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Clean a level 2 device table
 before making it valid
Cc: Fuad Tabba <fuad.tabba@linux.dev>,
 Sascha Bischoff <sascha.bischoff@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-11-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-11-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131240.3158169.10224586582350925065.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     6e7b16a7aa9fedc7a3890dc24f321d5118601227
Gitweb:        https://git.kernel.org/tip/6e7b16a7aa9fedc7a3890dc24f321d51186=
01227
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Wed, 09 Dec 2026 16:41:04=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:03 +01:00

irqchip/gic-v5: Clean a level 2 device table before making it valid

gicv5_its_alloc_l2_devtab() allocates a zeroed level 2 device table and
writes the level 1 DTE that points to it with VALID set. Unlike the
other ITS tables, the new table isn't cleaned to the PoC first. On a
non-coherent ITS, the zeroes can still sit in the CPU caches when the
ITS reads the table, so it can take stale memory as a valid level 2 DTE
for a DeviceID that nothing has registered.

Clean the table before the level 1 DTE is written.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-11-1adf97b363aa@a=
rm.com
---
 drivers/irqchip/irq-gic-v5-its.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 59892cc..65e8f6f 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -433,6 +433,8 @@ static int gicv5_its_alloc_l2_devtab(struct gicv5_its_chi=
p_data *its,
 	if (!l2devtab)
 		return -ENOMEM;
=20
+	gicv5_its_dcache_clean(its, l2devtab, BIT(span) * sizeof(*l2devtab));
+
 	its->devtab_cfgr.l2.l2ptrs[l1_index] =3D l2devtab;
=20
 	l1dte =3D FIELD_PREP(GICV5_DTL1E_SPAN, span)			|
