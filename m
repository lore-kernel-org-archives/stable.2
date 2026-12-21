Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812584;
	b=ikH41yoIgrcyyWu4An5FZQ6s22uJHrP0jxNKBMTMasU/Ub08xfy2+cL7FntV8FdLOicR
	 eaS48FA+3KEKmxd4TNjskaW/a/oXNXds64IiqfC0LhTImWeoguIaeBnuyQS2SeSk+mG+l
	 0d2Ri2u6bkHKu3917hMZCpOPjnUJbYCWL0y9phf92FJhOL/3HKj4cKczC74L3ofAZjq7n
	 v6L4Y7GBgdNsKYo8bKT3o9+C6wFJdHlpSMx3WwQUPuoDf21RdNBBw0Ag7TAcVSU0xgVP6
	 Ygdl0Syvry5oEUBjuZs94OaoPmAkGwwJEUu54UBnjjspFE6UldryF866VSxAWmeuBlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9wFqENH17gz4PyjF1pSc2k/31w1VdkWFlk4UcRW2ZJ0=;
	b=H5Job1fJDwSZAaLpc3Y1xKZPJOmSwOu00L65ooeVyXKl/A2MqL99av5m1VLMmk0oRJck
	 g3Vkno0NdRVtc+RU02qLsqBBaLw1CoHKhPo1XdXt84gYahHmsDOdHBQ2k4UE8OaDLkrXx
	 1a4rjv8aoAwNj2a5QSGLygT71n7T/u6CNQX5C1ORc16cx6cNXJ+DxxNcSc868dwAj1sXz
	 4jWAyHaprFw6tkLruwbJRyADkWe7rzqD3K3ufTsiUhQRdzfK0kEKIVEn6zsF4HHI4V+dV
	 n9v7jY2MvIIT9a6JhuKf8yYdWjsLRx/q0WrM7pD1SjSW27Nl4hSSHGjyUW86DZTw4LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKV3aH3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED0A6606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKV3aH3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 543A51F000DA;
	Mon, 21 Dec 2026 00:23:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812583;
	bh=9wFqENH17gz4PyjF1pSc2k/31w1VdkWFlk4UcRW2ZJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CKV3aH3z2PQ1scBGSjPJTp5t6hElbG3k0uwL0ILs6t1gRn1sv2IrOI3P1oi51ku8X
	 oUmhhyzrFf9+L/wiY8n8BkmUdBdcNjL0FuOi6oHLPLs3saUc/YbLypW/fGQ8xZ7aGw
	 DpsJYL4czn59tqULczt7O8HFZQkeBgC/nA49G4Hijfbdp/ftMZw+OQ+63neHG1dPXN
	 3Jfbdt06MhFrwndm1K4v4MxKbRzg8bZTqsiP53QtmlrhZes/CnApQ6+ompDFoffh0E
	 i8WNcASq26862JoV3wJk7E2kRjgAfZTNRT6ItbnFdkyTEkr6wCaMAPld6+g3JDJXld
	 /7SwVnU0EGg9w==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: arm: Unregister SCPI domains on removal
Date: Sun, 20 Dec 2026 19:23:02 -0500
Message-ID: <20261221002239.218303-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026122033-polymer-smooth-d225@gregkh>
References: <2026122033-polymer-smooth-d225@gregkh>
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
[ sashal: Used .remove_new instead of .remove for the void-returning SCPI removal callback. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/firmware/scpi_pm_domain.c | 41 +++++++++++++++++++++++++------
 1 file changed, 33 insertions(+), 8 deletions(-)

diff --git a/drivers/firmware/scpi_pm_domain.c b/drivers/firmware/scpi_pm_domain.c
index 800673910b511..66ddcafda9ac8 100644
--- a/drivers/firmware/scpi_pm_domain.c
+++ b/drivers/firmware/scpi_pm_domain.c
@@ -61,6 +61,21 @@ static int scpi_pd_power_off(struct generic_pm_domain *domain)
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
@@ -104,9 +119,10 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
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
@@ -114,7 +130,8 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
 		if (!scpi_pd->genpd.name) {
 			dev_err(dev, "Failed to allocate genpd name:%pOFn.%d\n",
 				np, i);
-			continue;
+			ret = -ENOMEM;
+			goto err_remove_domains;
 		}
 		scpi_pd->genpd.power_off = scpi_pd_power_off;
 		scpi_pd->genpd.power_on = scpi_pd_power_on;
@@ -125,15 +142,22 @@ static int scpi_pm_domain_probe(struct platform_device *pdev)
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
@@ -148,6 +172,7 @@ static struct platform_driver scpi_power_domain_driver = {
 		.of_match_table = scpi_power_domain_ids,
 	},
 	.probe = scpi_pm_domain_probe,
+	.remove_new = scpi_pm_domain_remove,
 };
 module_platform_driver(scpi_power_domain_driver);
 
-- 
2.53.0

