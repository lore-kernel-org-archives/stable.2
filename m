Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810197;
	b=wMYqecj+HCaq9Wdkh8Qv3k8dd3yXsTb5gJo6UlHp/yGE/Owf+TwYcDlW/dM45myBUlNX
	 1hEv37pXIIhye1qofbRFRTYalrExy81PxVbbeGFXfk9uXoHExzWCoQlFh8vkCEquki/Nc
	 tGqcDE+qMWPb/4NwXs16BqNvMbW7cDqjiv08mbrh50jFu71je1wCFVGSz49mlptKVBcod
	 sA+K6egJdAjtqmwlN2pmyZaWROpqo5Ul3sWeWV8oFhWIWle68Gy+8pmtj7XLMaanPZeoR
	 3JKhxtrFMwijWKUBrMEF48/hkMcEhLhgy93D+qYfAZOqZDTnOwaA09AU/+yAHgxL/sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810197;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UobYIJ+ekyOLqxHTOfuurSKlQRyfs6Zot4kivZ6b6w4=;
	b=10v9d0MOxqhL8eAeqBuqamh+S/vKjMGpa8kFvE7ou9sBRxICmL0Rog6en76fty05cwHo
	 u2fqFdowErWuVahGKfIXv8kxeWTSbsvlYWJ3ARMO/d6MMn9K3X2CbFrx57R8B9ajFSGj1
	 6HUU0fIQkgJLVK2SMZbWtLASuIS8Cn/ubqgA8pGf7cFu6hh8eYwcmIMzWAxSTYh9wbWGS
	 p7Rkk10ek4bI3n9Fd2f99NcL0HEw7XHK+8Ce0d3OdHwVbSSCArsO3DEd1IBEHzMCRv4FY
	 MkkOtD99VArUJqSGJ/akHldW2v7W6PbkHSpNaqNT8yb/Ot9midMDEbBG8WA5Y7TOapQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awXEHyMd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFDD5606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 23:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=awXEHyMd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10B291F000D9;
	Sun, 20 Dec 2026 23:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797810197;
	bh=UobYIJ+ekyOLqxHTOfuurSKlQRyfs6Zot4kivZ6b6w4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=awXEHyMdlmSpYxCoCTI5KYqIzvfcXGwtNOw9OhX7eDVy0Srs/b/8njmzPVLf829WF
	 PH2Wgqfhd9ZAXt8UD6XVfiURddl3I63w0KdzYSDKGxpMWdB0TVHsrqlCacG1hOmCAx
	 v+RSqwQilTvMUkRCOdh2DsE4UBNFknK0yd0bOS0ED0YgSMlJcI1tOKLtfgSXJbNmuG
	 Ll1U6cgaT+LuAvzA4TVrWpkkGOrQsQmnoArRwdAEO2joWNF59DDvUinx7Me1yr0weP
	 AVTqe6g32n8eGSDWYKaZNqIVaxRYePgtRhZS+l1nq/0vePhhp/PmGCV5kbDJG2wd4y
	 LceUt8SrkAKfQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: samsung: Fix potential stale domain on probe failure
Date: Sun, 20 Dec 2026 18:43:15 -0500
Message-ID: <20261220234302.3709503-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122014-recluse-woof-ce6b@gregkh>
References: <2026122014-recluse-woof-ce6b@gregkh>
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

[ Upstream commit b5121862f4dc9e35d724fb71093573170f2f619c ]

A provider-registration failure releases the managed domain while
leaving it on the generic power-domain list. Subsequent list traversal
can access freed memory.

Remove the domain on that error path and unmap its registers. Also
handle domain initialization failure before attempting to publish the
provider.

Fixes: c09a3e6c97f0 ("soc: samsung: pm_domains: Convert to regular platform driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/soc/samsung/pm_domains.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/drivers/soc/samsung/pm_domains.c b/drivers/soc/samsung/pm_domains.c
index 1091e4a0ed9d9..77824c198988e 100644
--- a/drivers/soc/samsung/pm_domains.c
+++ b/drivers/soc/samsung/pm_domains.c
@@ -129,11 +129,18 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
+
 	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -146,6 +153,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 
-- 
2.53.0

