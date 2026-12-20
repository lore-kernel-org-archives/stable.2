Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785478;
	b=c3/5MrIOAYE6zjznkdi2gMVJr0rLKVErSfOyJzocPajj+jCAUIkyw4KPKwOyU4KeGC//
	 ImewRYgNZtcfUHxf2xFGUNPIALNc9x1WAniYd9UaDnpsHa0tIOM3zXDgbhEiVbectNbr7
	 /RhYpOk1H0NTQIQxNNOiJu7/oVyYS8a+R6oaIN5jcJwA9W79/44p3AktOsd2BHxLlDKoe
	 m4OxpW77MiKS6Da3CW25KKwKH4qlYXKqCYuugoilme6WYdr4tGVAscsAptJLLFrZoiE0w
	 QwUR+sqDDKGVMkYLlGFXFUukLwsFPhv8m3ITVYnS6wbo2cIqj3Hn62iQ56SnxyO+bbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785478;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kGllQFcDTcV/KPqx3AsoWYRXc69ghXfw7Qzm4ApvKkI=;
	b=f5fzpWA1jVZeRq4xPoE3n2sNYyS16skFWJCUEd+EqYcyvR0hJg+2HeuGrgHT9V0H4V2X
	 rInsw+eKU6LbroZIk7wt/uMtiMP5aUmJfzbf2TSUErdW+ZMN3k97LYJl2ewWMlAGze6p/
	 NPrl6Fm8Yn3MDTl0x2xDvVA5fP5HKCYRLO8j3ebidVhVKj0E/9SYaMIGn50v1YRtSXJsU
	 ozbVO1Y46t16/GWNBD+YWdojimvbDAnOcHcHjbnn/PoCIRFFuIiyuGRPMnrDiPPxHvdST
	 4Tfk72Sys1PGa30MbmbuYpN54qoQ7EiKfplvRuP3vb0THMHdVgJLKKiNdC9CKbhv5rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="X+r/Rm86";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87639606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X+r/Rm86
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3BDF1F000DA;
	Sun, 20 Dec 2026 16:51:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785478;
	bh=kGllQFcDTcV/KPqx3AsoWYRXc69ghXfw7Qzm4ApvKkI=;
	h=Subject:To:Cc:From:Date;
	b=X+r/Rm86NSykt3BB1KSUim67GgKNFpWR9QgVJTMWQ7CunmzElcOLufpW0y1WrmBTX
	 IYPbW9r8TYMQ2+aINE7ZH5PNTpHfM8ENg1pZJLTkOMh22Zh0oA005fvziZn7kZvzse
	 lol5Vb1D1QFiOxKdYPbbXuaEMVTfQ8B9/Eq///Zo=
Subject: FAILED: patch "[PATCH] pmdomain: arm: Unregister SCPI domains on removal" failed to apply to 6.1-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:48:33 +0100
Message-ID: <2026122033-polymer-smooth-d225@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x c352eff001cd970ba4e2510c52f16d7d94d849ab
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122033-polymer-smooth-d225@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c352eff001cd970ba4e2510c52f16d7d94d849ab Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Sat, 28 Nov 2026 19:02:20 +0800
Subject: [PATCH] pmdomain: arm: Unregister SCPI domains on removal

The SCPI driver releases its domain storage on removal without
unregistering the provider or domains. Remove the provider before
freeing its domains and unwind previously initialized domains if probe
fails.

This issue was found by our static analysis tool under development.

Fixes: 8bec4337ad40 ("firmware: scpi: add device power domain support using genpd")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/arm/scpi_pm_domain.c b/drivers/pmdomain/arm/scpi_pm_domain.c
index 1d55a9e548e0..d9fa5ef7c1ec 100644
--- a/drivers/pmdomain/arm/scpi_pm_domain.c
+++ b/drivers/pmdomain/arm/scpi_pm_domain.c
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
+	.remove = scpi_pm_domain_remove,
 };
 module_platform_driver(scpi_power_domain_driver);
 

