Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921317;
	b=iQayphc9l3v/VhzszonbXeFF6ZZXy9ip30vjP+7KMEgebsozegAIEUKm/+Km6HI6bGHV
	 z7NmqUy2UhBatB6+hHJ6mne1aIMMa1eRJpOfdSWAivfBljiQxG1+LJ+/9nBaOAWBLo84J
	 Mvh6AEIsgB/OXm4cU/l8ExFpzlX1/Cqq4zcYardY4htS7C+NCGVVtynnE3ahVDR32agyU
	 acNeGfzYc0QtjrYoCsPptfAFLzcg9q3BehQl/TbL0pHytC13Z5A0pR0ShJxwy2+prC2en
	 q8RR7Kca7nPZBVec2kmj1XWsle5fOAYeNrv4nTSnbuhITs7U5xbBCyRHBaVj2rZCY1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921317;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=jJuAqMnLZu8XgTqV7o0eAvoQ9SvJh+odsCC2zHzv2E4=;
	b=Zibs+0Tl07AIBc4haS3qCzeV507ieqEBrKfVprq8D8l/X5srGze0hNvR1XXxvSFDb33/
	 7FviWHN/ajWRt4Q4KqhitsgednKCpkd9ozv82cwfacfLH+QMzmL1AS+zejq7jfc9xXJDj
	 A1h7qGBQQhdDmtOVao9EZJcN51VvQ7cWIT1Fpa2bg0+N1GAVRws2meAkZtbmp7TyKQW7Z
	 reL7eVcw4Z6Czmdb3Vm8io3sqvZPSIF7RyZNqSrRRIjSZyyAlopYD5mg9uIW0bd4jCicB
	 +SzUM80G2/b2NAlbpBPUO2g5NPUHtzvs25Wh7uXNN61x0zsU3PTKyLHACec64EULuFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=POTIJR27;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b="V8vhLg/h";
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF6C606A6A5;
	Thu, 10 Dec 2026 16:48:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF6C606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=POTIJR27;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=V8vhLg/h
Date: Thu, 10 Dec 2026 16:48:34 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jJuAqMnLZu8XgTqV7o0eAvoQ9SvJh+odsCC2zHzv2E4=;
	b=POTIJR27fv0D4LMvBx5DiUAzVpINup3IUxF1IMe/VRTUvMj/5w1qg8paPUgcr6BxlGooq1
	wqBtN3J5pZDGPjSpUr592cXJxZ+fLPVNWL2b5z41DqJfYNA/9n+tOlJ+tZUgkLEDe1SQRn
	Zc64mYAtw/nPMURe3AWZfr3+VzhiIRS/Ok+ViPlxAgEvLXpZd/oqYD4r9fEP5WMtYiwfKC
	/6016pt95vjDQAyby9YaJJ21JgyIwBsQOXAR2Rivujo8r8tIcHlwMOOcJJ0pbGr4/Tp04H
	q8yvujlSTHLTPkUBQ1GnMacMX5mVWieIfjVv1PWv6sYqPdOo0GTrtkbCSi+QpQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796921315;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jJuAqMnLZu8XgTqV7o0eAvoQ9SvJh+odsCC2zHzv2E4=;
	b=V8vhLg/hyXUxoBCnS3s3xuOfYXEGdYUch5QBdRWMz9/ORshMly0zC5RRKfuspF8P4BVUHn
	cN3yDqW3eYTvU+Aw==
From: "tip-bot2 for Sascha Bischoff" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: irq/drivers] irqchip/gic-v5: Use linear DT and ITT when L2
 covers all IDs
Cc: Sascha Bischoff <sascha.bischoff@arm.com>,
 Thomas Gleixner <tglx@kernel.org>, Fuad Tabba <fuad.tabba@linux.dev>,
 Lorenzo Pieralisi <lpieralisi@kernel.org>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261209-host_gicv5_fixes-v5-4-1adf97b363aa@arm.com>
References: <20261209-host_gicv5_fixes-v5-4-1adf97b363aa@arm.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179692131414.3158169.8605191491888993187.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the irq/drivers branch of tip:

Commit-ID:     da8c707bbf726a5e807c7b71f95f9b9a3f4afa36
Gitweb:        https://git.kernel.org/tip/da8c707bbf726a5e807c7b71f95f9b9a3f4=
afa36
Author:        Sascha Bischoff <sascha.bischoff@arm.com>
AuthorDate:    Wed, 09 Dec 2026 16:40:57=20
Committer:     Thomas Gleixner <tglx@kernel.org>
CommitterDate: Thu, 10 Dec 2026 16:21:01 +01:00

irqchip/gic-v5: Use linear DT and ITT when L2 covers all IDs

The DT and ITT level selector incorrectly chooses a two-level table
when the selected L2 table has exactly enough entries to cover the
full ID space. There are no L1 index bits in this case. ITT allocation
correctly rejects the layout and device registration fails; the DT
path instead allocates an unnecessary one-entry L1 table.

Select a linear DT or ITT when the L2 width equals the ID width.

Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
Signed-off-by: Thomas Gleixner <tglx@kernel.org>
Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>
Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261209-host_gicv5_fixes-v5-4-1adf97b363aa@ar=
m.com
---
 drivers/irqchip/irq-gic-v5-its.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/irqchip/irq-gic-v5-its.c b/drivers/irqchip/irq-gic-v5-it=
s.c
index 6d98f3d..866c238 100644
--- a/drivers/irqchip/irq-gic-v5-its.c
+++ b/drivers/irqchip/irq-gic-v5-its.c
@@ -337,7 +337,7 @@ static bool gicv5_its_l2sz_two_level(bool devtab, u32 its=
_idr1, u8 id_bits, u8 *
=20
 	l2_bits =3D gicv5_its_l2sz_to_l2_bits(l2_sz);
=20
-	if (l2_bits > id_bits)
+	if (l2_bits >=3D id_bits)
 		return false;
=20
 	*sz =3D l2_sz;
