Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785470;
	b=GuaVJjc54HCkS/zma7aimdwVcUKOadDKxBcdkO1vkjcMEzXl8hLZJA4h70FpHebOMGOb
	 go9o5dPTUWu13ftnrmvIviZbWS9nrnFLgRL7eJCOA66PapGgpPfo6LuGOulgvKwWXVlAl
	 tALiUyxUVeRjsJ9IFKA8OO4SIxfM7KpBOxDSLrDK+9TzGp8IdEUBP/rJg1tlVNslzYO2r
	 5O0Wynp1QBKpZcezQqzyiVxRGeK8FxQhI4OdUCGeSuUFY4Ix1/o+g+xjvWOV6saaWYFWL
	 O9r7ddpJG5rzcPRb/34dhyVBpBJxe/sqWXU/AyYKzff16YwwMNf4pG8pvVu2TKKXh6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785470;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JaQ9zNoLcbj564JT/ajeRNpEI29+XaO3XbKpEuUB8l4=;
	b=xt77/dWaFZ1utbxqpMH/UK99vJaQuKIHp80QYQBECirRAJaztgD2PwJYg07JkvGBcDFO
	 oqNpHJkbkhruGaJN95Pfa5Sj4651CnDxl1KJ4IFKW7r+8orR05AqlXVF7RfoPOGVJcTkU
	 ll+OkHeciJ7mVhBFZHOzZXFWOWY/P7+YarvewiqxPyGdsQP7UBZzVV2AgeHhqXGKrNqrS
	 Zthi1RISqvG38XBx/H4MYOEU1vA7aze7Gwz8f6IAIzlLODMui5Sjs/3j5QodREFpq1X0t
	 Y9dRZW61+rglUuccfESU24T+UOceFyMTo42V6Zg/f0xJRPmLQNIbXEal168B+t1YuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NeUV9EcP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8105C606A325
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NeUV9EcP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D6DAE1F000DA;
	Sun, 20 Dec 2026 16:51:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785470;
	bh=JaQ9zNoLcbj564JT/ajeRNpEI29+XaO3XbKpEuUB8l4=;
	h=Subject:To:Cc:From:Date;
	b=NeUV9EcP2CbcjOdoeyWzo36dvSIOY3I2+LwM+XayQRbFqgP9SPPjZkvCbcSMaaxTa
	 4g4NGopPghcJqOcpqMk7/PcQofngVJgfkfb6Pp8O6eTS/b4hpQiR/2xuTuyvFoqpNE
	 al5TTFu+MxtPYl6zDquNkLFtEWs2AD829YuPVHVQ=
Subject: FAILED: patch "[PATCH] pmdomain: ti: Unregister TI SCI power domains on removal" failed to apply to 6.1-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:48:03 +0100
Message-ID: <2026122003-attach-scrubbed-dae2@gregkh>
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
git cherry-pick -x c98b3663acd34ecda3c1e983932b43750d129be5
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122003-attach-scrubbed-dae2@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

