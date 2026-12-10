Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921318;
	b=laeZYYcON+RqtTZxpVHIQeuJJUX3OrzJhZByfrwxYUs7g2L6ojENBtgLdl3SrPhp4mdm
	 u4xiEnKDAPFB2tuQx+TB/m6r2cISn+AYadmiXm+clFRjBXA8wmbQlhryXS6Ekkmklivjy
	 1Zijs98JZeb0zeeC9tWwgizRjPs+UcXBspilYhdrUTknBnziCz7fe9AxV663TS3fRf9lT
	 dAbYc5M5YNckOHov1CUH3bUqmqVQaFAoKv17tme1Du4yyd7XqvyAsfWUAmaC70CSJXelQ
	 gddBhNfa9at/KdX4STdmUUyutNewuvyfuDiuXlaLsWbuzlY0/URQXIqCMlt9CYUfttw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921318;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=adE4JR2m17Kl4iMfy3ZQTsbLpdadT6Teuj94Pt9f9Sk=;
	b=tmRVpEhBFWhJo4YkDj5u6NIhF6Oqg+KcdIK/KAYWDrhCp/UXUGgomfbaRftJox1FYWnb
	 hneXMVqxDCpF15JLrvUXooWS8jnNbZI5NgJhQ9Ye7ywNpGPQfK+hM0LO618e3Jjx2Li6O
	 Wft0AOTkELC6AkhOU3Q9QA9bht0fccTqdcZ/CEpSMiHNkdD9A3pepnun7U1SKhvD3l2Xk
	 4k3qrtOh2DP6COCo4udTeLgZpXrYUXaZUYT6FQpLnWXhbE4Rwa0T4MPShUEiVnBk4LfW8
	 GmYMjwMbCfkReHGifuOADhkQfe2L3BpDn031kHjIGqh9Okw6zCRdRRU4pjsfTg5oCcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JKEbZf8t;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oAnU6Pme;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C13D5606A6A7;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C13D5606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=JKEbZf8t;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=oAnU6Pme
Date: Thu, 10 Dec 2026 16:48:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=adE4JR2m17Kl4iMfy3ZQTsbLpdadT6Teuj94Pt9f9Sk=;
	b=JKEbZf8t+ty0qBzbxpHMRxQDcXcQMbGmiRK2QIRXfK03K7kG78MvhJvvVnzCzwDA1n1Q6b
	S+otIWYPUSBCz6AEb2KEyCYzh0cYjwslNN1jCe5xf62zYqsx2pkxol/mRf7JqDaI+rJBfX
	TtIvV73wvFLWZD8AIgk3kIAOf+/ILDX3hU0poUgvkbmEGiMPZ3t9k9A4E7W/u7fJ6855oE
	s2aUGBMwUDElfEBld4nG2zxFkNL1BDuNXITRCDG0AJWw6FZT1TaTbhIbYR2ubwe4w0sKrx
	f2WBVXHGGBg8uudUcGPHw9ZELi3TLLL9CYWvnhe1i7fHnkY+NUU8ktVe46zikA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=adE4JR2m17Kl4iMfy3ZQTsbLpdadT6Teuj94Pt9f9Sk=;
	b=oAnU6Pmer4JT6TTPNoxnooUMqoPVyJ2wT0awv5UUQK5IPe9f2lxmAyiLgkWMndw6yOwnpe
	p0QnJyguJaBScbAA==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip/gic-v5: Serialise ITS invalidation commands
Cc: Sashiko AI <sashiko-bot@kernel.org>,
 Sascha Bischoff <sascha.bischoff@arm.com>, Thomas Gleixner <tglx@kernel.org>,
 Fuad Tabba <fuad.tabba@linux.dev>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 stable@vger.kernel.org, x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-3-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-3-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131470.3158169.4245257300115564054.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     bfbb30cac87760e9587c28ab2595c180612614a5
Gitweb:        https://git.kernel.org/tip/bfbb30cac87760e9587c28ab2595c180612=
614a5
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:56=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:01 +01:00

irqchip/gic-v5: Serialise ITS invalidation commands

The ITS uses the shared DIDR and EIDR registers to select the DeviceID
and EventID to invalidate. Event invalidations for different IRQs can
overlap, as can an event invalidation and a device invalidation. The
per-IRQ descriptor lock does not serialise these commands, so
concurrent writes can cause an invalidation to use the DeviceID or
EventID set by another concurrent invalidation.

Serialise the command register writes and STATUSR.IDLE polls for both
invalidation paths with a per-ITS raw spinlock. Use atomic polling
while holding the lock.

Fixes: 57d72196dfc8 ("irqchip/gic-v5: Add GICv5 ITS support")
Reported-by: Sashiko AI <sashiko-bot@kernel.org>
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://sashiko.dev/#/patchset/20261016155741.979985-1-sascha.bischoff@=
arm.com?part=3D11
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-3-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c |  9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 28e39b0..6d98f3d 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -16,6 +16,7 @@
 #include <linux/of_address.h>
 #include <linux/of_irq.h>
 #include <linux/slab.h>
+#include <linux/spinlock.h>
=20
 #include <linux/irqchip.h>
 #include <linux/irqchip/arm-gic-v5.h>
@@ -28,6 +29,8 @@
 struct gicv5_its_chip_data {
 	struct	xarray			its_devices;
 	struct	mutex			dev_alloc_lock;
+	/* Event and device invalidation commands share DIDR. */
+	raw_spinlock_t			inv_lock;
 	struct	fwnode_handle		*fwnode;
 	struct gicv5_its_devtab_cfg	devtab_cfgr;
 	void	__iomem			*its_base;
@@ -129,6 +132,8 @@ static int gicv5_its_itt_cache_inv(struct gicv5_its_chip_=
data *its, u32 device_i
 	eidr =3D FIELD_PREP(GICV5_ITS_EIDR_EVENTID, event_id);
 	eventr =3D FIELD_PREP(GICV5_ITS_INV_EVENTR_I, 0x1);
=20
+	guard(raw_spinlock_irqsave)(&its->inv_lock);
+
 	its_writeq_relaxed(its, didr, GICV5_ITS_DIDR);
 	its_writel_relaxed(its, eidr, GICV5_ITS_EIDR);
 	its_writel_relaxed(its, eventr, GICV5_ITS_INV_EVENTR);
@@ -371,6 +376,9 @@ static int gicv5_its_device_cache_inv(struct gicv5_its_ch=
ip_data *its,
 		  FIELD_PREP(GICV5_ITS_INV_DEVICER_EVENTID_BITS,
 			     its_dev->itt_cfg.event_id_bits)	|
 		  FIELD_PREP(GICV5_ITS_INV_DEVICER_L1, 0x0);
+
+	guard(raw_spinlock_irqsave)(&its->inv_lock);
+
 	its_writeq_relaxed(its, didr, GICV5_ITS_DIDR);
 	its_writel_relaxed(its, devicer, GICV5_ITS_INV_DEVICER);
=20
@@ -1112,6 +1120,7 @@ static int __init gicv5_its_init_bases(void __iomem *it=
s_base, struct fwnode_han
 		return -ENOMEM;
=20
 	mutex_init(&its_node->dev_alloc_lock);
+	raw_spin_lock_init(&its_node->inv_lock);
 	xa_init(&its_node->its_devices);
 	its_node->fwnode =3D handle;
 	its_node->its_base =3D its_base;
