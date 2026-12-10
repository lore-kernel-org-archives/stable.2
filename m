Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=Zpf7firH8Vjp+D9NEm77FCe0Xj1k6u0uI5l72GmRLxrzwImWwEzJkrojIDoAOHMNO/Vp
	 r37NmxYUXb9jstLsVIKraTmIAB/9qIXE375lXYHQwpPHjST0wtBE6iQTUwFhircXlxo8W
	 j3Zs1chuNwIhLgawJL7oiSLg463CHiqNYYVqUN2iWlCnP9tCQHyIR6jXNCaJulPMwsMig
	 WSlZ639RZAq5z91nxrHrdk8RLJvln1Dhs5zQZome3YasxeViCIycxfUPbALpgxti3Q7Wi
	 1IhjtFWjUE94kEscUrwrYPs6LMlmSXfpZDywr7xdXbmBgCLOBXSqm4hE0VlyFoo3Jiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=sbILMuwyp0h5tTuZF0ZMRPuEXHv1GLb2sMisFOb2ZOA=;
	b=R25ZkMn5uSo8F6yB9aBGaAoEiIn8dM6Zx+GFnWEBqtcHasmM9cbaiFeS1gEg2EqD2oKw
	 NQN0CVXxKOyzt8yEjUlWSAT/+uzEuGPrT2BBngEeM7pWKDgOhN91YVFiOur7wG1V7D+Zd
	 j5ZEki8uhrUIXCsaY54I4sW7hkg2/70yRsqUQcYW/83gAtiSUG1HyWh0ah+E9gl5wyQ99
	 3neAGmBsOdzsK/ptzoRjbJdtLusp6BrmoB6yUV2EzsHhtEmdaCIQSLF1t+r1pFj5FCjL/
	 8c9FZDh5BSMXJ/c0VsOxzBumJnVkHdssqrWmhW7U5YvUCQM8mZwFN8RPuSTyMhxJxKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KWjsy7VW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zsSAiQbv;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1184606A6A2;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1184606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=KWjsy7VW;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=zsSAiQbv
Date: Thu, 10 Dec 2026 16:48:33 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbILMuwyp0h5tTuZF0ZMRPuEXHv1GLb2sMisFOb2ZOA=;
	b=KWjsy7VWaxGmckro3V/w3md/01oTGLj6lapJApGGUdOU/S2/lJCNR6WKhx9TbE3H56MYQN
	1a05lGcWOpGFfDapvJBgfkuZ7Yk0Fswg1aAXbzTU3+jfMKhdScyhWkuCNdAHH6r5FNgyAn
	qgkoTm6Dd1nhD0RG/xoTzwU3jJoNctFzvjeyEYNnlwANTWIMx2Qe+PkZrsM0H5B0SqNQ4P
	LmriINXO9jhefOlDPDl/wJcBYhzgEmR9VDlLOGGeuveAQpdJHuL1uagpLbS93A19HOXljf
	5JYfGvW8HXUjPRq+hQTmZnMAUrDfxMoia44+K+4E0QXrz+mF5ti3w7PlqMO6yw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921313;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sbILMuwyp0h5tTuZF0ZMRPuEXHv1GLb2sMisFOb2ZOA=;
	b=zsSAiQbv35xTLIARgNeBEmypSGNxrEdBgT9moFUkwPzY3PJlYOqonHYFsnYHQTtt3bfDO2
	Yq2f73RiNF8K3oDA==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Clean only the allocated linear
 device table size
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-8-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131336.3158169.12527643172580171539.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     1d7d657a27a09fde8410f32942aeb79e8daa3d8a
Gitweb:        https://git.kernel.org/tip/1d7d657a27a09fde8410f32942aeb79e8da=
a3d8a
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:41:01=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:02 +01:00

irqchip/gic-v5: Clean only the allocated linear device table size

When the linear device table exceeds the kmalloc limit, the driver
caps the DeviceID width before allocation but keeps the original size
for cache maintenance. On a noncoherent ITS, this cleans beyond the
allocated table.

Compare the decice ID bits with the limit and if larger cap it to it and
calculate the size afterwards when it's actually used.

[ tglx: Simplified the code and kept the upstream conflict which is sorted
  	in the merge by git automatically ]

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-8-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 4de07bb..ab66bd0 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -582,6 +582,7 @@ static int gicv5_its_device_unregister(struct gicv5_its_c=
hip_data *its,
 static int gicv5_its_alloc_devtab_linear(struct gicv5_its_chip_data *its,
 					u8 device_id_bits)
 {
+	u8 device_id_cap;
 	__le64 *devtab;
 	size_t sz;
 	u64 baser;
@@ -594,10 +595,8 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_it=
s_chip_data *its,
 	 * kmalloc limits so that the system can chug along with a linear
 	 * device table.
 	 */
-	sz =3D BIT_ULL(device_id_bits) * sizeof(*devtab);
-	if (sz > KMALLOC_MAX_SIZE) {
-		u8 device_id_cap =3D ilog2(KMALLOC_MAX_SIZE/sizeof(*devtab));
-
+	device_id_cap =3D ilog2(KMALLOC_MAX_SIZE / sizeof(*devtab));
+	if (device_id_bits > device_id_cap) {
 		pr_warn("Limiting device ID bits from %u to %u\n",
 			device_id_bits, device_id_cap);
 		device_id_bits =3D device_id_cap;
@@ -607,6 +606,7 @@ static int gicv5_its_alloc_devtab_linear(struct gicv5_its=
_chip_data *its,
 	if (!devtab)
 		return -ENOMEM;
=20
+	sz =3D BIT_ULL(device_id_bits) * sizeof(*devtab);
 	gicv5_its_dcache_clean(its, devtab, sz);
=20
 	cfgr =3D FIELD_PREP(GICV5_ITS_DT_CFGR_STRUCTURE,
