Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797811401;
	b=ryLjyAPIRdeAGJPXRCu19Oha+7Kz+kGcDw8sMRKlfTUbnyDSYDo4u11Js4oJZ8X+ipNt
	 xB/3sqZlHRnv2rYQdIkjXjpiVOFzcJN//TtBoMXhGwKqAsJWWR7Na8a3BWLxGNzuEIQap
	 EH4w0iVA6YTcLS+f0eykmeUD72oNDYyBu8I7O1hTqtH4IPzA3kMPc5slu4jQ1Ay0A7nL6
	 B3ThFvEGhB/dJp9r0cXqkdFnftbKOvjeBAYQT73QpeCWjzG3yzK8zW5W+zWKly5yjoH42
	 eKlOOcnJ8YSANyXUFhfVajzLd3vXq14qUH7/+JEtJCN77HfTaLF5T9OUlpxECOB00TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797811401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=KllxzCLbGAfVJ+4FbD7FqZ0inyXzcpsiL946YTnOZAQ=;
	b=yTOrhiHdOjvTWF4oWYiFsdt+hUylEKTx/1/EBKQVPl8R6xiHmygztAT/OMSYLm2uvyq3
	 vyN9KkySmZD+MIvcgQKp6JkXG8FQs8FCgh+YLZ60+UHyY4zdje5eddXbTv3OhM/CzDMSg
	 zRY9328pRJYgxWBlAQCa1yoYi603YwKDeIVlGgP5e7p9OQpe7NfJmV43yjbhmi5R3Ek4d
	 sGdWRauQdZueIOn12FTyhtLfaw8i7BH0zMJKRWYDdaz4QKZ9/ORrs3F86C8ZFB4AFfTbE
	 0xZ48L4e/MkxOZN1U8lqPdopXtT7hIBA4+Biw20XvzcAHb64tnjmr6zBBzc75aQL5iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DdkqC/jd";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F226606A333
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 00:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DdkqC/jd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ACB0F1F000DB;
	Mon, 21 Dec 2026 00:03:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797811401;
	bh=KllxzCLbGAfVJ+4FbD7FqZ0inyXzcpsiL946YTnOZAQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DdkqC/jdVfyHtBc0rvAq8uZhPHMWI1nYBMvNOYXFqIHU65Oq0O8vYJQ9e6kfjUUtm
	 8lvIg9plGOUkZjzNgbWYgaE68w4z04AiXCmH3DuIAFJomgulD4BTEeR5ZIzollwfc/
	 mJVGXHg8omyvGWnSMhQJumKSUc8B4kQRTkrK8gshOT7Kq8UL81as9Zt8BW9UfJHKtU
	 E+JgppHLSK43qq6hLQhQ937ujrygH8noEp+bnUrS8cxCirBB5ApFtWsEAzOOi7xV2+
	 zbgqoEm0p02DIZiy8oYKvjLsA4iZPCv29fboLTyEtQrwjYYwmQfJoFd6PEb2nqTLbz
	 xdiNA4XGGrnHQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] pmdomain: ti: Unregister TI SCI power domains on removal
Date: Sun, 20 Dec 2026 19:03:18 -0500
Message-ID: <20261221000245.4125922-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221000245.4125922-1-sashal@kernel.org>
References: <2026122003-stinging-radiation-1bed@gregkh>
 <20261221000245.4125922-1-sashal@kernel.org>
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

[ Upstream commit c98b3663acd34ecda3c1e983932b43750d129be5 ]

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
[ sashal: Used .remove_new for the void callback because .remove expects an int return value. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pmdomain/ti/ti_sci_pm_domains.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 32593e78d54b6..539883e3de45a 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -143,12 +143,22 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
 	return is_on;
 }
 
+static void ti_sci_pm_remove_domain(void *data)
+{
+	pm_genpd_remove(data);
+}
+
+static void ti_sci_pm_domain_remove(struct platform_device *pdev)
+{
+	of_genpd_del_provider(pdev->dev.of_node);
+}
+
 static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
 	struct ti_sci_genpd_provider *pd_provider;
 	struct ti_sci_pm_domain *pd;
-	struct device_node *np;
+	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	int ret;
 	u32 max_id = 0;
@@ -208,7 +218,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 				is_on = ti_sci_pm_pd_is_on(pd_provider,
 							   pd->idx);
 
-				pm_genpd_init(&pd->pd, NULL, !is_on);
+				ret = pm_genpd_init(&pd->pd, NULL, !is_on);
+				if (ret)
+					return ret;
+
+				ret = devm_add_action_or_reset(dev, ti_sci_pm_remove_domain,
+							       &pd->pd);
+				if (ret)
+					return ret;
 
 				list_add(&pd->node, &pd_provider->pd_list);
 			} else {
@@ -237,6 +254,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove_new = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,
-- 
2.53.0

