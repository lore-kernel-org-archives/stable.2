Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536757;
	b=LVrsfxfAIckZ8hKBLcI2C8lFCx4YOHSZXH/2dWGvLVEGBXZ+zStaawHwF9K6+FOCmISf
	 76TbKilM7P/XzEAYQOkm/0YHyobuuOhu5lPOaH3/WRGM2fBsygfBSzKV+Jc0ZC/qlmmKF
	 /KJSrr5mGwjUErjxfBI7bpgcTZrogc8PLtB3bghFKVUG955GwHUUfL/Y+AqsGC/3Bozb1
	 vwbVB6Hk5tksy0CVxOtTN0PdYqUtq8PaJiNPGjlSpI4SHW9JZ2KyY9DG4876Tmvulis6i
	 r1iGnaZs5Jbfqgbb2qfdgk7BPUrAq7okgvsa5hw9rQer44GDM7Mgyb3D2Wc7fSYXASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536757;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=78CToNKwnQAm7ZN7Y+85/UEx3ltwZDSknHGj2Yr0fFc=;
	b=Mwhfc8THlTfpduJXBgPAZ02u5nNbrZrjZe3b5T6EmqiGICyQlgRn77fFKIw7WkQPXja2
	 +lvCQXq5WsiuBqZQEq7WR1i8+BU95ewCKV1e7bDGeNnwLYAyNbtY6PqJrunF5kbZJpL5E
	 IX+MZ3txEbfA94cEvkV8ifgCuHSUv8PpoiWNecNUkebSSJrEcJVumV+cyNfzEKM9fD8fp
	 FhXBRA3CeZYnkinhGnJxfv2oyTceOv7uB3IBgk1NODu8llatx3UqWxfPQpIvtHnVWD2UW
	 +NoXQEfXwKa1mt7iWjnBkYyR/gU9UsCQ7qs0y5m5xhRj9Uk2zuuKA6GRLsb6vKCkuuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW7detuy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BDC5606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:45:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BW7detuy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6269A1F000DE;
	Thu, 17 Dec 2026 19:45:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536756;
	bh=78CToNKwnQAm7ZN7Y+85/UEx3ltwZDSknHGj2Yr0fFc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BW7detuyM0ZFRnczk6ujxcvpYNb9e0VYv5vATB7pJhv/k+r5SGyoAKOFkh2ruIM9N
	 Aqa16HGzONnnDF6nIyHDJMpSXMQR4MlZCFHGZPOellW58zR73x+0Ruijbzl+xB45ck
	 M51cGok0d9O49GjhJbEv90/O6RPC1Gjs6Knu/ZRAupQij5ynxb9MNzuxLZFZv6dxSz
	 4vKF3F3hYpcoyxx3jxtryRBgIIN26XkFFHIXzLmBh3D2A8Q6Pu2+bpLT28IcZBFNy0
	 +L5VU79dCCfSkAHpKm/Df3951ISD27bSFvpj5ukPwasOazTD3ot9Nma4ODdV1x925t
	 Qm8QMVJrmHzXA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] pmdomain: mediatek: Don't power off default-off domains in probe cleanup
Date: Thu, 17 Dec 2026 14:45:55 -0500
Message-ID: <20261217194503.3944951-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121619-pursuable-surging-d562@gregkh>
References: <2026121619-pursuable-surging-d562@gregkh>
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
[ sashal: Adjusted context to match the direct scpsys_power_off() call without the hardware voter branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/mediatek/mtk-pm-domains.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index edded392950ce..85b96d9d2ab57 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -544,9 +544,21 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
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

