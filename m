Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797578771;
	b=fw72cvJHdISieEj0+ggYyiDhebPdP5r8FpvIqrl28AeM4929RkZ+EyV2E7uECkHuJzNc
	 g6lva7amL9nstUxkiRmYK5ENA4GHVqYIOfcxCQzZ5FLiC5Q4TTYNARn0CaTvijwKnF2vh
	 0Jb+cQy+kbTCHftny2FJPmQnFP2TMRRbVc7x3AM7kSFk14Z7hbb7HvxVQj6REsiF3gmX7
	 swlkVW+gkM84xykDHexBrSCktIZZgmQWS3EoO5Obr601kLcWoDssumBo2vtKO421uFdAN
	 xDrdfkHVIX49iCd+dP2UZbxH/N+pib7ul3t8ptvj8gTQLM5F+Tw2Syp6II05chPAoNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797578771;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
	b=UjW1+Ic+r44NX7l03rkQ4e+VUrM2uO4nRxa4pVbYt8qPBv12qVg4NW9rCuT5kJvDCdkq
	 N2jVlLY4E9JzBTp6BuwmOSrEjLP2FQVPuR6e7mrlT3l2nmXLYBIy/qLiseExW9QLPr3Ak
	 hOkCthzPKX2W09yRtqy28y/NuCUwzkoDk57zMnoy+qBWd1+b7Zr9GxVcK6BSIeCK4tfAM
	 Ok0VZ32g0gzVT3rBqxI072HlYwpQNak+MukMSmf5sDtaRZbxmf5pqVnNdavccJ8P+t66p
	 ICOha99GU1eLx6uB2knvT5EAW19WUBQZDgcN6eXL3bMz1HgNbOS6d8MmXlmIVb3lqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSSNhky+;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCEE5606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 07:26:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCEE5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LSSNhky+
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8c5f3c53so11176295e9.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797578769; x=1798183569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=LSSNhky++Zulgzo59LGRDJgIo2T2rPfU4C3+xRrlxIjYkZqpuhEyQ/Cp0yI7UjGCp8
         TLX2AseJmz84w7ZHMZv9dU+jEhmPEGvKKhRF2UI6h0Crm+YWmYTlVoqwPZHveTvyBi3b
         UUlAd6nESkB812wVABJrJ+uT/oEA+7nQb7jtjauafc+iXVBKFqvPyrf/05qtwpVvQeC/
         J9SmZrEIhatLqEbgVRIEeLHE2kG5cwN6DqhJsuL/uxClRTs3P6FHbFqN9eqMTE3P2Zi6
         Wrm96pWmhxA090fG8PRWiWnVOij1RDjAYak1hW4ILaXOVr3+Tk9LMxKCKMh+SWjFKWIy
         kM7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797578769; x=1798183569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zcRJiu8HZeKluI5a8zQPUbcxdP5I4vUsQ85tn0Og6XI=;
        b=RusxCkGYXLZBKjx2oFV/JQ0Klmly6VvPEajTOe71ACHKF6RWHgCiBZzIMVSG5+QO9x
         U48DwAY/Owx+8DLM8Kb4tSLt+o44wKCdByiLwFkyGUB2r0zPXz0MwO6Az3gg6dKEDrZt
         ltfPrL0sFGtkNSy8s4rn0t27vvv825nJ77FQVh4CsyfkmJWIB2/muCg+NsMAwI4Z3ZAE
         pJ61KpWMFPEDXHdICCmlNFtN5WLxeSBO03kBPGu5ENrfV+vF9fGXDJ1+gX84vSTYlVfZ
         GE7GMWWdB1wIb5mkAINcnae9fNC747+kMyRbA756/KT5+BvCcs/cHlhRvhaAvZTSOjUh
         W6Pw==
X-Forwarded-Encrypted: i=1; AL+hErE6cwt8qnmSveK3hTcfQQoY4mYz30ziEOTugpKWgdBmeDyn9gpUaESg5jaLVJPgkSznRDxTG5c=@vger.kernel.org
X-Gm-Message-State: AB4q+uG/iIwDVjerGiUZkDJ9/vT5NtZN7kDYtBlO9vXN61zqXTp1evhG
	mJHQrRMlVbioNl1BEKIEJsVJwAth74jwLHDofgjwuE1rV+SwIp3Do0J0FT2xOw==
X-Gm-Gg: AZFdTZeTvBPaEZ/mxM5+iByq2o07bpLu3/cw5gxptVEMCqtUCRcqSlI2So8Qt4iu99u
	WfBDnDqgIaDBe2z/zYVnFU/isDR7bhzJKKUl3pMb6eiEUHtZ3xsQxeqtCP6RcL61YIu4IPDMhQW
	0OGvr+ztq/TqDHby5N5lPov8L3EwwOTNaeGlValmlhHmRJ7LxqeQbJ+Jf3qoJtemz4WMLH63jSC
	6d4FPesWcHCiuxTgQmWYHoqM98frK0UAm56wg6AliR0aPz2xlyOUJWHYGxff+v3DrIRbjtwnUqA
	JHPQI4IGR8KPZLa89gpYH6J/qdOG5gekXeftr+m0VYWGnRYkuRaOo3QRHlFaJN6Sjy65L2xwN2a
	zwLFoCj+tFI5rtYkdb8KGZDncgxRGh4Nknn7jHL+w45UT30AFYrPYvUi2P6HjYQB3qkavWhVicS
	iP0svfNhNtGvNu+1icF/vW5Ao4evTMkfzDjPSQZiPtLy2otsQYCJSTsVad0J+uIS5yy3lvTWaKZ
	pYf2iLNhEH553f1RELFJTEYZQyufdRf64B/og6Ktli4AzNgfq0B6u2HCzjdvNklb1Sug65HwdJm
	WKiHQ3t27hrzRqGw4ml8IXKob/sZ9lGg0sbPuTabjv9gh5wpNt1C1waYYcWu94CkFmRzPpsVWc3
	u7ssDUNs+M/lP3tYIS7h992GN0jcvKcLRrR1ynAdncyLDdTglpLYkKv4d
X-Received: by 2002:a05:600c:828a:b0:4bd:8156:d080 with SMTP id 5b1f17b1804b1-4bd9e0b122cmr66250915e9.7.1797578768775;
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm340067595e9.2.2026.12.17.23.26.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:26:08 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] net: dst: release the child of an xfrm queueing bundle
Date: Fri, 18 Dec 2026 07:26:05 +0000
Message-ID: <20261218072605.64955-1-devnexen@gmail.com>
X-Mailer: git-send-email 2.55.0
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

xfrm_create_dummy_bundle() holds the original route twice, as
xdst->route and as the bundle child. dst_destroy() only releases the
child when dst->xfrm is set, but a queueing bundle has no xfrm state
and is marked with DST_XFRM_QUEUE instead, so that reference is leaked
for every queueing bundle.

Use xfrm_dst_child(), which already handles both cases.

Reproduced in a VM with net.core.xfrm_larval_drop=0 and an output
policy without states, sending 20000 UDP datagrams to a multicast
address so that each lookup gets its own route. Objects left in the
rtable slab cache afterwards:

  before the patch: 20000, still there after the netns is gone
  after the patch:    101 (the packets held in the policy queue),
                        0 once the queue is purged

Fixes: b6ca8bd5a919 ("xfrm: Move child route linkage into xfrm_dst.")
Cc: stable@vger.kernel.org
Signed-off-by: David Carlier <devnexen@gmail.com>
---
 net/core/dst.c | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/net/core/dst.c b/net/core/dst.c
index a1b58850d56f..6f0fd7f4ce2f 100644
--- a/net/core/dst.c
+++ b/net/core/dst.c
@@ -99,17 +99,10 @@ EXPORT_SYMBOL(dst_alloc);
 
 static void dst_destroy(struct dst_entry *dst)
 {
-	struct dst_entry *child = NULL;
+	struct dst_entry *child = xfrm_dst_child(dst);
 
 	smp_rmb();
 
-#ifdef CONFIG_XFRM
-	if (dst->xfrm) {
-		struct xfrm_dst *xdst = (struct xfrm_dst *) dst;
-
-		child = xdst->child;
-	}
-#endif
 	if (dst->ops->destroy)
 		dst->ops->destroy(dst);
 	netdev_put(dst->dev, &dst->dev_tracker);
-- 
2.55.0

