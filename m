Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573637;
	b=VIDQFgfi1dWAEBuSNQA4jkzaxPUgz5Lh3UFfcIctYFZJMykLiJNOJcNz4jDj+SacFZ6f
	 paFaE5Nz+3ioslHLX6cN/4tjRzuPU4xr3am8/HVxooJ/L+Br/84cd88uqkVypIvdW3M9J
	 CUwBxulUeGL/OG4sajBwzda4WZcv0gstYQyL7q5HCZrIYmTC9GOOcd1Z5lEaZ7oprGCwj
	 qY68e/RWbYiPJK1qJZN2nrsO5Ev7TFGBeR7JJHUGx9+DN5sZ8lxUaskJ2utP7rIKlF042
	 OPCVubq/7pm9kxZII46TGpDIL4QHgQB+8cxDFGmG7nKyqiyqLdyrKi3v66nS9ZVhAzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
	b=H8sV1q4FAHS/Pf8sdMnxuocbxAXo11Lk5iipfiD/KxWw3AEJPqk+rlhec6AndpUujak3
	 5INyZS2pBMmmb2lV22RPQfsKbkmCAeZ+FDJxCyAh243G5qKLV3YDzTacwk0y3qPpa7iJU
	 jEZkx4GYeZnGtuZ/iRyvrtp9qYxyTapRfRsoRKyUo6gpdlHk2wvtfSNrkVYX8O2wt07Xh
	 HbnWLkZe045VGKTU6zUQyjgC002rNYFaf6dd+Joha0SJK7KSnPRAaIEFNV28YIhH4rje1
	 Z0TTn0k72YKy3BO6PxSoNksI5HmxJCANPrG3wjA3pVzsc7P/KZGXoyoRUlBJyUJEV/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YCUCKoK2;
	arc=none smtp.remote-ip=74.125.82.225
Received: from mail-dy1-f225.google.com (mail-dy1-f225.google.com [74.125.82.225])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068B9606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068B9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=YCUCKoK2
Received: by mail-dy1-f225.google.com with SMTP id 5a478bee46e88-386d1859e1cso300823eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573635; x=1798178435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=YCUCKoK28PT+xUGcw5bRW6Fau/Fia8MlNA2N3l9dy+X3VmCtslva7XjDv6gzHh1MaA
         Ax0Gyx7RhH1QjW2CXRXGT3nS22I3ERziN9zrAd7Ak0vFAYPFCmZ2bHt0SmpguMsoVHxY
         23i7f/PUigmixiPNSMmxhVbvWM+IFkXVLyHFh1sdMBLfuNS6x/bqvBAjNlQ81qoEkFm3
         Q/WKDybw5gaoxWQGK19Yw+ha5E57jWPrD/orb4IF+ZTmGz0PHZSPHWfhfoE16x/udWPz
         zweDBX7qpw743FwUBsJ1eLLxKdUC4ovjCz19jFKoCYDV9zATxfjopBDEI9kVFBJDsW3S
         uBBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573635; x=1798178435;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZEh8v92HguP51B26qwfOJBvhrQcUU1a7zOg6jayyjvY=;
        b=ZZVLhv8/cr+7cIOZdOpyzkuvl1fLAzkgo6gRKGAzgJDmearfeILk9ZaZgGNrvMM5Js
         acWhMv7B6adnJknVLpWhoNJb0v2zp2VNu3rFAhYm4aPvdDOBiSxYdFCb3tiLD46KHZmS
         rv2ENmyMlaAMsRDID6nUcuZ2c/fTbyx2GkRPbYWGEgnOHqzZY/mOAfFxb1o/GCF6p4gY
         FU7Kk6dQLpTCFF3DbK6ifCOxLDltrZxcXj+Ex1jAaRtu7+eAqAjbLc6uNCrwUSVQHFN7
         OJP/IR9GcWFfmiutXW+FebmfHyofb+mo0TdqYyiklhMRjC91+XGVFA818yWNkaPbyvaM
         /bfA==
X-Forwarded-Encrypted: i=1; AL+hErFPcN7/JBLzldOuBJgo3C4ef+qkaOysVaJc31ePl6J47MlqIdCqJXfPYLlWrusYNWFUvqgq290=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6XoQI3Bhb3mvUSm9YsViyGUnpPmfjdnGlWvziyh8RPGxqxzGz
	VWsTmtkWvowh4tbsUcZazfYSl2musIMJF8xQzhyORJuxq3We6tGRddauc8I3bfXCWkG0gJTnd2j
	Et+1De014Uw0tP47UiCjthc8Zh8BoJkBRIW6g+J0VRInMzDNIdggm
X-Gm-Gg: AZFdTZcFUolm05+gN40KZm9m+9uy/fyMA87j91tX58PVO5ad1GRYILlpb0rZH0lp53q
	VGndNb8gP5i5/JWRs1Ai9bhG3aWEbhLeZwkp2yYtgU8qNXsZhPmBOSAAI8m30xzk0yAaQ9SytDO
	9B3EytlxuGTPBcMCJjvoajGN0vI0K1M2Fp88//esZE4kP1ldbJKBqKrgXJx6eYBQLNUeMRTC6IT
	R+2jXQA6AHqgud2QmOLjiOUMhfInJtft6dKE1DrzDNFf9eSIouxC/F+yaTR2h1S7l6TCiJPIMIM
	dYjDLpLak0ZNscQHOOXqZ0mKcNNecsNeNxqbqqGSxN8ZpA+57QX0slGwykJa7hHsBNpah/lFXOY
	gurt/Xl8uzOWS2Bv/eGbdVkiIVHlu7R4J6iqgQw==
X-Received: by 2002:a05:7300:1485:b0:38a:2582:f241 with SMTP id 5a478bee46e88-38a658dff0emr8452531eec.8.1797573634812;
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-38a418b5f0asm1016750eec.6.2026.12.17.22.00.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:00:34 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec v2] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:00:33 -0800
Message-ID: <730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

iptfs_output_collect() drops segments that do not fit a dont-frag SA
while holding x->lock, and the error it reports can be an ICMP error
routed back into an IP-TFS SA. When that is the same SA, the CPU spins
on the lock it holds:

  watchdog: BUG: soft lockup - CPU#0 stuck for 45s! [swapper/0:0]
   iptfs_output_collect+0x275/0x5b0
   __icmp_send+0x59d/0xa90
   iptfs_output_collect+0x424/0x5b0

When a hub forwards between two spokes in both directions, two CPUs
each wait for the other's lock.

Keep the size check where it is, but move the too-big segments to a
local list and report them once x->lock is released.

Fixes: 0e4fbf013fa5 ("xfrm: iptfs: add user packet (tunnel ingress) handling")
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
v2: rebased onto ipsec master, where "xfrm: iptfs: report the too big
error to the frame's own socket" dropped the sk argument of
iptfs_is_too_big(); the report helper loses it as well. No other
change.
v1: https://lore.kernel.org/netdev/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Found by an AI code review agent. Reproduced on ipsec master without
kernel changes or fault injection. Tested with a kselftest, available
to the maintainers on request: without this patch it locks up the
machine; with it the test passes. Under KCSAN no race was reported
near the change, and a bounded model check (CBMC) of the function
finds no lock nesting and, for every segment, the same outcome as
before.
The patch was written with an AI coding assistant and reviewed by the
submitter.

 net/xfrm/xfrm_iptfs.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/net/xfrm/xfrm_iptfs.c b/net/xfrm/xfrm_iptfs.c
index b5957d013ebd..36bdd62854ae 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1836,11 +1836,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1853,8 +1850,6 @@ static int iptfs_is_too_big(struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1866,6 +1861,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1929,11 +1925,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1960,6 +1958,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: bc86677763374a47d1722270f7bc5d37d586708a
-- 
2.53.0

