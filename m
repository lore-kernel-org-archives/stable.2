Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537429;
	b=wFKV1C0wy3IDtrBhFGkJ/OkB86bNZH1AenBSxBKV4+Xb+ogzTmMOUS9Lf+8+MdHr3cPe
	 aoKVvATRzVd6iZ9DLz3uluiHI68Bk7T+4iMmtd1uKB5jTfbYpBq+RBK0nn2f8IbtfG0FZ
	 80346haHDcGULylyJwAwFfCnSAs2nayMhYyn5/q/1WqXwZvIi8yUZvxQFsjSmI6fZlIGC
	 VYs+T/Wd8uP0bVLHEN8sCt+bTXwpRSzdiYQMdFM4nZOvKlH0I1xYTS2bxZbX5OmSrjbtO
	 369cn5WLWc6gKI21a7XrpWbtfHMQTmFGGpSEIxbVch1l1f1i7zokGNUU7NDWs2t+3gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=UmptUbNoNZs9mxK1twate7L+LE9NOJvEKDDEhVBmDx8=;
	b=PF67YhGoz678onMWJo8I4g6lFGY0Bn1ZmvLXP8aUeJji4qauslV+vrKxZIGUIriH2jR6
	 mbiQe2UGTZ7AYlJmEmoA41S8taP1BC/z5BV31Ni+sR3Za5ukL90XGjnW40ErHUQEeaoUH
	 7S84mKp9bSRAVO7Y9qwIfToRY9lGuVOTh4vP0/urZTnLim2HDLi0chNE1jeMuSC1ySSeO
	 Xt1bcGS7IVTx5cuNYGvH+Fg1eYBaqcjLrMDbCTc0yT5IJ6PVfSz/ZYXHGOfxQ4vHpuwut
	 BBGmNE8nL8L1/xBOnHtLFHSIhfq/xVVsLsO2he8sQPYLUlb9q4pnRSn6TE8YIw6f18A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuXRt90G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8564F606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kuXRt90G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D36861F000D9;
	Thu, 17 Dec 2026 19:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797537429;
	bh=UmptUbNoNZs9mxK1twate7L+LE9NOJvEKDDEhVBmDx8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kuXRt90GziJZYUhlRbLHODEhDw4hcKzYwyKMZxN2WsOgKQ2pCccTzVykxFluEHte9
	 wogCl8ZckBE80brfLwbfDYeAd9tkLNNENKfPSi5HPyzTGXX0O8YaQJNbfU0H1h3teY
	 FHlk7Xku9CL7+q/Ytb1cqrEaviFCAeqP2o+ESi0ZvyIfF4VVHuIQq/NDBOEe87zSN1
	 hYYCmH6blQvfclmtXODnCS3a9nFUWybE9QaBNxSyr2jXOfwvtGXvi3aMkiQGpP9xXz
	 uH6i/HSFnFQHOATkJmcTQuifGB6aKVOcKsM6YYodQWS1jnMre/wfwBCR2nmORPDl5Q
	 Mrjy8qpkjJCJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: mediatek: Don't power off default-off domains in probe cleanup
Date: Thu, 17 Dec 2026 14:57:07 -0500
Message-ID: <20261217195451.3969251-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121619-alkalize-unmapped-0e80@gregkh>
References: <2026121619-alkalize-unmapped-0e80@gregkh>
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
[ sashal: Adapted the guard to the older scpsys_remove_one_domain() implementation that calls scpsys_power_off() directly. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/mediatek/mtk-pm-domains.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/soc/mediatek/mtk-pm-domains.c b/drivers/soc/mediatek/mtk-pm-domains.c
index 832adb570b501..40433ba6785f1 100644
--- a/drivers/soc/mediatek/mtk-pm-domains.c
+++ b/drivers/soc/mediatek/mtk-pm-domains.c
@@ -535,9 +535,21 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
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

