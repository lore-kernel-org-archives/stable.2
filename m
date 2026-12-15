Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355688;
	b=byvMy1mQ5DfseCHwsR0gJX3BMts3+oLSPiqaGZ3iilj0qpvPyfA6q7MGNBX9RsCz0RSy
	 SMRxFHCtFDBDo8yzOxoFtvBg1ZW9ZLKI5qEUHIp7ddyFomt6O9BhCvYzdBt2GdQAstMv6
	 TSxjExp2S1Ez6/fBHFct1GJzrIqqDnkJu5gKunz8gqzKHsP5RbtO9QepF4E4qMSTcQNSx
	 RQnjs3zP5mxoZb7h0T4Tdp+gCp1vrmviSrxGckDNagE9sOzg65yqZi5J2+EZWHQCGP1To
	 UC9rcX42JfeA3pbdwjjtr6emk9y0WCrXYUZ+Gy0vr+aHOb/Qnt59fjUZUquQrRXmCfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355688;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ncz/dmWzBgh8Ts63i0YJksVjfh4/fo3IkBB/YmY7Qis=;
	b=Qtof2La245dcLTLdCTi+C3aPV0gQVMda4zTEbX0k8354YW5zOaGXJXfNexXFuK1VllO3
	 iYN0hstixHWaoi6VoFrT2KvCB3cd4V2m8RgUzdnVKK/DZhvTSV0UODVjD2J8nFh38LVKf
	 n6o1FYCzo/d9sBNcEUIVxVZFVSCDr/SXldOTXNDhHNoHbZNRWpBO7JbuhjJQyNuZbVxxH
	 GNK2pxa7K6KlhPVlLy2yfH92of0jFfCt2BvyLkLnLXlqMPJ/HADibeDggDiACSoKluoA8
	 yn1mXOL/GYiLOLAQlsXU+VQKtzzHj0Sy0bCaR74BZX+Tw4g742kARvO67fLNYFIxJpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="hA6/CGc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26CB606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:28:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hA6/CGc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 416D21F00936;
	Tue, 15 Dec 2026 17:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797355687;
	bh=Ncz/dmWzBgh8Ts63i0YJksVjfh4/fo3IkBB/YmY7Qis=;
	h=Subject:To:Cc:From:Date;
	b=hA6/CGc/dPeAYTP4B0GrmVDwFsGFeME7JyltgJOa8IMp+aXyVE4huH1Qk18NCvdY/
	 h+atLfi6z1rqzkw0aeCVssoZ+ldZRl0x1SysfdhDAYkRTxDP0td/qxyj85Yev7L+CB
	 8+0ozH4/yd3jtkCubHBPQCtFLfTrWxClMRY/Ata0=
Subject: FAILED: patch "[PATCH] EDAC/versalnet: Fix device_register() error handling in" failed to apply to 6.18-stable tree
To: ptsm@linux.microsoft.com,bp@alien8.de,radhey.shyam.pandey@amd.com,shubhrajyoti.datta@amd.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 18:23:02 +0100
Message-ID: <2026121502-dodgy-ducky-ab0f@gregkh>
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
git cherry-pick -x d34d54bb9bbe57c648f68819dd520995618eb196
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121502-dodgy-ducky-ab0f@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From d34d54bb9bbe57c648f68819dd520995618eb196 Mon Sep 17 00:00:00 2001
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Date: Wed, 18 Nov 2026 19:50:25 +0530
Subject: [PATCH] EDAC/versalnet: Fix device_register() error handling in
 init_one_mc()

When device_register() fails, it must be followed by put_device() rather than
kfree(), because device_register() calls device_initialize() which sets up the
device refcount. The matching release function versal_edac_release() handles
the actual kfree().

To simplify error handling and avoid complex unwinding, split device_register()
into device_initialize() and device_add().  Initialize the device early so
put_device() can be used in all error paths.

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
Co-developed-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/20261118142213.100581-2-shubhrajyoti.datta@amd.com

diff --git a/drivers/edac/versalnet_edac.c b/drivers/edac/versalnet_edac.c
index d59ba3904cda..a3440dedc044 100644
--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -70,8 +70,6 @@
 #define XDDR5_BUS_WIDTH_32		1
 #define XDDR5_BUS_WIDTH_16		2
 
-#define MC_NAME_LEN			32
-
 /**
  * struct ecc_error_info - ECC error log information.
  * @burstpos:		Burst position.
@@ -777,7 +775,6 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	u32 num_chans, rank, dwidth, config;
 	struct edac_mc_layer layers[2];
 	struct mem_ctl_info *mci;
-	char name[MC_NAME_LEN];
 	struct device *dev;
 	enum dev_type dt;
 	int rc;
@@ -817,28 +814,31 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 	if (!dev)
 		return rc;
 
+	dev->release = versal_edac_release;
+	device_initialize(dev);
+
+	rc = dev_set_name(dev, "versal-net-ddrmc5-edac-%d", i);
+	if (rc)
+		goto err_put_dev;
+
+	rc = device_add(dev);
+	if (rc)
+		goto err_put_dev;
+
 	mci = edac_mc_alloc(i, ARRAY_SIZE(layers), layers, sizeof(struct mc_priv));
 	if (!mci) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed memory allocation for MC%d\n", i);
-		goto err_dev_free;
+		rc = -ENOMEM;
+		goto err_dev_del;
 	}
 
-	sprintf(name, "versal-net-ddrmc5-edac-%d", i);
-
-	dev->init_name = name;
-	dev->release = versal_edac_release;
-
-	rc = device_register(dev);
-	if (rc)
-		goto err_mc_free;
-
 	mci->pdev = dev;
 	mc_init(mci, dev);
 
 	rc = edac_mc_add_mc(mci);
 	if (rc) {
 		edac_printk(KERN_ERR, EDAC_MC, "Failed to register MC%d with EDAC core\n", i);
-		goto err_unreg;
+		goto err_mc_free;
 	}
 
 	priv->mci[i] = mci;
@@ -848,12 +848,12 @@ static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i
 
 	return 0;
 
-err_unreg:
-	device_unregister(mci->pdev);
 err_mc_free:
 	edac_mc_free(mci);
-err_dev_free:
-	kfree(dev);
+err_dev_del:
+	device_del(dev);
+err_put_dev:
+	put_device(dev);
 
 	return rc;
 }

