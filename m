Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797953872;
	b=d3xe0F2XWvi7fRgv5JTbyuE0XC/LQhmZcKlomDZePb+9RvDwFShXr0SYUXM/BEY5herw
	 cTmIA5PU67T1xU+672iOTftDjphEjycsGWc6U+U8+ZvfvqB8W6RH4d8T0asQxGu0KB6e+
	 Rw5IpJF6+ui1I1gp+mD7TKSaLWeEX+AHndEGT8GrX/xd8hW6sZQP337Gw91mMDQ1UUmdT
	 FqAePqjNUtLZJh44bO5jzDPZ3K/FrDGp3wNbNbjxFbslb5ctSuDfp/4GFHLyX4abShD1Y
	 h5mxXBtCuBoDOgqlTZv3psyp+TrC191G0Ck92mCdLLr67e5eDKEVSto+PvULy4EO56g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797953872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
	b=QhByuItNUuCle3nntfKFGW0820E+sHN+p5CAjOa+E+pbobIulWPKIYLAp0wf5L8cJ1oT
	 oD7N2brB6FTlOqZXo6UkbrMXPIM+S/dQ7pqwvoRxzdM92WmyZdntjF7qe+Lw9+kH4IB4+
	 PhOV2sME9YSrBw7yc1yJhZXe4g+mH0UHJi8SNzOZwWLgA5efvDQm14yCvkp2MpO70wB7q
	 IMzFHV7a/N/7ROhZGb7UoYYA0PThskoD2cEJGqEQswery4KLLvcMkJISDGcOwtsjG78xW
	 xJHvY9iiwiOWQ3cWUQjD2d5Dv2xygLsE8QThYBuMA9vmDpguH417n2dz++xHNfNLchg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu1IzWIB;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CF606A336
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 15:37:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5CF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vu1IzWIB
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7607efdb3so7390715ad.3
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 07:37:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797953872; x=1798558672; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
        b=Vu1IzWIBOlPjIYNtHw7N+lV4o6xilOL8EuhiKenAP0NzRLnJdNtLBca7ItIXtRODuK
         HJYxmNQyVCCguSpEEk2WSHhgrm1zbXmTnfo+H/uz8PZjAjpKFySMUHgK2NVXajrAkI5M
         8K+sj3p4o7WjmpoQZ8xbBMWHXXjhoEmko7CdcU1mlbTNU0s9SayP4DMQCGpvyzt9MiRQ
         JUslED/VWN+FtRTX4xSHtqKafwso1U4Q+7Wy6HbNTEJNdNiy/3vh7vrFznxD+DJftZAP
         dBT6c/MwzHQV5ok/rEkwGQZ/iJbZ7vRRRgEONqg6Zi0lrxkuSxjxDZy2IgsxyXbLEA8p
         IbmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797953872; x=1798558672;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xXH2cwhaDZrS9QSAtUqW+t8ue6hQ0HksWdLZTSr2jiU=;
        b=0Gg33MvpkSX9rHbSuzL0ZxxEIa6CSNQpLIZmXiZeYD8ql0CbfeqS66MhWv1cb4Ulqx
         NJX1ck7mCEzo3fIN2VszSFuhssbMIijJck69mU+PYxrCB1ORHjHvA6Tlmws1dxBOZSrv
         vlThD56c8uup6rccnaI5rlq7GYBBYQSsrIfGreh0X1QijQtOhp/h04Y4a01bUU0TErgC
         Pn8gdCj2q1yGNxmbtgcsHDNchpJ2L+pEd/Q6oBizHVgJF0xhJDYeOqrBiutyA7uFAg0t
         sv2BD7J4RebZEaJ1anu+33cXJDbo4Mz2p7SHecXwpI/yrm/ZZQPuEgF4KUfOBZkBN73l
         Rq5g==
X-Forwarded-Encrypted: i=1; AL+hErHCJCUXNVCitOtc+QE94wpWWEWN63ZfYdhRAezFCeQIm+i0Lin4Sy0JPVxX2EWOI8hRV/RtLgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGunK36r2nWvHMm7cKDpU0kngvOnuAm/B4l1AI3UUN5HYmKDiJe
	Q3EVNY1j/XZShHcAAbAArvDWiXsKIsKNvEVZjfPHiwJUfuw5/X9TVBJc87/sK7G3NRY=
X-Gm-Gg: AZFdTZexoMvq6NnVjBDkJWeb8oNFRmyW/NH66DyJu1qDVBF2Z+WPoTgtt7a7/jyGEbl
	QGonyNKa6pFUZHcuiYA40kMTuwtXDweG4gtI23OdCHQLLohzL2GZe5PqXpCQVeZLqlsi2gz+RJ+
	4sOkhxStd200tbfqV9eNpCFlMSg1WMXOqMeSlkt4pF8ls9/aiQq1bYDSXKpTiHNS7c3YXKH2NJG
	dxCjnmI2AgaSxW3MNmjrnNldIqxtdbkL5ycxq8s7QdWE3AB8/r8wCklTkwGQcFuY5wSzgv1vGis
	55b23xnGbJ0TuVpnQqtLqFecMRSEI2P8nkMiCIqC1m8vBGC+w5QJTZdoJ2X5jdWsEc+NNArjuIG
	sC+16cxpKEeFhJAEBu0sj7zAk0PPVp2g4Plz79WGRhR0f1N/VsjipH+gt5YnwWCWekVM3/9/Wd5
	kos3g6a94sHvBngCIGQ/iJC8n/uo3qWENfDYmC7FZ94wPzahUiC5HQYYbuP4kDaMZw9UAg2kmdM
	pP0lxBJpoiG9VkTHK5/omZY0VgQGMTI/J+gnL/7NBH4OV4mnKK/lqNJZ0DFoY1W+TuDKd2NpQXO
	ey4V6Sr3DMpMAVUXz+rOtRi243u33EuhN05Mnd/hDA0k2fqcHuUTNFJ/nqkS/4CmWp9EQHVoa7Y
	gq/zzmz8DHftd+IwCl76V5dD1YpBrI8G+DXLHywBIEcUs93sHShrT6y0=
X-Received: by 2002:a17:902:e804:b0:2f7:1b60:cc16 with SMTP id d9443c01a7336-2f77210a838mr21999625ad.6.1797953871849;
        Tue, 22 Dec 2026 07:37:51 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm43188335ad.76.2026.12.22.07.37.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:37:51 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: ms@dev.tdt.de,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com
Cc: horms@kernel.org,
	linux-x25@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH net v3 1/1] x25: call sock_orphan() in x25_release() for every socket state
Date: Wed, 23 Dec 2026 00:37:40 +0900
Message-ID: <20261222153740.522-2-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222153740.522-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
 <20261222153740.522-1-sid753855@gmail.com>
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

x25_release() calls sock_orphan() only for X25_STATE_1, X25_STATE_3
and X25_STATE_4. The X25_STATE_0, X25_STATE_2 and X25_STATE_5 paths
jump to the end label and skip it. When a peer clears the call before
the local socket is closed, x25_disconnect() moves the socket to
X25_STATE_0 while skbs charged to it may still sit in LAPB queues.
The subsequent close takes the STATE_0 path, leaving sk->sk_wq
pointing into the now-freed socket_alloc in sock_inode_cache.
When LAPB later frees those skbs, sock_wfree() calls
sock_def_write_space(), which dereferences the stale sk->sk_wq,
causing a slab-use-after-free.

Move sock_orphan() before the switch statement so it runs in every
state, clearing sk->sk_wq and sk->sk_socket before any path can
skip it.

Reproducer: set up X.25 over lapbether on a veth pair, connect,
let the callee close (CLEAR_REQUEST moves caller to STATE_0),
then close the caller while LAPB ack_queue still holds charged skbs.

Tested on net-next HEAD 73726e7bf8e (Makefile 7.4.0-rc7+) with
KASAN enabled in QEMU. KASAN report before fix:

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x85/0x100
  Call Trace:
   sock_def_write_space <- sock_wfree <- lapb_frames_acked
   <- lapb_data_input <- lapb_data_received <- lapbeth_rcv
  Allocated by: sock_alloc_inode
  Freed by: sock_free_inode -> rcu_core

This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/x25/af_x25.c b/net/x25/af_x25.c
index b15046beb6c..eed6969c2b3 100644
--- a/net/x25/af_x25.c
+++ b/net/x25/af_x25.c
@@ -710,6 +710,7 @@ static int x25_release(struct socket *sock)
 
 	sock_hold(sk);
 	lock_sock(sk);
+	sock_orphan(sk);
 	switch (x25->state) {
 
 		case X25_STATE_0:
@@ -739,7 +740,6 @@ static int x25_release(struct socket *sock)
 			goto out;
 	}
 
-	sock_orphan(sk);
 out:
 	release_sock(sk);
 	sock_put(sk);
-- 
2.53.0

