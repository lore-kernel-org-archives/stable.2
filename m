Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785473;
	b=ksItatzCrSDQcVur7O2pytwnwk0M0UXfQD20tD/QjYijs00DIUVlHVOD1hytx062xuwB
	 zYJA9Io8kmKkkkDd3KGykV6qMUaWjyN771T2+1Fg722dRo4eHt1tmYkkDHwoq3ZS7qsQ3
	 plQxfrdEC12lDbsho1kDLe6PhDI6g82un5orsUKIopJZrpkwf9rBysjmSTZTgDCge8yS0
	 OoBc8HG+SOroK+cYBNCJ5bENkrsiPuGNJoP7K8/mks/nhDs4SKOvLJMbxTI4w7U/U5u66
	 PWJBU8WQlwO4WyYcIt0AHw4o1UODPkZtFYZvCdJZJicyWYP2X4YwIOHbmmWysjfFqnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785473;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7Dw11R9O+cMeoOmaAX7AR1SkgzyvJNfVkApIqysyVgc=;
	b=wr2bBqrDrHlUNs2dNYm2YkBv7Npmpz1OASS6gmj/q7+FazMn/ZmI6FX3+Y/6upHJ4OFY
	 JxpvoX6KnrXVDOgLZz/jS+X/AJ8HMWwkcymyb8TV7gwXXMCgTR9yrjC/uwhTUI60Is/on
	 BzNBVKanKthIWAPa2BXzDGGr8i4IrA41mBzBIq588DSqUVRWbVpQqPTXLpfa5OAPdo45k
	 U+GoO5M97kY1VfWJC0eTSHvuDwuNjZw7kewnCb7a5cnrqZcBvilZ4RN6Jh/MF6R7TE5XQ
	 ipGTPGuIvDJDt+IH1Pl2bAG1y7jiDw8tUT92GPbLSv2avsZx1XBYhIc8e+BhKat+N3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+BsmB7X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFA0606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C+BsmB7X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87F661F000DA;
	Sun, 20 Dec 2026 16:51:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785473;
	bh=7Dw11R9O+cMeoOmaAX7AR1SkgzyvJNfVkApIqysyVgc=;
	h=Subject:To:Cc:From:Date;
	b=C+BsmB7XU/S9+D5zQZX6sYoSzyun9dTJ+hMKEoJmQfDDvdbb49Ke7pNc3Gomj7N5f
	 9ZQ1DzbqI5cVVj6PvWPcLRHjcb2CqZjpzWsb+Pt9iYTTAiFH7c5UcDWK7t1VicrtKV
	 36bmIYmOVlQEOTx76SjgZ/0HndNmsFbU2KIz53Vc=
Subject: FAILED: patch "[PATCH] pmdomain: ti: Unregister TI SCI power domains on removal" failed to apply to 6.12-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:48:03 +0100
Message-ID: <2026122002-subsoil-grandson-d5ba@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x c98b3663acd34ecda3c1e983932b43750d129be5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122002-subsoil-grandson-d5ba@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

