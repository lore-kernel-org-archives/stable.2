Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812079;
	b=Ka4ReL0o/O2JkwjPyFR8DbcZ+cBYkaAnf1ZuQ4/8pZDYtdx8p2ajHwbbwBON0cflVNO4
	 CPm4pdjWSifWrybco2GFIHW9SJiFmPUNAZvrQr+sQwmIHl3BjiQbA5foEtLLcmnYLdQ+N
	 trOd/ZjWD+4NsdgmeBMUmNOYL9OBx1N/Ht4c9ubLhrPVVRpG5UAybsuzG0RPnzf8fw80h
	 77R3udZwev3d2Jru2CvzlVdpqaij+X/J55eOQSXSxeUarVPJ11WmLNLPfxU9mJ4pznXKJ
	 pT4MTmc3zfv4sdGHGzgcACWE/cAAfvB4TNs7Pdmdo/kWC6yszoJSf2uhot9ww+CBsDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812079;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3DT1x+33XUvgLtuwVuyV+fkL0AbuI8ZvU+k/54v9zAQ=;
	b=vTK8LUisgsBiZpBZtBajdnPQTJogHcjxYwwnguw9YQjXt6ybZxgxGusepuA/yjw6MXmE
	 hkhXRHG0soVbyLfYferYPQgf2X24atQdrJcvSw/S/7gQpmxI6eQ1tyNvMvZVru+ULWhTh
	 Zu+ZLCwcWrfXkvhncGvSyH34JQaOwpcknybZOoUWmm132goidOkVFnkjSMyWzdAIgd0eG
	 h3Jv/A3DcXkhGH5OMDnRvIuo9jdO36ABzA342sdOGo0q3hYijWJkweMJX3a87rTKqTVX/
	 oboHJ4+BwzrVep7fxLLnrCwGm0RbLEmXSUhJwbU6bT0X4mIu3Ojj0N21YDZz1PpIZcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3BozPA0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B2A5606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:14:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m3BozPA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 850D51F000D9;
	Mon, 21 Dec 2026 00:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812079;
	bh=3DT1x+33XUvgLtuwVuyV+fkL0AbuI8ZvU+k/54v9zAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m3BozPA0IzFxoUnPI6iqYSKryXYN5h1aFFfkM0heypfHih9zjjfS8Rmjjw8mK73hy
	 FgkyHMQXzweMSD+Z7dvbhbPRWBiVYWENDinV4wcHKPa9wQqv6wnAHJJ+MfPli9XQ1d
	 k6wAmEh0w4qF2HqXv23NjvME37vlFdtWGiuEnb925pVtI0Afx8KW69/cZs90878O21
	 rj3uXRcnjNtX0/dBVY+qwr7NBxDO0v1JLDv1W1rWObMqLBvVr+4ZNuBCIWsV/mgi4V
	 M23D7wo4QSBf/mK4+w+ouJD8Ja/jed4GRYDnwDlDgXkayOMHJM4zpt4mjM6hqUNBIC
	 Yt7FuSa5cS4hA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: actions: Fix potential stale domains on probe failure
Date: Sun, 20 Dec 2026 19:14:37 -0500
Message-ID: <20261221001431.193749-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122020-tactical-deem-37ed@gregkh>
References: <2026122020-tactical-deem-37ed@gregkh>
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

[ Upstream commit 321505360ca3e7628b7489b678a885e85bfa6282 ]

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/actions/owl-sps.c | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/actions/owl-sps.c b/drivers/soc/actions/owl-sps.c
index 3a586d1f32567..4c39ef9eac889 100644
--- a/drivers/soc/actions/owl-sps.c
+++ b/drivers/soc/actions/owl-sps.c
@@ -77,6 +77,7 @@ static int owl_sps_power_off(struct generic_pm_domain *domain)
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc(sps->dev, sizeof(*pd), GFP_KERNEL);
 	if (!pd)
@@ -89,7 +90,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int index)
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -128,16 +131,21 @@ static int owl_sps_probe(struct platform_device *pdev)
 	for (i = 0; i < sps_info->num_domains; i++) {
 		ret = owl_sps_init_domain(sps, i);
 		if (ret)
-			return ret;
+			goto remove_domains;
 	}
 
 	ret = of_genpd_add_provider_onecell(pdev->dev.of_node, &sps->genpd_data);
 	if (ret) {
 		dev_err(&pdev->dev, "failed to add provider (%d)", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(sps->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct owl_sps_domain_info s500_sps_domains[] = {
-- 
2.53.0

