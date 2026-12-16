Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420723;
	b=MJdBMKxNoNT+sA60/s/I7PErcqGDadsKNyJxUcyLtSBZ2jG+H2sheU42nw5zAQatgIFY
	 D5pjvH53JL4cf4pyhXTjmtfEbnTUVxIhav9aVt4ngjNFyw4t1IWBob4PH09VOCBB6d9xW
	 baGg5dO9lohGxW+Dl3ja9mYZKMTS7+HvAmXDdB4FX78sNFNBBh1i+igyPSw3WfYVpyvlk
	 TAvMahuEj4UYbcu/5eiiIzCvFv0hdTMsi2pbmsAMGu3Doo49UUH1PcIDF60ig2f6Y0QSv
	 nUEIPwjCYavDY+n8HYDHA2g69s5F3rvw8a2S9nHlYABTPPUvZCDFLbQqlsHSCWGQpPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420723;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F6FC59rZaSzv4LH8wpoQLj3V6++GuMgaRMp2z1jDfRk=;
	b=PUOXQQVu9xVeVHcKS+yBmCAAWbRP/i9kIMJdFEDRkN8zZKXoUJhtfKIUKGJ9xDIL5Ile
	 aFQIlVPKmGh1Pvjfurd3Mtf7KcdrXNlAEuGwdmMtS5HhR69cRvpvtxgGxM8m2gWMOPbO0
	 MYUkp1u2HOhl51GTJa+CcXLLgsp0f/HKtXV8rO+Nldpj6W3MEX5K+VBWc/5g92pfy+bQc
	 VsUsZXtn25nmQKISvRJrIS5yVRYRA82c316WREnQS6NPZX1AMKDYv9w352Na8cQJIxeot
	 1Q9B/ny2cE4rLH49HBQ48eKcIl79OtugRquP0quUlBNNQqKRDhARDtSaBoYRqyjFKrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="LCsu/AIp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D35E606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LCsu/AIp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE0931F00936;
	Wed, 16 Dec 2026 11:32:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420723;
	bh=F6FC59rZaSzv4LH8wpoQLj3V6++GuMgaRMp2z1jDfRk=;
	h=Subject:To:Cc:From:Date;
	b=LCsu/AIpbvlc/VDMAa+KtqMWyVRQPY4TbXvjWyzEENwqka+tydTWaAfpVwvWFoLtc
	 o91imOewLxwJv8M1k0fZM1uvn4UUZTmJo5qjcwIQeOCKEgGD37rUZeXIh3VBzveWw7
	 AWc/GQchYz3LvjAA56vPXoGwdpCe/+D+ExhB1PGA=
Subject: FAILED: patch "[PATCH] pmdomain: imx: gpc: remove all initialized power domains" failed to apply to 6.1-stable tree
To: lgs201920130244@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:55:21 +0100
Message-ID: <2026121621-bounding-caboose-afaf@gregkh>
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
git cherry-pick -x 13659f7901f2fb0e0651708f0bd6fda8db72b2fe
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121621-bounding-caboose-afaf@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 13659f7901f2fb0e0651708f0bd6fda8db72b2fe Mon Sep 17 00:00:00 2001
From: Guangshuo Li <lgs201920130244@gmail.com>
Date: Thu, 24 Sep 2026 22:25:20 +0800
Subject: [PATCH] pmdomain: imx: gpc: remove all initialized power domains

imx_gpc_old_dt_init() initializes all power domains described by
of_id_data->num_domains, while imx_gpc_remove() only removes the PU and
ARM domains.

Use the match data to remove all initialized power domains in reverse
order. Release the PU clocks after the PU domain is removed.

This issue was found by manual code inspection.

Fixes: 5a42d1198901 ("soc: imx: gpc: fix imx6sl gpc power domain regression")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/imx/gpc.c b/drivers/pmdomain/imx/gpc.c
index abca5f449a22..e0027459ad58 100644
--- a/drivers/pmdomain/imx/gpc.c
+++ b/drivers/pmdomain/imx/gpc.c
@@ -502,7 +502,9 @@ static int imx_gpc_probe(struct platform_device *pdev)
 
 static void imx_gpc_remove(struct platform_device *pdev)
 {
+	const struct imx_gpc_dt_data *of_id_data;
 	struct device_node *pgc_node;
+	unsigned int num_domains;
 	int ret;
 
 	pgc_node = of_get_child_by_name(pdev->dev.of_node, "pgc");
@@ -519,19 +521,23 @@ static void imx_gpc_remove(struct platform_device *pdev)
 	if (!pgc_node) {
 		of_genpd_del_provider(pdev->dev.of_node);
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_PU].base);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to remove PU power domain (%pe)\n",
-				ERR_PTR(ret));
+		of_id_data = device_get_match_data(&pdev->dev);
+		if (!of_id_data)
 			return;
-		}
-		imx_pgc_put_clocks(&imx_gpc_domains[GPC_PGC_DOMAIN_PU]);
 
-		ret = pm_genpd_remove(&imx_gpc_domains[GPC_PGC_DOMAIN_ARM].base);
-		if (ret) {
-			dev_err(&pdev->dev, "Failed to remove ARM power domain (%pe)\n",
-				ERR_PTR(ret));
-			return;
+		num_domains = of_id_data->num_domains;
+		while (num_domains--) {
+			ret = pm_genpd_remove(&imx_gpc_domains[num_domains].base);
+			if (ret) {
+				dev_err(&pdev->dev,
+					"Failed to remove %s power domain (%pe)\n",
+					imx_gpc_domains[num_domains].base.name,
+					ERR_PTR(ret));
+				return;
+			}
+
+			if (num_domains == GPC_PGC_DOMAIN_PU)
+				imx_pgc_put_clocks(&imx_gpc_domains[num_domains]);
 		}
 	}
 

