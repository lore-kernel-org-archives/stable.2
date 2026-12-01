Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156141;
	b=Az4/dN0G6uGirfKt5rvc6+fdMMUUhK0qIVBwafx391lzZqIMyi9Ke7k3Y39UcpfFHipE
	 jfARaGX1MZA0MUWQpl3NpiDGqEeiTxjG+i2XqIimxTEdpE+tjBpDjaY/HE/S8bU39nX8J
	 /0D6MmP9nF8E67qE7xzohNau3mZBdi52OBMyElIEOUTVIxahEMy3FZXmGnWnmF6n+xbEw
	 UM2bv62W0n6LlrDl00hrcCgqh1GHY9NbBgZLQCxrwrK/KRfL8S1CixsJ/t5XAgn3Ry/Om
	 VolgCleoyT6tAoKNVhk4yCdUdAKxcdu97uHnzF5TUPZZK23C9736MmK3GkVMCRRfl3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156141;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=cWzOS/5hFrKJCOyYK6+jQih59PPHVFhKRPuWnPUtndQ=;
	b=jKAl0RP/u9kBz18QcPNtL+jIfFSn1smuLsV6vz/uYTvOxndxy7xSkIob5Oudh8gS5WIb
	 M3fbXaTwY79pFbvfZGmf/Jf7C/NrlGQxmP0rFyFatt2lESnXZqGeYe8Jp52f54nc9T7VB
	 NzzhXS8/Zg3EDSxm3vEBjj6y2JxJy+zE+VAUK3Xsz0pEu6iShpPtDpU+JhP27ccq84F0a
	 m6UmdVPltr7aqrQja4DiIklx8YPcFL/q3ioTcaKpjq8OTRcLrKRxVo72kchoNTx+OX7V8
	 r+ZmoExjmRdPEuTDMMWiD2XKbhGfC9JCYiNbEruPU+D2K2rgHUt4jXfbln3nzfmdzhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NOIDsK4Y;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xg5U6rND;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A35606A681;
	Tue,  1 Dec 2026 20:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A35606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=NOIDsK4Y;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=xg5U6rND
Date: Tue, 01 Dec 2026 20:15:37 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156139;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cWzOS/5hFrKJCOyYK6+jQih59PPHVFhKRPuWnPUtndQ=;
	b=NOIDsK4Ytgdj0HKAy3yQfKiPHAPZshBhorlQcY7sp6tLiv2dqGR9mZpw/L80RwX+321z+a
	On8+rzutYcrbjhJvZJ2TRheCV/FZPhT0zILIeBAPHUliqmF9hhWrDv8ofVyAoV4q8defay
	U+5mHEy4zUHQ1PE5XzND1pRWnLwHGQLjBlztMgOn3Ci73qKaPcKqQvySadECI9QoFAAMbx
	7xlBb+mdj5NtwUlzLBsi7R5WSGjw8dcPfth/bvH4uiy+NcL6qkYigVujrjhzHG1VIFEMzY
	/UBM/1PI0dIPcZBPrBwosbf3cXneFjTUp2j6RWWwZ12EfakcW4LyJ8rU0Oh6FQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156139;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cWzOS/5hFrKJCOyYK6+jQih59PPHVFhKRPuWnPUtndQ=;
	b=xg5U6rNDCHPoph9w4S1uTak9V2ShiLNRh5e9142REKtXaahib1orPy2Hi1sfdcKf3mvOAa
	S4WYyCCjCOAmP7BA==
From: "tip-bot2 for Joshua Covington" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/bcm2712-mip: Drop MSI_CHIP_FLAG_SET_ACK
Cc: Joshua Covington <joshuacov@gmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Andrea della Porta <andrea.porta@suse.com>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261121163809.86620-1-joshuacov@gmail.com>
References: <20261121163809.86620-1-joshuacov@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615613766.1190409.5666785601889177573.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     d62655b0b33259243a187eebdda14a5f01cad4c6
Gitweb:        https://git.kernel.org/tip/d62655b0b33259243a187eebdda14a5f01c=
ad4c6
Author:        Joshua Covington <joshuacov@gmail.com>
AuthorDate:    Sat, 21 Nov 2026 16:38:09=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:22 +01:00

irqchip/bcm2712-mip: Drop MSI_CHIP_FLAG_SET_ACK

Commit f35508b93a2f ("irqchip/irq-bcm2712-mip: Set EOI/ACK flags in
msi_parent_ops") made the PCI MSI device chips ack through
irq_chip_ack_parent(). Neither the MIP middle chip nor the GIC below it
implements irq_ack, so any ack is a NULL pointer call.

The MIP vectors are handled by handle_fasteoi_irq(), which never acks,
so this only shows when mask_ack_irq() runs, e.g. when a chained
handler is removed. The RP1 driver does that on every teardown since
commit 82aa033fef52 ("misc: rp1: clear chained IRQ handlers on
teardown"), and the kernel panics:

  pc : 0x0
  lr : irq_chip_ack_parent+0x1c/0x28
  Call trace:
   __irq_do_set_handler+0x248/0x24c
   irq_set_chained_handler_and_data+0x6c/0x94
   rp1_unregister_interrupts+0x3c/0xa8

The MIP hierarchy has no use for an ack, like the drivers fixed by
commit fb0ea6e4878a ("irqchip: Drop MSI_CHIP_FLAG_SET_ACK from
unsuspecting MSI drivers").

Fixes: f35508b93a2f ("irqchip/irq-bcm2712-mip: Set EOI/ACK flags in msi_paren=
t_ops")
Signed-off-by: Joshua Covington <joshuacov@gmail.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Andrea della Porta <andrea.porta@suse.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261121163809.86620-1-joshuacov@gmail.com
---
 drivers/irqchip/irq-bcm2712-mip.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-bcm2712-mip.c b/drivers/irqchip/irq-bcm2712-=
mip.c
index a0f45df..5a13bb4 100644
--- a/drivers/irqchip/irq-bcm2712-mip.c
+++ b/drivers/irqchip/irq-bcm2712-mip.c
@@ -172,7 +172,7 @@ static const struct irq_domain_ops mip_middle_domain_ops =
=3D {
 static const struct msi_parent_ops mip_msi_parent_ops =3D {
 	.supported_flags	=3D MIP_MSI_FLAGS_SUPPORTED,
 	.required_flags		=3D MIP_MSI_FLAGS_REQUIRED,
-	.chip_flags		=3D MSI_CHIP_FLAG_SET_EOI | MSI_CHIP_FLAG_SET_ACK,
+	.chip_flags		=3D MSI_CHIP_FLAG_SET_EOI,
 	.bus_select_token       =3D DOMAIN_BUS_GENERIC_MSI,
 	.bus_select_mask	=3D MATCH_PCI_MSI,
 	.prefix			=3D "MIP-MSI-",
