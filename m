Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=yNCfexDxq16lJdUd0k6I2a3Z7PHU9oZn3+kskWIi57/sN6QBxvJUor9YXr8yc9mT9kv+
	 aTIIR11OlihHjB9GdGlcGujJgLXbAlz44quxhMhL5mm54DWtutLvLHOha91Ts5y4aFLnX
	 oY5Q632wnTs9EuDKZmZ1MVFA0CvVNbziP4TNi7NjsBMlnOy4M7ug/FPVaqm7pNqKyXML/
	 F3b3AgvOeRS4AFMSSeHXm1FAsu9I028GP6L7+RyxeSo6vH4Ua3WP9+1IYNo/H3/kiyIkA
	 C/gXkbsFIzdsjida5eNLZWalRBH1FYKbgaqfS1/d/sF2V6h/PBlw0IS4CWivhYhUJQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=I1MJ9WWMYyoQiigUtlQALnqbRo3XT33gkDuwNuKK0eI=;
	b=fiuRDSmN5xm+EB8XS5f07067siYvXakbWycKnFhmIaHpGzAkibwuJeXtuiYPQuU7d/1/
	 83erAr+OGjPGuquCpxCycJbVEsy8R4u8w/aBcY50INHXpPD+KcFwoEftE+zR6nWfU/eGe
	 4AsISVgBt/7UUkgbZtllG7LiqNd6m0hZYT2vN4Y792pL8wINTxBmaIvUCGC4myArmoe41
	 mOh5s//3Npy0ze4+8AGwZNF1FvzvmVBsOQzcfQqIP0s5TXQ9E14iV4ZwznMKqFSBs09yG
	 SJXXYt2j7mj0mDg2GBxh6Tev41NLNnorEqmM41X0chwIvhSt7mkAohfUmcIHb4YSOBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gu4KO2V5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wr7WCTui;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA81D606A6AB;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA81D606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Gu4KO2V5;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=Wr7WCTui
Date: Thu, 10 Dec 2026 16:48:35 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I1MJ9WWMYyoQiigUtlQALnqbRo3XT33gkDuwNuKK0eI=;
	b=Gu4KO2V5o8/zUViHDkOpugxflyJzkVOu2RdWRuu4kLWCd0Tx13leBQ5PDzWbMIV4u2HcY1
	WRxHwWa3AS6erXybqB/zjGm90A4LE99jkddzyIAkQ3TY5xDSCRnYSmSgXL3Ar1EMZzBN7c
	9GIj1yMnSdrShvU9dUqRpkAgbQQiBp9PS6IPQXEZUuA8MeelukHpWnVOwXob9kbbfE1Nzo
	2IfX889UfQYFFnY7dzpaHRbY6nqETlENV+DE/IqkVUjI1yQXkCme93GMoBrU+J4TLgVnVI
	AL3xx0FY/g8eoCOuoCKky/k6zOiGxFwUlXHBZ03YYoSo8jvNl123C6vDO38ybw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=I1MJ9WWMYyoQiigUtlQALnqbRo3XT33gkDuwNuKK0eI=;
	b=Wr7WCTui6DYn9Pp/z9Cv3ktIl+TcbmmZBOlyBZEus5Sq94MVyB/pa6N56cmBq6XqKCQm0r
	RyurwYDxstOePMCQ==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Reject SPIs not backed by an IRS
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-1-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-1-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131506.3158169.9565136377010731678.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     2d1412481e70f36ad5697dbb51f88ef4f0050f3c
Gitweb:        https://git.kernel.org/tip/2d1412481e70f36ad5697dbb51f88ef4f00=
50f3c
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:54=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:01 +01:00

irqchip/gic-v5: Reject SPIs not backed by an IRS

It is possible to build a multi-IRS GICv5 system where there are gaps
in the global SPI range that are not backed by any IRS. In the current
incarnation, this results in dereferencing a null pointer.

Reject cases where the firmware attempts to use those SPIs during IRQ
allocation by catching the case where there is no chip_data associated
with the irq (meaning that there is no IRS to back it). Spit out a
warning about broken firmware when this is encountered as it shouldn't
be using non-existent SPIs in the first place.

Fixes: 5cb1b6dab2def ("irqchip/gic-v5: Add GICv5 IRS/SPI support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-1-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5.c |  9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5.c b/drivers/irqchip/irq-gic-v5.c
index f51e94f..1bcae9c 100644
--- a/drivers/irqchip/irq-gic-v5.c
+++ b/drivers/irqchip/irq-gic-v5.c
@@ -728,6 +728,15 @@ static int gicv5_irq_spi_domain_alloc(struct irq_domain =
*domain, unsigned int vi
=20
 	irqd =3D irq_desc_get_irq_data(irq_to_desc(virq));
 	chip_data =3D gicv5_irs_lookup_by_spi_id(hwirq);
+	/*
+	 * The global SPI range may contain IDs not covered by any IRS, i.e., it
+	 * may have gaps, in which case there is no IRS to back the SPI. Catch
+	 * broken firmware trying to use any of those SPIs.
+	 */
+	if (!chip_data) {
+		pr_warn(FW_BUG "Unimplemented SPI (0x%lx)!\n", hwirq);
+		return -EINVAL;
+	}
=20
 	irq_domain_set_info(domain, virq, hwirq, &gicv5_spi_irq_chip, chip_data,
 			    handle_fasteoi_irq, NULL, NULL);
