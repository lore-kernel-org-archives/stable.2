Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797426167;
	b=si6+7IHSZfsQqatHt/3Fxoo3/SeBu7Xvg3/kuR1XGAGCU8UMTlKXlo9QvzZIuflJQyDn
	 TING9bM2R6JrgQv7F6IZMrud3mXvV1auO5V84YviHoEzXllni6A3ElNVU6UoTmBzuCUcP
	 qLdKajO7V1ad68/1Kqh112FDjWanO1QRaSuzjDb04NnSeEhrLEBntnpOlJrqZ7r3WdMUJ
	 3y/cyvWvyzIr5up5Clr2EFN9KSbqMAeylxYMJC04bKIpBXZqHJyEyvIroE3JzM9Z7fgdI
	 iwxfBbtRNj7SUSXHYM1XBd0/5GZdxm9npFU2MhBoR195nbAEOig5vkvlLLPN/mk/WWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797426167;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dopkWfPdF4VpzhZ5RyeuOH94h7dQWz60uHgB+2uLG5E=;
	b=qniATfOL4OBO28SVJkq2wSqP2vDAGcNIOarg2ffYbMgpLURFJGn9SbjeseT3Rqdb3kfe
	 7rdmfeiHGgPLSA7CjGXzUy5UCnWDpMIU2MMyq4pZhYaY/DXoP06JxOcCw4ellMe3p3xSS
	 Y+Advqk41Jh/dHenTct/3Ldt8X5NAGGxxZoDM3uUZ3+lxCjfm28mp2tIacE+tRY0paTxc
	 JXaSTXiarKiL6xDOxn5p+puwBJi8pJdwVqQljnEP6JnZ8lOWp00GtUGcfQEkw3UPfyrFF
	 AxTrZz3xZd1FmNcqUccNI3XVdIiyA33L671pyk67viFUWQKBp+qcxVmgmffU/ODoQxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hj5a8Dzm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF79606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:02:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hj5a8Dzm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E48D51F01566;
	Wed, 16 Dec 2026 13:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797426167;
	bh=dopkWfPdF4VpzhZ5RyeuOH94h7dQWz60uHgB+2uLG5E=;
	h=Subject:To:Cc:From:Date;
	b=Hj5a8DzmcbsKn/sIrk5I/FOyQ2gz1jkuLaekLAYGwJ3nZS+dStBIGgD54PJ/kHffd
	 2Vf4bsMkjYuzEVDjH8ZRwexJo3gugdSB40n1JhUDrtSLJMXl+EwnxTMzbNNDR2k8XK
	 XZ2ko1AzDZ9OiIyqbkHEMmkNHntJe+ZyJRRU7pPU=
Subject: FAILED: patch "[PATCH] pmdomain: imx: gpcv2: Take a reference to each PGC node" failed to apply to 6.18-stable tree
To: yigejiang86@gmail.com,sashiko-bot@kernel.org,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 12:58:32 +0100
Message-ID: <2026121632-manned-swipe-6ccc@gregkh>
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


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x 42b59cfdc681c5a55a974809c61f00ac708d36e1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-manned-swipe-6ccc@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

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

