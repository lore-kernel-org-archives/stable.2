Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812330;
	b=y+yiu4DJxDhr9Eth0Y2tJNNCmyC5mmffiIEJO8B64+5XbRe8+Sf4abJkSF9E6ofyGijk
	 /IWiIUwcAtTTPXUvHGTIP8X99X6yi8XXvEwqz85Lsj/5ToLgnmjhRDeKg8gc4+BI23wIM
	 rttPs8EG5bcmsRInOgUoOi/vhJO+bPsWiBY/eP98SGJvCil/aXdkkWfX07ay20j7J3iIH
	 2iZmp6AbhognirY3Sq6ZJTyGJNmTbp532CRU0xaSmkFxHp6pI8Vw/d33Zn+I5drpC8c9L
	 YTpmcZLzO3zA6/BPqtPvxjdWbHTB/1mRLDYYNdSpux7ILnzLESxBSr9WkIEazZ4hqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=votQA3sYCwtxxlheicHgWBxuUcbLv6Pj0lk2nqMFIJ8=;
	b=bDlzRowf6QIuT6m3+lNUjOjI/FUbhdVRAQQItSEJwO8177K4kUg7+zaWBEhoPBzBxsBE
	 XKVWqds5o1LDvqsj+LpHddVv0BCr/oEOn1oKingDk2wsczzhwQLqz5yEP242laOtJ4kpp
	 K6lFDVSoBlQOmk5XBTw1CBce+V3bMY4zHJDdIXZbzfUxxk8PODjSWmoneaqVTVrw/NoX9
	 D1qCO9PKeiKr0svhYk51qouMZmK/oPIlGBuaqxgQIrzE2Cj3iYIef1/jqa/W1qkNMm62B
	 fB7MFUpyZHc+Jq+1WXU3cF2RKcAUBJm+5qtLNJf1OrtdLRZCMhNcjDWtFtQAJboOl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeqB3ScD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA2B606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeqB3ScD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3799D1F000D9;
	Mon, 21 Dec 2026 00:18:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812329;
	bh=votQA3sYCwtxxlheicHgWBxuUcbLv6Pj0lk2nqMFIJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OeqB3ScD07xv/1murnR8FIPE2dbHZt8WrD13o4Z8CD2xXABkMoZEENhZYmvJMiXR8
	 iqqFmeADNyp5lFm4pIC/tZ1BAzmEpmUrU+EaC6kb76JnjfNFAx8dMvGJY2iha8D36f
	 sBY/tN3oT6Mmw0jW072XTZYALpwSuvM4XGIfBVx2aCvUCwwhNPhPm33yr734aLIY/Q
	 wBTScF39wbBZI8vKuELNDycpLeVcREzknVtC1CjQz5h0OwVKDNED5SsHYhFFBpzDuq
	 SI0KSveFsIzKKjNF3R0MeAh8e9/z4L6BmnqmlzI9BG2dJmjfZkE67fFIzsUrZLlDDq
	 sT0da3IeafExQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] pmdomain: arm: Unregister SCPI domains on removal
Date: Sun, 20 Dec 2026 19:18:48 -0500
Message-ID: <20261221001826.198815-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122033-managing-whiny-3a36@gregkh>
References: <2026122033-managing-whiny-3a36@gregkh>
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

[ Upstream commit c352eff001cd970ba4e2510c52f16d7d94d849ab ]

The SCPI driver releases its domain storage on removal without
unregistering the provider or domains. Remove the provider before
freeing its domains and unwind previously initialized domains if probe
fails.

This issue was found by our static analysis tool under development.

Fixes: 8bec4337ad40 ("firmware: scpi: add device power domain support using genpd")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Used .remove_new instead of .remove to preserve the void callback signature. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/scpi_pm_domain.c | 41 +++++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/drivers/firmware/scpi_pm_domain.c b/drivers/firmware/scpi_pm_domain.c
index 2231e6dd2070a..fb540db7dc106 100644
--- a/drivers/firmware/scpi_pm_domain.c
+++ b/drivers/firmware/scpi_pm_domain.c
@@ -62,6 +62,21 @@ static int scpi_pd_power_off(struct generic_pm_domain *domain)
 	return scpi_pd_power(pd, false);
 }
 
+static void scpi_pm_remove_domains(struct genpd_onecell_data *data)
+{
+	int i;
+
+	for (i = data->num_domains - 1; i >= 0; i--)
+		if (data->domains[i])
+			pm_genpd_remove(data->domains[i]);
+}
+
+static void scpi_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+	scpi_pm_remove_domains(platform_get_drvdata(pdev));
+}
+
 static int scpi_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -105,9 +120,10 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 	if (!domains)
 		return -ENOMEM;
 
-	for (i = 0; i < num_domains; i++, scpi_pd++) {
-		domains[i] = &scpi_pd->genpd;
+	scpi_pd_data->domains = domains;
+	scpi_pd_data->num_domains = num_domains;
 
+	for (i = 0; i < num_domains; i++, scpi_pd++) {
 		scpi_pd->domain = i;
 		scpi_pd->ops = scpi_ops;
 		scpi_pd->genpd.name = devm_kasprintf(dev, GFP_KERNEL,
@@ -115,7 +131,8 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 		if (!scpi_pd->genpd.name) {
 			dev_err(dev, "Failed to allocate genpd name:%pOFn.%d\n",
 				np, i);
-			continue;
+			ret = -ENOMEM;
+			goto err_remove_domains;
 		}
 		scpi_pd->genpd.power_off = scpi_pd_power_off;
 		scpi_pd->genpd.power_on = scpi_pd_power_on;
@@ -126,15 +143,22 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 		 * The SCP firmware itself may have switched on some domains,
 		 * but for reference counting purpose, keep it this way.
 		 */
-		pm_genpd_init(&scpi_pd->genpd, NULL, true);
+		ret = pm_genpd_init(&scpi_pd->genpd, NULL, true);
+		if (ret)
+			goto err_remove_domains;
+		domains[i] = &scpi_pd->genpd;
 	}
 
-	scpi_pd_data->domains = domains;
-	scpi_pd_data->num_domains = num_domains;
-
-	of_genpd_add_provider_onecell(np, scpi_pd_data);
+	ret = of_genpd_add_provider_onecell(np, scpi_pd_data);
+	if (ret)
+		goto err_remove_domains;
 
+	platform_set_drvdata(pdev, scpi_pd_data);
 	return 0;
+
+err_remove_domains:
+	scpi_pm_remove_domains(scpi_pd_data);
+	return ret;
 }
 
 static const struct of_device_id scpi_power_domain_ids[] = {
@@ -149,6 +173,7 @@ static struct platform_driver scpi_power_domain_driver = {
 		.of_match_table = scpi_power_domain_ids,
 	},
 	.probe = scpi_pm_domain_probe,
+	.remove_new = scpi_pm_domain_remove,
 };
 module_platform_driver(scpi_power_domain_driver);
 
-- 
2.53.0

