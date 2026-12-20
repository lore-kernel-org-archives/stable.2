Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785467;
	b=Qc14JHvUhI6/i5x9ebWBQBDX5fxnt9I/pCLR6taXIukyhyTdKZbZOPFDIA6K6ctTnbp8
	 sq1pr2M8rSTUSPA/jAotJegLhTeTbmmXrVUL3ip/Axv267WpGRQh8Jh3qI+iBtE57m+cI
	 7IZVniixz6gRS4VeX7P8KbnAR/D+Mo9TQ6vK4xDajMw+IvIf94u4VCBmSPG4uzJg6fO+8
	 6mYj3AQe6FC5rnPs477T8e70Qe0FxHw7+y5d8dp+hKnlh1f0P47zoE8cVUwEJE/UNNjHw
	 zqplKfCyMq7aP2p4oXEVhmTQdkdQIjaIlzEWHvBN7DDY7YoJHfFWbDYzoWumgvPnSMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785467;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iC2bnIgISz+fPJh79Yh2zlJyW51/QetBLwp4Lng/gYQ=;
	b=ZsjS3SZB7Laa/Z/uY4VIJN+BoIFZW6zT0tLeva3+2s+lX9ZM3XyGWUTQGpJHFJix7+f5
	 hrLK5P0CM3WjwZrAbKRw68wgKhLWyk6fFH6+/FOyItYtd5exl7Znevm+hmjyvzyH6YLBM
	 yilBt4m8BgXq9mUzjL/my+nJckOf7VkPubbuzU7lCyiBFkZ3CqRjqzRT5HCHSKzv5phz5
	 Ml7UkkBNPPXU2OakcfpgsgTRkmUYLonid4zX+C9rloRVOjTy2vDnrMJpWqsgpc4p6PMXK
	 Mu72uH/NVx9JmQ+UAETE1KI75Qgvh/OE6P/9uUne8a1p3ZujdiZU5RKNmArkwGzq+bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rBpxiR4S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B94606A33D
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rBpxiR4S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 329B91F000DB;
	Sun, 20 Dec 2026 16:51:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785467;
	bh=iC2bnIgISz+fPJh79Yh2zlJyW51/QetBLwp4Lng/gYQ=;
	h=Subject:To:Cc:From:Date;
	b=rBpxiR4SCnBBcdDwlGmKM3yBVVR5wbmDVjFCMpNfbfirTo1VmSSn8JBVTfT/pgslx
	 7IIAVbplWs+rxcMkiHbjM7YT++z8PS6SeJg7ZonmyINr47BiJBUNgRzd+ovwfblH/b
	 AUExXjUpnonOed/Q6WI/KkYdTdSIM4PRi0tgJ49k=
Subject: FAILED: patch "[PATCH] pmdomain: ti: Unregister TI SCI power domains on removal" failed to apply to 6.6-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:48:03 +0100
Message-ID: <2026122003-stinging-radiation-1bed@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x c98b3663acd34ecda3c1e983932b43750d129be5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122003-stinging-radiation-1bed@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From c98b3663acd34ecda3c1e983932b43750d129be5 Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Sun, 29 Nov 2026 17:47:34 +0800
Subject: [PATCH] pmdomain: ti: Unregister TI SCI power domains on removal

The TI SCI OF provider and power domains outlive their managed storage
on removal. Remove the provider first and pair each successful domain
initialization with a cleanup action that also runs on probe failure.

This issue was found by our static analysis tool under development.

Fixes: efa5c01cd7ee ("soc: ti: ti_sci_pm_domains: switch to use multiple genpds instead of one")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/ti/ti_sci_pm_domains.c b/drivers/pmdomain/ti/ti_sci_pm_domains.c
index 50898dc43310..efff66bf6917 100644
--- a/drivers/pmdomain/ti/ti_sci_pm_domains.c
+++ b/drivers/pmdomain/ti/ti_sci_pm_domains.c
@@ -218,6 +218,16 @@ static bool ti_sci_pm_pd_is_on(struct ti_sci_genpd_provider *pd_provider,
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
@@ -226,7 +236,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 	struct device_node *np __free(device_node) = NULL;
 	struct of_phandle_args args;
 	u32 max_id = 0;
-	int index;
+	int index, ret;
 
 	pd_provider = devm_kzalloc_obj(dev, *pd_provider);
 	if (!pd_provider)
@@ -287,7 +297,14 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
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
@@ -314,6 +331,7 @@ static int ti_sci_pm_domain_probe(struct platform_device *pdev)
 
 static struct platform_driver ti_sci_pm_domains_driver = {
 	.probe = ti_sci_pm_domain_probe,
+	.remove = ti_sci_pm_domain_remove,
 	.driver = {
 		.name = "ti_sci_pm_domains",
 		.of_match_table = ti_sci_pm_domain_matches,

