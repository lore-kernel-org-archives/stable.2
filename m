Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420639;
	b=llnVcbS0QbOshWYnayYKxzXm8GJ6R5utK31A8XsNHl/Nbf8AVsmUsk53SEd5t7O5LvH7
	 R85urpqnYazawMz1cTyk3ZSu/ix4GV74xpq9ZF149iZocFZR6dVLLpCa0ekCffHKTS3g8
	 /0/IBff+9be330wZEJ3R2KDtfit2rUXepx3v60hfZ/9EFdKNDAF7a6PCid1WQqzjh1Wjo
	 et0KdX5u2mxQvNUzcl6eBMMeTIY7LmS8248S3U0FqXJBXxCOGRkye+wnNqgN/9avbRAF3
	 DW5sX9d/JZgYv5hAGhVynRlfRSWt1OpZM1QxDATa61BX/awSXH7ylU/hJlzLH/oy7Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420639;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=z9Wp6/6IlU/zwqlIWvqewF3SzJmo0tPBNalLuDFhfYE=;
	b=MMC5yxlTAqfyp4q/2J7lW3vV0PhrgntXjK0OQzBBxczfxWwaYKkVw0rRugtnpLj/QoQJ
	 LcYFw2zxi4PaAdOaqta/b7sHA4zOxRHaR5Vlog/gqIaQkw3cs+Q0bBWtS/yjaM61Zr4JG
	 ybeFQb945O4NGg9mQ7/ZzJPP4/c48n545hnh8uuA13AbNBIjgjUSRp6MYVWAyGvyBFcX5
	 Duj2gZ9jO8Ov3kaN+E3r7ZC35Uv0Gm83/AIoidFQxTX56wv3W4OA66NRYUGX/upDdzHSB
	 ekMEVnXGlJcKuV3YQof9PHbO9X6w/VSCRAKKKIZxhE/mSl/okbg92dJZzIdkKEEJ/9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XbPI4f6P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7786E606A326
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XbPI4f6P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA01A1F01562;
	Wed, 16 Dec 2026 11:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420639;
	bh=z9Wp6/6IlU/zwqlIWvqewF3SzJmo0tPBNalLuDFhfYE=;
	h=Subject:To:Cc:From:Date;
	b=XbPI4f6Pq1SqerXpAV2YHzDXKxOi/Kp7AEb0D4l4zJEBgyjYiJngism05HfaG9Wol
	 VQUOXItk+URmSMs3sRZJVnG4StTtb5MEkY5fA833SS+IYpa4aXRtfUG2iw+rHIv0xC
	 f3JU/VfU3X6KFNYOUvPWFz48kJlopaJxV2c3l7Go=
Subject: FAILED: patch "[PATCH] misc: fastrpc: remove dead context drain in" failed to apply to 6.6-stable tree
To: anandu.e@oss.qualcomm.com,gregkh@linuxfoundation.org,srini@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:51:56 +0100
Message-ID: <2026121656-dismay-hypnotism-aac8@gregkh>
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
git cherry-pick -x e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121656-dismay-hypnotism-aac8@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

