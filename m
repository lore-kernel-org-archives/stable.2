Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536108;
	b=FI3wQb5DotjQUENxlvGfOoVaDaoFngNwYUhDijwwXBKFsSJz57QDpegnOLskEIRMDSbz
	 v8iSQFyIYZwje/l0PDxI0qnxUMKz4vfoeiBacm1yXaqZtRHaBGrFDxh8969R6CJe5KVBg
	 sQ9ZkjvSu4uLLz/dbxAOC8V1IxPCvhsbVt5qSxv8ATeTx0ajLNQYgFhPnnfa8Nfi1pBky
	 yNn3WJRiAWtPYclC4S9QNf2cct4z52h/uT+r4ezw+ycFEALIqvW99EziPixzWlEUAoWVf
	 DtH13d3JGtYCLexQs4HOJGyg7noyNgZpM6tXmmsryqGYMBz+4xvFBTk/HBnMIyoP2lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PkAUEv8oCC7heDB8K6AbZlIHHYvoxNHKVWBrKe6OQLY=;
	b=eeLHDFhOt1KiCqg863eyB4rzAAtnJH/8wZjRpcnwrrPtXCGoaszOgSOx435CbSKfhCIe
	 lAEBfy/YhvFP8mVcR28Db9tG/IiAwOUmM601Ebzyyflsw2wybhPN5wxDuSoO/wOm2SS7H
	 x87zoJQsc00pHBgvRiZOl5KBViRRUPF6WlmVRy39AdxS0z2u3BaNVhT4cI7ReMCjFfhgs
	 u2Ul7g29YRDG78fn6XpDMnpYmKpabLjAUvPGObQrAFni7fhg0G5+BU/+wArR9NEM6PMly
	 X54MEvQCDzy7y8YtDmO5DKwpy8obt4M1rlnkRlh5N6OtRqMZ0T04UydsKFVvITdo/Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5eWVd3Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2047606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l5eWVd3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C01181F000D9;
	Thu, 17 Dec 2026 19:35:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536108;
	bh=PkAUEv8oCC7heDB8K6AbZlIHHYvoxNHKVWBrKe6OQLY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l5eWVd3YU3NZMZutvDvxe3nqUUmHLLRdPW6dPc7OdJedbq7amTclLUeysj8YMmHPF
	 JOwStBMlxoRhAwRaRvCDpu51506x5upzE+4kWnw1nl3UtWuqeSvJjkVodOYRHHiDrF
	 TnS6MKblG7/ulCAm3EkFuJEnCU1O2AqJwYxxCHKzAYhnQ5McbSSvTbP2H80W7Crw3w
	 NO18TJ/+bauxB9udR3rJf0qXd/Se7MzmsjrsZbehQo1uEC5RbIsXKfLugapYCV18js
	 R1tje7XVetmXXW6zJFPTo+FsIRiSbw9qOG0NUOhzZb6YHZKXfx3H5f4QLug8yy/cQ7
	 cW0ZP8oKQaFYQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] pmdomain: mediatek: Don't power off default-off domains in probe cleanup
Date: Thu, 17 Dec 2026 14:35:06 -0500
Message-ID: <20261217193402.3854085-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121617-rogue-imperial-6e8b@gregkh>
References: <2026121617-rogue-imperial-6e8b@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Nils Büchner <nils@buechner.me>

[ Upstream commit 18aa3ee4772f621c77d049c7650092dd51e219dd ]

scpsys_remove_one_domain() runs the power-off sequence for every domain
that reads back as on. Domains with MTK_SCPD_KEEP_DEFAULT_OFF are
registered with genpd as off and are never powered on by the driver
before the provider is added, so their clocks are not enabled. When the
bootloader left such a domain on and scpsys_probe() fails (typically
-EPROBE_DEFER) after it was added, the cleanup disables those clocks
anyway, triggering "already disabled"/"already unprepared" warnings from
the clock core.

Seen on MT8183 Juniper once the audio domain is KEEP_DEFAULT_OFF: six
clk_core_disable/unprepare WARNs with backtraces on every boot.

Skip the power-off sequence for these domains; only drop the clock
references.

Runtime-tested on an Acer Chromebook Spin 311 (MT8183, juniper) with a
7.0-based kernel (the hardware is not set up to boot mainline);
build-tested on mainline with W=1. On the device with the audio
domain marked MTK_SCPD_KEEP_DEFAULT_OFF: the six clk core warnings on
the deferred first probe are gone and audio still works.

The change and this changelog were drafted with an AI coding assistant
during a debugging session on the hardware; they were reviewed and
tested by the submitter.

Fixes: c1f3163d8ff3 ("soc: mediatek: pm-domains: Add default power off flag")
Cc: stable@vger.kernel.org
Signed-off-by: Nils Büchner <nils@buechner.me>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Kept the direct scpsys_power_off() call instead of upstream’s multiple power-off paths. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 5b3752043d8a5..f19df6dd54a7b 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -718,9 +718,21 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
 		dev_err(pd->scpsys->dev,
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
+
+	/*
+	 * Domains with MTK_SCPD_KEEP_DEFAULT_OFF are registered as off and were
+	 * never powered on by this driver (nothing can use them before the
+	 * provider is added), so their clocks were never enabled. If the
+	 * bootloader left one on, running the power-off sequence here would
+	 * disable clocks that are not enabled.
+	 */
+	if (MTK_SCPD_CAPS(pd, MTK_SCPD_KEEP_DEFAULT_OFF))
+		goto put_clocks;
+
 	if (scpsys_domain_is_on(pd))
 		scpsys_power_off(&pd->genpd);
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }
-- 
2.53.0

