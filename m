Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798714755;
	b=IwCSmgs+wxpqRptv0y1lH2d2O4Df3A/ctU7qoJhSRft2JuzoZYcLiWHyB9PsU9mwgYKG
	 wpNEVLKKkTYUoADe2O9V0TzR36QVY95t4PL069Lz/iBNkeOROf9YAII7K7+a/eWimfyvY
	 uDLHrgyWRUKErB4Dziv4WDeqn9dx3xkxbfGL34elMwSgl/HkYlJ+jOseB0fPsgEOp/D92
	 mGR4ueFJgm7IGBJa8XRo9Cmx2OCYfJ4KhMRRC3pHgC4DPpsSJpt/fy/IBA5YHKBowu+FX
	 NB2uAuVSstM/Uq7I4JQOo2YoSALiQvJBZfdP6I0i97Or/iSlcXmjFBIzVkQYjELQaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798714755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z/ZMDTnH1Zmw0nM+oVzdI+s0mIbJVxyvsbdD8CBJhhw=;
	b=Z0kyl4oljAZT/5kVEWWfP+pXeEfNTAIgnASzGrYWNYG3BdmdtJNI6tP/KE4vjBpiVjIb
	 EL4tIqRlXrr1R+tBVrai2Amy3PoFaeK6EOTJv66L85Shx+ajjWZVHCUhcvA9vh9SryvZS
	 NTttNKHLLoIXLsZ/zn/0e0nqNHLG1x4Q5fJi2hvCwUYByzceBRxkR4ZC/9ByQSAqKUCHR
	 iTmwXsyP+wzM/vSuVhro7B+4kKW9FvQIOFCr2h8jTsf1plVL93Ipq5UptcN8ifKMEAQ1K
	 wMI8KjBbTXvCg+SOf+yt6Y9i7y7LDiTa730ph+0O0K9ofr4SHeoHVGPD1q4G+qRoUdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqrwaWVO;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC950606A685
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 10:59:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC950606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqrwaWVO
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f7a4fad4a4so44860545ad.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 02:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798714754; x=1799319554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z/ZMDTnH1Zmw0nM+oVzdI+s0mIbJVxyvsbdD8CBJhhw=;
        b=kqrwaWVOaSa/9U6DcmG5EBZoMzTEwgW+T5PHORk4tSWy+oKsUMnZQUhd8Z4kYiNTJf
         0ZInz/AEzCQyrpX0BLl7BfVBFsfypw1jQMT0TvKrym9im1gzlI2A+ic6l1dP+4fsHNNS
         V4g9SmmMyX8z/PIl/F0UMGs8kerlHUjPfz0l6X38T1xBHUOQdF9rgZXQd2fIPFh2CjwP
         xjRrnnexzcFlHrDN/V/XG7AgY4FO6N7jvjBvsd/+zWKaRhHBy0dbq4YSAAXXtDK5ymKm
         jXHZ0lQ39iVCpK/K/raiOntkMRItLBy0DnVyKOKHOQlFTi4m00zsB3a0asi4RP0Gbs1U
         hL2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798714754; x=1799319554;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z/ZMDTnH1Zmw0nM+oVzdI+s0mIbJVxyvsbdD8CBJhhw=;
        b=U+vcD5I3YGu3cGOx6+RFpNWXWe6cOAoQUcZVA64vk9ey6Mo9nuewbma2nLKAvh1umX
         Nz1god0DvUnCyjBjOrtDNKMrsrD1rKKvqfAuIHIBVW3oaYTfkQZKqDZn4KYmf8TT71ku
         2wIUuKSeWJECvv+ERKeRHnpnqUsKxzuU7uNpbn8RxWFkfm7gmCSTvpVFbArLm79MGxBP
         Jtem1tIi4RqFRctJKqcyUao3UfjSMXtSOIbBECn3ZWogXsXpOva4q3rorzTIDcuYXD/R
         UmAzy0rvy68yCst8u2ZtodHr2ZdV9He+fmNSqBb5QIoFvXWZOkJz7NigS+F4jXitcrTw
         Pb6Q==
X-Forwarded-Encrypted: i=1; AL+hErELICBsjCQkUx6ygsH4Wu2KMkHiVcAOSXqGLgTMidRj17kTWdGtnTMXxCwvX1qof621Wu1Nppk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGe4K2Dlf3s5zrpfuYlVAtVerG1wGgZGsQ1T7EqAQbXfqv41GHV
	cIWtKM/G5FVXvz6aqr0EBt4yzERW4KkQkIuNEiooqlEEKvHH74bMvxhZ
X-Gm-Gg: AZFdTZeF2HwZrJiX3LpwNhTYvtlKcyDDkn42JydZGvTzRqXcuFSQqT9Oj/5pt0/jHAM
	XSUwBBOGfZKYRjGREUaIeI7JJBmhX5shO6IQ1FJAoHe1qDy8G4W+06yQAHSnvEbUUEWO733zwpV
	yEQvF0rKRY+0tRUFLuLblNYtg2BnDYSbcgSuK84Klx59kkaTOv3k4PeJkktoF7QtQHrhiqoVdsm
	qmGclvVfCRws2mDALs59Ee005tvLfzsMtNVXrfhxUheyoevI+q3MCZQAzIs2whgUCen7BcIf+kt
	y+D6IWzh0rJ45lu49WolS9MV3+KFGHswxKdEqaQB34TsHRUEVeo4YLMjJXAQP44+fvAUEW3JB97
	M3+E/74RkG/N1BPbqFaMe1QxYY8f5Gh6EPiQLc5z0aOik8VGBb22SKOsB83CgZKU3Wyk8bDUBXu
	PTkUUO7d70TPQ1iYJ/xP3PeDTnjD3X14yyAkW8lcMrSCbxuIBUZUO1fhzQ0IaLubshZuKQjnM7Z
	IdQKEgXGSdHcdBDv2TjwucROkFScN6nbEzMvSNWADPTw0Jg3wG1xlyuX8XzGVbK+OaH+V7DddIL
	BWBZele4QBqm0/1EC32YaDMmNeH76ZKKEbl2oBhkiHtOeZJFjhtSKk2crw4ztSk1OQ==
X-Received: by 2002:a17:902:e84b:b0:2f7:5c1b:89b5 with SMTP id d9443c01a7336-2f765329481mr168878515ad.0.1798714754200;
        Thu, 31 Dec 2026 02:59:14 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm248742355ad.60.2026.12.31.02.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:59:13 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Magnus Karlsson <magnus.karlsson@intel.com>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 1/2] inet: frags: fix use-after-free of sockets in reassembly
Date: Thu, 31 Dec 2026 19:59:02 +0900
Message-ID: <20261231105903.1151-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261231105903.1151-1-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com>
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

Since commit 18685451fc4e ("inet: inet_defrag: prevent sk release while
still in use") the fragment that completes a packet keeps its socket. This
only handles the destructors that is_skb_wmem() knows. When act_ct,
openvswitch or netfilter reassemble a packet that comes from another
device, there can be others:

- xsk_destruct_skb(), from AF_XDP copy mode through veth. If the first
  fragment arrives last, it becomes the head and keeps its socket. The
  destructor uncharges head->truesize, which now includes the other
  fragments, but these were not charged. The socket is freed too early:

  BUG: KASAN: slab-use-after-free in xsk_destruct_skb (net/xdp/xsk.c:931)
  Read of size 8 at addr ff11000014037568 by task ip/64
   xsk_destruct_skb (net/xdp/xsk.c:931)
   skb_release_head_state (net/core/skbuff.c:1188)
   sk_skb_reason_drop (net/core/skbuff.c:1208 net/core/skbuff.c:1224 net/core/skbuff.c:1263)

- sock_efree(), from netem, see skb_orphan_partial(). If another fragment
  arrives last, skb_morph() drops the reference to the socket, but a vrf
  has already passed the socket to the output functions:

  BUG: KASAN: slab-use-after-free in __ip_finish_output.part.0 (include/net/sock.h:2322 include/net/ip.h:530 net/ipv4/ip_output.c:307)
  Read of size 1 at addr ff110000140c4012 by task swapper/0/0
   __ip_finish_output.part.0 (include/net/sock.h:2322 include/net/ip.h:530 net/ipv4/ip_output.c:307)
   ip_output (net/ipv4/ip_output.c:302 net/ipv4/ip_output.c:324 include/linux/netfilter.h:314 net/ipv4/ip_output.c:442)
   vrf_ip_local_out (include/net/dst.h:472 drivers/net/vrf.c:485)
   vrf_xmit (drivers/net/vrf.c:537 drivers/net/vrf.c:554 drivers/net/vrf.c:568)
   dev_hard_start_xmit (include/linux/netdevice.h:5501 include/linux/netdevice.h:5510 net/core/dev.c:4078 net/core/dev.c:4094)
   sch_direct_xmit (net/sched/sch_generic.c:411)

An unprivileged user can do both in a user and network namespace. The
first also reaches the host from a container that only has CAP_NET_RAW,
if the host sends the packets of the container through the ct action of
openvswitch.

Charge skbs with sock_efree() to their socket again, within the limit of
inet_frag_wmem_reserve(), so that they are handled like the others. Orphan
the rest, as ip_defrag() did before the commit above. xsk_destruct_skb()
can't move to another head because it needs the shared info of its skb.
AF_XDP sockets are freed after an RCU grace period, so callers that still
use the socket are safe.

Fixes: 18685451fc4e ("inet: inet_defrag: prevent sk release while still in use")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
The bug was found, and this fix and changelog were written, with the help of an
AI assistant (Claude). It was tested in QEMU on x86-64, also with PREEMPT_RT.

 net/ipv4/inet_fragment.c | 21 +++++++++++++++++++--
 1 file changed, 19 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/inet_fragment.c b/net/ipv4/inet_fragment.c
index f809ba8b5f7..3f544928379 100644
--- a/net/ipv4/inet_fragment.c
+++ b/net/ipv4/inet_fragment.c
@@ -571,12 +571,24 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 	struct sock *sk = skb->sk;
 	int delta;
 
-	if (sk && is_skb_wmem(skb)) {
+	if (sk && (is_skb_wmem(skb) || skb->destructor == sock_efree)) {
+		unsigned int charge = q->truesize;
+
 		/* skb->truesize is already charged to sk, and is part of
 		 * q->truesize. inet_frag_reasm_finish() settles the charge.
 		 */
-		if (!inet_frag_wmem_reserve(sk, q->truesize - skb->truesize))
+		if (is_skb_wmem(skb))
+			charge -= skb->truesize;
+		if (!inet_frag_wmem_reserve(sk, charge))
 			return NULL;
+		/* skb_orphan_partial() left a reference without a charge.
+		 * skb is charged now, so that the code below keeps sk alive
+		 * and ip_do_fragment() can use sock_wfree() for the fragments.
+		 */
+		if (skb->destructor == sock_efree) {
+			skb->destructor = sock_wfree;
+			sock_put(sk);
+		}
 		/* TX: skb->sk might have been passed as argument to
 		 * dst->output and must remain valid until tx completes.
 		 *
@@ -584,6 +596,11 @@ void *inet_frag_reasm_prepare(struct inet_frag_queue *q, struct sk_buff *skb,
 		 */
 		orig_truesize = skb->truesize;
 		destructor = skb->destructor;
+	} else {
+		/* xsk_destruct_skb() uncharges skb->truesize too, but it also
+		 * needs the shared info of skb, so it has to run now.
+		 */
+		skb_orphan(skb);
 	}
 
 	if (head != skb) {
-- 
2.43.0

