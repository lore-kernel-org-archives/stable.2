Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785476;
	b=TSm0wmB3ptbbp4jgK4XOy7Rvzzkb2aM0Sqmx9z6EiTQj6dFmhrN+XrsFnottuRdMyIyO
	 oY8oJrLDChbmeUjN6vzcOGk2wmejtLA1XKm8pyLbxP1cqjZKbxJVCimb/j1k3beEQI7I1
	 W7v7axfKO1KyfyDEfAtG0uw3aw0USCEK+4B/CLsjwVcBF5SbO6jjHcaLrGZn8ZS0YK6P+
	 u5itZTvyZaQt0/6mQm+6m7eu+817cB3V7FkkuGGxXwBBcS/Od5d7wpF1WKLyAzfH4sQV5
	 YWBca8KgjI4FCyVNErukPanEwYKnLwXCrBNdk7IGqGYRgAFVfXNYDlTIMXWJgFfZiYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785476;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=H2UCl/f+5No+v+Zakdtsx+aYTqEHm5C9sXGQbiR7AkM=;
	b=YaND1PonwBcOwpNBtEk6rhfyHaZ671MkXdjUtHMtcFvPGxciXS4cteA67J1wUaxS6M38
	 191lqAkYHD3yHM54ztg8Z0tus1s+4Jnvev8X6i6WptaE1GJJwTLQM2UBS4AshludhK1Dz
	 yUrDQyLGOWYJTMxKhawqiWCkuPFIl5AM8rE1tx3uhDF/syyA7hkkB/rX0g4FPkfLMB2oA
	 JTR6mrNTE7tnIuwlDziohwzQEAG9jwyJblSwqDEqMBq506vdH0WmzfNQ7LxnqF4+UjWky
	 dHReJgFNKy2ZyiJ9Yo/p16+ZlbsWgwOU7yhj/Hn88Ifc1pKLFQiHq4OBjtpPveknrAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="w/347FUD";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C77606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w/347FUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35AC41F000DA;
	Sun, 20 Dec 2026 16:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785475;
	bh=H2UCl/f+5No+v+Zakdtsx+aYTqEHm5C9sXGQbiR7AkM=;
	h=Subject:To:Cc:From:Date;
	b=w/347FUDXZorEopDRzdrh3hWrORYmDP+GzMyaCfZwa4cwJgTuUIgtieFzEU0XpgC8
	 CNmcUOjfLh3W6oBTSChxHLeTpC1aP+IHfeRUrZzIe7eVpGx4Jg5VHHTiV0oD4RA+T2
	 /K2joFoCXDovu8saDBnpyKiylIAfGVyLmxyDS+tQ=
Subject: FAILED: patch "[PATCH] pmdomain: actions: Fix potential stale domains on probe" failed to apply to 6.1-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:48:20 +0100
Message-ID: <2026122020-tactical-deem-37ed@gregkh>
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
git cherry-pick -x 321505360ca3e7628b7489b678a885e85bfa6282
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122020-tactical-deem-37ed@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 321505360ca3e7628b7489b678a885e85bfa6282 Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Tue, 1 Dec 2026 22:02:16 +0800
Subject: [PATCH] pmdomain: actions: Fix potential stale domains on probe
 failure

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: aa9f800ded78 ("soc: actions: Add Owl SPS")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/actions/owl-sps.c b/drivers/pmdomain/actions/owl-sps.c
index 793c63f30635..48d32c114804 100644
--- a/drivers/pmdomain/actions/owl-sps.c
+++ b/drivers/pmdomain/actions/owl-sps.c
@@ -76,6 +76,7 @@ static int owl_sps_power_off(struct generic_pm_domain *domain)
 static int owl_sps_init_domain(struct owl_sps *sps, int index)
 {
 	struct owl_sps_domain *pd;
+	int ret;
 
 	pd = devm_kzalloc_obj(sps->dev, *pd);
 	if (!pd)
@@ -88,7 +89,9 @@ static int owl_sps_init_domain(struct owl_sps *sps, int index)
 	pd->genpd.power_on = owl_sps_power_on;
 	pd->genpd.power_off = owl_sps_power_off;
 	pd->genpd.flags = pd->info->genpd_flags;
-	pm_genpd_init(&pd->genpd, NULL, false);
+	ret = pm_genpd_init(&pd->genpd, NULL, false);
+	if (ret)
+		return ret;
 
 	sps->genpd_data.domains[index] = &pd->genpd;
 
@@ -126,16 +129,21 @@ static int owl_sps_probe(struct platform_device *pdev)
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

