Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420642;
	b=3Ey2dhjZ0dtdqtIveX7n3KYMLpL86acOtpCDFEt9/+VhRD/yVY4MaKEs0M+G6awCI7KI
	 h9z9D5p5fzvomqzNlkD014HcUmJ35FQ91N2HEcEbi9wN4TO9PCoqz1Rcpv9cSr7CSZoop
	 NKY0oQ7LDixEQNss+V9bnk+rrPbwDKhKzEQg6gdV1UjfVPB9t8sykxPxZ5O/sFh28D/sh
	 AxNxf5zFFxHIrdCiCOqbhanQ5RAeFF1xjxvxvQDevIh2iDy+yXdUkVpzhLKijjvuR4rEa
	 Re55usmHSyg/XEomW2r/ekLoaH+N6MNlh0ECb4ubA+FNI9FcxM2KM8KOcdq2GPTAFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420642;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=DDXpSHe7TTnHJh7cpBEIG3Vn5lYyw4pfc5YFZNBWi60=;
	b=IkVdQKditjRhjmZ+NuZEAyX/yAw2rtUWTAKmNNN7PasoeDlM6XFlRfiSGUwHN/FdvHAc
	 FBZ24ccLBcpEFQzDfsZNQ/ttF/OJUE9aXoREpzIsR9qvDciMvH4nZ6tN0jE5fgSZijfhn
	 A1/THYmtn6vNL7KbxuJYraz+7t/wh5d8lrJrKQukh9C3pLImUjiKEkq+mWLXvCExqjZoT
	 nqZSDbXzpsXahVTkJ7ZzGCs7/vEwByjm15bJ9sWAAelPmAhwxALnHsxEiMhCXsnDewye2
	 +3sX/8OCwkEaElCmTyHWxg00UVh/FaxcrexyIeW9I7mAGuBh/VjK48ngpiYVFphOfsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZLB4rVA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3E8606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hZLB4rVA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 901E11F00936;
	Wed, 16 Dec 2026 11:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420642;
	bh=DDXpSHe7TTnHJh7cpBEIG3Vn5lYyw4pfc5YFZNBWi60=;
	h=Subject:To:Cc:From:Date;
	b=hZLB4rVAyYQfJ+zv+8m4/D6OZKrrwa3BC3P2Ng1tuPIYCjpVZCtHK4WuA+IKbDMf4
	 omXGjrtBQgegiX3wjBvE1ghTdUc2xmQlw9SeCNMWdgxc3ljOz0AhoZv1lod9rdUwRO
	 g4OS76LHag7gg9xHTem9jDr6MB1k6zrxQrbsbIPU=
Subject: FAILED: patch "[PATCH] misc: fastrpc: remove dead context drain in" failed to apply to 6.1-stable tree
To: anandu.e@oss.qualcomm.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:51:57 +0100
Message-ID: <2026121657-drained-handstand-960d@gregkh>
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
git cherry-pick -x e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121657-drained-handstand-960d@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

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
 

