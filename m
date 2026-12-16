Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426173;
	b=SZ9kGMG+JLbXtCMVj3nXGh+EkKBg1yJq5KvVahHdLQVcrZ/D6/tk8J3EhrBQIgnFpdRZ
	 NM0ArKLc9RshVwO0vHbaD4hhyU6cbPQGolaM+EX/WuA80XQxYZwexXhlybhCYR9IBdYMz
	 bXSEBxsmeoLqigrWOyPlIPmMYIXMEImOvE1KH5sfB8tb3IRfLNf272bH7bi579+UzbBvr
	 0YzhItHPLO8wNdNKtC9WBY89R/s6f02OVQ0aPwkAgbKCO6o4gGxATYJlWqWnsmsUNIQh4
	 1GuqXPQ19CFLatM8HCAxMcZTRzCxBYVNmR5pstCGWtLn0CUmGRx4ZEHkxIV24gEff3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426173;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6rLJRln+nbmtMkgEoe+t2s0+D4E2VpZ49FgCsCeYlig=;
	b=2GZ+kselKdLn7AoB2KYQpdS38hhLHgKqSy1F6mK1qGaVXULLc2/5u6K33guCotdhWA2t
	 CJWIs5BmBo/E05+iz/ryGkKbyI1vPmfceIeGyd2qUaAgscQRd9VaJtkoJbdd7QLzsJJX5
	 XMeDr7jtdSG/VLd9y40FHPfgfGpn9PWTtICa0f+hBx0tVy1DLl70QuawGqAdxnz95gWKM
	 M4cJ3uoOpo7jSBqMu9DLFXwkYZbNw0aIlPQQtd1p6lvqsRduY+1w5g6KxaB6Ze9WB68Ef
	 yjJoc+mbk9D4bUZPb9v5o2NjHJHZfYcrpUzvJv/jHGSOORu41wVVzMC8OIGzp8KBVZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvKJeAkj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 493BD606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WvKJeAkj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 953CC1F00936;
	Wed, 16 Dec 2026 13:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426173;
	bh=6rLJRln+nbmtMkgEoe+t2s0+D4E2VpZ49FgCsCeYlig=;
	h=Subject:To:Cc:From:Date;
	b=WvKJeAkjOJZZuyctEJb1metwk/spJx45/LCBp7adARXPAkDshnKygZC2k4PFPcCDU
	 jsLe66LsKD3diDNBXgo9B4RqODSoAIQOQ5xhlJL9jVmR9IQGuH6lyejBsQEQhfm8Yl
	 DEVKjHmY5IghY84dHDZm75npvew3l4puCB2UOlJk=
Subject: FAILED: patch "[PATCH] pmdomain: imx: gpcv2: Take a reference to each PGC node" failed to apply to 6.12-stable tree
To: yigejiang86@gmail.com,sashiko-bot@kernel.org,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 12:58:33 +0100
Message-ID: <2026121632-manly-able-aafe@gregkh>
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
git cherry-pick -x 42b59cfdc681c5a55a974809c61f00ac708d36e1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-manly-able-aafe@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 42b59cfdc681c5a55a974809c61f00ac708d36e1 Mon Sep 17 00:00:00 2001
From: Yige Jiang <yigejiang86@gmail.com>
Date: Tue, 24 Nov 2026 01:19:23 +0800
Subject: [PATCH] pmdomain: imx: gpcv2: Take a reference to each PGC node

The child-node iterator owns the reference to each PGC node, but
imx_gpcv2_probe() assigns the node to a newly allocated platform device
without taking another reference. If platform_device_add() fails,
platform_device_put() releases the node through platform_device_release(),
and the iterator then drops the same reference again.

Use platform_device_set_of_node() to give the child device its own node
reference, paired with the put in platform_device_release().

Fixes: 03aa12629fc4 ("soc: imx: Add GPCv2 power gating driver")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/20260530004541.E04701F00898@smtp.kernel.org/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/imx/gpcv2.c b/drivers/pmdomain/imx/gpcv2.c
index 6a54ee734514..7b377bf01964 100644
--- a/drivers/pmdomain/imx/gpcv2.c
+++ b/drivers/pmdomain/imx/gpcv2.c
@@ -1513,7 +1513,7 @@ static int imx_gpcv2_probe(struct platform_device *pdev)
 		domain->genpd.power_off = imx_pgc_power_down;
 
 		pd_pdev->dev.parent = dev;
-		device_set_node(&pd_pdev->dev, of_fwnode_handle(np));
+		platform_device_set_of_node(pd_pdev, np);
 
 		ret = platform_device_add(pd_pdev);
 		if (ret) {

