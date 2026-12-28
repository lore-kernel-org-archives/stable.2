Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477247;
	b=WKlHGCDEVozsGL4oP5iGbSD1iIkmsZSeNF61BTZVtEeS0ZHRNqnQDQetlhdnZhLT85gV
	 pFemEtXb5Ps8k6p0Viql4dcVD00BbwHXf548vPn2UDJoU6zVTTaP8syZyQ4dZ9mkt7QCG
	 Zt55b1LRL7nNxsP3cnXzo40L7FFHPCkkziItXrcrJHtE3yLYTqYe1DW/7fwAge+vZ/d21
	 +YJtPp1ABBL9iWoe9X4qZF/5AutQ11s3EgpsNtK9jN4QoAlejdEDVy3exOtutXKo1WgSO
	 cL9AkAdRNnasgR6jadbD2Zt+SRO3KTJazUll8SnZByNdfvFIvoGXwDPyHpr+kE9s/Bg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:Received:Received:Received:Received:From:X-Google-Nh-Sender:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
	b=iCcVlJcDG6/0LJuhrQjyYv08ntd0H6j++/MtP+pScjunnaJeTMB6B1Wcbhkpah3JOZWi
	 HH3evfVIOS3yZL1ksfIZH823g9aX8rF92zLEZz+PF3UCvcfdenGG07dZWlEAT1WEviQOm
	 Ut4XKyr84lwlIsg8wbvo+RyFz0K+FkXDR9dV8gB1/G5yBCZb0orAad4JzbTAZQUDUhp9F
	 fOH7i7HD2VuDfyNbZuXVhS1X8Ih3KYgm+exjkiacHlPNtSaTl4PDvWT0MLbyPGOzKYwRe
	 mQYnOua7Hc5Yk0TvY/3cygzEsFDvw0Vs/uCGFkaNyEWQn29DlHkFCw0iXFOXgMbBB3A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ya2I/6Xa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA846606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 17:00:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA846606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ya2I/6Xa
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-926556efd5eso63531056d6.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 09:00:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477246; cv=none;
        d=google.com; s=arc-20260327;
        b=sV6JnojCcmSoaFsQWAExo9vFKxsMaKdwPdTS+8xhor3w+3yWveIWeYgYB8OGSqpQsr
         ViK2EMlZiwEj3bSCTRuD1o/TJ8flFmu9jWLtAx027JncsozesxTLNIo/7yZLd+eVLm+5
         gLb9InRuxv34+iNvPNxAlywwuqiBlKABUyp97aJIqQvNC5axxWQTIYQBzS54tp8klIX1
         ncvXASOihguXcfCr0iC1iXd7tzniBcwQxrh5pLxTPWVrYxqBfzF5XfflDIGaVjeBxJJQ
         MnqpWZV5etEwFWwH5QVUdjNE8Fm1lICo1c7PDXtjDeWlu2BjlD2/MdkRL7k3dKX5eq4P
         cm8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        fh=R2kIyHmRheconzHlDVt9CPvQOw0pnomdOKqbZhL1AAk=;
        b=LmPUqeFcu+qiWiEIMIuEY6V9azz0mng3tRIgHWssVY6/xELkV2w6qIEcjy2vFWwyad
         EZ05KSuiOc9ym7UQYbYYw9hE6dtSFsm8LnOoq43/aYCSFWs7GpDFyIb7HQFjuuUXiAPG
         3zzTjBmy4dJpnZ3+vVKc//pSZaG0x+NdI0UeOhm755/6Wy8GtQOm3szNEl0Iu3wHEPyQ
         HnWvRHRYNZ4dxI6n4pH6Vt2I6xTKIiO2ykKHCLn1UzlUUQue/FIPJTM2+gOZNecm7TfE
         AjfrF7ePrpYEl4aXiHTurrVjQ5qOkKINAmTA82o1RXaKmhPXHHdCsGtmQt1+0qCx3YI5
         T5wg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477246; x=1799082046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=ya2I/6XaEcPH4ronXSubo5YA7VXSJW2qWR4n6tONzuJdnPL6B10XQX5RJhkI15AeCh
         9YOsO0hUMjtiZFQTHRmSiIGji3fL3OsPKaTRV2zt3vjrAgSXRYxcfUzF5Zlv4ew0xhVX
         UOjaCmV3FgajjM8fXC612VBJtlJ38FrNcSLTXtIMtPFmOop44ukMzIiO9xuk0UTYu9s8
         petkg5vYS2OXDt7zbj5/FR5WHxvxB2sa02ERERi82mOnVc1gYjFZDbvVdc9UpdQJ4/1j
         kpSjrcdWxEnqz0eFWOOfVaEdb87+xxCx3Rze7p1SR9OMDSsUdeu/RtpVgTN9lUL9Ee4a
         vVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477246; x=1799082046;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KVvz94lxnom0tYew/AqiEFkbT9zXoipPcaMMR5BspTA=;
        b=i4gYrjDiylaIQAvNRSIGhMb2UrRMGHhyG2i3XIul0mj7VVqlOsw16/kH9AT6DPOiM8
         PsQ7DqkKg1ITygc+ge+zdvuCV8kUz66VPAE2cMNdFaBOUdUL+5J26rUbFcfdYTyzyMCh
         p6ZLvQQ3sy1TcwhLtyR3F5MiIigeLERMtUdJMer0/1RYGOHSifP6Oz8Ub6FVfLfZkdE4
         Tn1QQUpLgHgJKFclhtakC/pZYehl0I+xbceyPgnR10/DisUaKfCjcSLtA4tpdG9XkLyo
         Rli+ZnH1g/MUp361RXDq1MsvQytGqm6wvn8VFvG6dD0iB6NNnl4wwNwAh6bV5PJZwyWs
         weZw==
X-Gm-Message-State: AB4q+uFkgIAXysZo0MxWYgnghQKaHP3LYigpFCq0boCX1qm4IolJqZkd
	RQnu9BKRDMYDCd9+J1ewNpblhR2te/QHSri2eOfqdFAyx3ts+4Olv42YZmqTw42HHrwMLgUBOpv
	J1q7ebPqdc9lIdfPWw4z364GSW9WFUOt936h8Gk+tRQ==
X-Gm-Gg: AZFdTZcbF+cTMkG44CS05MYcBRbIkDp3TXQmrrNE1MVx7+rb3AmOe2SfyVDrauj9bAF
	sgTNM/ecWdxxYemXnNkvOVfEfWWKdPdhdXoaYkM6BzY+xaEEhuF7GSTDsmmd9I/plUAi6KH/HK5
	AtVf0YBvkjJPPp84RGTXA54/Midn20ULrYStgMEMinLxz9fJ1nVDpKSVgJTporfsLKa9Ltps8/h
	nSTgeBIZFR1PGZjeTSdIkFWkYpUF8wjrXs2LkCDv8c/duLpztkVq3m/J3yeTP+SixiGfQisoN7l
	/Zsjjq5zCwq3NBNJosQI5CEEw1ts4F1FUiNe8GF8b8VjZtCKh9kxKAl4rHKjlfaR1WBP73wpEUF
	XxfW6EKfLYTeRstjXwboc1HeeA/e9CuJob4Sflzdef6idU2CNSCOQ8zmSdZdiDy8Y9Z7MvRlu6S
	3q/wU=
X-Received: by 2002:a05:6214:62d:b0:924:8f56:4f60 with SMTP id
 6a1803df08f44-9249fe6efc1mr368283036d6.45.1798477245457; Mon, 28 Dec 2026
 09:00:45 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 12:00:41 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:56 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:48 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:21 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:02:40 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:57 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:52:13 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UprDPxbKOkclZL6xwPNxQW7bQ-XLxHaKvqfhCpFyvnX7vJexvbd_L9IGbfkfSHG-raT574ZM-NBfzRF8DWye9Gu9dMpDwZhpf8JFvy3pBgF4Dn8LkOIfV29_CcDejned4BEcRp3S5Wya6AHH3Tw9WWVmZiwRLo0zwukZ2wH3yfy1hojI6CTfbHgrpCkFI2EUR1TW3YpU3MqcvKXx2s-RJtpBPRmSIvJUY44Hx7ziZYJjHopXNB_B8AssdCSizdNpg
Date: Mon, 28 Dec 2026 12:00:41 -0500
X-Gm-Features: Aa3M54pEUENa6vtYpKH8RW2vZnJfXy17V4hng-m_-NBTd-injeXaqelxuK0k7BQ
Message-ID: <nh-3778980e-62d7-4314-a63d-0b428c3f234c@google.com>
Subject: [PATCH 6.12.y] inet: frags: prevent acceptance of partially
 authenticated reassembly
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org, ipsec@lists.linux.dev, 
	steffen.klassert@secunet.com, herbert@gondor.apana.org.au, 
	Jeremy.Jean@oss.cyber.gouv.fr, edumazet@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

From: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>

[ Upstream commit 6fb4e32f2ce3234ae0c416872e911706a3484430 ]

A reassembled skb retains the secpath from its first fragment, which
makes it possible for the final policy check to accept bytes that were
not covered by the transform recorded on the skb. This can affect IPsec
tunnel traffic, including AH and ESP, and allow a packet to be accepted
even though only part of its payload was authenticated.

Reject a fragment when its secpath differs from the fragments already
in the queue, and keep overlap statistics limited to actual overlaps.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
[ jiawen: Adapt the inet fragment API and IPv6 statistics for 6.12. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.12.123 QEMU queue probe accepted mixed secpaths
before the fix and rejected them after it. No end-to-end IPsec policy
bypass was tested.

 include/net/inet_frag.h  |  1 +
 include/net/xfrm.h       | 17 +++++++++++++++++
 net/ipv4/inet_fragment.c |  5 +++++
 net/ipv4/ip_fragment.c   |  3 ++-
 net/ipv6/reassembly.c    |  5 +++--
 5 files changed, 28 insertions(+), 3 deletions(-)

diff --git a/include/net/inet_frag.h b/include/net/inet_frag.h
index 6aea2d1ac376..c1fb419a9cf0 100644
--- a/include/net/inet_frag.h
+++ b/include/net/inet_frag.h
@@ -173,6 +173,7 @@ extern const u8 ip_frag_ecn_table[16];
 #define IPFRAG_OK	0
 #define IPFRAG_DUP	1
 #define IPFRAG_OVERLAP	2
+#define IPFRAG_MIXED_SECPATH	3
 #define IPFRAG_TOOBIG	4

 /* Max sum of the truesize of fragments in a queue. This keeps the sums
diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 1c5bef6de4c7..1329c3148063 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -1129,6 +1129,23 @@ secpath_reset(struct sk_buff *skb)
 #endif
 }

+static inline bool
+secpath_equal(const struct sk_buff *skb1, const struct sk_buff *skb2)
+{
+	const struct sec_path *sp1 =3D skb_sec_path(skb1);
+	const struct sec_path *sp2 =3D skb_sec_path(skb2);
+	int i;
+
+	if (!sp1 || !sp2)
+		return sp1 =3D=3D sp2;
+	if (sp1->len !=3D sp2->len)
+		return false;
+	for (i =3D 0; i < sp1->len; i++)
+		if (sp1->xvec[i] !=3D sp2->xvec[i])
+			return false;
+	return true;
+}
+
 static inline int
 xfrm_addr_any(const xfrm_address_t *addr, unsigned short family)
 {
diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index 8ecd70b4f20f..bce0b95befcd 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -24,6 +24,7 @@
 #include <net/inet_ecn.h>
 #include <net/ip.h>
 #include <net/ipv6.h>
+#include <net/xfrm.h>

 #include "../core/sock_destructor.h"

@@ -443,6 +444,10 @@ int inet_frag_queue_insert(struct inet_frag_queue
*q, struct sk_buff *skb,
 {
 	struct sk_buff *last =3D q->fragments_tail;

+	/* The reassembled skb keeps the first fragment's secpath. */
+	if (last && !secpath_equal(last, skb))
+		return IPFRAG_MIXED_SECPATH;
+
 	if (skb->truesize > INET_FRAG_MAX_TRUESIZE - q->truesize)
 		return IPFRAG_TOOBIG;

diff --git a/net/ipv4/ip_fragment.c b/net/ipv4/ip_fragment.c
index 62c8bcbce628..eb592c055434 100644
--- a/net/ipv4/ip_fragment.c
+++ b/net/ipv4/ip_fragment.c
@@ -381,8 +381,9 @@ static int ip_frag_queue(struct ipq *qp, struct
sk_buff *skb, int *refs)
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP_INC_STATS(net, IPSTATS_MIB_REASM_OVERLAPS);
 discard_qp:
 	inet_frag_kill(&qp->q, refs);
 	__IP_INC_STATS(net, IPSTATS_MIB_REASMFAILS);
diff --git a/net/ipv6/reassembly.c b/net/ipv6/reassembly.c
index 34031424c978..8206be907f17 100644
--- a/net/ipv6/reassembly.c
+++ b/net/ipv6/reassembly.c
@@ -236,9 +236,10 @@ static int ip6_frag_queue(struct net *net,
 		err =3D -EINVAL;
 		goto err;
 	}
+	if (err =3D=3D IPFRAG_OVERLAP)
+		__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
+				IPSTATS_MIB_REASM_OVERLAPS);
 	err =3D -EINVAL;
-	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
-			IPSTATS_MIB_REASM_OVERLAPS);
 discard_fq:
 	inet_frag_kill(&fq->q, refs);
 	__IP6_INC_STATS(net, ip6_dst_idev(skb_dst(skb)),
