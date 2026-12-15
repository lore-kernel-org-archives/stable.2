Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360939;
	b=uS9M2N8NzzZKobrQaPO8jb8Qfv/iniPsDbOkIYEMzdez9dIFpNc9tArMkrlj9N0RQv9U
	 NipXVzXLF3cpklzLZGFhZUbo8PcEIlYWCDcuslVEzHJFw31UbCks5zxSMRYTmrP8nJkYf
	 fdmCiwGFeTejsFv/hDcaASrTuCZftcjhI/XUVhAeTt4w9uy1IXqsgGDNChTAUZhn88k1X
	 ViCcn5i8fuVWSOeHBPEcajkbIv5hfWUBqQl502tr4t3yc+nqYpUKTf8Jo0pQJTFIUTDsy
	 O04rQULqiLwCZpx9+OHYtM35FCkPqJxncVEYOzyDjHyO/cfZ4efARyiuWPAsLnKTVXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360939;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=z1rwQ9IizzQ3a3trc7meCjdV0FfWz4e1ps/ZjQyqAT0=;
	b=U83PvXIWS0GjNfGhr1QyrJW3L1tiFCB4zA8JdEBE8k+xre2tokZmzmQ9x+mOjDvLZvdf
	 Kc6StZ5AiCPHGD5JxJzWm9MB8f3BU6otf/CDGq2WP+rSYDBlKEXOirzP8RSpZdEIaNqGJ
	 LZvrMpC1xUdCI28qzjhweq6Vo+w6ZTxyXYOdi0EXMBUDJPjPvL9btnVZJApLi/sEAkXSG
	 SsuA/Ri5NXPIUhpTI0E/py2PsInv5PEB1wahP/8smoOdXrUG4ZutQuu3wQyjwzMUyVngZ
	 N8OVd4oyUuo5BBxtR2pcMS7RgYCuyc8fYVSdRTWxkJp7RrlFXIGPj3/8fP8OrqBBHsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dscgipKy;
	arc=none smtp.remote-ip=220.197.31.9
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.9])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E646606A324;
	Tue, 15 Dec 2026 18:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E646606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=dscgipKy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=z1
	rwQ9IizzQ3a3trc7meCjdV0FfWz4e1ps/ZjQyqAT0=; b=dscgipKyWwkYFyQed9
	vK5M8hdY3NWd7TTVzmOE/VM1DtwAOxN6dYuPlzjAKXeT3sxRHsK1ABW68g9cxIjg
	RLecaDFxtmLiaPPFEwwwG+S0A5dYw9mP1sE4JO4CJ5a8iblD4+Sdm4SOVS9t4T7f
	rSQWZjzLH4XLJdW49mX3cr96o=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3v13AjCFrAwsDEQ--.5708S2;
	Wed, 16 Dec 2026 02:53:54 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: David Howells <dhowells@redhat.com>,
	Marc Dionne <marc.dionne@auristor.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: Simon Horman <horms@kernel.org>,
	linux-afs@lists.infradead.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Zizhen Liu <pointerliu@126.com>
Subject: [PATCH net v2] rxrpc: copy skb_mstamp_ns to stack before put_cmsg() in rxrpc_recvmsg_oob()
Date: Wed, 16 Dec 2026 02:53:45 +0800
Message-Id: <20261215185345.2435552-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3v13AjCFrAwsDEQ--.5708S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4xKw47AFW8JF1rZF1DJrb_yoW5Xr13pa
	sxKry3Arn5JF4xAF4kZFW8Wr18X3Z3J3y3GF93Zw4Sya1S9rnYvFykKr45ZF1UKan3Jw4v
	qFs8Za1YkF4DWaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zib18dUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwJ2-WshjMJ8RwAA3h

put_cmsg() copies control message data to userspace via copy_to_user().
Because skbuff_head_cache is created with kmem_cache_create_usercopy()
whitelisting only skb->cb (net/core/skbuff.c), fields outside skb->cb
should be copied to a local stack variable before being passed to
put_cmsg(), as done at every other put_cmsg() call site in
net/rxrpc/recvmsg.c.

However, rxrpc_recvmsg_oob() passes &skb->skb_mstamp_ns (offset 32,
size 8 in skbuff_head_cache, outside the skb->cb usercopy region)
directly to put_cmsg() when emitting RXRPC_OOB_ID.
As a result, on any kernel built with CONFIG_HARDENED_USERCOPY=y, an
unprivileged local user calling recvmsg() with a control buffer on an
AF_RXRPC socket that has a queued OOB CHALLENGE (e.g. RxGK security
with RXRPC_MANAGE_RESPONSE enabled) deterministically hits
usercopy_abort() and triggers a kernel BUG() (local DoS / panic), and
AF_RXRPC OOB challenge reception fails:

    usercopy: Kernel memory exposure attempt detected from SLUB object 'skbuff_head_cache' (offset 32, size 8)!
    kernel BUG at mm/usercopy.c:102!
    RIP: 0010:usercopy_abort+0x6a/0x80
    Call Trace:
     <TASK>
     __check_object_size+0x20d/0x2b0
     rxrpc_recvmsg+0x14d/0xc00

Copy skb->skb_mstamp_ns to a local u64 stack variable before passing it
to put_cmsg().

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research, and reproduced in QEMU on v7.4-rc6
(36727e33dc6a) as an unprivileged user.

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Assisted-by: deepseek-v4-flash
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
v2:
  - Fix commit message trigger description

 net/rxrpc/recvmsg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f13b5fc..6b36c2cf8a81 100644
--- a/net/rxrpc/recvmsg.c
+++ b/net/rxrpc/recvmsg.c
@@ -237,6 +237,7 @@ static int rxrpc_recvmsg_oob(struct socket *sock, struct msghdr *msg,
 	struct rxrpc_sock *rx = rxrpc_sk(sock->sk);
 	struct sk_buff *skb;
 	bool need_response = false;
+	u64 oob_id;
 	int ret;
 
 	skb = skb_peek(&rx->recvmsg_oobq);
@@ -244,8 +245,8 @@ static int rxrpc_recvmsg_oob(struct socket *sock, struct msghdr *msg,
 		return -EAGAIN;
 	rxrpc_see_skb(skb, rxrpc_skb_see_recvmsg);
 
-	ret = put_cmsg(msg, SOL_RXRPC, RXRPC_OOB_ID, sizeof(u64),
-		       &skb->skb_mstamp_ns);
+	oob_id = skb->skb_mstamp_ns;
+	ret = put_cmsg(msg, SOL_RXRPC, RXRPC_OOB_ID, sizeof(oob_id), &oob_id);
 	if (ret < 0)
 		return ret;
 
-- 
2.43.0

