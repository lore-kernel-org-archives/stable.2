Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420634;
	b=0RWDLn5/mH8Q1xliU4rwm/sRD3BZGnSso3vdC8fsfJ1nVD1gursha9+7nay6ryinWlps
	 jz8RCPvKjphdGuFkeqwoCwYdNdevrbXURF6Jhg7K+MX4BhnBH7wxuKhONtw8G8cr7isYh
	 fvckU0eGKzcxM7ldlwkNuEBllreFmZ08U4hBiI3zay1/1P9N51uP206kfezA3OHwqui7P
	 4v1L+HHKk10QT/lPFViHMeNe/aMYfm2lx16Gx7TepspxMRHPY90J6kLY0AC4KtYkUy/7n
	 dvwYZ6QTVUZ7YD+pINP7cc9XLOTznLARfw69dZ/f5cbPOHgRq9/Hz6KjcPcBqiJF2Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420634;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Npe4TRdICCBsuyWfANuzf5g4P5X2zXmtTzq18Q0zy5Q=;
	b=Qqdoynb0FHcdae0jkXqiAwqgzmDcLE7kFbg5669CVYFByCFKjyo5VMZd/KmsUqNVvzbT
	 Dyh8hERluyK8Nkhnf3F1ljXhq2ZNs2fMPYf2UW1vxTrqytY2MZ6FpJ354FJQnMOzWdL76
	 gBdXjaSK8xa/GJ9aW+aaZqIkw6pCAYPowRo7ipyEk3QTWox+qSXb51kA6SsGGeooNcqVS
	 iPAljMMHyloC6W2qtorthup/LJZoPPNR2IvgBeu/MMt51q7G6tsz7oM9luWRjh2Vgj2L+
	 bFEMGUnFAy5PILtoHcDhswEur5qDbnlGc/zW+wvpvdpE3EH3aWl018TuWju6Tc6DRqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lbup5Ioi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA959606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lbup5Ioi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A12C1F01567;
	Wed, 16 Dec 2026 11:30:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420633;
	bh=Npe4TRdICCBsuyWfANuzf5g4P5X2zXmtTzq18Q0zy5Q=;
	h=Subject:To:Cc:From:Date;
	b=Lbup5Ioif0+WDsVcvBIRBCf28TLKce8tGvQO1X+k/L1w19xxyJvHE+qryGQ97Ecu/
	 cKJ2dUUI10FA4z0LPKqgMvsgWi3zYX1zPFvmaNj975DK8cGjIsQao7QPLLRPNRgMtD
	 Sa4nBhvaGBVyQivdT/lJFiFJwnnPMRlvZbCMaUDs=
Subject: FAILED: patch "[PATCH] misc: fastrpc: remove dead context drain in" failed to apply to 6.12-stable tree
To: anandu.e@oss.qualcomm.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:51:55 +0100
Message-ID: <2026121655-cranberry-baked-2460@gregkh>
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
git cherry-pick -x e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121655-cranberry-baked-2460@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2 Mon Sep 17 00:00:00 2001
From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Date: Fri, 27 Nov 2026 10:43:51 +0000
Subject: [PATCH] misc: fastrpc: remove dead context drain in
 fastrpc_user_free()

fastrpc_context_alloc() takes a reference on fl via fastrpc_user_get()
for the lifetime of every context, and fastrpc_context_free() always
unlinks the context from fl->pending before releasing that reference
with fastrpc_user_put(). This means fl->refcount cannot reach zero -
and fastrpc_user_free() cannot run - while any context is still linked
on fl->pending: whichever context's release happens to be the one that
drops the last reference has, by construction, already removed itself
from the list a few lines earlier in the very same call.

The list_for_each_entry_safe() loop over fl->pending in
fastrpc_user_free() can therefore never find anything to iterate. It
has been unreachable since fl's own lifetime was switched from
file-close-synchronous teardown to kref-counted teardown; it was never
updated to reflect that the list it walks is now guaranteed empty by
the time this callback can run. Remove it.

Fixes: e85eb5feca8e2 ("misc: fastrpc: fix use-after-free of fastrpc_user in workqueue context")
Cc: stable@vger.kernel.org
Signed-off-by: Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srini@kernel.org>
Link: https://patch.msgid.link/20261127104354.8452-4-srini@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 0bbc1e00001c..529cdc9e679c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -559,17 +559,11 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
 static void fastrpc_user_free(struct kref *ref)
 {
 	struct fastrpc_user *fl = container_of(ref, struct fastrpc_user, refcount);
-	struct fastrpc_invoke_ctx *ctx, *n;
 	struct fastrpc_map *map, *m;
 	struct fastrpc_buf *buf, *b;
 
 	fastrpc_buf_free(fl->init_mem);
 
-	list_for_each_entry_safe(ctx, n, &fl->pending, node) {
-		list_del(&ctx->node);
-		fastrpc_context_put(ctx);
-	}
-
 	list_for_each_entry_safe(map, m, &fl->maps, node)
 		fastrpc_map_put(map);
 

