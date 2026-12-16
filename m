Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420631;
	b=FV6Gs+F0n8jN45GM02eCTaKKGG9352d+A+zFub5zR2DGfwKqfshniifu7Zr7tyMhbj30
	 hxcp3QuwUORSwfx7riMjg2k+96LRJVf3ch5WdICBfcVoJy6rsehcNojcjwULGlSffWZ4/
	 Jd22IJlkBHjyJT161FI9Efxr4GMtSxtG2q9qiBej56bageECBTAr4QMf7WKlESr77iTC1
	 dZ7GdRl/16CfBldKf93YnUDkirZ0lcI/cxMl6gVAHgmwRNaKwlP5hGpxLhrXFcgpHuHzg
	 NMfuHU2tW1MSIZEuaQgtfgdOhsV1OKB6KOZmONmaBQyY12iNmc/HxolYS3SDusKvQ3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420631;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=SElhvy14sCiJxtSoGOntluH5gwkp4ed4zAnCaZ47BC4=;
	b=iVmcHed2V33IC4KZ5J7tBbqr9Xz8Bx+5kYnQqTAMIBzhEHgSJbQ3mrZYs32IZWgRniKL
	 lixCneUvD0/VwqANcZIT8nOmvEXspE/KhG8p5IfnUxSDgXWMoj840Y/wrEYRgH1Zv62dj
	 n34OGAPQokpFDvjNzlFOYPEAgXzGkLF2HMYCuR3GUEWdioYFlo4i/7YORBtTAZqM+NPWp
	 tdix5DTwGQdW0+94J3N6jEOo2CCU9jl8f1pVA3Ae9JJfLHlex5X6vbf0yop5Oka2MifQ1
	 AEZiyfvXlWykGumLUCiIm0FrFhJLjDZWbn7x7r5R58kQVF4B9B7IZ6rKELMgr2EzDDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QDONBGAI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F05B606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QDONBGAI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EE91F01567;
	Wed, 16 Dec 2026 11:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420631;
	bh=SElhvy14sCiJxtSoGOntluH5gwkp4ed4zAnCaZ47BC4=;
	h=Subject:To:Cc:From:Date;
	b=QDONBGAIBRyg5IcucT36P5sqbJ9uxNxbIPjgb66lt4jb6QJLJWBqBjRbefx5wuvOi
	 oh3v/de+R5dYLYh4XYd+AtBe3rsHBBy3/uwif4ZmuNNQB60ClfbbTJsmo1YFq2EZRv
	 xBM/tMO8JMPa1nVVj6xb5CLrnKs/URANQ8NRMlEg=
Subject: FAILED: patch "[PATCH] misc: fastrpc: fix NULL rpdev dereference when session alloc" failed to apply to 6.1-stable tree
To: vinayak.katoch@oss.qualcomm.com,ekansh.gupta@oss.qualcomm.com,gregkh@linuxfoundation.org,srini@kernel.org,tyler.baker@oss.qualcomm.com
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:51:42 +0100
Message-ID: <2026121642-emcee-upright-62c7@gregkh>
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
git cherry-pick -x 85f055e32e9fdb2059a281d2898666c442f839b7
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121642-emcee-upright-62c7@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 85f055e32e9fdb2059a281d2898666c442f839b7 Mon Sep 17 00:00:00 2001
From: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Date: Fri, 27 Nov 2026 10:43:49 +0000
Subject: [PATCH] misc: fastrpc: fix NULL rpdev dereference when session alloc
 fails

When a fastrpc client process dies abnormally without closing its file
descriptor, fastrpc_device_release() is never called and the compute-cb
session slot is never freed. The abnormal client death on the DSP side
triggers a glink channel teardown which propagates up through the rpmsg
bus and calls fastrpc_rpmsg_remove().

fastrpc_rpmsg_remove() nulls cctx->rpdev before calling
misc_deregister(). If a concurrent open() enters fastrpc_device_open()
in this window and fastrpc_session_alloc() returns NULL (sessions
exhausted by the leaked slot), the error path dereferences
cctx->rpdev->dev causing a NULL pointer dereference:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000000
  pc : fastrpc_device_open+0x1b8/0x258 [fastrpc]
  Call trace:
   fastrpc_device_open+0x1b8/0x258 [fastrpc] (P)
   misc_open+0xd8/0x1a0

Fix by moving misc_deregister() before rpdev = NULL. misc_open() and
misc_deregister() both take misc_mtx, so misc_deregister() will either
block until fastrpc_device_open() completes or prevent new opens from
entering it entirely.

Fixes: 7c11df42d0c7 ("misc: fastrpc: Fix device_open when no session is available")
Cc: stable@vger.kernel.org
Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, EL2
Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>
Fixes: 46248400d81e ("misc: fastrpc: reject new invocations during device removal")
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-2-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index cdc2627bdaf2..da0b2333a3ca 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -2675,6 +2675,12 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;
 
+	if (cctx->fdevice)
+		misc_deregister(&cctx->fdevice->miscdev);
+
+	if (cctx->secure_fdevice)
+		misc_deregister(&cctx->secure_fdevice->miscdev);
+
 	/* No invocations past this point */
 	spin_lock_irqsave(&cctx->lock, flags);
 	cctx->rpdev = NULL;
@@ -2682,12 +2688,6 @@ static void fastrpc_rpmsg_remove(struct rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);
 
-	if (cctx->fdevice)
-		misc_deregister(&cctx->fdevice->miscdev);
-
-	if (cctx->secure_fdevice)
-		misc_deregister(&cctx->secure_fdevice->miscdev);
-
 	list_for_each_entry_safe(buf, b, &cctx->invoke_interrupted_mmaps, node)
 		list_del(&buf->node);
 

