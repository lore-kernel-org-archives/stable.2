Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531964;
	b=IRqEERFeWEkLMAb4yGyEVuYpSnJ2G1weKjHMPsFAiouEiQMeMdEpLQAdhUmvqfPl8o42
	 5R6ovOkE225gtTY4g2lrjpJ1asJNAZyS0RDsUbh1JCuKEVrXGzYuTX5L36KdlfOm3ryqL
	 lu4+p/Zq/IFF7SCtojmhJY4yL1XlSqe30jsm/b3FcvCqlz0zhkqubNGSLo+dqoC4+jVjE
	 edShPybI2xYwdYcdHfOv+Dd7r+uv8ueB/iuam0rFEPXXUDLLJ2MbrOUDBxX6Jbe728eaw
	 O7YxzxhYEVUvKKr51nJpm8kWYAX7/2uhh4x993KMelnDB1M7T7dtgSZlsTuLi0RjtJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531964;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zcj1S84zON7RcMrdvJ8eA3D9x/xOx2vFt2dLJkR6TCY=;
	b=rlPaAMxdBATuJwC+nCZEV2wbK8Nk9Wz6E1Ud/7jV4wxh/sugHdh+PJUY+1Q/tWUmKi3n
	 2WPpoggIz3hXUmN076etDpS6m7hNsg4XfxzlsmCE0RtrNPWGqw0Usx3HjU8qUFfgqNIDV
	 UWXLRns5QIFQ74r/mrknQaFpLZx02IeR/pFI+xR2oW3M1i6qtGA6Gd5FevZ255H5OSTvj
	 HQiZj+xc0GWo89dwofm70sKE/kO5HsU6FSWk2aNyDAuAZzjtxJR+9WUpRk06xseSMbzB8
	 hW39fsXu5apDhTP3QU8BikypaREeo8LcKiC/Y0RAWa/95BMTyI8x81G8P4D/LZa8OLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5FMeC0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7182606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:26:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i5FMeC0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC1DE1F000D9;
	Thu, 17 Dec 2026 18:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531964;
	bh=zcj1S84zON7RcMrdvJ8eA3D9x/xOx2vFt2dLJkR6TCY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i5FMeC0zomFroBKCWqSH32ckiHgfpEoNslFg9KvLH5EAaY0FWHcJT8EiVciRpofaI
	 N7Prgq+g6EZZiDfBBpQejaBh/ucJJ3rKG9xboARwg9WIOfFo+bDymwIpr8Ucao2t2r
	 hvYWQ1W0deM8UqNb8vYAnFbi69cqhnnOac45zk9dDlFQXyY7BgCbQQtDItJhgFfU2j
	 WdVEZKUrD/gjoFxqk72MaBsVvaagl/pXcPN2AOUpQkM2TkwMSa8oiuu+8+1XnqDFZo
	 wwGOrUGdSuCSfK4S13AE2iF+8a6GLH4pyBxW8L4bFhrcVTQutVJPeAm/CNqXtED/XD
	 3K771UgzEwoBw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Thu, 17 Dec 2026 13:26:02 -0500
Message-ID: <20261217182540.3462346-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121655-cranberry-baked-2460@gregkh>
References: <2026121655-cranberry-baked-2460@gregkh>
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
index 5e65d501152d7..01839d2eb1f8e 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -491,18 +491,12 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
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

