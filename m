Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798753151;
	b=41hcDz9w/3yv1hKF7Y4HDlzTPIRfc95bFo6c7Rck7rF34OduJJ8G5ehedpV1/lRg58aB
	 PwU0tDIJPaFeIXrZbldGafVJLNnbADjj5MSVGzotsSh8BBLZ8Z5iWc27y3LC2nAJMeBte
	 0IlPkmkMTi1jacQtLVBumd7C3+2PeMMdiaQFFkWU+OU6guPIl/BiUljuRQFvxppJxGtlX
	 RRjcCJAGQU/llxMTDg9p1BLhEBGONVQsyThjAAnMgqmOzZsdRW6awTtgdCVo/MXGuD9l0
	 YqAQKIrYMDkMAQdC35uoXkjPI1vQTs2mIf2RurSVnLT63rDJErAfRRoScpS9xzg6tkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798753151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
	b=mPzehYpNtxb3TtR6vY5UT52y6isGWnlqSzQqkIRPfvbLd0P+Yi7kOeqXIMr7clawKpUL
	 ixIHIv4AJzFRrBOieTPRfgFfu39VVDvt+i8UaahjIPx/Lw/NS2ER0hqbkqEEwGsV9S2zP
	 mcJzD/ZH9zbwknD2rykzcGbhCI4/eAD/xRc7kHbU/wP/p4X+uh3ZAWun+yqP/TrGEEW2N
	 7CXedGaVXjgNBomLeeyUURhsVS4nO2xuRbcrj4a0t8E5dCUxX2HqHtpkYqo3hbVd8tRlF
	 rAH9sjprmxs239TnXcEhVRznIHWVtVOtCm9dbo8x/NynPve2ZqdTMsj+jxRGR8s4H8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6oAGiON;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2455F606A31F
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 21:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2455F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a6oAGiON
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-926854129c9so31175316d6.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 13:39:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798753150; x=1799357950; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
        b=a6oAGiONdlJGyDtdMhbjIa+GhxTRySF3Y6EV+RjADVRK7HmvCxTABx9eyof83YApDs
         52pW13ZnhOPUkpNtYIZ4DpYvreAxrGqEM3N0/1or6uY6ajJXN2myCpmpZej4QxksMPyI
         zVVJBlEuUhRu069F1rDneNJ/S93rgo4NjAdIr8K+ZG+bFeG2OnWvbPVifSDYRd1bYr7Z
         pw+PEmofUGCyJeA0iXR606mIS6Sl11IR3mo7Ph7cqFDrM8kKuq+dxmHLhY5m/K8z6nZV
         KnF7r5Dqe7++LZhG/ed9h+hMg/U7DsvRf0yReKYhXnGae2xrjEbqFXl4QOa7z0FBOvIs
         y7Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798753150; x=1799357950;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e2Itbt/XSpHVchEBHpwfpkUKwgfLDM7QuGDjdC23f/Y=;
        b=qhmqVcznOlyCNo6LCNz68qZAXwrJ+4I5trobo/nXzHOwhcclJ4eWYPUlnFH1/jzNiv
         /PXPIhoo5TAWTTtgEwV5efexnCO7SbPtsY2pkwzj5AYH3X5+HT8woqherRz/OSrHO02W
         4SaAGfHXkj/vjwX7i+KPdX2YZ1+Tr0L7RmYKfdYoEJsKV/4s1wT/WYXLx2pHBLnQxFqN
         MWmM+PUEIZAWbR2m2ijiBGxDHPVSnroXrtOGBxQB35FzjsNM7/muLs/1yrau5V0lhlTI
         l/s/JDLLf3g1wkHqf3NGDQvWpMzJ0CuYSwCBDg6qePlGe+owr31pvnaQUZC+0w/R6BTR
         pPpg==
X-Forwarded-Encrypted: i=1; AL+hErEvyrNqfXA8q5+K/emC+f0gcbhHNnIkaVWpflnweVGxYGzCyUEuFB4eTWDt3sYuc4LgE5wTpnQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFP8x1Q5+xq6rakVmOGDQPaHOAuInko5eUARetOzf07peL+oog2
	lzfVKbU57wJFnIrfI4m/sgvsjkNDZyWDljMsfGUrdKBD3P60NmphRZ15mLOJ7CCk
X-Gm-Gg: AZFdTZc1EmPJrF/9H++Fq9wI5SRhXnG9Mi7gw94YmGN0n6UNklL04IkoDPkmlQ1+vc4
	GHJHJDoRaFgGyiPz9g1rCa/5Wa4Vy7fa8o4z73PKW9qg70NhejbCW0f6j0GLTExCnmqW6e+gBtm
	zpyVscuAd206Fh8gV7bGuSVYocDiSrI3bRyAWrielDUSOidhpRvie2i6d/mw3+AFxybP++1VNT+
	4APmoe70q1HtRDI0VzvjMUOLhxel1gVg8i73FzQBG2320wcEp/3Qjhw8D79lpqbVHqM2e9ZDgmM
	YRfwTDRUr7GToIaWxboQ/apt1fTrfugwNd7ilTpqqy3Gvorz4Y7lsB/+7Ttzw7ub8UihtI8LBr9
	A+VTLp+NJSYVFxZ1TsTf0JA35HYpzTPX20rWmkStvCDnNTYIM0Px/dnhM0dz35GlJ0IrwRVXIff
	Q/cd8lid9W8fzphytQxt3RgLKI8iwdVSTV9YkaduXshUSzAajz9tX0zFIOioLULMh1g7y06LvY9
	cqGD1dfY6N1KEVWqqjIcgJx6BVKakRPw0EgjLb/blnuGACnVzBRZGzNoc/dmSsCE/UOFBWEGYaw
	1Vvh7EjAIb8h22Me1rjbowEKj8W2qwipo9TpXHkawzAnG+j2FaD9Dw==
X-Received: by 2002:a05:6214:d4c:b0:924:991a:f8f6 with SMTP id 6a1803df08f44-9249fc8afb3mr595334666d6.31.1798753150082;
        Thu, 31 Dec 2026 13:39:10 -0800 (PST)
Received: from [127.0.1.1] ([187.15.141.74])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9249faef6c8sm252753276d6.2.2026.12.31.13.39.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:39:09 -0800 (PST)
From: Nicholas Dudar <main.kalliope@gmail.com>
Date: Thu, 31 Dec 2026 16:39:05 -0500
Subject: [PATCH net] ip: do not write fragment headers into cloned
 frag_list members
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261231-ip_refrag_fraglist_cloned_member_20261231-v1-1-8240cfba6509@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/z2NUQrCMBBEr1L222CTWkGvIhKSdNuutGnZjSKU3
 t1EwZ+BGd7MbCDIhALXagPGFwktMRt9qCCMLg6oqMseTG3O2jRa0WoZe3aDLTKRJBumJWJnZ5w
 9sv2TfdeYS9u6U60N5L019+j9/bpBxAT3XyhP/8CQykvBvBNUnl0MY4kyeJydJGTY9w9B4K9ir
 wAAAA==
X-Change-ID: 20261231-ip_refrag_fraglist_cloned_member_20261231-fd32955a4012
To: David Ahern <dsahern@kernel.org>, Ido Schimmel <idosch@nvidia.com>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, Nicholas Dudar <main.kalliope@gmail.com>
X-Mailer: b4 0.16.0

The frag_list fast path of ip_do_fragment() and ip6_fragment() writes
the header of each fragment in front of the data of a frag_list member.
It leaves the fast path when the head is cloned, but tests the members
only with skb_shared(). Reassembly makes only the first fragment
private, so when a datagram that was reassembled for connection
tracking is fragmented again, a member can still share its data with a
clone. A packet socket on the receiving device then sees a header built
from the first fragment in place of the bytes that were received.

Take the slow path for a cloned member as well, as for a cloned head.
The copy is paid only while a clone of a member is held: with a packet
socket open on the receiving device, forwarding of refragmented UDP in
a KVM guest was about 5% slower for IPv4 and within the noise for IPv6.
Without such a socket nothing changes.

Found during a search for writes into packet data that a clone may
still share. Reproduced on an unmodified kernel.

Tested in KVM guests on x86_64 with fragments written to a tap device,
a conntrack rule in the forwarding namespace and a packet socket on the
tap. The socket's copy no longer changes, for IPv4 and IPv6. Datagrams
without a cloned member keep the fast path, and the payload is intact
on both paths. netfilter/conntrack_ipip_mtu.sh passes.

Claude Mythos 5.2 assisted with this patch.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nicholas Dudar <main.kalliope@gmail.com>
---
A report with reproducers follows to the maintainers only.
---
 net/ipv4/ip_output.c  | 8 ++++++--
 net/ipv6/ip6_output.c | 8 ++++++--
 2 files changed, 12 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index cc192ced800a..16575d6205a9 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -840,8 +840,12 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			    skb_headroom(frag) < hlen + ll_rs)
 				goto slow_path_clean;
 
-			/* Partially cloned skb? */
-			if (skb_shared(frag))
+			/* The header of this fragment is written in front of
+			 * its data. Reassembly makes only the first fragment
+			 * private, so a clone can still share the head of a
+			 * member that has a single user.
+			 */
+			if (skb_shared(frag) || skb_cloned(frag))
 				goto slow_path_clean;
 
 			BUG_ON(frag->sk);
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 9efc336e3a0a..dc91aaa78360 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -978,8 +978,12 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 			    skb_headroom(frag) < (hlen + hroom + sizeof(struct frag_hdr)))
 				goto slow_path_clean;
 
-			/* Partially cloned skb? */
-			if (skb_shared(frag))
+			/* The header of this fragment is written in front of
+			 * its data. Reassembly makes only the first fragment
+			 * private, so a clone can still share the head of a
+			 * member that has a single user.
+			 */
+			if (skb_shared(frag) || skb_cloned(frag))
 				goto slow_path_clean;
 
 			BUG_ON(frag->sk);

---
base-commit: 32e1a480465c3651c2afcf064910df15726ba5c6
change-id: 20261231-ip_refrag_fraglist_cloned_member_20261231-fd32955a4012

Best regards,
--  
Nicholas Dudar <main.kalliope@gmail.com>

