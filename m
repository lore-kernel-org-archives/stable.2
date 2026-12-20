Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785465;
	b=MRirhftbLkGE43EKmLOfqoa8oX3Xp5V4g/jCy0JEaZnevnRkj00WIASIwzny8xwVsMY4
	 RzpFBuIoWMt9EbQh4n/P4SRtPf7V7JJ54ReF6nHb7uPjlNCfFftKgUe5pvY8NPWbyitzU
	 I0kYNDnIL7khGk3zQa8rhwqA0i6Tuzn7pgaOaI1QgZFVtri68FIxKH//YU0JdLevbicxB
	 MUgp3jpKrMRYO++vvet4XDMYTBX2cJF2fico0MDIn/t1RlQvK78tFguFaavntKeWZC4Ja
	 IrdHIdtzUKR4vycVYzkdEdMclXpNLpbgcjeeSZISH5G3XcxRpUx8yr8NshockNVK7gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785465;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=037cJU6EypgELnvPMM/U5OEC3/Z9/0ufMzHeCBpH+UY=;
	b=jb9UjmYxlWA7J5Ew04g+OWHr+kDoJZPSOKFVYYE0JsXMzpJPQnTdkz6TWH93UMcrueZP
	 5BkHKN8D3o0Itb6zvO4a6k3ruP0shn/7GpacvIi+LBrdD8A8qzLxwm56e1NixEzLYQnWn
	 Q+vuGbM455fpNjS1Evmfspt+JzRRtlzzFqznepc0g2xVo/AhTPVatB05DED8etLVcC+Ya
	 zPGiQT0pxPrqmmYy0T1yVBkj2QAPcbZ7Wi2oBpFEqWIcUCTEgcwmHoZD68OjLwHm+eu1I
	 9YrW/a6HyLgncxoPvV5eLZFLJgOPqPLSmt7ZJwQcrmeRuMEfP4xnkLTgqOeV6IRMjcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jTVogu6Z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D97F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jTVogu6Z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CE8E1F000DA;
	Sun, 20 Dec 2026 16:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785464;
	bh=037cJU6EypgELnvPMM/U5OEC3/Z9/0ufMzHeCBpH+UY=;
	h=Subject:To:Cc:From:Date;
	b=jTVogu6ZmoB44muUwdbtkjaAwfSKtsW0HhrjDjWsWDaKH2Pr+whEopbFvmiCdJtzm
	 oFC52mjUmn8MBcdTftfZM9a2yhkk7iC6dcZC4+chlR3GtrFrVe9DUBD38Gkg9sQqRP
	 tt+WV/e8IPxyLrbbIhD2y25nI/9oYkk5K9wpiQH0=
Subject: FAILED: patch "[PATCH] pmdomain: starfive: Fix potential stale domains on probe" failed to apply to 6.6-stable tree
To: 202300460064@mail.sdu.edu.cn,changhuang.liang@starfivetech.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:47:30 +0100
Message-ID: <2026122030-twiddling-chafe-0d86@gregkh>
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
git cherry-pick -x 2af50f4fd55aeba8ae12239ae905a403521ebc2f
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122030-twiddling-chafe-0d86@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 2af50f4fd55aeba8ae12239ae905a403521ebc2f Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Tue, 1 Dec 2026 22:02:17 +0800
Subject: [PATCH] pmdomain: starfive: Fix potential stale domains on probe
 failure

If initializing a later domain or registering the provider fails, probe
cleanup frees domains already linked into the generic power-domain list.
A later domain-list traversal can then access freed memory.

Check domain initialization errors and remove successfully initialized
domains before returning a probe error.

Fixes: 08b9a94e8654 ("soc: starfive: Add StarFive JH71XX pmu driver")
Cc: stable@vger.kernel.org
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Reviewed-by: Changhuang Liang <changhuang.liang@starfivetech.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/starfive/jh71xx-pmu.c b/drivers/pmdomain/starfive/jh71xx-pmu.c
index c48fadfd412a..78fd33a4dc92 100644
--- a/drivers/pmdomain/starfive/jh71xx-pmu.c
+++ b/drivers/pmdomain/starfive/jh71xx-pmu.c
@@ -309,7 +309,9 @@ static int jh71xx_pmu_init_domain(struct jh71xx_pmu *pmu, int index)
 
 	pmd->genpd.power_on = jh71xx_pmu_on;
 	pmd->genpd.power_off = jh71xx_pmu_off;
-	pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	ret = pm_genpd_init(&pmd->genpd, NULL, !is_on);
+	if (ret)
+		return ret;
 
 	pmu->genpd_data.domains[index] = &pmd->genpd;
 
@@ -361,19 +363,24 @@ static int jh71xx_pmu_probe(struct platform_device *pdev)
 		ret = jh71xx_pmu_init_domain(pmu, i);
 		if (ret) {
 			dev_err(dev, "failed to initialize power domain\n");
-			return ret;
+			goto remove_domains;
 		}
 	}
 
 	ret = of_genpd_add_provider_onecell(np, &pmu->genpd_data);
 	if (ret) {
 		dev_err(dev, "failed to register genpd driver: %d\n", ret);
-		return ret;
+		goto remove_domains;
 	}
 
 	dev_dbg(dev, "registered %u power domains\n", i);
 
 	return 0;
+
+remove_domains:
+	while (i--)
+		pm_genpd_remove(pmu->genpd_data.domains[i]);
+	return ret;
 }
 
 static const struct jh71xx_domain_info jh7110_power_domains[] = {

