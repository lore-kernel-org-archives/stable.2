Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531777;
	b=vuRRLkUxmo3uFW17O9FILDJsXDDDtVIxjYWd3cvrdfXfAR5qgixpNHHXpN4lRAYBKLgp
	 W3EcNbMdq9U5R6NesTIrVQNtnoPdtKDUvHo/3fzg9WboVGgI4VJgdrfapIFQOlJ6XH7BL
	 BPr2FKssQq2XP3vNDSz9Yf6AT3KhJlFOO0p1A//lsmB1lgp6E/0Q+O8witQfsFUxBIPVE
	 a8EzzXp7zrnaU950lSglrYKBsgEweE51JcGy78BAkbHwg8fE2WnMuzPTY5Gki8ZIbEoUf
	 5gz1A/YCpkx2IZlrRvZO+eS+Bg4pcIGOkG+6llDPcD3Cnhv47z+aXs1NSTD7mYoBRfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=+fBuRZcWGzRPM/50rLYkrB48nG//CMLhVV1/FT5gOaU=;
	b=wcGI1X45AU+7L7Tkq5pG7EP7PnzLDqKC7wRfAbGhWQCFZyxEzXDeeQWAV6UEeRS+PXIq
	 /dzKgIBNLRwptCl1DGn1G4E9WnMDfF8mbFFplAq1ZRluu1vrlzDUnOSSpR156K91LVfiT
	 Ru2qO1n/NsXn11QO/x/vGOOVxiMfggFwtihfdnGVRaptsoXFsKZsA2Wr17dpHX5kDqviv
	 um6oj1ni65AtaL/w4y+aZjP0UURAShAkHGSjzbz6XYSMjLV026gkrXXuXapPKGlybL6LJ
	 dVn29j/32/ijKDlVcHZmeuvfR5FiZ/x2VlcxrCRVsWel8NGeK/VOyfTIV3sh74zXx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huMiHXIY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE17F606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huMiHXIY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB8F41F000E8;
	Thu, 17 Dec 2026 18:22:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531777;
	bh=+fBuRZcWGzRPM/50rLYkrB48nG//CMLhVV1/FT5gOaU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=huMiHXIYQt4b7dAL77cYV16PgcZetf5/zNRSkCIlGdrwkJYbEbquu1dHHYv6xhKKb
	 S++Fn8uRNNaa9m3yizeKDVc2A7hYALRxyFYq5USLPR3rZ2MAVKrr5/gES9dPLSn7mQ
	 Vtnq964cGD2lSV5YCC+UFenDPSg1PG7LKw6exMnZGbcinHVQjk1v8iUHcStMLoIBBI
	 cYBe0OaiIsxkLRuZg8jHCcuH8bJcniybMIcbMBjLxDQ9SOflbyCNG3OLtkXunqtfW4
	 62ujs+TO+IWP5bNBD9yZ1+PVZorphg1qVU/CgtNqmVraGzR0oCTtH8vG1WH8s6cYcm
	 HP/4fyz/xuKmA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Thu, 17 Dec 2026 13:22:55 -0500
Message-ID: <20261217182241.3444333-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121655-unending-fall-c473@gregkh>
References: <2026121655-unending-fall-c473@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Anandu Krishnan E <anandu.e@oss.qualcomm.com>

[ Upstream commit e8ac43ce9e5e4e700ae6ecb627c631ae44a0f0e2 ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/fastrpc.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 06413557e6c3f..26862fd30209f 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -488,18 +488,12 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
 static void fastrpc_user_free(struct kref *ref)
 {
 	struct fastrpc_user *fl = container_of(ref, struct fastrpc_user, refcount);
-	struct fastrpc_invoke_ctx *ctx, *n;
 	struct fastrpc_map *map, *m;
 	struct fastrpc_buf *buf, *b;
 
 	if (fl->init_mem)
 		fastrpc_buf_free(fl->init_mem);
 
-	list_for_each_entry_safe(ctx, n, &fl->pending, node) {
-		list_del(&ctx->node);
-		fastrpc_context_put(ctx);
-	}
-
 	list_for_each_entry_safe(map, m, &fl->maps, node)
 		fastrpc_map_put(map);
 
-- 
2.53.0

