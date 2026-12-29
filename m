Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555389;
	b=ozFY3ohD6OYEz5LYXLDwJD0lxKbJP37pcSWDo5SYGG6Kd4tzcsy8kzUdebD1hKBMZdhK
	 3JpAjkNJfsIM9t47KPXEUiaNo3YTIUXODLAYvkPIen340wFq/uZRLAiUl7jf/uOgbDfm/
	 dw3F8ufbQBZkIDHeyaYkF0m+J0n1N6YVM4/rh9tQiU9FWVPuxraesYVjzV6dll21tdveB
	 QC1KnAPxsr1TGkav/kAQUBHvtCdOFf9qo5au5v7r3dwYZmPPKtAjxaUec+ltlDV0OB22W
	 g+fJivvyIZchgOuS11oDkW1nCoETVOxPhmplzVZ73v3Qgj2ScoOfnoob7R6YlbidfMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
	b=UGm+QlT4nrXiKr96+pdfzu5yHndb2Yjm2Y3jG00pc8h/geRdf01fkZlXQ4BorffC9a0N
	 e3zW8JjevJBuxtdImS0MtwOgYHNyf14Ir7c4sZC1KpB8dDBaFTgnLmtsxlVDQwA3MaZdW
	 AR0Re7jNhzsKmYjyIxsBXEGuFZdch+kyR7Wa3mqNz5BsTwiJ3LSj6azY2r4nva/DK312Q
	 LVfz7AR117PdU4f6BoAXc1FxHGCsbybwOW0Zk1l+LZP6HG10wDE4frwXxJAit1a3EHOPi
	 oCINJkUeF8UvFkvkETMQ6ThHJyuRPevgruVxBWiCduCBdYx8FXc1hdIsUf8MJEDF/Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrESTkpV;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07CAE606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07CAE606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZrESTkpV
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3382112a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798555387; x=1799160187; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
        b=ZrESTkpVMC+N3dMIOoeXjMTRQtCy+Dsxtl4cJCYsPrdtsG/VEw/E3PrP0fN4PHBaBg
         C5BRpJAIlAg58acQoRELS8JKkm1EyOw83qEjuA2WV8a11flrmidS6tqqcC8gCBcYTsk2
         CVpoRczOS5YNobJ+uopu++P0TZ41bTVX0bMMRMqclbsQBCwIA0h3WAwrWM07UFACC9Wh
         SnSc3YvmWYe9fKsQnmEBonLcNalIxJPTIfy5/6YEXwz4WuB49JlpO0KqpgWdYIiQWXRj
         YbdTO26dEpN2OIVz7OKC69NXBSx5DpPvWE7LWvHDkmcTUKbQ3nvus1ZJ1DIHdC39z7aR
         O+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798555387; x=1799160187;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=15E4mTqiG/1BSEgiYcrdabx6aeXL+l2h84W62XghSfU=;
        b=zs83V062gEpQ3aofyp8t4ulVOCslj2rZe0KJHQqnIoj3d1P4hdDxEjZrc/23KwxbMa
         P25cwG/EO0asXJHxoNlDs+k+5sM6QTWJUrFSAUPjR2B9C2JsKbiBQuKWQrdJD5o9UY1+
         5psQNbJTongHtcRRrg28Cq3dU6SE+KrlKyRLfZRsBMOEx5o8nhiNjfKhayZiQ67qO1gF
         xboraHyGBrqzL5KHkVuhYJyG/w+GPz0vrsYbs7ihh2sSHt2643411ry0Vp86bLh82p8+
         rdoFi/YjfHjrYHAWcTt+UCFd6K9ObDulWdCzdkYabiR5np4dluSNqRxVe2zR41ImkVPv
         tj5A==
X-Forwarded-Encrypted: i=1; AL+hErFBgDhF92VyxWjz9JuA1ZGlS7t7VWgEgmYOOaVfYfMHtXVMXVGf6czMJ9lb4B2Y8NhCpzxJ+fY=@vger.kernel.org
X-Gm-Message-State: AB4q+uET86FWTY3CM//nUDJv91geACk7rGiLUBaANSefN1hMXa9+qCra
	NIBy7W8Gg0SjMIITig2XWMxMXyC0vIpRMWeBgiAuL4wy1rbqjGhacEEm
X-Gm-Gg: AZFdTZeK1nW8b8D7dnYiYlAmTqmnaULXaOP2SxNp9g8rd2BPjc0K+5ZEFiT5oEK3BMM
	G5ZRWgASbxX45mVU1rQw1Wy7+h3+44xrcKRKS8AXNPKP57nx+uRzYmCYtLJZnKF5/GsGPGyO9HN
	ESXoPJ6dguVh8C3AvBUAYRXxvYlTk8DvyW4gq6svd2tbmm4ye2r+l1p/u63jt1Mnc8uqUuqEFV2
	dRpTBVDAFtMvf5QFVy2lXmj+iZBomMzWjBDu75vwwmLX6H6WRQaB+QWLzlRVn7kUtVfUvO09dtl
	OWKWed7qhU+DzFPg1UzqJo7i6Xlbstf8I9JmbdLbVXX+C3RvS0kgJ1TfgIJUaeXpvePlnKH1oZ1
	wpindBZn8c2nehLuy02DJrcCXY4Mwen6IDhYr3/xAyoc2MKjaGPCJpcyFsgQoeCF6Evj2tMAeJj
	mru3Dj6qx+zw1r17U3VIcKtNUmYWxartxH6ZSeuUC2N2Zs+Fj2KpG2Y2Q3BFcEsrwOp62acNEi3
	XtEFH55ydWFrXBJC7DoCLN6lmrESQjO3CRzWb0LwIJ7H2N2fAYAvYuR5EruwwTziWY3zWliqMDJ
	SUwv2H9CsdY2D93e96D6nTbG41P14dZYQJEFUXp+nXi7xDIqEJgkhL+KrMKbd1VD6ug++zuR0P9
	rLSlyZmTJM4Eulrx+uhXsWyw+4FSRFmC+Zv34LohnI6Hb56tKATdghio=
X-Received: by 2002:a17:90a:e7cf:b0:3b9:bbb6:ba56 with SMTP id 98e67ed59e1d1-3bbbb452e45mr17862387a91.27.1798555386758;
        Tue, 29 Dec 2026 06:43:06 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d143adcsm21343328a12.14.2026.12.29.06.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:43:06 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: 3chas3@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-atm-general@lists.sourceforge.net,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v3] atm: fix use-after-free in atm_pop_raw() and vcc_destroy_socket()
Date: Tue, 29 Dec 2026 23:42:44 +0900
Message-ID: <20261229144244.590-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073241.492-1-sid753855@gmail.com>
References: <20261222073241.492-1-sid753855@gmail.com>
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

vcc_destroy_socket() does not call sock_orphan(), so sk->sk_wq
remains set after the socket inode is freed.  When a driver calls
vcc->pop() after vcc_release() has completed (e.g. solos-pci
pclose() failing its allocation or timing out with a TX skb still
in card->tx_skb[]), atm_pop_raw() dereferences the stale sk->sk_wq
through sk->sk_write_space(), causing a slab-use-after-free.

Additionally, an in-flight TX skb only pins the struct sock through
sk_wmem_alloc, not sk_refcnt.  After vcc_release() -> sock_put()
drops sk_refcnt to zero, sk_free() decrements the sk_wmem_alloc
bias and defers __sk_free() to whoever drops the last wmem unit.
But atm_return_tx() just passes the "reached zero" result to
WARN_ON_ONCE and never calls __sk_free(), so the struct sock leaks
when a TX completion arrives after close.

Fix both issues:

1. Add sock_orphan() in vcc_destroy_socket() after vcc_remove_socket()
   to set SOCK_DEAD and clear sk->sk_wq before the socket inode is
   freed.

2. Rewrite atm_pop_raw() to follow the sock_wfree() pattern from
   net/core/sock.c.  When SOCK_DEAD is set, drop the full wmem charge
   and call __sk_free() if wmem reaches zero.  Otherwise, hold back
   one unit of sk_wmem_alloc across the sk_write_space() callback to
   prevent __sk_free() from running concurrently, then drop the last
   unit and call __sk_free() if needed.

Tested on v7.4.0+ with KASAN enabled.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c |  1 +
 net/atm/raw.c    | 19 +++++++++++++++++--
 2 files changed, 18 insertions(+), 2 deletions(-)

diff --git a/net/atm/common.c b/net/atm/common.c
index 81195727fa1..488d309b481 100644
--- a/net/atm/common.c
+++ b/net/atm/common.c
@@ -190,6 +190,7 @@ static void vcc_destroy_socket(struct sock *sk)
 	}
 
 	vcc_remove_socket(sk);
+	sock_orphan(sk);
 }
 
 int vcc_release(struct socket *sock)
diff --git a/net/atm/raw.c b/net/atm/raw.c
index 87d136c7554..936271591a9 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -33,12 +33,27 @@ static void atm_push_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 {
 	struct sock *sk = sk_atm(vcc);
+	unsigned int len = ATM_SKB(skb)->acct_truesize;
 
 	pr_debug("(%d) %d -= %d\n",
-		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
-	atm_return_tx(vcc, skb);
+		 vcc->vci, sk_wmem_alloc_get(sk), len);
 	dev_kfree_skb_any(skb);
+
+	if (sock_flag(sk, SOCK_DEAD)) {
+		if (refcount_sub_and_test(len, &sk->sk_wmem_alloc))
+			__sk_free(sk);
+		return;
+	}
+
+	/*
+	 * Keep one unit of sk_wmem_alloc so that __sk_free() cannot
+	 * run until after the sk_write_space() callback returns,
+	 * following the same pattern as sock_wfree().
+	 */
+	WARN_ON_ONCE(refcount_sub_and_test(len - 1, &sk->sk_wmem_alloc));
 	sk->sk_write_space(sk);
+	if (refcount_sub_and_test(1, &sk->sk_wmem_alloc))
+		__sk_free(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0

