Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798175520;
	b=zRmhArdrNL697X33ZGdOsCpCvIANLMiDZ4LeEt1f7cD4N+wxJegM2qh7gcY+GBy7iVT8
	 1BFEOqEIogs/meodzDPJTTku/Jhdv8LF+PXP9ZV426YB9JJaYMO0vNY8bAWs5n0qvJb9R
	 YX51eL+9ancHGLOPLm6mBJRQPWfEKkuUZh1HG0/Ee8pS/YfKxH/iT2gIyeOPh2H/Wue80
	 jx35YOtZUoezHa/oyIevtTzTwSTfW6aSyadugDIHwp7hckvoQsEJ32cJ7oAtBGhiAESSl
	 1zeeNJpKfHwSvkGl4F1bxNqAOATAobaEhGRTejpRefIGyM0b1YYErFOQVPZeO3Kz6+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798175520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
	b=NE/S4yjxuWr8UXsf41euqWeqLWxwlnBs3wIxq+bBtBXWwA6jVQ1KszIzo7V5RxcJFnM0
	 xeLZVUowRmT+kp6XDwbULjUATt/CyKalfEc5J11GknYnIRVKVhSKE8FzoJFrRIZ9/lzbN
	 wcbFilsd/V4n2XVogpJlxW2OU3yL+HFkZ16hcNdHBst38G+zszV/nzCoj4nVbD104VJwG
	 0vDCteOyHjBR6R48Cl+hzBr+cSegvJs8eiIQ5r6vp7jFL0Oo/zIgW+isrdoFKyFYlPg+i
	 8/njGdbvTwtldBOWuNC4SpfMTyczs5tVKf7PXoyXCSBki5kimbMHIwEvDLNJorxzOMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdytKyTs;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE932606A323
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE932606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DdytKyTs
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7607efdb3so29929085ad.3
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 21:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798175519; x=1798780319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
        b=DdytKyTsZEk/TGRcI4q8HsKb9bV/vTcKs0xHuS+rojExkCuB+Mw7mNqYisJpdk4jB8
         CUR2brgRjiCIeMgVoJhVsr+cgo1S4x+e01hmuFaJRCVmKbUM3e9szBSqYlpViI3uUM9P
         Al2ZgHwfSXFwMGOaUzLA2Za48/u5PHV0iF80yAlqo3+Mz4guQZvn/sAGoG25hS5kHa/d
         PvnMuP68wAdhVQV/RJuD7Vkxjm6qqrwG7okId+t/ZYgJGjn7+QizCGWylyHvXWv7pebg
         siLtNJfZJ3TEQhH348Z/jjX54f0Z0M8ogvWPHURcMtwDgFr8IEJV8o1+bQK7PiANO2Gm
         YEeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798175519; x=1798780319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W22ANtWCIG4LmSO47ONmmZuyjA046RuBSdJSpA0j05Q=;
        b=gW1lK7paFZD0Csmb7kgYjoUB/Azq/ZD74Fnbc/EzGxXfkkUHu/1/lWuLbhB/QjTNIc
         uoi9RbeJJia31pRwndNb6QE5rEWYKjidkc9PKuhRsjBGrJBUKuvXwuY0ZUlqeEpRzJLI
         wCAp49nlDOENOB5tx1nqmj2sZC3kabn/5f2nO69M47FzyjrtpN7OF3QrNUPul7tOYzHc
         k0C8r8tY7tiXMhUZXRkdpaZ4bCPyraEMJgIinoPycBFDI08HKxiRL9tcacBXN6TdugJ3
         A/NJgMrbCZfLJyxKAeJ3liZPt2L8eguBkKKPhduqfrQtSxFkzu9PjuG+hHI+ORcGE8Z0
         2c2A==
X-Forwarded-Encrypted: i=1; AL+hErEd9PLQEi4X5h7jeFZ7gIzZbI2zvrrnKtQqhpS15ia4gi4eRKD4WUgU9c68Ectqy5st1VnDXhU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzKny/WlVoAYuD3i5ivVF24k4gF5yPKzxseiVXFkiNRgQoTtwf
	cmM+agLSDOnFw3EfKMipdHcI8lIN3+Goorzkd4/xiNbHyjCdZwN/nTMKRK77JdXSnwY=
X-Gm-Gg: AZFdTZd3qUDospLsWIJrvVVgRO/G32kMAKdl7p9TF+SarQaPEcsoLNi1BdMsJ55FKsF
	CFdNLOENppb4tzlrAKfLePU+mvwYh70VLhcVhuiXzHjwGPit6GxG/Gp/rrC9Ok8JdtRd0toGTNn
	kYyEzbICDw/EhL4jAwgyCX6QgpAuJaCQTVbqY0LXam4G8J89hVQXcLLC8lNhfEfmEnC7nadYDj2
	wv5JstacY899LRGID3OMRBgykaH2PaxHBuq94HUjKStnTMpMSlzsK9kIFn5fm7quS3M12V5FDld
	C6tc1/EVcoKAE6SjKrOTvNcZ/dd7sar7WonN4+zAfqDQnOMxd78PNAjKjUMV5oC0PUpoB2cMEvt
	6tIjzVmmD/PpSRdoKaE+glhCNyZQN6Dgy4JktgbfrsngkZa3sREVYku0tbvkpZ7p3cZO0PnV7WF
	2WabEY7XdVLGP7QOoKGce/3RSKeqO4KFKlQ3tWX+AJ1TmB9lP/y9btS52G/LfQIh3VwamXr3AJB
	9LVbvG1EJkV346KVBbEeqZvjOn8ByVJosu03kQ2oMuB/ZglLE5S3srCSYK0nL8ClHK1z0KG15Rn
	ZcwNuAO5a4Bk2Ok4M/zxhDMVQ2hESQoZQPZVeZzCxmI2glsQ2Ty5xa/ftMOx6SlmHZuWmEx6JFc
	sbS6ZLGL2R44uqZ0rAk5UO+yj+/ShId1uU1mx437z1yMEmXx8RT/stXw=
X-Received: by 2002:a17:902:f650:b0:2ed:2176:244f with SMTP id d9443c01a7336-2f772386796mr96626875ad.51.1798175518907;
        Thu, 24 Dec 2026 21:11:58 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm47387805ad.47.2026.12.24.21.11.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:11:58 -0800 (PST)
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
Subject: [PATCH net v2] atm: add sock_orphan() and protect sock lifetime in pop callback
Date: Fri, 25 Dec 2026 14:11:00 +0900
Message-ID: <20261225051100.564-1-sid753855@gmail.com>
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
remains set after the socket inode is freed.  atm_pop_raw() then
dereferences the stale pointer through sk->sk_write_space().

Also, atm_pop_raw() drops sk_wmem_alloc before calling the
callback, allowing a concurrent sock_put() to free the sock.

Add sock_orphan() in vcc_destroy_socket() and sock_hold/sock_put
in atm_pop_raw(), matching sock_wfree() pattern.

Tested on v7.4.0+ with KASAN.
This was found with AI assistance.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 net/atm/common.c | 1 +
 net/atm/raw.c    | 2 ++
 2 files changed, 3 insertions(+)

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
index 87d136c7554..fd6cfb0bd42 100644
--- a/net/atm/raw.c
+++ b/net/atm/raw.c
@@ -36,9 +36,11 @@ static void atm_pop_raw(struct atm_vcc *vcc, struct sk_buff *skb)
 
 	pr_debug("(%d) %d -= %d\n",
 		 vcc->vci, sk_wmem_alloc_get(sk), ATM_SKB(skb)->acct_truesize);
+	sock_hold(sk);
 	atm_return_tx(vcc, skb);
 	dev_kfree_skb_any(skb);
 	sk->sk_write_space(sk);
+	sock_put(sk);
 }
 
 static int atm_send_aal0(struct atm_vcc *vcc, struct sk_buff *skb)
-- 
2.53.0

