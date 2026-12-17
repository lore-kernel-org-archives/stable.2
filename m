Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532189;
	b=Tomd48rLCaAnqJsXEZHZeOC9G2ii6J7/UQ25ll4whp0SuIhF1oj1zJ3CiEZLqYv6Mc0D
	 D5aFCpeuUbQpAzWBFawxdLJFYlEcArSjdoeZ9szEC6OCzrVwgPNBHXlSp09sMxby2QFic
	 UepGEsG4Pcc7vy6uMdXMpJkDb/qbI2qtJrQrnmD2t9afnq1isg4FWkcTo5OFoyctrv3st
	 E0XmC6+CouPfZdF5/ngDw1Kc//NgdZP7Ifyx7xmGz9ElzwowspHoxcw+Ig+wn/bCkK1OX
	 Cu6XMNxBYsgnEXqv1o8bRfj1IEM1+/ApN98pfscTFyBNbdV+odkJspvMRwkEoNsjcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532189;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e06wHQqAZkoE37evKrm+Txjz4cV8907MSLwoevPFQtc=;
	b=ChqvHcxYvLDj3NWIRzqlSwTc49/4vuGhQd4h0/ym2G5AdxFbHWcjkZ/1HgTvvgRIKRDI
	 gyNzPKaceI07snfcaTX2utK1w2oYPtmg7O6yHWMykuHSfCJ9VKF/pXGWmjkx5+BqnSenO
	 lEpQcBXNFT+u5qKFrpCl3Xl7t8gyMobTw7SfZ4qK6Clbw/cFSsb+CudoKZAzPIl5lVEme
	 +nchoQgpIyAeWjet0nfZ0cVSqBj/bIL/42YP9hUnNPvLZbCDix9sxBgVYa8sOah8Pw+N7
	 Ket20mBGAbHIBKmV7nS1v6HfxkkFvRa4Xk6Cpd+F9l0KbqazHQfndLOupoJeex4ma0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbv8Np7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DB46606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:29:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vbv8Np7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE561F000DE;
	Thu, 17 Dec 2026 18:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532188;
	bh=e06wHQqAZkoE37evKrm+Txjz4cV8907MSLwoevPFQtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vbv8Np7ytm5VNkljohPcCASfo2UIC4RwANHIS3DLERAgAqoGM2shdzaatzrXdE8jK
	 2noqZTn+ffxoXwqVmLOZWYmS/W+SWPXcWo1LtA9927zwfQ7LFXiZmk6PitbBKyevRL
	 SwyMdsBfIDCkLEauwffp7wX20729qwSzqFCYxosDloZdkzZwEztDUxrxNAhiySbYSo
	 tC4N9X4NnVwORYDxfbNkXXsz3J6x0owfuCFh54368wzgFgej8kvoq+NzSMgtBJ8U1G
	 IO2SYiwpuqoi8dgQTex7YhuHgKEGTD/wXD7RUpsHkWIqWYNq7yfPLseBzG65AwhYOS
	 ZgvTb7EX4NZNA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Thu, 17 Dec 2026 13:29:46 -0500
Message-ID: <20261217182923.3484470-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121656-dismay-hypnotism-aac8@gregkh>
References: <2026121656-dismay-hypnotism-aac8@gregkh>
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
index 8a6d320276ba5..890a2f5714bc5 100644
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

