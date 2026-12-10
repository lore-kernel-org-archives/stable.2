Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=m8BNT1x0UdXI+xjRDNOgxiP7oDV4Uy2RGzzXB/9sYNilELKG4OKMOKlxYEschCkAVVLY
	 dfMd2ITTqmgDljWdN099P3wnlEjrPkcQjwUzvcsSUco9Ow6MJC8JtEimNKqSNq6HC1fpb
	 T533JG3EwHnH0dI+5V/50U/i6CkDht3uvxEDLs5Hsv79qlaV2TZAgA1lz7NBM/wiTe5VM
	 jZ5vy5MYMa1UwG2Rw36TMs4BskKdIPicv4UwbpwZWruXxpsyQhhXmMRtvwKMshze5lIo9
	 S9mXY845l/RUNAGNUVb99T6sHCoZbNX1phme69SfSRKwtSfbeakw2NFOTCjJ8/0JmPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=tZZd2g2xrK3CnFukDpHc+zm7ekb4yCyhsQqHHuA+CuU=;
	b=N3uYzVmQTUd2xh2QJjPyTSMb5AQHesBhpIs6ZmXnI0mOX1ExWHB260Wkx8Oz4GgTkAJy
	 cT4gQqUn31aosdgVgW+tZ2V60iibNg06RbO2PLnU4lARVNLQwa9gZtT8MXDtQR5BHwn2i
	 X4QGtTLgHJc8+3sOschn9gTmBN7qIJGYqBr7sZ4qYFGqj3KBzc3nvZ5gy3ynHpJJd4pPx
	 L/D4Ynwdpu6YuBXvpJ4c/dBR9fXG/IYMm/KzAQ3bGjhYpBizKQkI22eZ1PJir037mT1V8
	 lvulgOJI8Ora+vgGfm0PwlfPLxlbbkISAp63ddeP24QQ4fk/EmR82JyVsk69uBJljTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Yw12Sa8U;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pbbsEj+n;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1210606A6A3;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1210606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=Yw12Sa8U;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=pbbsEj+n
Date: Thu, 10 Dec 2026 16:48:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tZZd2g2xrK3CnFukDpHc+zm7ekb4yCyhsQqHHuA+CuU=;
	b=Yw12Sa8Ua4UxZDw6VGXw+m75C3WPwVEx+WQiJhwnKfzcqwx/K07y6wlh2TSTkntuCmaU9p
	kaajGRp/WUuEs3wK/G8+gD7iyy0fCzwQ+nJq6tYMLNaEgw2aig3T3Z2RIThqGHMUm8Byo2
	AJ1ZestlepPy+6VGvqdb2sUzAgw7xydXhDzio5+hOjuz2+fj8A8xIgQ/d6ArTzMAAXq6ti
	hgPcfK/XuuqLSFYf2utbf/8thq/YiCVd5Shsd7BIiz+Z01xLdqv/jFBqR6w+R7bhqpKu3U
	E0pH6wtI8YvTq9vGJsM7xKHf20n9wWKfzdMSRbEFwwOXX65zR5rnyoViQVyZ6g==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921314;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=tZZd2g2xrK3CnFukDpHc+zm7ekb4yCyhsQqHHuA+CuU=;
	b=pbbsEj+nkmkmU+B5Cym+H89OKlSRrli9cZZ0dfQdOut4Awdth5yAa4PCfbwQQoD+smv8eZ
	arxuA94IykzVdyDA==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip/gic-v5: Use firmware node name in ITS warning
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-6-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-6-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131379.3158169.6062862170718433333.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     3a67646db492b5866edebf16f260a74c42df2a91
Gitweb:        https://git.kernel.org/tip/3a67646db492b5866edebf16f260a74c42d=
f2a91
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:59=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:02 +01:00

irqchip/gic-v5: Use firmware node name in ITS warning

The common ITS initialiser can be called with an ACPI firmware node.
If firmware leaves the ITS enabled, the warning dereferences the DT
node pointer, which is NULL on that path.

Use the firmware node name for the warning and drop the DT-only
pointer.

Fixes: a97efa5ba5946 ("irqchip/gic-v5: Add ACPI ITS probing")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-6-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index c5d057f..8628de3 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1109,7 +1109,6 @@ static int gicv5_its_init_domain(struct gicv5_its_chip_=
data *its, struct irq_dom
 static int __init gicv5_its_init_bases(void __iomem *its_base, struct fwnode=
_handle *handle,
 				       struct irq_domain *parent_domain, bool noncoherent)
 {
-	struct device_node *np =3D to_of_node(handle);
 	struct gicv5_its_chip_data *its_node;
 	u32 cr0, cr1;
 	bool enabled;
@@ -1129,7 +1128,8 @@ static int __init gicv5_its_init_bases(void __iomem *it=
s_base, struct fwnode_han
=20
 	cr0 =3D its_readl_relaxed(its_node, GICV5_ITS_CR0);
 	enabled =3D FIELD_GET(GICV5_ITS_CR0_ITSEN, cr0);
-	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n", np->f=
ull_name)) {
+	if (WARN(enabled, "ITS %s enabled, disabling it before proceeding\n",
+		 fwnode_get_name(handle))) {
 		ret =3D gicv5_its_disable(its_node);
 		if (ret)
 			goto out_free_node;
