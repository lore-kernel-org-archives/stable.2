Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535234;
	b=pSsAIIsHInnzlPm9i5tk9E6HqJL1eNtqT4zo78JjnlUwtiJ/Z1v4PNgW5TIdUgxIzpVT
	 F8kgL2H9G/6s6c6NVxL+IBqXuJvXZSFRNA8qNVWUib+UKUoAdJwB+MCaK7tP5PGPXlw2M
	 UOCCpTVLhp196kT6gjPUIXlQ3DBSaonyXxLayquTGkc8lqVyAshiGQsEBKQgsNXGiZZAL
	 JyCk3IoBESAwbSDdhySXAo83mYyAfH2HaiDhwvPqmQDUYgVf7TGIM+EpK9HDJFa9kl2sg
	 r3yIZvmhRysqSWTDpy3iyV300QZGsN9qtg2YXrhXPkKII3q94Cu+nIz4EDqYsZ3N9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6TN1zyq8eMcGclegYqTys4rPyaC65TSK21tKygEL+mI=;
	b=HtxiUpBRhQ+ysuwYLul8uCAWWWxY5iEWvmcxm+32wpUI2ekgPz7svUpA2vKW0ZsGSX7+
	 tPDDP2KaajtTnamQStp+p8rxeeXJIBtRdaNXjLRULy715pNC9j+Sn7F+q4c8pyxZqNG7w
	 UpddUvmP8abFJ/QT2vKbRs7OcaDdM5w5K8fHCvwzXngQULhIUsrLMdbj8MMfPFYwbw+0Y
	 DddYrajqNQFpJ/laP7tA7K1LYS28oYGjjztvXFPCo95ows51sDQm41cwmREpYWbXT0iAK
	 +m47oug4daGE9d5GPrKMXJwCPX7KWXMRjZNIX8OzF0krPToa8Z+86j7RXuD4W65RaWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHawi5M6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36DD7606A337
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHawi5M6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FFA71F000D9;
	Thu, 17 Dec 2026 19:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535234;
	bh=6TN1zyq8eMcGclegYqTys4rPyaC65TSK21tKygEL+mI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VHawi5M6HqOg9C7s2UsoltIcA7syjLbqcxRDUCUK5nC87u1mSa+5jwwtPKRUed6iq
	 qdFnQzD0e4TMNm/+nmLHqwBkvm0pFL0sVlC9IOi9ynJ3sQwzom6Az53j8WNJq2oKYM
	 8nMQuT31EM1qwxaj1OozrN+l0a8JTfGQ4JML84j7oA73uUX+S2IorOQfxjOVS2D5EB
	 FY1eyFwM59hDpGrYDEuyT3PZ+TavvwPcj2SIKAPyJGTKswLjMMK2E0JlUOFvpMT5dP
	 ioy/6S1gnh7tbC72ertGR9yL8TfCmvlaRM934gWSinapfDiqdy5DSoqB2anNupy6qc
	 D/4SjtjFUDtkA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y] pmdomain: mediatek: Don't power off default-off domains in probe cleanup
Date: Thu, 17 Dec 2026 14:20:32 -0500
Message-ID: <20261217191932.3757294-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121616-unlisted-overblown-5912@gregkh>
References: <2026121616-unlisted-overblown-5912@gregkh>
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
[ sashal: Placed the MTK_SCPD_KEEP_DEFAULT_OFF guard before the existing powered_on check in scpsys_remove_one_domain(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index c8d4778426b04..33f37b72c58ea 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -1087,6 +1087,16 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
 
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
 	if (powered_on) {
 		if (scpsys->soc_data->type == SCPSYS_MTCMOS_TYPE_HW_VOTER)
 			scpsys_hwv_power_off_internal(pd);
@@ -1094,6 +1104,7 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd, bool powered_on)
 			scpsys_power_off_internal(pd);
 	}
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }
-- 
2.53.0

