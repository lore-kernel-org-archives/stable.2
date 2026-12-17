Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532360;
	b=3/f8dSAoIsGzkU0Q4fbev9L1qyoC8Q/DtGWkKqE98GZCTUZ0f1twdP/X/sGnly7yqbsR
	 RzKH67f8DMYrq1JF6DdyQDF7V+ufszyAyET4C5Qi44xuXPtaS23hyVpkyezF6vAA6K39W
	 e1FzznhqyxDOUS4vrrFcpY0I5YeMx+eQL/tOxp0MI6ubC5yuAcmVqcWomci/2TM3rWdzo
	 05ndnQehq+1HzFgLBMAUF88BtQaAHOGM1/qAbBiThvR+r9pE+kwO6SRuPY9ar9C/N9aU5
	 4d1QeRMB/h+pD7YJrMDe9Ry/1kQkTrmE/ex0onRLGSZZxCZO0HMz2bQU/lASG3O53GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=asi6ELz1SH5nSdlsYi8wf+Ll4vHhYV9B5n1/CsC2s8c=;
	b=ZwPu7f5lp8eyge3XriEbIHoRDQFhjy9V5jWJpNuKzUHOx84jg0V2vuJ2YETkxgAp2arm
	 99qZ8fIHuRe50gAp0mfSAHcZ7F+5Fgl55T6lF27G9t5Ncom0WKYWGcUoVq9r3Q++vcLdi
	 xLbHyS0ShZG6diCeHuk9T7udY18qR3t9vUSnKyZto5yd5PAyCqX4FKyYDiu2Ssadv2s0g
	 c8X0XW5n5N7i2/RaRLmQWk7cSzSRS7K+P5xlSAjqYi8zjZkWBbXQcwek78phrv82Dw8jw
	 L7wkosxyHpmyGLygP63QroZ6n8HaLmvRL3SqXCr402Zx0GDJlVs10MxO1K7t+rEcfYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb3qjFFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97A7F606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:32:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nb3qjFFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE201F000D9;
	Thu, 17 Dec 2026 18:32:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532360;
	bh=asi6ELz1SH5nSdlsYi8wf+Ll4vHhYV9B5n1/CsC2s8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nb3qjFFEYfPM2AXkaNL1ZJUMMxAQDDDRqi4nyg6/H8jWXmlfwJrBuZhzrqyw8nY8a
	 Ygmaqa20wcoWWlsF81EtoC8fr7uxbfPyreAawbEeUfbZLv5vOwXnW1sGpXeF4pvMZg
	 FblUdDpmkdmBpCr5cHvjvqRfkzMmZ/6eO38N4LCQSeENlQtfrMWj6SkQ3VKpS+uZ5O
	 qTdG+7UQYRyKMpWsjhSVsH6NmSmljsLSGcko8katl9xYae7xBHzLrC+OrjVoTgKuE3
	 ohNNIvacbW+a6nh5WuKPDSWgbo8PVQV0uwKeVrQf98+o1qd+wHg1QxYfcfCuMI6fuG
	 lCJxife/HaFsQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	Srinivas Kandagatla <srini@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] misc: fastrpc: remove dead context drain in fastrpc_user_free()
Date: Thu, 17 Dec 2026 13:32:38 -0500
Message-ID: <20261217183223.3519948-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121657-drained-handstand-960d@gregkh>
References: <2026121657-drained-handstand-960d@gregkh>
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
index 777511d597008..eb135553814fc 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -445,18 +445,12 @@ static void fastrpc_context_put(struct fastrpc_invoke_ctx *ctx);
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

