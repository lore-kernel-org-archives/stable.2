Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821462;
	b=AxupAnTnBlMTpJDyLbv3DxlhRlmSe62QOGMGrBZRStOSlqtqX1klkHsxDZOsKET9z81N
	 IQP9UP7dYXqAUOQuoS4Sto7D8l3W2wiCfLEgBVIapfJrqe6g5Q1c3x9kuCFKlFmUT6t/n
	 V5ZGVrVXEdLAmiDxZPGOcvRn9A8FNCuQvSExAJyB6UPT8Tmv5Vd7MKf4+LBcop7ve+uvG
	 8uQ8RyKei1mtxpMFiw1Hdn2A6KSdLxDe+cl2urOhxy1VWqFb66iriATUD77CI+52Ospix
	 JF1Ss204AzQgZXpeRjT5jgHpNbFjg8z058TK45mgGz6EpPaMIJp82SHStsfT1zM9rdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
	b=UUNWyojCHN7qiMXM/u5qHxxMNB6PBLe3Ok7ky9vVHSm90FTzJl4aT8ZBohwzMkPg5En9
	 ZeNc7ujAqKWjuyZeeH7FNtGaP07Gr2V4rIwZs5VJ2oiMNEKUgBExqlsvkLnHJO/3FHFmJ
	 6d3Npwk+EV/k+RRpiXcPPRniRWZBZl5T2IIR7dRnzgZoVtMbLBxQsZVqmQe6qeKDmOcbp
	 GWbEJ72zKnUYXBy0aZ8mVWIJot/ZWQG1CGT7PT7ManIWX6xtc8ifx+Pf3s22dSGZR1Px7
	 CPUXoOv5ZIj9e5dFn3RpTl5mmOk9fOG1P+iHL7ml2E4G5DfffL6kP3Fu//nrQ5K+4zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TAqYOkSG;
	arc=none smtp.remote-ip=209.85.214.228
Received: from mail-pl1-f228.google.com (mail-pl1-f228.google.com [209.85.214.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EF2606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 13:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EF2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=TAqYOkSG
Received: by mail-pl1-f228.google.com with SMTP id d9443c01a7336-2f020d0169eso5298335ad.0
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 05:04:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1796821461; x=1797426261; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=TAqYOkSG/KlqMyW8gC7DBxHYmCyerExeaPnkM3ePJUzZUDOee1CJg/VAuocHOYzf0d
         TyNf38h6YnI028n1FZVjn32XNA5P9++eeNc6Vl2VZPwYkjXQvZ6LahtgZ9+wf/WS0iF7
         N2Tfd7+SXIBa9Yd9szWICZTU67jWDOljRV4GSvfiG7o8Fr3EkCAYnUVVwPwGlUNw6zhI
         237iIXqXazV0kTUWylwGUHrElrPdp56hLKy/0SYGi9p1QFJodaFYyhaPw6W3h98s2YWt
         a7mU5Ke4qFggY9eHR5tDVISOpKkHmSZ6lfOGvkDVIssVXowcsO9xqiGDfr/rn9abf+Hu
         nqXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796821461; x=1797426261;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lid8R9WfU/bSnzoEz6/Zb6xuA9ljsBo0iBI4kjT3l5g=;
        b=JII/0YlWYZnM5M8Fln6P1ZwRZ1NfuX6stzPs/xanDwuu6ZzeZae8B52Nw8ZUOdJyX7
         /ngpI4qU3Hkh2BJ3Jyq/0VRnLAsaJciyF55WpsEeFHdv9DTEk7iO7XPIaFgzhGZ8Qy7k
         ffb32hPKPTdU624Urnd9GwDyx7d0Vc16AHoaDhMx++RqOcZ/98xYxbkHw5vWN9mZQq3i
         EGimz8W9+vF9IlF+jq9Pn080pvTgNM8BkQ3ThMN29qcWcV1/KLEqGq9x7+JidyOxB6fM
         kzxIH86/IHRp/wBt8qrAiuKa6ynec07dDNbery3TsCesZ8N/RoTxGvu5beCbXEH9fTyq
         vVjA==
X-Forwarded-Encrypted: i=1; AL+hErFsia9SyFZiHuuw9/YgBvbfXyOzfEFMx1WRfjlFfgPnirX3542Y5oU9KIthhj6Jppmqqksxwkw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvzCUBQyQFSloHFS7FXHZAQqgWFIKIf/vKzQGDmY6N5IUOP8SM
	apZ6L0GO/OCiH+mh6A6KhDpjrogAkT6HoXcbwqG3eokSg1StqxivNqroivvJ/gOGPyaZfQ9m56Y
	gM4ISUPXBlvhNl43K0MiTPmtjXzcR9/58ao79uG/d3jo/L2007s/B
X-Gm-Gg: AZFdTZfABGM/p6C572mXnN/Pd5GkBozKol+fM0P18+zPXFPQPjqIMpTAw5aCjfvEbV8
	mpBwDNmpDj9dXB0C9sos01gkAZ0rT3BtjmTeNsYNlsRuJc/fG5+b6KEv+/GKHnR76Ss9c8tVvjs
	rJ1XabvsV1E3blZIf/UlM1WZBOs3I0c10hKOV5qNejPFb8qEo2uHH4yVmKZAkVa2UbLBDti2u4Y
	TiCME8f8AQnnQ2rXJnMLvVFxUOB77nCjfRQ7F7jEGUWMHkSySbf53ERmcCQXLXUWBACNBVhsGNC
	T0EQXgLofp1IODXo3WunTWw8AVXocegbULP6WbmYoqk+ANtJvZpW+nnAR+lgfGVSTFYr1GzKIfw
	/wGDk6VfyxpCmuK8BsH6yWkR/kFA=
X-Received: by 2002:a17:903:32cd:b0:2eb:1bba:abbd with SMTP id d9443c01a7336-2f42c574e40mr28043405ad.60.1796821461211;
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f42c33dfc3sm726245ad.3.2026.12.09.05.04.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 05:04:21 -0800 (PST)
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
Subject: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Wed,  9 Dec 2026 05:04:20 -0800
Message-ID: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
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
Found by an AI code review agent. Reproduced on ipsec/master without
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
index 76272b0a1829..398c5f76b651 100644
--- a/net/xfrm/xfrm_iptfs.c
+++ b/net/xfrm/xfrm_iptfs.c
@@ -1821,11 +1821,8 @@ static int iptfs_get_cur_pmtu(struct xfrm_state *x, struct xfrm_iptfs_data *xtfs
 	return pmtu;
 }
 
-static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
+static void iptfs_report_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 {
-	if (skb->len <= pmtu)
-		return 0;
-
 	/* We only send ICMP too big if the user has configured us as
 	 * dont-fragment.
 	 */
@@ -1838,8 +1835,6 @@ static int iptfs_is_too_big(struct sock *sk, struct sk_buff *skb, u32 pmtu)
 		icmp_send(skb, ICMP_DEST_UNREACH, ICMP_FRAG_NEEDED, htonl(pmtu));
 	else
 		icmpv6_send(skb, ICMPV6_PKT_TOOBIG, 0, pmtu);
-
-	return 1;
 }
 
 /* IPv4/IPv6 packet ingress to IPTFS tunnel, arrange to send in IPTFS payload
@@ -1851,6 +1846,7 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	struct dst_entry *dst = skb_dst(skb);
 	struct xfrm_state *x = dst->xfrm;
 	struct xfrm_iptfs_data *xtfs = x->mode_data;
+	struct sk_buff *too_big = NULL, **too_big_tail = &too_big;
 	struct sk_buff *segs, *nskb;
 	u32 pmtu = 0;
 	bool ok = true;
@@ -1914,11 +1910,13 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 		}
 
 		/* If the user indicated no iptfs fragmenting check before
-		 * enqueue.
+		 * enqueue. The error is reported after x->lock is released,
+		 * as it can lead back into this or another IP-TFS SA.
 		 */
-		if (xtfs->cfg.dont_frag && iptfs_is_too_big(sk, skb, pmtu)) {
+		if (xtfs->cfg.dont_frag && skb->len > pmtu) {
 			trace_iptfs_too_big(skb, xtfs, pmtu, was_gso);
-			kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+			*too_big_tail = skb;
+			too_big_tail = &skb->next;
 			continue;
 		}
 
@@ -1945,6 +1943,12 @@ static int iptfs_output_collect(struct net *net, struct sock *sk, struct sk_buff
 	}
 
 	spin_unlock_bh(&x->lock);
+
+	skb_list_walk_safe(too_big, skb, nskb) {
+		skb_mark_not_on_list(skb);
+		iptfs_report_too_big(sk, skb, pmtu);
+		kfree_skb_reason(skb, SKB_DROP_REASON_PKT_TOO_BIG);
+	}
 	return 0;
 }
 

base-commit: 23e2765f3805a334b6b6dda454df2ff7b7cb1889
-- 
2.53.0

