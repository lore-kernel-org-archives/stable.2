Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798460402;
	b=Y6XyDUiKPQGKSe/HnuiXiiimytzDRMSabosw36kyYc5tduLZ1jmOYZ4YhJE/+nS+tXd8
	 MSAuGgWuloXK/GBmofNc+/DzKj/7pBGpIBZqpCTd1IP3t7w0VjumxQx7izTPW3lBWAUpw
	 ZkdrI7CdiY0uPNsKjDev/2jT0CifKftR0p6zCXRVTdgjNCOwWUtE0I4MuESzUVVl+eD3M
	 M0bdSq1366A3s7DIm8pp2tEChQn2qiObyTepNrCIxQ/IQr160+r/UrPVzISoJilCtfE3i
	 6nFSkcS41MRlM4aX7GxFfg29CzOYOK6QzlIU6jBDZJMaO0ftyOmY18MYK8sT1QK45gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798460402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
	b=WcHxhUwdMPZIpqvDmMzyR/ocsuNZVaORARMC51em7lK6MDDOLMRNPgPOp1sDDXnbOUTJ
	 KwPNPxX8Gmh2LBw3v7jKUZtm6v2casK7f8h1QltHi60EPEVQ2jMByASYnVUsEG8ksB2Xn
	 YDO01sYjiMXwVPbj6gjRnGiZlhIxRQ3gUe9RlmwoFi6Nru/7aupvlW0MprNcialDDR0tU
	 jHKAWvF4LjZDcYgaM/l4MC4OGE9V+OXT0+g8/wFWTr9wQN+y+nIRHTe05JqSMW3Ce9oxm
	 7onNX239nCOqR70YXOc/NqcSK7dD+PMWaLF772VCe89bIOV9PIv2aWGash6FkxFTGcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="c6w6/r2W";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70837606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70837606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c6w6/r2W
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b6a65227so2088868a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:20:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798460402; x=1799065202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
        b=c6w6/r2WE9U+DNFmDq3hry/jWcGKlX6XpJXtpFiouZpQWKQjur5NJHOz9qoPtn4Rff
         kjdcCG5cA9IFJWlzlap1gTCMNyVWTQToBKSZrZpTZcZ+ErifxPg0QzmNj6fk5dd2aYa8
         /137Su/gLfwl8nBxTm1DvotdMLQWrGZJ1AtkoxqDfXt2WG2NPo43XefuqzaUWQdAuMFE
         9A7S4UBsqmnTMZw/8m0M/TOMjV9NqKDcN6/PEMT+Le+mc8GDHEOSKa6Po3tDwdMZYaTq
         IpmwNBgB8Dutz1uLz5pHCbLbMkTySz/na/f5KALDe/e9YwiqW8SkDT02Q9eKirCmIH0N
         ce6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460402; x=1799065202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DIDlOa+OXrELNBKwVb8lwimnFrAbGgjrAFIPepjwtQM=;
        b=Aqefgb0O6AfwS6xvzciPBHP6etbNCkVEfN1DZWqYPLkee/SIm8xCNpIK/LbzG+/wmR
         BKpiFKIRTIHjwyXWoNeMzeGLch9X0tTJ0OazwA+iXMPQou686PmzqHL/qpOMyVfo4vjP
         a2ZBZBy9ZsgvyNlYjZKevE9MNfs60hBV5pmdKGqXF8jrWXbeQTJahauKE2l5Sjurr8gx
         ghu08nR9T3va1V7Ysyg9ufAlLWTOwuv0A/mr1KBFc6ltZ1NXwMYgSz8fdxUD3KwQeezQ
         kB8/OfQIqahFqnkqeHqsVzCIep0OKd6v6YsjzB1eIi1WTDyY8ZM2zHSutHl7gZTMZcOI
         ZcZQ==
X-Forwarded-Encrypted: i=1; AL+hErFsS2XyNFtifep+In7Ge2SCUMo1cGzalIdVTq9M8J9v9SUj46UKpWSET+fidqXxvTQHFFCGIJY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFM8qS0qBQNj9xi6cnRTGz+aYbew3IVQrmqizWTYUsrdPmREJWL
	XxJv2I5LO54BN5F2bM8/3HZ1Napg407kSoTpVrapRLYfwoqPv7SemXKv
X-Gm-Gg: AZFdTZfCYJ6kkgb5ZiEiS+Rqb8X+A47bl7+JvNgOSl6pj+yeqewhcZT3FkDkqQ1ibqK
	gj+kKV4SqNq9Y5P0EzLf+OCe72s1PqOj58dPbRV8/VxgwQ7zSv8nnD3mdZ3t17hXjhyFyksQ9ga
	ibIOsvHuf1gc4w3D5aQ1k7gWc3f6RrnB5G9vrFWT9lyrBuDwq/uIVxU5MFwjyUm4jshFPgxuU8T
	8+pk6m0HJfiDAyI5VJ7BgthfM7j9WAN6q7eMGSzkrkcs1A+BrLxY5Q183qSnBqiyJsbnctJKHh+
	NcChpT4nz4/U75CwYCb6hpWqC7d+pivIMJj5rKCRaFOIm5qIRyqyiF5HOdlW4gS1O6uDpjZP1Ie
	9IVqCCnU7t5+LNKUQU0wHGRF/oJyxFSZfcKieNcPs9xFPJULbQsZPdrhGty9nWX/F7qL+a1R0Yr
	JnrO7V8Yb9FqYXRV7oTcRg8INsiW5lvWMlTkDHpsAd/SIkGgug+TuGBIY9g9bTDnd12303krGXN
	yeUWyxmARSvzCpQzFBXAOOmnoGXq4DFq7sYpyTki+KXhKbWGqpJx1YsWKBOrrqIcXE7aAbnFZwN
	oqaINMtm+s+5u2qe4PxDZ5Ednrm4sAV4YO3UoM+pmDIBv0PAh2W8CPb4Q0qvNDSIMA==
X-Received: by 2002:a17:90b:51c3:b0:3bb:9904:9a5a with SMTP id 98e67ed59e1d1-3bbbaf8ed88mr15154422a91.4.1798460401689;
        Mon, 28 Dec 2026 04:20:01 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm23394344a91.4.2026.12.28.04.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 04:20:01 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
	Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
	Stanislav Fomichev <sdf@fomichev.me>
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Mon, 28 Dec 2026 21:19:24 +0900
Message-ID: <20261228121924.1200-1-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

xsk_skb_metadata() stores the kernel address of the completion timestamp
field in skb_shinfo(skb)->xsk_meta, which is in a union with hwtstamps.
That is fine while the skb belongs to the sender. But a packet sent over a
virtual device such as veth is received with the same shared info, and
clones for packet sockets share it as well. A socket with
SOF_TIMESTAMPING_RAW_HARDWARE then gets the address as the hardware
timestamp of the packet:

  hardware timestamp -47801047.176400072 is address 0xff562d33803000c8

An unprivileged user can do this in a user and network namespace. It tells
them where the kernel maps the umem, that is memory whose content they
control.

Keep the pointer in struct xsk_addrs, which the skb destructor already
uses, and allocate that struct if a timestamp was requested. The hwtstamps
field then stays zero.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64 with single
and multi-buffer packets, with and without KASAN.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The reproducer is not posted here, I send it to the maintainers separately.

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

 include/linux/skbuff.h |  5 +---
 net/xdp/xsk.c          | 55 +++++++++++++++++++++++++++++-------------
 2 files changed, 39 insertions(+), 21 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index c609cafc7a1..2f1338ec2bb 100644
--- a/include/linux/skbuff.h
+++ b/include/linux/skbuff.h
@@ -613,10 +613,7 @@ struct skb_shared_info {
 	/* Warning: this field is not always filled in (UFO)! */
 	unsigned short	gso_segs;
 	struct sk_buff	*frag_list;
-	union {
-		struct skb_shared_hwtstamps hwtstamps;
-		struct xsk_tx_metadata_compl xsk_meta;
-	};
+	struct skb_shared_hwtstamps hwtstamps;
 	unsigned int	gso_type;
 	u32		tskey;
 
diff --git a/net/xdp/xsk.c b/net/xdp/xsk.c
index 0318e02e8e0..cee2518b1c8 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -49,6 +49,7 @@
 
 struct xsk_addrs {
 	u32 num_descs;
+	__u64 *tx_timestamp;
 	u64 addrs[MAX_SKB_FRAGS + 1];
 };
 
@@ -834,18 +835,35 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 	return xsk_addr;
 }
 
-static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
+static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr,
+				       __u64 *tx_timestamp)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
+	struct xsk_addrs *xsk_addr;
+
+	if (IS_ENABLED(CONFIG_64BIT) && !tx_timestamp) {
 		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
 		return 0;
 	}
 
-	if (unlikely(!__xsk_addrs_alloc(skb, addr)))
+	xsk_addr = __xsk_addrs_alloc(skb, addr);
+	if (unlikely(!xsk_addr))
 		return -ENOMEM;
+
+	xsk_addr->tx_timestamp = tx_timestamp;
 	return 0;
 }
 
+static __u64 *xsk_skb_destructor_get_tx_timestamp(struct sk_buff *skb)
+{
+	struct xsk_addrs *xsk_addr;
+
+	if (xsk_skb_destructor_is_addr(skb))
+		return NULL;
+
+	xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
+	return xsk_addr->tx_timestamp;
+}
+
 static void xsk_inc_num_desc(struct sk_buff *skb)
 {
 	struct xsk_addrs *xsk_addr;
@@ -921,11 +939,11 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
 INDIRECT_CALLABLE_SCOPE
 void xsk_destruct_skb(struct sk_buff *skb)
 {
-	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
+	__u64 *tx_timestamp = xsk_skb_destructor_get_tx_timestamp(skb);
 
-	if (compl->tx_timestamp) {
+	if (tx_timestamp) {
 		/* sw completion timestamp, not a real one */
-		*compl->tx_timestamp = ktime_get_tai_fast_ns();
+		*tx_timestamp = ktime_get_tai_fast_ns();
 	}
 
 	xsk_cq_submit_addr_locked(xdp_sk(skb->sk)->pool, skb);
@@ -933,13 +951,13 @@ void xsk_destruct_skb(struct sk_buff *skb)
 }
 
 static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
-			     u64 addr)
+			     u64 addr, __u64 *tx_timestamp)
 {
 	int err;
 
 	skb_reset_network_header(skb);
 
-	err = xsk_skb_destructor_set_addr(skb, addr);
+	err = xsk_skb_destructor_set_addr(skb, addr, tx_timestamp);
 	if (unlikely(err))
 		return err;
 
@@ -979,7 +997,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, __u64 **tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -1008,9 +1026,8 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	if (flags & XDP_TXMD_FLAGS_TIMESTAMP)
+		*tx_timestamp = &meta->completion.tx_timestamp;
 
 	return 0;
 }
@@ -1090,7 +1107,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      __u64 **tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1112,7 +1130,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1170,10 +1189,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 {
 	struct net_device *dev = xs->dev;
 	struct sk_buff *skb = xs->skb;
+	__u64 *tx_timestamp = NULL;
 	int err;
 
 	if (dev->priv_flags & IFF_TX_SKB_NO_LINEAR) {
-		skb = xsk_build_skb_zerocopy(xs, desc);
+		skb = xsk_build_skb_zerocopy(xs, desc, &tx_timestamp);
 		if (IS_ERR(skb)) {
 			err = PTR_ERR(skb);
 			skb = NULL;
@@ -1202,7 +1222,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1241,7 +1262,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

