Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797785462;
	b=ws5spv8KZ9JAbgkUph6x/JPy+mcEu9Sm3clMHGOYpwXL2r/uMylmQ0MKp9QP1xxHvhlB
	 p5sCO1xYTB2RpME5f07r1bxk/tH2nWFONHtgKMeSOJ6M9t7/IQcrbH3b4wtSewxbHVsIB
	 kAezUPXnxzqZJhUc3nibVU1W4Na3t9i3bs0GzrR2BQ4q8WqjTE54yMXQSx7Rr+GrdkMXr
	 nGuLebbwkrAYUdDwi8Z0T81HPcTV1QgTmUzoiGAvqJUIw0Najk9n0SE10+rVMpe1yds8/
	 wuGmi+bp7nHh52ehib3TiHgekb3sGF2K6LuOp6JbqwWDy0RMDIWygnvuW8RckPfzhCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797785462;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=r0zPg2XZIFLVhBm0iRd7f5DDavxvsEOxzz2j0ynAIj4=;
	b=ncbNmtzuTerMtsmFgJzTE4cAcC9ht1oTF5JdhZ8pdl0dWxiYyxvRPFdNl1Oe7p3UkgcS
	 D4gjYi3+i9jhnGxbgDFYHayoKBGvFGjN35AOapqiQRxACyqBX/f4t8CHRlp/nFl06WYH7
	 Ti2jPQDdDqMrK8pJApA5ne6fjSrWUIlMtxfLS2e1qceF+ozvbXEbqfLCFiJ2OY1ewrWGG
	 0sMEFxDGBMvd5X5ikg4VPoQ0aZRnZZ5Zru4DkFNYm6oWvpr+25938FuOmsjQ5/yFBqzsl
	 IR+fDLB8RDgAJiH4nWHwV2LVDofGWXbBQ7yX5jniP9opvrfFiDZahCNms6+dzWvyuVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2MWZBbb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D4F606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 16:51:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W2MWZBbb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E81F41F000DA;
	Sun, 20 Dec 2026 16:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797785462;
	bh=r0zPg2XZIFLVhBm0iRd7f5DDavxvsEOxzz2j0ynAIj4=;
	h=Subject:To:Cc:From:Date;
	b=W2MWZBbbrPl1h9x/hgauStxhejdSS5ayjY08olKKAfqw2CQ+kdR96XNNWrSjhRESR
	 3ZFpA9L9Qvud7KjMaR1jD6Ax+11vlxjSso9KSpEf6oq5bdaqWJQvQqC+YLkxVmWM3W
	 4uKDNe24/Sl1NNm0NIxGg1qkSvREi1tTq98Xn8R0=
Subject: FAILED: patch "[PATCH] pmdomain: samsung: Fix potential stale domain on probe" failed to apply to 6.1-stable tree
To: 202300460064@mail.sdu.edu.cn,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Sun, 20 Dec 2026 17:47:14 +0100
Message-ID: <2026122014-recluse-woof-ce6b@gregkh>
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
git cherry-pick -x b5121862f4dc9e35d724fb71093573170f2f619c
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026122014-recluse-woof-ce6b@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From b5121862f4dc9e35d724fb71093573170f2f619c Mon Sep 17 00:00:00 2001
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Date: Tue, 1 Dec 2026 22:02:14 +0800
Subject: [PATCH] pmdomain: samsung: Fix potential stale domain on probe
 failure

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

diff --git a/drivers/pmdomain/samsung/exynos-pm-domains.c b/drivers/pmdomain/samsung/exynos-pm-domains.c
index 01017c406fe6..824ffc0b9c3c 100644
--- a/drivers/pmdomain/samsung/exynos-pm-domains.c
+++ b/drivers/pmdomain/samsung/exynos-pm-domains.c
@@ -139,11 +139,18 @@ static int exynos_pd_probe(struct platform_device *pdev)
 
 	on = readl_relaxed(pd->base + 0x4) & pd->local_pwr_cfg;
 
-	pm_genpd_init(&pd->pd, NULL, !on);
-	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	ret = pm_genpd_init(&pd->pd, NULL, !on);
+	if (ret)
+		goto unmap;
 
-	if (ret == 0 && of_parse_phandle_with_args(np, "power-domains",
-				      "#power-domain-cells", 0, &parent) == 0) {
+	ret = of_genpd_add_provider_simple(np, &pd->pd);
+	if (ret) {
+		pm_genpd_remove(&pd->pd);
+		goto unmap;
+	}
+
+	if (of_parse_phandle_with_args(np, "power-domains",
+				       "#power-domain-cells", 0, &parent) == 0) {
 		child.np = np;
 		child.args_count = 0;
 
@@ -157,6 +164,10 @@ static int exynos_pd_probe(struct platform_device *pdev)
 	}
 
 	pm_runtime_enable(dev);
+	return 0;
+
+unmap:
+	iounmap(pd->base);
 	return ret;
 }
 

