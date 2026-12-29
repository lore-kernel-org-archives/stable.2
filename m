Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798554088;
	b=TV0klKq2ajnfbrG54sZK6eAjKEl9b5VJkZEK3mVifRZEyk11O6h8D2/XV9cfVQ7zcHq0
	 FUiL59gkRYGZIpz3b7vmI+354vdU4ttpHIS4j/wHMnYYWxP0dPwjuoBkL+Lo2YiqyCi6a
	 WhWYouq1fTu1Egs69Tqb8zhzKgGuHpSBkyrrN8RmxvqKgxgvuGa5rof8m8s+vWI0J1Ysa
	 3e8WUANPEGg0UbHR0HIhQqOUIiC3foylEdRpeof+g1DlrEe4zR/VCm7GaWA92V7tAoNy6
	 kNZrvA1+epYlxIynt1+mmcD2vOP8fJMyrzs1srajaXszW2DPg9PsDapLh7NzJF3p3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798554088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E7SaRaEcUwYUp9OTcLJ4aarq9yycftWQKviNQ7pFtCM=;
	b=rSJXJaD8w8pBIXMD9i/UY7ng+nkf9Z7C6PGvAIzhn/MRATF/yjpk3e36KDgAlr2Lh3re
	 ngilHpDVg3j1LPI8x08hyeWlrDVrgzVq9AYFscNgn7MrRycX5H8GOXXMUvFnuTSjMVPbt
	 XwRJpMglq3f770HIDWyGKA+iktyrFghIDc00cQ71SDtDpgnvlscxTrMZ7u59zfX7ehBOH
	 hT+6hzbFWNQW85IjNJNguXe2P1dp418tRAFVFQbJ1yV0ddMjWH4JHAGN1ciZnAywwu7Iz
	 rAhRmlFhlDHQRZs4n+cjK5z39ZFv3dsrt2ydjIYf6tvabhfDNO2SQTOmsKgHmjPvX3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="A/q/N/3J";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 754EF606A682
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 14:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 754EF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A/q/N/3J
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so3373802a12.3
        for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798554088; x=1799158888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E7SaRaEcUwYUp9OTcLJ4aarq9yycftWQKviNQ7pFtCM=;
        b=A/q/N/3J7HHBSAZi8+cG4HuW64r0CSX4PtmhXJ+gK5DJmpTqeZ6oqnaUSIEwjhYH52
         nrHdNNIC6xRvv8ta+wt8P2GBAD36CuZZjZSmVh3HOEuV6ukIMkfGEvWd6/jH94wficvr
         ZxkdPXFAiMbP1CtM1OEraXp/aG2s54ZunFot2ltNOLf+OFNdTcTtskQ5tAOSVRHVNRET
         zHupHf0fSHat53QHvNHIkNerC5KXYFfUu97Kz+UN5Y+GNAC8b71vubtRpR5kbcu8MVx4
         AVpthd6Bz6ytzUcxgLp7cHQSbpOLh0HjGcWH1BePE4X5QlzabCR0cr5G5N0IrXz5UMEU
         ZGtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798554088; x=1799158888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E7SaRaEcUwYUp9OTcLJ4aarq9yycftWQKviNQ7pFtCM=;
        b=m7uQqd8TNjFHfngYJf1tlwspHDRpaGrXV9A777rrH35CyFnJ7zOF+pxLFsZf9w/n5r
         M2yQEYiFpKRwmPKm1eLBG6SOODrqnRf+QwB/wXZWDDnJNF6gXw40XSMfMrcMUcEZ2uvT
         qgpWMiKaRxMIf8+UAAVABNLLajOzfzILRvyk1yCBoCTKkrVC1lhpZ4oDZSLht5kXDCRx
         udUfd5T2/ubdaEA554jPbJefCo1btpHR4HdK3WlzaDMZhI5mo49Q1jJgs/IZU3tNNjN2
         UkFvK95pstSE38YlKPZmMUHmXDap3KrCZzpuIyeRzyDEFn+1PQ50i147WvjO5MuBTVEP
         2U3g==
X-Forwarded-Encrypted: i=1; AL+hErFGpavejIo2nU9DHmJ9ZrzCEZlmhLhQCgvTpMoqtKSINXX0yacp+NKJ1l2DIRnp7qlIXFt2Ve0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH9y2f1D8JPuH16lb2pRDzrOYIdrONt/PnnY7rZ24XhPgEcwuJ
	4OPAuC+nxKNBhmm/sjwSWV02hN/Su1nzEWHQHky5q5L9KWAG9XpKS/l4
X-Gm-Gg: AZFdTZffe9RSLDQ+S0Fuasr8ncvJ2usphNmoxB/CatsLBO1/QpzgSoIemPWGpGhCuNt
	jaF1XW3hkHs/O/1Ac2sR2dfRiLf9RWHQOMohMRPzaIIg9nF7CzrSb4lMa1bPYDT2f5shmjM5BZE
	a4c92UUj/5V27tW9T1+bi4NojlUToJmqkI9ph5ORA/uI6oTCBTUv1kfMFcmkX8Fbck7Uc6Oxrkw
	Uqlv8T5OtzI8gbLLzGn4l8O08NtRExsdtF5Yv2msjQU7eAAMJ/NbMR4TthQ/jGsEfYXwAonXNng
	ULEjOtjyOLXpy4s9xHIIb7MHvK9jLP70uS4ypH6SMeuu0OZOvX9t5fe4ciJxS6d68PPBlaJr2AO
	gH6/bW/dly1DKgqPfc0AY8AK038iXx6agTszIXE6R3UmxqKECchYkOsJ6Dbv0/YJdR19LhatzLs
	fk5begvalsDAesUHiY9PxJUetw5B4gxaEaMbQMVSwiubEMPNCjGlO2/Y22W41DWYpCJOnLAbHpT
	z8b597Qp/gGmGxIGxMPa+0UzLjLfT+VdfOwBxp3QDyTGwWOSpvDzqaaVzJmd2nHk46mdD1Bm9Sy
	1U7TBNFzuFtjg6W1iQwCXzRE9Oux04//306axuDGPbQGfdSmZhVcxUCWHPhKDWICKF/lWj/ZzFS
	IRZ7JHePlfOvUL/PebykMK+t+vILsvxhFbkO7l9qTXk+D+jYJxTDI+KSp3oELo6c3CIT8wyLmi+
	Pd
X-Received: by 2002:a17:90b:4fd2:b0:3bb:bd87:d2d7 with SMTP id 98e67ed59e1d1-3bbbd87d42fmr16670121a91.44.1798554087638;
        Tue, 29 Dec 2026 06:21:27 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbf8da3b87sm32090820a91.6.2026.12.29.06.21.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 06:21:27 -0800 (PST)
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
Subject: [PATCH net v5] x25: call sock_orphan() in x25_release() for every socket state
Date: Tue, 29 Dec 2026 23:20:27 +0900
Message-ID: <20261229142027.528-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221145751.1143-1-sid753855@gmail.com>
References: <20261221145751.1143-1-sid753855@gmail.com>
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

x25_release() only calls sock_orphan() in the STATE_1/STATE_3/STATE_4
path.  When the socket is in STATE_0, STATE_2 or STATE_5, the function
jumps to out: and skips sock_orphan().  This leaves sk->sk_wq and
sk->sk_socket pointing at the about-to-be-freed socket inode.

After x25_release() returns, any path that still holds a reference to
the sock and later invokes sk->sk_write_space() will dereference the
stale sk->sk_wq pointer, causing a slab-use-after-free in
sock_inode_cache.  One such path is x25_kick(), which clones skbs
charged to the socket via skb_set_owner_w() and hands them to LAPB.
The clone stays on the LAPB ack_queue until acknowledged; when
lapb_frames_acked() frees it, the clone destructor (sock_wfree) calls
sk->sk_write_space() -> sock_def_write_space() ->
rcu_dereference(sk->sk_wq) on freed memory.

Move sock_orphan() before the switch statement so it runs
unconditionally for every socket state.

Also replace SOCK_INODE(s->sk_socket)->i_ino with sock_i_ino(s) in
x25_seq_socket_show() to avoid a potential NULL dereference of
sk_socket by /proc/net/x25/socket readers racing with sock_orphan().

Tested on v7.4.0+ with KASAN enabled.

  BUG: KASAN: slab-use-after-free in sock_def_write_space+0x94/0x120
  Read of size 8 at addr ffff888006960388 by task swapper/0/0
  Call Trace:
   sock_def_write_space+0x94/0x120
   sock_wfree+0x124/0x130
   skb_release_head_state+0xa0/0x1a0
   kfree_skb_reason+0x85/0x1c0
   lapb_frames_acked+0x65/0xd0

This was found with AI assistance.

Fixes: 4becb7ee5b3d ("net/x25: Fix x25_neigh refcnt leak when x25 disconnect")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/x25/af_x25.c   | 2 +-
 net/x25/x25_proc.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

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
diff --git a/net/x25/x25_proc.c b/net/x25/x25_proc.c
index 7e0dbff8f53..d31bbcdf8a1 100644
--- a/net/x25/x25_proc.c
+++ b/net/x25/x25_proc.c
@@ -104,7 +104,7 @@ static int x25_seq_socket_show(struct seq_file *seq, void *v)
 		   x25->t21 / HZ, x25->t22 / HZ, x25->t23 / HZ,
 		   sk_wmem_alloc_get(s),
 		   sk_rmem_alloc_get(s),
-		   s->sk_socket ? SOCK_INODE(s->sk_socket)->i_ino : (u64)0);
+		   sock_i_ino(s));
 out:
 	return 0;
 }
-- 
2.53.0

