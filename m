Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798583151;
	b=EoaFio+gYYJyx3SB4hRBfs3bPSlwt1rnt5bbRt3KRB+ZUDhOF/+xuJG7pxxkgkWpX9Q5
	 szAtjRouwRo2w5IcvCH0vd9T/XuK9AB6D/tkdc+rw7vX/WrTp4s5PVpeANjBsEY5tKH5T
	 fSMQP8zwSe/mq6mdqnjrKW9XXMAia23Zt2ms1fhAg9ovs7StOBPKlyoKXBNibgIDGhsCP
	 OEPR6Uf5jZpo4q1ncL/tV4l6Jbx0wr8ot6il8sVdl2tu91vanRZ7TxYAFhSFWgOlNbZv8
	 3567miwZtW9WbHFtsh0S+H/H2tZsosYBF0ONe6619m5Gurspcwa1ZL6I9CcAdjipPpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798583151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
	b=UBOPFhrJSLwZshbc3SpvoQOHXBi1xfoM03DIqMek3wfQ4Y/UllZnxWK0yM6dLPKEhaWT
	 UK7W6Q3/fWfJ/XSmKzbafmM36VzQo6aGFbzssjPiUJEqOsE3alx1ttRtgw/Uzo5Vm+rFi
	 xVD3ea+gwKQmpMcDoG0jlP0KMGfI5vCGQrro2U3dLadBwRiz4auyDC31Z2rM7BRFZh0OI
	 KrAHaonmbNE392AoyQO6/awkdMzsDltanA0YMyzeVC93wrnzj4ntHyOmZUSoHu8ZnyY+H
	 KWSAZnjFs3bLjtkXVwfga2c+zyJUH7Xo8GDwCB1cjyuCw2brdeNVVO5uhPRbhB/RDJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gomEqPuj;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE335606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 22:25:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE335606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gomEqPuj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso43958405e9.1
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798583149; x=1799187949; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=gomEqPujIdYYa95j/U2VTnWNJ/hlafW0T/k9UOVJNUYTtxfilsKV9PgS4AqBBRPEMa
         vaNRYGL4RlEqrNd+J4BaQJqW7cG/22+jaIs27q56zz5Z2x5oKWis+mMp3PRd3XnAkfSE
         ku/GfrxdD41T1H4lv+jZFAcX9oy2cENpNu/Gz1l8GJ2Tzv8hMVTUgIvKawODccIqvUNY
         TEfyNVEAILzbmMFUxk338wAf4kqVjhDZUwxNSjo7sN+LgijBtE0CdQRVoCuUO1cjT9Ek
         N/yOB+3awcOFk4nasUkEKI02gcdVOcKkUw6LAsmQceIHtjff9cEBN5mBF4kDHLDoS8Hr
         zczA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798583149; x=1799187949;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cKUMMRLK7n29A7Y+TWVwtlzhkOl0ytz/P9OLS6L7RvU=;
        b=zEoZWEDh12naac+RQSmZ8V//e1q7lmNB0J3FJaCXlChcnlxmvFndnn3QqgSR1IzdKC
         fJ0bFvErg8G8zqB8FhtQYRfL97TAoEbV/TwtM6XmLulcj004Zek385ZTpNs6ZkofpE5Q
         hL50IG+lygb55GFjr3AFvlEbldjMRuAMoTkLv6IrdgNoe9Dvy0dw+apkXKWEOylCzU7b
         jMjDNK73/GmvvuFKG8P0B31NTmXHyNosmDsk3hQrgtK4lZ8b2TsnWSNEYQz6wM0t7/wb
         F7WY2T4/kM/J0V8hZUs9ovNjFMqf4s2q2GBxVv+BVHoiKEhy8WrMlOafappYzhZU4RvU
         HxLg==
X-Forwarded-Encrypted: i=1; AL+hErG1T+/ElJp2Rx2c7LN0LSAf1eBav+SnuBzWxbrxVEreZNb2SMAoOIKN16CD7/5D08sD9WjbeKQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwiOVT/Q1mXD78DkHqOkrugOhEaOq4nOjumjujPpixKCVki+Ct
	gRa0vwoAoKHZI/pvlfo+zXN+wF3dRZ1RmwmJla4dnPS2xMfRALGwpWa+
X-Gm-Gg: AZFdTZfZsW116ikNxpGkd/vZrH0LNfRWB0Mo8BYRHbTrErosk6DTX3Q6VFgOA59TKGp
	nF2XwDle3az1BgS2+C6R10TlaRBjOYz25HtM8rQT+ls9jZeZyZIIpWBytiedwVb0E0/14YRXANG
	7cje+p40fz1L3m4lpbUpW91NjbJ7oTsrom1Jq7f1sbxcL/cQ9LEjyDBbmYEU1xhdFZtLBjXnGmA
	ep1dVndBFb0qtFjVpSrVUVq014BwdMsoIh2wfrQYl1IXG7d0u7Hw3xAcjFPT8GChcCvo3ARjZbW
	+9KSISEhvuv+rI/BwJx1FL5KZ5/54Xy9vOkOYvhLuNCXD9zC92DD4593zFfpFEyv6i6YcLA+sme
	1er5zv5jVg9XDPnShzfQxwnu8aJ3wI0siqQq/EaYyUDsFJx1Z4U1SquhF3c0mkLbeXIQbeVEWDn
	VgZPlrjrBaf7U+1dJaEeM0EobfXPiv+h820LBNA0wq9hc5XuiH4dkBHflRmGyi5/OhHURo6X1Rb
	Z4ravBfBOcpK2Nr7qXQ4Rr033Yh+QU358jzG2kDDM2w2CCcWfSqPKYQH03AV57YAwbUA9CEEO63
	xCBNbJg8asV/i/V6AMi+rzA7E1HhO57pDP9801sDShLJY01L3EaVZYOBkgzlJJmyyUBGFI4ozKE
	5qkFWp4f6jnxbkikOrVZHCb6/Eyyi0yUOtoA=
X-Received: by 2002:a05:600c:34d6:b0:4bd:b775:74e8 with SMTP id 5b1f17b1804b1-4bdcf8bec9bmr385580735e9.12.1798583148971;
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
Received: from dohko.chello.ie (188-141-5-72.dynamic.upc.ie. [188.141.5.72])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm695122625e9.11.2026.12.29.14.25.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:25:48 -0800 (PST)
From: David Carlier <devnexen@gmail.com>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	willemb@google.com,
	steffen.klassert@secunet.com,
	herbert@gondor.apana.org.au,
	ipsec@lists.linux.dev,
	David Carlier <devnexen@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: dst: release the child of an xfrm queueing bundle
Date: Tue, 29 Dec 2026 22:25:45 +0000
Message-ID: <20261229222545.1239716-1-devnexen@gmail.com>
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
v2: resubmitted as is, at Jakub's request. No code or commit message change.
v1 thread: https://lore.kernel.org/netdev/willemb.26ccdb186d41b@google.com/

Found with an LLM-assisted code audit, then confirmed by reading the code
and reproducing it in a VM.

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

