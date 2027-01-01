Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798800032;
	b=Fo13n8TWEHmd7JH7Fk4NRC0bJyL9UBdnMraoSW5w0OvZKV3KhcLvFYQ6eoOVBQhhn3Iy
	 MHIoOzPxzo9hEGqrW6a/p6BSt1WMj6fgVLd39vN5bWP6/2qUcSzT954M3M2bF8Efuu+Tw
	 63Z570/N+t3DDfHQT3+UdaJQZ0ggw7GriuFqOfPlOpNflxpgfzJyoVIBFCGxRXlrFgjxW
	 vXXFf4tn6YJTaW/YQDqEOjH+4zZclei+nrzKWb6NkzQLjLEvY6j+EFzfLfHyt744K/pRp
	 UtkN5kHbUxrzI2QMWR77l3wd4+OOW9WSa6ZIPSbbHOIh8I+FNi6pszS06B9VNWfZD8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798800032;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
	b=My2jwGYZMWiM3qRs31KCdyXUi/FMcdsTS4uSBKbszmAux52v3nIpzw6J8HU3WwRaBMWe
	 yhq9FiA5RR4vKpyRw5pmvruwvuOZkRppXjF61Tf1N2gYzSKVP9dNsk2bcZMPSLlgp5PH3
	 MySLpldh4w4H4gATFfXxMCdHcFrkbp6NhmZsCykPhGbYqyrZ0D6TCBHCrsUpqj5OojjOd
	 FfQVd/U9T/qZF7ffd6MTSCDYRuSzpxKIFgy+Zh2cFguckoxn9pYDT8vA3kF0nT0X9GxKo
	 nUbZaYQuc5/2/04f3VdrIblN34i5Yo4+0QUi6keiga7Ows9+3YGnznBqPlHso9TFb2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4kL0I0o;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81A3606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 10:40:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81A3606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G4kL0I0o
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f59c999af7so59174325ad.2
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 02:40:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798800031; x=1799404831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
        b=G4kL0I0oObaPFzA7ZHkWPk2XKVnIx7AeEtPKMxDKwtqjFEoQEe066tknK/LlqHpag1
         ozuW636l+i1iyW+HOUHvTM+RksYXbkhrrvUNa1B7K146gUZ4l4rtQ4Ow15VLXdcktf/f
         exyDuyKyfJ/Ll/w7eT2bsOJs3UUWJ2yME1VgPIZZpLP2aS3xBv9mHNFUZXlPmsbTOgGI
         vqIMjOAGmx8AQimQrF5xSLfWaQAHVlxdLuiydWOIx/zgz4W4UVjcsl0LbEgjLrBjjI4f
         6xKeUENQ+NB0p0NVwz6T2e8qPKSD4SdvEQ/WTSpxYVdtjQAp5aWzfG5SAG/U+fDpL8Yd
         cg6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798800031; x=1799404831;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QSqSs9JmKejVZoDeg94eu4+qStKSaumPFNsAyc/TfkY=;
        b=J5NvyedyMmIJawZrd3IVCL/wlovVE8UzMDVDvJbYF6lPxCEep6bnPQkbxx+sGoNq7k
         qfftltqD6ksNhd0VQEgPkZ3pwh8Emq7MhRfUQwzYRhC2cYr1Gug9ehUTdEyikWIXglz5
         wBuQeOk30/HtTRGZWSGhalMoUTVj0GQBHBd7CvG7RQ0c8b99A0igjfz+VQMUo6HxMAz3
         qlMYOAWqzCPg/rq5uPMnzqd9ISno55kl4rhrVU4JL/U5ixaWApPFIw7JH1MahNGZ3CXz
         d8sBPfHn85rwDblfsoN2rc5fi42TeIWCxC2EjXAI9QijdoHDX3wN/X2HPxBvE8BkIwLZ
         Ktqw==
X-Forwarded-Encrypted: i=1; AL+hErE7HEAhRcF7jSpwtVPvLO6F/qMWzESm4x/dWTUSiUAg0C/qYlnqO0hg5DVNn7d/hei8d72I/DU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZ6c3DT17S0SvBf7pPQ0mFB9bbUjMURxyDm4AWFZqE7CMRjiGV
	T/XDFbU3pUM+byN/ApZYREF/uLKDMRWP7qLHxQKmeI9XSC/LPadLLyOT
X-Gm-Gg: AZFdTZfka4Souv9zEO/0bbqIMit5m2wy+dsEeUqrEpHxTNI6PtfgAsVh34e6a42Or2a
	hL7CEnT26kc6bIKkBw4Hwtn6DqOW+2CDJsKAsHBA00D3jrz3Ij30FX/D5em85HLuURO7iX/3D+t
	I48DYk9Zd6hZP/0w6seRPUG9pGb4Qv/AZwEbX35GHY5nsli8MhEEbVekVBH9uud1BqikUU6lnuI
	mNx0rTYkVClmJ1bmW4KVFsALnGSmhXkgXnZI83Fn8VuPC3sH8f0V8/iCHr2QVCxKOtEXCBVKgat
	wU7FipOpmJUFY/JY+Nly5YLxic+TCdU0stK/kynS416VjPce8RxC//5yAKOPAv0O11+OhPMkFAL
	GKKJuF4hF1RkHYO0KbBCgTH2OKlV2LoQxLYOAXr8KcQcgOza4gKFAOlORyQ+UwTi6Xk3e56WlvB
	fqm/1Ybvr5reORIKbkUcPRcSBBW8mrICOjaLNqHBWjru0zc5utgd6ekjIoehiOGSVcBteFxpy5E
	ZblBO6XOLN43JPEZLWTScRvn64d1/Byt5+sRI075oWRyAfQpBeIej95i5TJRFWXhbxB41Gq+pv4
	UYMWoeeVD/kvlNYpLkb95hMtMPXd4p3/9k/ic7GHuZnMMenFKYzgX4+1GKAn0/wqGNWD6CBE99D
	INFXNR1p70Q==
X-Received: by 2002:a17:90b:4a4e:b0:3bc:4920:aa9c with SMTP id 98e67ed59e1d1-3bc4920ac5fmr15982416a91.17.1798800030988;
        Fri, 01 Jan 2027 02:40:30 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm55399738a91.8.2027.01.01.02.40.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:40:30 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] l2tp: fix use-after-free of the route and device in the reorder queue
Date: Fri,  1 Jan 2027 19:40:25 +0900
Message-ID: <20270101104025.1964-1-sbfmt06@gmail.com>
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

The route of a received skb is usually not refcounted. It is only valid in
the RCU read-side section in which the skb is received. But an skb that
arrives too early stays in session->reorder_q until the missing one
arrives. The route can be freed in the meantime.

If the session socket is not bound to a PPP channel, pppol2tp_recv() then
calls sock_queue_rcv_skb(), and skb_dst_force() writes to the refcount of
the freed route:

  BUG: KASAN: slab-use-after-free in __sock_queue_rcv_skb (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1475 include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327 net/core/sock.c:513)
  Write of size 4 at addr ff11000014503a40 by task l2ro/57
   __sock_queue_rcv_skb (include/linux/instrumented.h:112 include/linux/atomic/atomic-instrumented.h:1475 include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327 net/core/sock.c:513)
   sock_queue_rcv_skb_reason (net/core/sock.c:536 net/core/sock.c:527)
   pppol2tp_recv (include/net/sock.h:2579 net/l2tp/l2tp_ppp.c:227)
   l2tp_recv_common (net/l2tp/l2tp_core.c:692 net/l2tp/l2tp_core.c:740 net/l2tp/l2tp_core.c:1001)
   l2tp_udp_encap_recv (net/l2tp/l2tp_core.c:1105)
   udp_queue_rcv_one_skb (net/ipv4/udp.c:2486)

skb->dev is not refcounted either. A socket filter can read it after the
device is freed, and dev_forward_skb() uses it for l2tp_eth.

An unprivileged user can do this without any capability or namespace, if
another host sends the packets and the routes change in the meantime. A
new address on another interface is enough for that. In a user and network
namespace, the user can do all of this alone.

Drop the outer route, nothing needs it any more. Replace skb->dev with the
loopback device of the same netns, which stays until the tunnel is gone.
dev_forward_skb() still sees the right netns.

Do so for every packet, not only for those that have to wait. All of them
go through reorder_q, and once a packet is there, another CPU can take it
out and deliver it, in an RCU read-side section that may have started too
late to protect the route and the device.

This changes what a filter on a PPPoL2TP socket sees: SKF_AD_IFINDEX,
SKF_AD_HATYPE and __sk_buff->ifindex are now those of the loopback device.
__sk_buff->ingress_ifindex is still that of the receiving device.

Fixes: 9e9cb6221aa7 ("l2tp: fix userspace reception on plain L2TP sockets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - Say in the changelog that a socket filter sees another device now, and why
   this is not limited to packets that wait (Sashiko). No change to the code
 - The route may have a refcount, fix the comment (Sashiko)
 - Decode the stack trace, and move the note about the AI assistant below
   the ---
v1: https://lore.kernel.org/netdev/20261229015131.152-1-sbfmt06@gmail.com/

The review also lists three possible problems that are older than this patch: a
socket from bpf_sk_assign() without a refcount, packets that are queued while
the session is deleted, and the sequence state, which is updated without a lock.
They are not addressed here.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 net/l2tp/l2tp_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/l2tp/l2tp_core.c b/net/l2tp/l2tp_core.c
index aec84c8893b..f76ffc81b44 100644
--- a/net/l2tp/l2tp_core.c
+++ b/net/l2tp/l2tp_core.c
@@ -983,6 +983,12 @@ void l2tp_recv_common(struct l2tp_session *session, struct sk_buff *skb,
 	L2TP_SKB_CB(skb)->expires = jiffies +
 		(session->reorder_timeout ? session->reorder_timeout : HZ);
 
+	/* The outer route may not be refcounted, and the receiving device is
+	 * not. Both can go away while skb is in reorder_q.
+	 */
+	skb_dst_drop(skb);
+	skb->dev = tunnel->l2tp_net->loopback_dev;
+
 	/* Add packet to the session's receive queue. Reordering is done here, if
 	 * enabled. Saved L2TP protocol info is stored in skb->sb[].
 	 */
-- 
2.43.0

