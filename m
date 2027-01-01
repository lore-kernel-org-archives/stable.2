Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798766562;
	b=KIFQx4bBG1OhljsK/ynTohIlCfPkC2N5rzqYqy7Zs4lt4r5RBTQWKQExsEVZCJv0Vcvh
	 hIml18BHsCQDh8ZmfOdRgf+nOWC8UTHMdYTggbpNsdxiFerxkHKPld0eMU/AZycSwnueS
	 QvT9NqA6ka+KdLyGhjz6x7g5AKkyblB/UNxph6I2D6m2FtmL+wTUytjsuffklRBkzDm2g
	 na7MGJ12x5zZYItLbtJxlzW9FVyqUg/JlgejiURI5malnt1Yt/iJ0dMhsD7WjYMRgBONr
	 pWx4P+AyVPRct0NPC8lK7MKLPdEcY5LB/4gBp+dx4R2QXMWHfX5PiHzeJ5dSjRboMMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798766562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
	b=w416GMPUZ9wRalN/t0MdzWyPGYILujMrHzCxIzIc4CiZpwX+KUMxNHvcA/4fMVdDyL4Z
	 i/FLsOL1VIsrvjGMl91obUEgVDLqPVcrs7zlwrUn5DzuOPRolKN/JXiyRPSHL/MzDc+Nm
	 GeZQYmUrZG/Zbmt73wYDFsscg6MunwwwSg2wMlpLEGkKsMVJYGG9hPhJLoWQ6vx/8r4fS
	 CanqjVUJoHhURvWIf2Kc9JQdGJD3LBHp+Mk5/m/yhufqQnu08+XRUKEkLPLHIY/AKnomP
	 HgHsqacEaGizof5JI3DJPaR3JYvmMr92acvof8RVVMpkksDfzl4JlccyfoEJsHFQIEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5GKfUFB;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C47F606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 01:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C47F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5GKfUFB
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3645273b3a.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798766562; x=1799371362; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
        b=g5GKfUFBM3YONKmFO2wrwBsrRY8ypeGPWay+LBFdvH6DX23pEJP+W4yaSWQhF+3MNY
         AgxfoIciQVcXjHJ+K7rq1mxqtyjlOxoaac9peVmB/53lMyZeOMVeliERziO4P33swPHp
         HCA+azNh5PbWKGIAOXl3vSQw7FLdeyRkyNw41k8csQ+Uz6Hf08NT9jxk1GJNGq14pvyI
         11pyksmbbdIcV9tG1BImNWs4C7m1lr4zO/O3QmRcP8x2NURm1qiowzXnU2rsORjmL1p2
         dxFIl+tBz2KaGQTobILUYPIjeMN8j5vgZu8R9D0qjSHLFhAWA42H7ofYWqZ2IkKU0kSA
         lS1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798766562; x=1799371362;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FgRo2Tr8j5UQm59cvDzrEj8solY3Nqy85TLd0ksb4Wc=;
        b=g86+NJa/znfFmiv5kgfnFJeZp4TRZYQODEko4GlpcVHF0wWp+hTiJyaxZqTacF/BG7
         vbuHhbzsTLVFtSnAS4p/yS0ZtR0Mogf95M9BDXbGsG2a0lgusBwq3NcSyZizMfhU2c8T
         xQqFEM246bT/pbkmKfXiglR9SNTuui4Fo0zBRfi2fAG2vh8NgJysYA5Cijo2jSGBJKJy
         edcVegoPsg47DRn84o9ukSYPmXvWsEU1t1olLhySdAHR7K/HtOeRnkT4hZevJW08DHtm
         VMyQtCYjRH3zL/FpLZkQb/9GEaoVFDAL2Y6U6u+A1ZDIbnDwORueSPicq/6pzMj8SNWj
         adcg==
X-Forwarded-Encrypted: i=1; AL+hErEQjgZ5qxar6N38sIcLvMXyBYZfdWIgQsi3rFg1XLtKgFClua1CL0Ww5qz+P9PM3/4Yf+f2H2M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpvxJ424u0ETJBYo2uYiNN1cAn2upJb1yilCWjy5XWpzMi2O3L
	uM4HKBmQ+KsTOBWUWYJmyTmRN67rEcNT+5E4WAPY37LDa9kroYIyzHcB
X-Gm-Gg: AZFdTZfgOFNGSYO2UwZn8uASi/CfNGvQekRj49FJItdhngU2Y8rQNCE3Ie1++1jAicb
	TGpbIN/CTc9+Xk4Yqm4AnH1smIgCg5nS5GoVC415xnH6ytXS0egeG47x2Y4wAaA8QzDLqQrOkpU
	Qk2a1/WfJfd6GvtkBtSvPx5DhWh88O/FbjrNglUJmzMeTs1wqBNsaLJNzoRI5480hOZwhD9/WCL
	HKvkB8nAiNz2EOpDqrFrd/CmkZO4c5PC0fguVwEwFLZZNHuKqnjCmi50ZNqX5yvgBa6lMmqQHIn
	6VYXuWXbX/UtQ0dYTicDrIVU1p6O877UomcrvkOdZlSs4sBy629o4/TiaRtedIkFOrHEZEd0NHZ
	DYcYpWJM3mPTg5DkOIfONM/lzo9PwFb5P6+glhJmlHdm4ypGfgY5LOXpo5GkAqPu3j7usYiUrPb
	zfiquHlr4f5zRhkc2jQnFpSFBclZA0i9Wl7Nndv8sasWH8r1knvGEpkfFiqaFOt4V6+HKK44++7
	FYHBq4s8644NXlHH933UYEjy4eb5IyGcmyEeAUk0Q8n4km98WzxFspWpysd4vBG7fiFcpBTT08U
	IxP20Iq0K+sX32Gwi+gN+0ng+Q84N+vwgCckVAS1XZ4Arc8X9Yj7uPrJuwuP/WeEXA==
X-Received: by 2002:a05:6a00:98f:b0:8ef:f4b:c49b with SMTP id d2e1a72fcca58-8f274e27fa0mr23319286b3a.45.1798766561790;
        Thu, 31 Dec 2026 17:22:41 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628e3edsm28258512b3a.45.2026.12.31.17.22.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:22:41 -0800 (PST)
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
Subject: [PATCH net v4] xsk: don't expose the TX metadata address as a hardware timestamp
Date: Fri,  1 Jan 2027 10:22:34 +0900
Message-ID: <20270101012234.713-1-sbfmt06@gmail.com>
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

The skb destructor already knows the umem address of the packet, and the
metadata is at a fixed offset in front of it. So don't store the pointer,
but calculate it in the destructor. Packets with a requested timestamp get
their own destructor for that, so nothing else has to be stored. The
hwtstamps field then stays zero.

On 64-bit, destructor_arg holds the address itself, and its lowest bit is
a flag. An odd address loses that bit, and its timestamp would be written
one byte too low. So store such an address in struct xsk_addrs, like all
addresses on 32-bit. The completion ring then also returns it unchanged.

Fixes: 48eb03dd2630 ("xsk: Add TX timestamp and TX checksum offload support")
Cc: stable@vger.kernel.org
Acked-by: Stanislav Fomichev <sdf@fomichev.me>
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v4:
 - Add a comment about odd addresses, and the Acked-by (Stanislav Fomichev)
 - Move the note about the AI assistant below the ---. The code is the same
v3: https://lore.kernel.org/netdev/20261230183650.896-1-sbfmt06@gmail.com/
 - Use a separate destructor for packets with a timestamp, so no bit is
   needed (Stanislav Fomichev)
 - Keep only the check for odd addresses from v2
v2: https://lore.kernel.org/netdev/20261229140122.707-1-sbfmt06@gmail.com/
v1: https://lore.kernel.org/netdev/20261228121924.1200-1-sbfmt06@gmail.com/

6.18.y has the same bug, but the code around it differs, so this patch will
need a backport there.

The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU, on x86-64 over veth and virtio-net
with KASAN and with PREEMPT_RT, and on 32-bit x86 over virtio-net and e1000,
with single and multi-buffer packets, in aligned and unaligned mode.

 include/linux/skbuff.h |  5 +---
 net/xdp/xsk.c          | 61 +++++++++++++++++++++++++++++-------------
 2 files changed, 44 insertions(+), 22 deletions(-)

diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
index 4ad79de78f0..c4199d4e3c0 100644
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
index 1e9f243de05..801f792a650 100644
--- a/net/xdp/xsk.c
+++ b/net/xdp/xsk.c
@@ -836,7 +836,11 @@ static struct xsk_addrs *xsk_addrs_alloc(struct sk_buff *skb)
 
 static int xsk_skb_destructor_set_addr(struct sk_buff *skb, u64 addr)
 {
-	if (IS_ENABLED(CONFIG_64BIT)) {
+	/* The lowest bit marks an address that is stored directly. So store an
+	 * odd address in struct xsk_addrs, because
+	 * xsk_skb_complete_tx_timestamp() needs the exact address.
+	 */
+	if (IS_ENABLED(CONFIG_64BIT) && likely(!(addr & 0x1UL))) {
 		skb_shinfo(skb)->destructor_arg = (void *)((uintptr_t)addr | 0x1UL);
 		return 0;
 	}
@@ -918,22 +922,40 @@ static void xsk_cq_cancel_locked(struct xsk_buff_pool *pool, u32 n)
 	spin_unlock(&pool->cq->cq_cached_prod_lock);
 }
 
-INDIRECT_CALLABLE_SCOPE
-void xsk_destruct_skb(struct sk_buff *skb)
+static void xsk_skb_complete_tx_timestamp(struct sk_buff *skb)
 {
-	struct xsk_tx_metadata_compl *compl = &skb_shinfo(skb)->xsk_meta;
+	struct xsk_buff_pool *pool = xdp_sk(skb->sk)->pool;
+	struct xsk_tx_metadata *meta;
+	struct xsk_addrs *xsk_addr;
+	u64 addr;
 
-	if (compl->tx_timestamp) {
-		/* sw completion timestamp, not a real one */
-		*compl->tx_timestamp = ktime_get_tai_fast_ns();
+	if (likely(xsk_skb_destructor_is_addr(skb))) {
+		addr = xsk_skb_destructor_get_addr(skb);
+	} else {
+		xsk_addr = (struct xsk_addrs *)skb_shinfo(skb)->destructor_arg;
+		addr = xsk_addr->addrs[0];
 	}
 
+	meta = xsk_buff_raw_get_data(pool, addr) - pool->tx_metadata_len;
+	/* sw completion timestamp, not a real one */
+	meta->completion.tx_timestamp = ktime_get_tai_fast_ns();
+}
+
+INDIRECT_CALLABLE_SCOPE
+void xsk_destruct_skb(struct sk_buff *skb)
+{
 	xsk_cq_submit_addr_locked(xdp_sk(skb->sk)->pool, skb);
 	sock_wfree(skb);
 }
 
+static void xsk_destruct_skb_tx_stamp(struct sk_buff *skb)
+{
+	xsk_skb_complete_tx_timestamp(skb);
+	xsk_destruct_skb(skb);
+}
+
 static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
-			     u64 addr)
+			     u64 addr, bool tx_timestamp)
 {
 	int err;
 
@@ -946,7 +968,8 @@ static int xsk_skb_init_misc(struct sk_buff *skb, struct xdp_sock *xs,
 	skb->dev = xs->dev;
 	skb->priority = READ_ONCE(xs->sk.sk_priority);
 	skb->mark = READ_ONCE(xs->sk.sk_mark);
-	skb->destructor = xsk_destruct_skb;
+	skb->destructor = tx_timestamp ? xsk_destruct_skb_tx_stamp :
+					 xsk_destruct_skb;
 	return 0;
 }
 
@@ -962,7 +985,7 @@ static void xsk_drop_skb(struct sk_buff *skb)
 
 static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 			    struct xdp_desc *desc, struct xsk_buff_pool *pool,
-			    u32 hr)
+			    u32 hr, bool *tx_timestamp)
 {
 	struct xsk_tx_metadata *meta = NULL;
 	u16 csum_start, csum_offset;
@@ -991,9 +1014,7 @@ static int xsk_skb_metadata(struct sk_buff *skb, void *buffer,
 
 	if (flags & XDP_TXMD_FLAGS_LAUNCH_TIME)
 		skb->skb_mstamp_ns = READ_ONCE(meta->request.launch_time);
-	if (!(flags & XDP_TXMD_FLAGS_TIMESTAMP))
-		meta = NULL;
-	xsk_tx_metadata_to_compl(meta, &skb_shinfo(skb)->xsk_meta);
+	*tx_timestamp = flags & XDP_TXMD_FLAGS_TIMESTAMP;
 
 	return 0;
 }
@@ -1073,7 +1094,8 @@ static int xsk_skb_csum(struct sk_buff *skb, struct xsk_buff_pool *pool)
 }
 
 static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
-					      struct xdp_desc *desc)
+					      struct xdp_desc *desc,
+					      bool *tx_timestamp)
 {
 	struct xsk_buff_pool *pool = xs->pool;
 	u32 hr, len, ts, offset, copy, copied;
@@ -1095,7 +1117,8 @@ static struct sk_buff *xsk_build_skb_zerocopy(struct xdp_sock *xs,
 
 		skb_reserve(skb, hr);
 		if (desc->options & XDP_TX_METADATA) {
-			err = xsk_skb_metadata(skb, buffer, desc, pool, hr);
+			err = xsk_skb_metadata(skb, buffer, desc, pool, hr,
+					       tx_timestamp);
 			if (unlikely(err)) {
 				kfree_skb(skb);
 				return ERR_PTR(err);
@@ -1153,10 +1176,11 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 {
 	struct net_device *dev = xs->dev;
 	struct sk_buff *skb = xs->skb;
+	bool tx_timestamp = false;
 	int err;
 
 	if (dev->priv_flags & IFF_TX_SKB_NO_LINEAR) {
-		skb = xsk_build_skb_zerocopy(xs, desc);
+		skb = xsk_build_skb_zerocopy(xs, desc, &tx_timestamp);
 		if (IS_ERR(skb)) {
 			err = PTR_ERR(skb);
 			skb = NULL;
@@ -1185,7 +1209,8 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 
 			if (desc->options & XDP_TX_METADATA) {
 				err = xsk_skb_metadata(skb, buffer, desc,
-						       xs->pool, hr);
+						       xs->pool, hr,
+						       &tx_timestamp);
 				if (unlikely(err))
 					goto free_err;
 			}
@@ -1224,7 +1249,7 @@ static struct sk_buff *xsk_build_skb(struct xdp_sock *xs,
 	}
 
 	if (!xs->skb) {
-		err = xsk_skb_init_misc(skb, xs, desc->addr);
+		err = xsk_skb_init_misc(skb, xs, desc->addr, tx_timestamp);
 		if (unlikely(err))
 			goto free_err;
 	}
-- 
2.43.0

