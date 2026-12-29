Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533976;
	b=v1odaI0oa2MKk9FTJYo0SgWdYsSRYYepb4ZequX1+90YSRmkMv23yQi4F+rrEsSsLJBq
	 mQqHYWcQ3vaHBwJqunSqMu+Svkc0vdROGzZ29yWp21MQXKEklO718rWE+i1NQXDdlivIV
	 piuSzpUSBIzV3FNesmwmu2bgWUaMz6kjtn4SlqCnS6KhdJ+/PTdc8e66v7sy4Y+c01c+W
	 J7ylDNjpq/GfvjvNFqI0L2N2OvrX2OKD2uL1NI96N9tRa/z2sxpddFwmNOqWHfVY/8DGP
	 Ir8xDxKVTLpwKxoIU7YxsyXOIcO00QtqCjxkwdC7Ki9tmKLj768T1z0pQOhLq2MJZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
	b=Imn6HVjdtGbA5TVCa9nFnuHuIScgH7YO7hGNZPBrkjyvG1KN0S+c2LyHopFRzGvudRT5
	 nUk8qof6Vs6BwX9eu8K444o8DMY8hrBMcNfQpXdIMJB1d8tZO1dXPDRhdWaCzmAPv3eEU
	 LcM3CO0Sdfr2egN52Q02KE0Jw/c9QSSdQnoGLUhYEhjAdMUAR+pHAbhdXdLo56LjwXtcc
	 HEBbuh92iVQdNRRQvTLJ1z2i13yE4MqhR5o1PhUVRp8AtL6wB61fXq2heVAkRSlrykSN9
	 J8sVy4B5sv48z5xJQuUNHL0J/QgBxnMM0fV8BuwMzSO4C2gnpvHmzTELEwpt/tEU/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E574606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 08:46:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E574606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adKYqUTn
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso11416353eec.0
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 00:46:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798533974; x=1799138774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=adKYqUTnvYoFx4AOGgHY3QOEwhuOpmUl/cUy0xV9Hs1QV/feAlaLJylttSQ/jZ8d8r
         JPQdPk3UebWL6IjQQkjAhKMcMIumkI6P47FnkW5dcY+d45WQqa4+fNfENchfIzihxOKg
         gXgXVwczDYLa6J0FRK3LOlzJckc9tDfcdG3vegigoJ6VakEvP5+IcctTNtGqok3Yt0/o
         JGuj3efVm5LjT4GLD3rbQW/LFYeNt8lmn9QU9Efk30tYK3C0iWTu+5rUCOAEQBtQpgqj
         c6Gn6kSORjkABPeu6doDKObXb2zwu3DS3QwtVdMjj8Cucjbx5gdcapDloun10X88Gbmt
         fJYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798533974; x=1799138774;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MDEgoPepVd9ih3nUNExmKfHnJwrNRTiwVopGVjGuam4=;
        b=Q+UCpGwcIlsOKY9ermSsSgHV0fiFsxbLFA85OgoMkqUV8PNAbms5e+Mie8NE/z6cvu
         fudnpYUcMksoCn9H2MJsl1FDvrZgGM8BhJvIRihe35axPPAWuXZwtDvQi5Fim/1cguKx
         L75naFZWDPfG6l7kgA+LT3n/nPwbkhenQOvlhf5KkExLGA75Jo4N4TWQUtIUx88fg4zg
         f4kJUyBEzczqtHvrilXKDev3KO30H0ctsZ979VyXyB19WcoZAczgvzEZlfNt/KoT/s+S
         AfVYshDjyQneUNbPQnFxD7ANTleTrqwutMzUP/zad2yHJuPzeOeNQE2uM0rFoZh5oHPU
         L4TA==
X-Forwarded-Encrypted: i=1; AL+hErF0zGpUsucGLvd9gjMp8h7cjzjbAzSjIM8qrCpKbXdBz0NoBWn8oqCZlVk8cRrhHqSN8QgZq0M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFbCkz0Whw1TlVI/Ft0DCpZ78vjMMyN3TDfAeG0gYnCbXZMUPSm
	Qr0Ywwaf+eEjXIPBFvhZ4A5UhKxRXy4LSqfyhcsrIFLDBtRv3BLK6ACY
X-Gm-Gg: AZFdTZeUwQ8Xa3nOD1e0NXPjzk2Z7lE9nvGwgsJYoHuU6aoZ2Cb7vWo4MCmYc+b2e8X
	nC3FOZ7yVYaOE8x6bq5/dbU5sKzLzP+Y4s5S1DwRnaRYg6c7T4GhqpvyPEq15n10110jvQxXVoc
	fPGm6Wh3USGEpo2LOF7W9UaS5PbKs/XbxYdGiPolg+GEUP9SpCihMPXirrU6ki6TLizVC/ceYbn
	ddGxOT/q/WXmF7xYeL3yvJNs5W8Ni5trYgVIAPYRtSskxh9oDMZlR+y3cUsca+TethP2YP84oPT
	dA3/Wy3T7ylHmMCjOwbzXbtDf0bwg8aIeTNoKlnAu8dz5PO4u8TItcsxoW67jmfOz1oQRrC9Uvu
	c8uJcIOrI2++swJssusmtP53MieNGvXwAIj9tYI5rSDfg6zrlQ6mF0x3eTXpilX/5slsNgQckof
	jfXIdQHKMQ/gus5YJkoG3VTxZzFBeoNIrocC7V4Tx7aG2lcL2nGi9RHo8kMMyy6tudk9iz4adjF
	3gqHMngybOJTEDthMAir2s3Y9wuD0MEkL1mOOFFbLkjIJZ6qL0F+ytk7iFFLfRaXaj1qSGV9k+h
	c6CN0jkR9SUhcMgZtv9pS7pfS/sdm70rVr6aYleY4kDC0MZe2xlultc=
X-Received: by 2002:a05:7300:fe0b:b0:387:47d9:aa0e with SMTP id 5a478bee46e88-38b27880f0dmr31991455eec.31.1798533974064;
        Tue, 29 Dec 2026 00:46:14 -0800 (PST)
Received: from yyh-VMware20-1.. ([45.32.131.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm73427816eec.3.2026.12.29.00.46.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 00:46:13 -0800 (PST)
From: Yanghan Ye <yyh94306@gmail.com>
To: Pablo Neira Ayuso <pablo@netfilter.org>,
	Florian Westphal <fw@strlen.de>
Cc: Phil Sutter <phil@nwl.cc>,
	netfilter-devel@vger.kernel.org,
	coreteam@netfilter.org,
	netdev@vger.kernel.org,
	Yanghan Ye <yyh94306@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH nf] netfilter: flowtable: trim packets to declared IP length
Date: Tue, 29 Dec 2026 00:46:07 -0800
Message-ID: <20261229084607.887461-1-yyh94306@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The ordinary IPv4 and IPv6 receive paths (ip_rcv_core() and
ip6_rcv_core()) validate the declared IP length against skb->len and
strip trailing link-layer padding via pskb_trim_rcsum(). The software
flowtable ingress hooks nf_flow_offload_ip_hook() and
nf_flow_offload_ipv6_hook() bypass those receive paths and forward skbs
without trimming.

This was discovered at runtime when forwarding wired LAN traffic through
an nftables flowtable to an ARPHRD_NONE TUN device used by EasyTier
v2.7.2 on Linux 6.18.68. With the 14-byte Ethernet header removed from
60-byte minimum Ethernet frames (excluding FCS), 40-byte IPv4 TCP ACKs
without TCP options arrived with skb->len == 46 (an IPv4 total length of
40 bytes plus 6 trailing zero bytes) and were delivered untrimmed to the
TUN device once offloaded. Because EasyTier v2.7.2 rejects packets whose
buffer length differs from the IPv4 total length, it dropped the padded
ACKs in the affected transfers and stalled TCP downloads after ~50-110 KB.
By code inspection, the same omission can also affect 44-byte IPv6/GRE
packets over Ethernet when CONFIG_NF_CT_PROTO_GRE is enabled, and
untrimmed trailing bytes can also be included in outer header lengths
written by nf_flow_pppoe_push(), nf_flow_tunnel_ip_push(), and
nf_flow_tunnel_ip6_push().

Validate the IPv4 total length or IPv6 payload length of the IP header
selected for forwarding (accounting for encapsulation headers in
ctx->offset) before pulling transport headers in nf_flow_tuple_ip() and
nf_flow_tuple_ipv6(). Keep the full skb when the length field is zero on
a TCP GSO skb, and fall back to the slow path for invalid lengths or
other GSO length mismatches. Trim the skb with pskb_trim_rcsum() after
the forwarding eligibility checks and before skb_ensure_writable() and
flow_offload_refresh().

Runtime-tested on hardware running Linux 6.18.68 with the equivalent fix
and software/hardware flowtable offload enabled: packet captures on tun0
showed 40-byte IPv4 TCP ACKs instead of 46-byte padded packets, and
previously stalled EasyTier v2.7.2 TCP transfers completed cleanly.

Fixes: 97add9f0d66d ("netfilter: flow table support for IPv4")
Fixes: 0995210753a2 ("netfilter: flow table support for IPv6")
Cc: stable@vger.kernel.org
Signed-off-by: Yanghan Ye <yyh94306@gmail.com>
---
Notes:
- Rebased onto netfilter/nf main (commit 4fce10a18a46, where
  net/netfilter/nf_flow_table_ip.c also matches netdev/net main
  commit 38541e187605).
- This rebased nf patch was compile-tested with W=1 KCFLAGS="-Werror"
  under both CONFIG_IPV6=y/CONFIG_NF_CT_PROTO_GRE=y and
  CONFIG_IPV6=n/CONFIG_NF_CT_PROTO_GRE=n; runtime hardware testing was
  performed with the equivalent fix on Linux 6.18.68 (not directly on
  an nf.git kernel).

 net/netfilter/nf_flow_table_ip.c | 34 ++++++++++++++++++++++++++++++--
 1 file changed, 32 insertions(+), 2 deletions(-)

diff --git a/net/netfilter/nf_flow_table_ip.c b/net/netfilter/nf_flow_table_ip.c
index f120de02e..8ff2e8364 100644
--- a/net/netfilter/nf_flow_table_ip.c
+++ b/net/netfilter/nf_flow_table_ip.c
@@ -150,6 +150,7 @@ struct nf_flowtable_ctx {
 	__be16			ether_type;
 	u32			offset;
 	u32			hdrsize;
+	u32			pkt_len;
 	struct {
 		/* Tunnel IP header size */
 		u32 hdr_size;
@@ -213,6 +214,27 @@ static void nf_flow_tuple_encap(struct nf_flowtable_ctx *ctx,
 	}
 }
 
+static bool nf_flow_may_pull_l4(struct nf_flowtable_ctx *ctx,
+				struct sk_buff *skb, unsigned int base,
+				__be16 len, unsigned int needed)
+{
+	unsigned int end = base + ntohs(len);
+
+	if (unlikely(end != skb->len)) {
+		if (skb_is_gso(skb)) {
+			/* BIG TCP may leave the IP length field zero. */
+			if (len || !skb_is_gso_tcp(skb))
+				return false;
+			end = skb->len;
+		} else if (end < needed || end > skb->len) {
+			return false;
+		}
+	}
+
+	ctx->pkt_len = end;
+	return pskb_may_pull(skb, needed);
+}
+
 static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 			    struct flow_offload_tuple *tuple)
 {
@@ -253,7 +275,8 @@ static int nf_flow_tuple_ip(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (iph->ttl <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, ctx->offset, iph->tot_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (ipproto) {
@@ -502,6 +525,9 @@ static int nf_flow_offload_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
@@ -1065,7 +1091,8 @@ static int nf_flow_tuple_ipv6(struct nf_flowtable_ctx *ctx, struct sk_buff *skb,
 	if (ip6h->hop_limit <= 1)
 		return -1;
 
-	if (!pskb_may_pull(skb, thoff + ctx->hdrsize))
+	if (!nf_flow_may_pull_l4(ctx, skb, thoff, ip6h->payload_len,
+				 thoff + ctx->hdrsize))
 		return -1;
 
 	switch (nexthdr) {
@@ -1127,6 +1154,9 @@ static int nf_flow_offload_ipv6_forward(struct nf_flowtable_ctx *ctx,
 		return 0;
 	}
 
+	if (pskb_trim_rcsum(skb, ctx->pkt_len))
+		return -1;
+
 	if (skb_ensure_writable(skb, thoff + ctx->hdrsize))
 		return -1;
 
-- 
2.43.0

