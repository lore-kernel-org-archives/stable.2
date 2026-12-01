Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156133;
	b=wMB/NAsVjcfE+n3hxO8OAoyJe5luaWMwG+eUQ7GUlSaRIBwPrCEtsNckfk53ovTpUU+6
	 /oT8vxX2axEmkop1R4dabM2CnYZ5xMZnUDjkQ9vgdPCJHJkHGzamQamaMlFEzW1Q/avlh
	 vbfIuZwPngO/ukvejpf6EdWhbtRJPGACu0un+4XWahP8xzRu/BzJwS49+Enf1b0qpJIV8
	 WTxd1oj8ADQuFy6PdgHadgienrV11+8l8fn367bYSqY1j2vLkgQDE7GGa0ARi4Oc/TyIS
	 r3VlNZ8T3u9aiwAzkr9nzedrGZeif8otAgAkFuc64Ev1e2vC4c9Uc3zKwsz9t1COk6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156133;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=bx+UUCJm84NSZHHFg8Xa1mMPXhfjfVFIOuHW6SC1nlU=;
	b=Y17GSSxLaBzBRT/ZeStmDADL5Dfz+FjPl4lPqE2poFBeVXzklErk3c6TPjvoFeuUCn9x
	 ZVFKClxT2/hMDVqCHWsCeZDdVG21EHgpIRxJVkYSFHTednQhmGxNG9YtQmunqcRvD4R9Y
	 d8ugZEExHxVOHPtqgPnF4JlpOYxRbyurS3Lyr8JmAjBUn3xONoNCsQ6xgLIAlUm/0UXyN
	 MfMxfXJjpYkQ+cduTIDC8Mih7r24g/VgVniHmeMHzU/u57vUYeXzsAy+J2W1dC8n6zyaQ
	 zIjElfEe4jUfgRp2klsTyDvefTQbfV87uNmFtI+9v67T9V8r0l1Uk1O88/vN/FQ8e9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CApzCbj7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="k/jtIbYi";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4732606A32F;
	Tue,  1 Dec 2026 20:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4732606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=CApzCbj7;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=k/jtIbYi
Date: Tue, 01 Dec 2026 20:15:29 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796156131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bx+UUCJm84NSZHHFg8Xa1mMPXhfjfVFIOuHW6SC1nlU=;
	b=CApzCbj7i/MLAAsOkObWfgHmGKXzb0p07yOgjc2FI6KQStALMb7f7toXtQkQTPyT+iiqkk
	KANQr2rbB7a4P8WewZg+0hEtfr8xG0oPkIGKd9XH6SEBeMvyv308ROXXTgPojazGsZnf6N
	lONsy19IFQxQ5s8GP0Cw5t8QA1TyguB6mYFY4bFN3Vmdzd3QqekOtZF7dhnzY6zbxKRB8J
	uEPDQa6Hg5nkRidKfBnAOpMj5ROAJxdBmdBwAJgvODqTKnHuX4qmTnl/Z3+ha5+6n1+kNy
	hunrsrH8k0P2UuV2KdG1gt8izKBvoSEgZnqIKOBJnP6sK3RoWcoNbQoLOZq1oQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796156131;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=bx+UUCJm84NSZHHFg8Xa1mMPXhfjfVFIOuHW6SC1nlU=;
	b=k/jtIbYi1rABN99vrSHaINr5iavJnsp/VJs/kHYoiXd8AT+zHdJsFPOHS+fMqhd88gJLWA
	Jsa6nP7/bGNADvDw==
From: "tip-bot2 for Fuad Tabba" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject:
 [tip: irq/drivers] irqchip/gic-v3-its: Align sub-page ITTs to 256 bytes
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Thomas Gleixner <tglx@kernel.org>,
 Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>,
 Marc Zyngier <maz@kernel.org>, stable@vger.kernel.org, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261130080856.636755-4-fuad.tabba@linux.dev>
References: <20261130080856.636755-4-fuad.tabba@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179615612962.1190409.2699982889845900001.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     fca439d27843e615debab545678b90f4729440c3
Gitweb:        https://git.kernel.org/tip/fca439d27843e615debab545678b90f4729=
440c3
Author:        Fuad Tabba <fuad.tabba@linux.dev>
AuthorDate:    Mon, 30 Nov 2026 08:08:54=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Tue, 01 Dec 2026 21:12:23 +01:00

irqchip/gic-v3-its: Align sub-page ITTs to 256 bytes

Commit e36d4165f0796 ("irqchip/gic-v3-its: Rely on genpool alignment")
dropped the ALIGN() of the ITT address in MAPD, on the premise that the
ITT pool returns 256-byte aligned blocks. However, the pool's minimum
allocation order is get_order(ITS_ITT_ALIGN), which is 0, so its
granule is a single byte. An ITT whose size is not a multiple of 256
leaves the next device's ITT misaligned. MAPD drops the low bits of its
address, so that device's ITEs land on the previous device's ITT.
QEMU's emulated ITS has 12-byte ITEs, so two devices with 32 vectors
each are enough to hit it.

Create the pool with a granule of ITS_ITT_ALIGN.

Fixes: e36d4165f0796 ("irqchip/gic-v3-its: Rely on genpool alignment")
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
Reviewed-by: Zenghui Yu <yuzenghui@huawei.com>
Reviewed-by: Marc Zyngier <maz@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261130080856.636755-4-fuad.tabba@linux.dev
---
 drivers/irqchip/irq-gic-v3-its.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v3-its.c b/drivers/irqchip/irq-gic-v3-it=
s.c
index 2137b04..5a1544f 100644
--- a/drivers/irqchip/irq-gic-v3-its.c
+++ b/drivers/irqchip/irq-gic-v3-its.c
@@ -5854,7 +5854,7 @@ int __init its_init(struct fwnode_handle *handle, struc=
t rdists *rdists,
 	bool has_v4_1 =3D false;
 	int err;
=20
-	itt_pool =3D gen_pool_create(get_order(ITS_ITT_ALIGN), -1);
+	itt_pool =3D gen_pool_create(ilog2(ITS_ITT_ALIGN), -1);
 	if (!itt_pool)
 		return -ENOMEM;
=20
