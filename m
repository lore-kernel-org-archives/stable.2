Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921315;
	b=3ePhvbv8/yenPXMoErrCxkz4D1XKcHsjur/8ZDj+cGar44ayB+9btcTSLaypbVuKr26+
	 04vUCp+QrrBMpKXO2dbwOpsVOQ9/Lp2VfU7G7EA3x+bdY36BNjzO+/ihthC+XgqDdVl7p
	 bobPuRmyM15WYBAlz1YEFb+bI3o+0dXeT1kfHQCXXLVD+alk1VGPWF9f/wZ14vj7H9wCc
	 Vxr90iaGIDr60jc/GyDnPiHTPPFE9CCMYmhzufaM4Jfx3pyv2wdWGdXhL5LesBnS8xBFD
	 g8Db47zts8XCq1ERE9anqPhY0mQSsPDyNHoFhP37hiX2JuoPpmUmqcM+qWj5+bQs3KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921315;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=Bnxo3XSfFYSezJvU+GTROKz1eXLCuP5jLWIdjKbJLAs=;
	b=FXT4DHyLw1JIPPVYt9dMBNxeZnQum6vq4D2+TqLJm89Rh+oIad2bUu0pEIxPXMyYvC4n
	 jclxy9mR17Nb5i7CKwb7n7VFtrdTHbJRtmf/TLmQr0RCo3JEk+9zIuXpJILgJ/lNSgUqN
	 7d+0Z5XE7eZhJd+hEeiWXuou3pgn7QbPNAZQjuAV/ZgW4NolWPAwEkXH8+XdDk2wuv6LH
	 +dptBq07lLHnK6noqMSAsHK6rIoh6c3lT3YuD6syRu9418vzs/sv4W0beQoU+ZSQL27jl
	 yiUbE5tO3vQ9o3fR/U78/fXpvCETy+p7pcpc6ScV1s5VVs06HXKbZ5uebWdyW0wbMUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rXoH0gGy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="mX3LXvJ/";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE21C606A329;
	Thu, 10 Dec 2026 16:48:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE21C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=rXoH0gGy;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=mX3LXvJ/
Date: Thu, 10 Dec 2026 16:48:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bnxo3XSfFYSezJvU+GTROKz1eXLCuP5jLWIdjKbJLAs=;
	b=rXoH0gGyyWfPQnwNmjAni5LNidHMlDhGsuNl6CQEM8qwbratWHRA1bHbwmr+M2epBuzoxg
	fqCnENGT6XxTeMccAry8GS1I2gInkEst8l4LKMVY2hnZZ3KdWSu20/tFfidQOZs/ySITrk
	McBgHnAP3VjNjhFJMRp3cs37MkAVUsFxNewfSmrBwwLA+drNy7jojUEG9PbUaqZAufqcw6
	AAicBn2L/iV/2nle5jFrdYqb3PUM3chvP5MxG180iann7Q5rs3FzwVcCNy0XspYDOBQCjR
	O9iBCnO2qkHTtOiIjxoZcgl+jWX8+Inry0bQ7fAD8OWZTmYW8Cfh07bcd4X1mw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bnxo3XSfFYSezJvU+GTROKz1eXLCuP5jLWIdjKbJLAs=;
	b=mX3LXvJ/0Hh8IhzgJ2UYHoqISxUi8TjAZPXgyxBYsikv291Mk45C2z+d0ge1ktLIRL3eh3
	CE/CozZfMj32lsAw==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Release ITS MMIO region on DT
 probe failure
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-9-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-9-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131318.3158169.4754118828833353170.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     06960c6091887116b001de463a7610669f2feb96
Gitweb:        https://git.kernel.org/tip/06960c6091887116b001de463a7610669f2=
feb96
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:02=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:02 +01:00

irqchip/gic-v5: Release ITS MMIO region on DT probe failure

of_io_request_and_map() reserves the ITS configuration frame region.
If ITS initialisation fails after mapping it, the error path only
unmaps the registers and leaves the region reserved.

Keep the resource description and release the region on that path.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-9-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index ab66bd0..e6b3994 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -1188,6 +1188,7 @@ out_free_node:
 static int __init gicv5_its_init(struct device_node *node)
 {
 	void __iomem *its_base;
+	struct resource res;
 	int ret, idx;
=20
 	idx =3D of_property_match_string(node, "reg-names", "ns-config");
@@ -1196,6 +1197,11 @@ static int __init gicv5_its_init(struct device_node *n=
ode)
 		return -ENODEV;
 	}
=20
+	/* Save the region to release if ITS setup fails after mapping it. */
+	ret =3D of_address_to_resource(node, idx, &res);
+	if (ret)
+		return ret;
+
 	its_base =3D of_io_request_and_map(node, idx, of_node_full_name(node));
 	if (IS_ERR(its_base)) {
 		pr_err("%pOF: unable to map GICv5 ITS_CONFIG_FRAME\n", node);
@@ -1212,6 +1218,7 @@ static int __init gicv5_its_init(struct device_node *no=
de)
=20
 out_unmap:
 	iounmap(its_base);
+	release_mem_region(res.start, resource_size(&res));
 	return ret;
 }
=20
