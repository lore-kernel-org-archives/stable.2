Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796743954;
	b=UOfGmPt13Yfrqek/KpZZJAQSPU1VumA7nWbPdi9XrytohJGGltqACpPHjQsphE2n1GMH
	 KcB7Da9zNPiI6p8ICR5AhWYVdNJywcYIq6a8oD27A6EfwRMBuMScmhGQjnw97J1TRi19W
	 Ymdn7lXvwO+MKxGyH7zubYD9dzOPNzcBKrSK/0OrTefhvCXJ4QOrHW6ObK18hqQnl9mwT
	 RvTtbILowpgtiGRCkCrImBHiZaEBSobvV1PNr3FR6A1LTE1Xp0k6XdDOyV+ShvJYsO7dV
	 tzeW7CVIP+O0lKJyeAmLRLTRUTWjD/6J06/XEQXu0ma6sssZ5j/IUmra3mqV5mrf2Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796743954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=D7hPuW9/HRYRzft776kmfYeM7y95woyrn9CoKieYqXE=;
	b=2t9tEihKlMkzweLthG5wnBjImB81LLHw2FZyBmuTxIxCVMYjAWzoL+FmGFXw3mvGD6+L
	 X7pDWP/U5M17Pp989wjyS63kN2ey8Zw11NoRbEKI0LIEQB2wE7a3MztjfCLVmhQ0bYxsv
	 LfrIDl/dDfUor4fgTCooNgoSxm0WVLoQQX0npTH2gnTK3F27olySJaUVYjJalFKtdlz7l
	 4iwfEEpjtVZDV4zapblYOT2iyAHNFLAG6BVi+97jlhb9xz0mR6rVXqmPKILRW1+vAaSKP
	 dAyiMYqqgj15KEHU2hLDMvRuQ/9lk2DsadHqNU1CR4jSTnaiK27dcy258558kff9Mbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eArtIB+s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A24606A32F;
	Tue,  8 Dec 2026 15:32:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eArtIB+s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06C61F00A04;
	Tue,  8 Dec 2026 15:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743953;
	bh=D7hPuW9/HRYRzft776kmfYeM7y95woyrn9CoKieYqXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eArtIB+sPa38fDUtlwYagJtMqE9CiSoEtd/MmOQpipPGqw7HZm9n2PWx+H6NAGRfN
	 kz9WL/oUTFMcm3ZGOPTCg/xaNA+FmUoAUPmct/dIO1vjdfvrxpKRKkguLObcvwkRLC
	 lnu3TkXEWh5/zacN751KBpVKAKMUTeC09Bd3+U76KOgKmOVTF/R5EqCDJT2GXyPFO/
	 pGjbpQSR0NircHJ0GxBQQyj7dujac0QnwMHd0Rn9B29zdChs2BnumqbS1zBLLDPH2Z
	 1oCrE86o8WxiY8cJliO6TWCqsLOpc3anS7WK/DYW/3YcVy0BAmcqNzSGOX9bJeJkkl
	 GKPcUU2pndpVw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Linus Walleij <linusw@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Dmitry Osipenko <digetx@gmail.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	linux-gpio@vger.kernel.org,
	linux-tegra@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 05/11] pinctrl: tegra: Require at least one register bank in tegra_pinctrl_probe()
Date: Tue,  8 Dec 2026 15:30:19 +0000
Message-ID: <20261208153145.1241156-6-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261208153145.1241156-1-lee@kernel.org>
References: <20261208153145.1241156-1-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

tegra_pinctrl_probe() counts IORESOURCE_MEM resources without checking
that at least one memory bank is present.  If a device tree node omits
the reg property, pmx->nbanks is 0, pmx->regs is allocated as
ZERO_SIZE_PTR, and tegra_pinctrl_resume() unconditionally dereferences
pmx->regs[0] to flush writes.

Return -ENODEV from tegra_pinctrl_probe() if pmx->nbanks is 0.

Fixes: a4873accca05 ("pinctrl: tegra: Flush pinctrl writes during resume")
Closes: https://sashiko.dev/#/bug/linux-dc81d6b3-2c40-4253-b0f9-393c796e6adb
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Rebase onto next-20261207 (no functional change)

 drivers/pinctrl/tegra/pinctrl-tegra.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/pinctrl/tegra/pinctrl-tegra.c b/drivers/pinctrl/tegra/pinctrl-tegra.c
index c0b584d37a8e..19b97158af15 100644
--- a/drivers/pinctrl/tegra/pinctrl-tegra.c
+++ b/drivers/pinctrl/tegra/pinctrl-tegra.c
@@ -909,6 +909,8 @@ int tegra_pinctrl_probe(struct platform_device *pdev,
 		backup_regs_size += resource_size(res);
 	}
 	pmx->nbanks = i;
+	if (!pmx->nbanks)
+		return -ENODEV;
 
 	pmx->regs = devm_kzalloc_objs(&pdev->dev, *pmx->regs, pmx->nbanks);
 	if (!pmx->regs)
-- 
2.56.1.987.g2ec0ab4260-goog

