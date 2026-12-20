Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810376;
	b=i3ffQ51f1Jir37cXhCkr6wMEJ/WJmzXVtOPCsSRHIzDsmK8DP76meFPq9nOqT841jU4i
	 e4V8vmvuEPcP3lDizNxmTID8nj5PNPd2NnXx1w3L2ZyLuGtCo3HTd7KsbNfapuoCxUneO
	 EKEUF+tB4wON7gzV74/yqoKrmxo8L6TLGn55G9HS2wCHfNeXDhpoNhYhK27dRimL0YiCj
	 XfPSbUN6sEfdMQ0Ef2/i3BQnMyye3vACqDIp2wHY7k/dNecYF/Cgc/BUeO1EjIXD2EZ92
	 tpmSUsLV3WFMrdCchnwIEa5wzRKCiyDd3AbHPax4SgjQt7aQyX4EwBJxGTimutLjw2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xK3cmTQigE6F5W/ypwmH3YEfaOUWqW/ZjqMCvXkYrbo=;
	b=AYZnxTfTLGYD16TQEaFpNjeZmjq45UpqnMRaMlc/CCmwYH3tcyP80OmoXy8/IG2QW7on
	 FRxdpWv0vjJO5AxA4Lz9haBWB0OI3SkFiW/Ojq2f+yoxhQXWrtzJG55i5oNfWkYutwFjt
	 Jz/6YX4UEk1cwV9+iKdz+aos2B++IMu1yhOJylIENMC4ul55IZeBgMYUdV6XVkJz96Q6z
	 eLFd58dTmbntRMxp9Lp2EpW2TEW5u8AgBBzHIfIxO6CbGXistafotRHIudqLqqviVOFj6
	 dRvHkv/6PsNZapHxYpIqPoY9PigdyPPPAnAMeFa0cRy9mHA3lrysCtcoE/5ZOzjTJ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj7Odz7Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4975F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xj7Odz7Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40FC91F000D9;
	Sun, 20 Dec 2026 23:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797810375;
	bh=xK3cmTQigE6F5W/ypwmH3YEfaOUWqW/ZjqMCvXkYrbo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xj7Odz7YeKdoQd8213wdjeZbeknWaNqQRrFLu8WsBjku3eOPxF11VZAQTHweRIlJ+
	 PdxED9knMS1Fi3aWtZDnByVRZK5yRdICtyvmH/lSl74RxWgjnPxPyCnKIImeR+BNcP
	 y2fIjQe6TaX14yM0eanToQt9bMxXW1EHHO42val3lH1sGmGFynT7dhT8Rp4yMW/mMc
	 GBqKz91nSqb0gnDaNIUXWfXcxRrXWwjHVasf52eXdXG5JMLU8RHvO7NpyPwR43jb4B
	 1+jUbWk1drZeWb7dSltX+1EHBSlSvrAzSrMtlf2pF+DZEP6Vv+d4zJa/5MghrwQHRz
	 GynY1hxjBoIoA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Changhuang Liang <changhuang.liang@starfivetech.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] pmdomain: starfive: Fix potential stale domains on probe failure
Date: Sun, 20 Dec 2026 18:46:13 -0500
Message-ID: <20261220234600.3845592-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122030-twiddling-chafe-0d86@gregkh>
References: <2026122030-twiddling-chafe-0d86@gregkh>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 2af50f4fd55aeba8ae12239ae905a403521ebc2f ]

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/starfive/jh71xx-pmu.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/pmdomain/starfive/jh71xx-pmu.c b/drivers/pmdomain/starfive/jh71xx-pmu.c
index 7d5f50d71c0dd..d72c47a8cec44 100644
--- a/drivers/pmdomain/starfive/jh71xx-pmu.c
+++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
@@ -251,7 +251,9 @@ static int jh71xx_pmu_init_domain(struct jh71xx_pmu *pmu, int index)
 
 	pmd->genpd.power_on = jh71xx_pmu_on;
 	pmd->genpd.power_off = jh71xx_pmu_off;
-	pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	ret = pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	if (ret)
+		return ret;
 
 	pmu->genpd_data.domains[index] = &pmd->genpd;
 
@@ -303,7 +305,7 @@ static int jh71xx_pmu_probe(struct platform_device *pdev)
 		ret = jh71xx_pmu_init_domain(pmu, i);
 		if (ret) {
 			dev_err(dev, "failed to initialize power domain\n");
-			return ret;
+			goto remove_domains;
 		}
 	}
 
@@ -313,12 +315,17 @@ static int jh71xx_pmu_probe(struct platform_device *pdev)
 	ret = of_genpd_add_provider_onecell(np, &pmu->genpd_data);
 	if (ret) {
 		dev_err(dev, "failed to register genpd driver: %d\n", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	dev_dbg(dev, "registered %u power domains\n", i);
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(pmu->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct jh71xx_domain_info jh7110_power_domains[] = {
-- 
2.53.0

