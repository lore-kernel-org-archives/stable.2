Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=EvQHbAse8D1mIVjadjvn9FwS19Dc9lAJDyCzV/eyff5t2OSr6vaiQ6SPyZzHIGsbtGmZ
	 pa26seMJRhwu3YeOg5ljg4glQ2PcBQEziw9hwhM8xmck0rAScX5APJDl/5VQIvaIsqAgn
	 Di+GgRZ46c1goTSCTGEUvzyluNMhDsg/RfaAFakSWfj58Ky4Ybt0AZEWmkXdGKg7fBkax
	 pC5uos1ZM2iQKMABvGxlznuOn3DrQfWH10QWMTZuGUBzInVCDrB9byro66TSgP0++srUa
	 gO83QBddSwmPRkL/6ymaX0a9+hW/idR7ptfbzvXJw/slZTEiVwyvhUKOYh2lEpvWBeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=p+7DyLZN59Xq4vFlGF3nE1+h33v+JolBjBwX/DbkEYI=;
	b=TufSJ2ja+HW58ILHvv0jeej8EPqngJi6vTId3yBRoGhfdgUyWQRt+6TH2COeoxWV4M51
	 UwIuv3Zl4ZUwoeeiKoS88UmRt3W+zXCXZYG4wGFf9o2w7Td5haT5SgTQIe06R0ysOXVnr
	 i9EDrkcQwe5LkE6Zow4q45e/MGTqdV3Y6VmfprnFgwxU7n3nYldJ3Yig9eZQEThMfoVqf
	 v0ezL2m9De9aYh3P04WwoDv5vFQLyNkUmart+xwrdLZ/UdBJ9Yixus9nqPDwQBa+BhA5N
	 +7TXEoAQqLIrG8v0dVVKzkvkukEAEOx/YQmBoCtZHT6XJcLwgilpjxxiUPRuAwl8sTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giFIjfPz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vqN1+4bv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4FBB606A6AA;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4FBB606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=giFIjfPz;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=vqN1+4bv
Date: Thu, 10 Dec 2026 16:48:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p+7DyLZN59Xq4vFlGF3nE1+h33v+JolBjBwX/DbkEYI=;
	b=giFIjfPzmqUlpU/Ab9YBuHqzbniwGcfQgUVysZ2WRqYNuS4bJp7jim9t7Svioj2U3Q8DLv
	LkUNQYhX+995WR5U5r6D5h/OoL9HGj+mRLIXjJHRTFBwlpg9yanZDokI4ouP2fDPYqVHWt
	lRg2eEgQe49/HsgoRt4o/rFBS5G2Z21gSv7oPVflV6xg6UYmjA+B7e8QOw9eUde/29xSHT
	EqHUhKm9T+yRPLpF0pnsY/m4djMtyA6FKredMi4CWBEn1qU4R74uCM5m888jn2ZHpIQYNi
	czMtcRgHGj5czizu7zRl00U9NUFp1mXH/VBm1liNshUrwEL2uHvlL70gXHVW7A==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p+7DyLZN59Xq4vFlGF3nE1+h33v+JolBjBwX/DbkEYI=;
	b=vqN1+4bvgEwdx5a397bXH8/ZcBRCWe6HjyWERXEHGZeQq643q6p1ep6dt5rqzPF40EhWZT
	YFfs7G//BbFYLOAQ==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Only set IRS DPS when 1ofN routing
 is supported
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-2-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-2-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131488.3158169.7168434176691268751.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     9e963e570bcd46768e9715599ee2ff6a7b1e7586
Gitweb:        https://git.kernel.org/tip/9e963e570bcd46768e9715599ee2ff6a7b1=
e7586
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:55=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:01 +01:00

irqchip/gic-v5: Only set IRS DPS when 1ofN routing is supported

IRS_PE_CR0.DPS is RES0 when the IRS does not support 1ofN routing.
Read the capability from IRS_IDR0 and skip programming DPS on systems
without support for 1ofN routing, rather than blindly writing it.

Fixes: 5cb1b6dab2def ("irqchip/gic-v5: Add GICv5 IRS/SPI support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-2-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-irs.c   | 14 +++++++++-----
 include/linux/irqchip/arm-gic-v5.h |  1 +
 2 files changed, 10 insertions(+), 5 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-irs.c b/drivers/irqchip/irq-gic-v5-ir=
s.c
index 9d60f47..4edf787 100644
--- a/drivers/irqchip/irq-gic-v5-irs.c
+++ b/drivers/irqchip/irq-gic-v5-irs.c
@@ -541,12 +541,15 @@ int gicv5_irs_register_cpu(int cpuid)
 		return -ENXIO;
 	}
=20
-	cr0 =3D FIELD_PREP(GICV5_IRS_PE_CR0_DPS, 0x1);
-	irs_writel_relaxed(irs_data, cr0, GICV5_IRS_PE_CR0);
+	/* IRS_PE_CR0.DPS is RES0 when 1ofN routing is unsupported. */
+	if (gicv5_global_data.one_of_n) {
+		cr0 =3D FIELD_PREP(GICV5_IRS_PE_CR0_DPS, 0x1);
+		irs_writel_relaxed(irs_data, cr0, GICV5_IRS_PE_CR0);
=20
-	ret =3D gicv5_irs_wait_for_pe_cr0(irs_data);
-	if (ret)
-		return ret;
+		ret =3D gicv5_irs_wait_for_pe_cr0(irs_data);
+		if (ret)
+			return ret;
+	}
=20
 	pr_debug("CPU %d enabled PE IAFFID 0x%x\n", cpuid, iaffid);
=20
@@ -725,6 +728,7 @@ static int __init gicv5_irs_init(struct gicv5_irs_chip_da=
ta *irs_data)
 	if (list_empty(&irs_nodes)) {
 		idr =3D irs_readl_relaxed(irs_data, GICV5_IRS_IDR0);
 		gicv5_global_data.virt_capable =3D !!FIELD_GET(GICV5_IRS_IDR0_VIRT, idr);
+		gicv5_global_data.one_of_n =3D !!FIELD_GET(GICV5_IRS_IDR0_ONE_N, idr);
=20
 		idr =3D irs_readl_relaxed(irs_data, GICV5_IRS_IDR1);
 		irs_setup_pri_bits(idr);
diff --git a/include/linux/irqchip/arm-gic-v5.h b/include/linux/irqchip/arm-g=
ic-v5.h
index 299e75b..34e22e7 100644
--- a/include/linux/irqchip/arm-gic-v5.h
+++ b/include/linux/irqchip/arm-gic-v5.h
@@ -532,6 +532,7 @@ struct gicv5_chip_data {
 	u8			cpuif_id_bits;
 	u8			irs_pri_bits;
 	bool			virt_capable;
+	bool			one_of_n;
 	struct {
 		__le64 *l1ist_addr;
 		u32 l2_size;
