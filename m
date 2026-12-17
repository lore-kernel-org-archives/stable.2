Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536473;
	b=wjA7ND/HypKQXxw3fm7Vxr0xxMATEelGxZoVHZPhJnmS5RhGX+3cyAyt3s+0Vg5603nm
	 AH5YF932bsQWPzw20YxJTYPVX00+pIg2SK2nSxy5tQ7wUxubuJrylzTrG8R8Y1e+gY8hH
	 OlD0SLTPYfKnl1XXU16Y2l/Sfc1j2zfk3+D7+KcRLRItzjFue8I+4Gba4beM6P9WZmiXi
	 8sgtHWkXQkN8Qq0knsIt7iMR1Ee4BqnPYdUNhJZNGs/f4qIULENmCy3nrnsRKaijwNt+b
	 FpoDO96a7Ukg/bramGYWk00mJTTwgEz+8/u2DJ3N0zhEMquj7ecgcAXuFD2MhD6a/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lVjiPEtkx/JwwLAVYLoqmyhxlpMkYruEw6Yf2yGL1dM=;
	b=mL6EugTpqiLSqCdJlPaaxIfghLxQMh7TF6eSn0W/pwS7S/JeXzzD584D5OOcBfOvZKje
	 QAf232NEb2cAmjNaUYcVpHT16eV3+lBxI1+9yO4eOviX9mKfq+3i8dEQdbcnMtHkDCAnk
	 yurhS6WXUxyA+ZmerTjZ6q9m8h/3aBd8lmDP5v/qs8PaczfLORjy6EC96tQZoYK8vRReX
	 Oxpdv9kFO3JLzu+5r9SNdfKsLE6NDbOSun6lkswafaWz/vkmT8rp4FF4QoaK/8X0M0TuY
	 LUOfurG5YqjFOstBptgxVo7x4rLnUJTKzjf+TaV8yFWQcmOZky6m0t1q/aMqS4QgdQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzT0IK56;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA41606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:41:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BzT0IK56
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7311F000D9;
	Thu, 17 Dec 2026 19:41:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536473;
	bh=lVjiPEtkx/JwwLAVYLoqmyhxlpMkYruEw6Yf2yGL1dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BzT0IK56CkQ/JRjRt9uoXtGrTl8Ak9KeJNeJdAxrfQndWWp1Sjp/IT6M27jZ13UEJ
	 +lu6eO8cDrAX+azw9opNugiEDPLbXGjksWhAz0yiWza7dISLloNQIJyvHDEHxazvBZ
	 f4LMqXhbGg04eTthva7LZe/QTFWSwySG18brGaO4knjMvvv2Lefpx+7Vsx62HRPzp/
	 uoQT9GsjBgWU+N1osKvgr1yqDLnaM/CeBP9VUTVnzP5piPPRgs4+w05jPkP/t//U2f
	 QrER8utMUNKY9IDCmRiIcJPryXYIg6yD5w6Y/qpkVwEC/Oqe23arSKjSwDStsmo6se
	 GWLW87wdhhWgA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] pmdomain: mediatek: Don't power off default-off domains in probe cleanup
Date: Thu, 17 Dec 2026 14:41:11 -0500
Message-ID: <20261217194020.3919308-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121618-sabotage-deport-4caf@gregkh>
References: <2026121618-sabotage-deport-4caf@gregkh>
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
[ sashal: Adjusted context because scpsys_remove_one_domain() lacks the hardware voter branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 88406e9ac63c2..994751d50f87a 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -595,9 +595,21 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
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

