Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420726;
	b=X/dkeJcMfy897qu2jFJnpELJt7UfOzCaX3SXnllA2pZEcR3xlSlibc9qqEl+TGvuXQac
	 HWzDAkzsOLWJso/IISlv42cjQO/Fx0YPh5s9kuJN165aowIDCpaFY+aXOhgU6s+aEadwL
	 Y0SFluxSdJMN5z/jD+cd6NCI6vHLYIwwW6MqBJ/sfGLekjwmLXBeA1h3iexMlL6gtA1DP
	 HH+LYNAst4p7js6h9gR50+AF92Xosbdx73cCAyRZqlyuNgWLfJAlmipd/9TM9Yxqau3tC
	 CvpD45+DDPbXDV+dTTxtqk3EOn3HBXU1v/g8mivjca8Htl8IUWnav8s/EaCjqU01cdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420726;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=N3GShgcvreouRQ4SFdMU41WG0hEc1THH4PeVxouQ2RI=;
	b=LF4mjtJyaVz7d61pY48j7rou0dhy2QrpKoHCvPeGwGqvc9TekYbHZpdspo6NexMrR0Zo
	 CFweEaSP3suoJHoraZRfQtpMKYoXCoZrDhWEkN8zgnt0C/1lJS6tA6dFakVb429x4XbRB
	 i+Snq91TOST3BJzlsI6urjp/Vb0iQD6b9ZSuidkCPxi2soJxia3YYTfUGQpAYUvTAlyXn
	 Z+nB++ZfT7ZwvalhC9jNF6GAiiDjU0q/ujE8kAoZkud3Jj2CUbR8Ex9sIIjKdge5+Khwl
	 L2xi6rINb58Z+mOSBFyzzhMRHdXidYA22CgYak5Z1n5+6jxL5zLynnS1wVDw126lHsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tPUvIVO0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BF8606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tPUvIVO0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3B161F01566;
	Wed, 16 Dec 2026 11:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420726;
	bh=N3GShgcvreouRQ4SFdMU41WG0hEc1THH4PeVxouQ2RI=;
	h=Subject:To:Cc:From:Date;
	b=tPUvIVO0happUTDyFGFSdfKUAHhiEBKqh9xwiqytFuqmcQ4clf6D6wFsB2dSUxR3t
	 /ugvb3CDOpdDbWaRCuyaQW6Tli+GIOrUe7riAV/gAabttjkGW4o+EnMSklnMdoHBMu
	 +TjJ2lAL6axyqkVLwKZwRGvH6DxwXXR+RPsCiU3U=
Subject: FAILED: patch "[PATCH] pmdomain: imx: gpcv2: Take a reference to each PGC node" failed to apply to 6.1-stable tree
To: yigejiang86@gmail.com,sashiko-bot@kernel.org,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:55:32 +0100
Message-ID: <2026121632-hurricane-ashen-6c74@gregkh>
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
git cherry-pick -x 42b59cfdc681c5a55a974809c61f00ac708d36e1
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121632-hurricane-ashen-6c74@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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

