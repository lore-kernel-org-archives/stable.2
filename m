Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534132;
	b=rz1TUgshQTTpSVnK03OeHN7g60dpCxRVXRvkCRVniMBI8fSAn55zXHh8U4P+yx4ZtSEi
	 bMHO8c4rjiyR8JFPd8pedMpO3auY7eSdFoXXxbU4yx+7xwkxNxEQb32JQa0wiT4/FE8xz
	 S3zNEERzYsZKj+XJ0yLfO3we3e+p27hXp1KFYVuRe8YS4hSiLgPBTAJFEGiGJsll0EMwY
	 pfSZPa5bhtYVb4MR02CWGA9ZMxhRlYggCSabsNPU8fvZsSzcfHe6VeCDUOTMX/R66zqft
	 At9OY5MhXYvW2+p88xjBq7+vsGdSUMbmdx9oZw24i8mJRFTD7zrMd1KTG1oG5jnEX6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=LSvVNLS3pnHz7kgDk/xXkZ3txerICVwn8oaiJCswfPE=;
	b=MrOlQPm4HUD/po2xxsLH8dRm0iEMBrksLAOjHHkcPBFJAvl5NaLu34PUiCwWLcbI0r40
	 tvkSYi+50BZC1to/075er8sKD44ELZr2U+hkz7YarTFUlgN4XRu2MawNXiouo89f4TILF
	 du4O3xRERgMcp+B/szmRlGX0MaxhyW5Y57wFhdjos6gXMa8Kpyw67XLA8fbFK64qGSZAJ
	 dzWO/jPX9EY3xw+cMbLXyn8xsIew+0l6i0CaDZaTJt+ca2T+4uC0xm57J7Zd01MA13x+u
	 hOI669sIeh9+eaW/ileQP5/GyDSwoOSo3ZIwsTjcowodYm2Lc7z4Oah1vfjTAwuFISw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0anI5uH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86DEF606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R0anI5uH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9609C1F000D9;
	Thu, 17 Dec 2026 19:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797534132;
	bh=LSvVNLS3pnHz7kgDk/xXkZ3txerICVwn8oaiJCswfPE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R0anI5uHmGgbCZ+n2Cw0GbuNJqdOlQeiFG1pVgMe65QeSyTe59h5gijz89ZGxN1tL
	 en766YXA1rzZ4EF4nH8UBOEKKydCEgj9Lm9ySJtojDf0eWxmtkuimFbeXFk8sCaDBL
	 M2h6uI+IrTDfLKEMPoXy5ggjmoCGLckrcFJkimFP8V4v5Z9oGdqoYcrxRPH8O+KphA
	 GpexpMpF9HNIbjgNNxHY4muofgbBxqVWyn6DPtENdXUD4qJ7Hkzo7FZJP2mI7Slk5d
	 AeTp+QtA7xLVr6AfPbRLOuzs9oVR/UWFSPMSP1xYcrbbudHQQmwsZ5jNvvVLrxBIPz
	 0isKKotnCOB7Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Guangshuo Li <lgs201920130244@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: imx: gpc: remove all initialized power domains
Date: Thu, 17 Dec 2026 14:02:10 -0500
Message-ID: <20261217190126.3681203-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121621-bounding-caboose-afaf@gregkh>
References: <2026121621-bounding-caboose-afaf@gregkh>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

[ Upstream commit 13659f7901f2fb0e0651708f0bd6fda8db72b2fe ]

imx_gpc_old_dt_init() initializes all power domains described by
of_id_data->num_domains, while imx_gpc_remove() only removes the PU and
ARM domains.

Use the match data to remove all initialized power domains in reverse
order. Release the PU clocks after the PU domain is removed.

This issue was found by manual code inspection.

Fixes: 5a42d1198901 ("soc: imx: gpc: fix imx6sl gpc power domain regression")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Replaced bare returns with return 0 or return ret to match the remove callback's int return type. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/imx/gpc.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/drivers/soc/imx/gpc.c b/drivers/soc/imx/gpc.c
index 57caf30cd0db4..788fb71beb2c6 100644
--- a/drivers/soc/imx/gpc.c
+++ b/drivers/soc/imx/gpc.c
@@ -512,7 +512,9 @@ static int imx_gpc_probe(struct platform_device *pdev)
 
 static int imx_gpc_remove(struct platform_device *pdev)
 {
+	const struct imx_gpc_dt_data *of_id_data;
 	struct device_node *pgc_node;
+	unsigned int num_domains;
 	int ret;
 
 	pgc_node = of_get_child_by_name(pdev->dev.of_node, "pgc");
@@ -529,14 +531,24 @@ static int imx_gpc_remove(struct platform_device *pdev)
 	if (!pgc_node) {
 		of_genpd_del_provider(pdev->dev.of_node);
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_PU].base);
-		if (ret)
-			return ret;
-		imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
+		of_id_data = device_get_match_data(&pdev->dev);
+		if (!of_id_data)
+			return 0;
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_ARM].base);
-		if (ret)
-			return ret;
+		num_domains = of_id_data->num_domains;
+		while (num_domains--) {
+			ret = pm_genpd_remove(&imx_gpc_domains[num_domains].base);
+			if (ret) {
+				dev_err(&pdev->dev,
+					"Failed to remove %s power domain (%pe)\n",
+					imx_gpc_domains[num_domains].base.name,
+					ERR_PTR(ret));
+				return ret;
+			}
+
+			if (num_domains == GPC_PGC_DOMAIN_PU)
+				imx_pgc_put_clocks(&imx_gpc_domains[num_domains]);
+		}
 	}
 
 	of_node_put(pgc_node);
-- 
2.53.0

