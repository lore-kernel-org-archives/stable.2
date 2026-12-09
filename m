Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796786860;
	b=IcugmnusgsKdMcHPNj+Duk3ZviDckKqWWXGha32aIhr353fgzWaVn2BJONdFl1pK+2Ah
	 njDzE/sNQ8JFau6YpZDgKL1JqAhVe3ypEnSvRXwXuM6lcYdJKEKOXX1azYJOVkk8UqQgv
	 AmJevAolfMUJ1d27DjCFdAqm2Odyk1F9QVVyDL0bykcUSI1qYBGBvTS8mQTtVTJBVzCVR
	 rEmd0JRjUzrFqf/ii5UL/KGP27mzzOHItq/HITcwgqes5JLoYSZGz3H8/Rh6C6Hg1u4px
	 th96tn7vBWCWm8vwdUNZR6Q5h+0O+W/p1ydl0H275rBANnM2O5GmBgwqdau/29UBUyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796786860;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=tOcTykXS2pNVhfEa0jsiw4UALmi9+WV1SCQG5gkvCAo=;
	b=PTcVQvLu8BgMTtP6vVVhXnrdqMfyhKkbimKeuI7R4bXAMwNW+o+ASJIFNjK/y2or0MYo
	 /hGbiOs9+Dj613fMirIEj/EDN6cK2bV+4guR6RHx8a7JI6ZEH63B2OieedZj/hA+DEbOC
	 8JEzXWOBgQiusBfxwJEMXI9iwiR8lCRrfpu1mzTat/7EilYj8vLoFo0tq/kpY2MnZFHAL
	 shN7dG7JqkJ+zlommsPXrJaNIrK4XIB6be8vxNnP2BKeKynD5HyYovWl8bxk6+SEKekJ0
	 dHSRZky5m3ezM7e06coRjCCzmLOzd3f2p3NLzE3oNuZUkiequc9ETXB0RJ5jIxwa+HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b="S8q/l1AR";
	arc=none smtp.remote-ip=220.197.31.7
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FBB606A320;
	Wed,  9 Dec 2026 03:27:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16FBB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=S8q/l1AR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=tO
	cTykXS2pNVhfEa0jsiw4UALmi9+WV1SCQG5gkvCAo=; b=S8q/l1ARCJWTdm+qpy
	EVY6x/WIZOzbBHlDrZfwSClEukx3bagzXuKrPcAXQYzYtunV5aaoAwJL74cJB5IS
	p23CmZywzhtFiFC93V2btTzqgA0rYRyexs2sBwdUjK42viuvedn4vcFrCWDgKuP9
	Psp54m1pM0unHzwK0NeW5MMSc=
Received: from pbo.. (unknown [])
	by gzsmtp5 (Coremail) with SMTP id QCkvCgD3f_9xyhhrWaXdEw--.29139S2;
	Wed, 09 Dec 2026 11:26:42 +0800 (CST)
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
Subject: [PATCH net] rxrpc: copy skb_mstamp_ns to stack before put_cmsg() in rxrpc_recvmsg_oob()
Date: Wed,  9 Dec 2026 11:26:28 +0800
Message-Id: <20261209032628.923542-1-pointerliu@126.com>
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
X-CM-TRANSID:QCkvCgD3f_9xyhhrWaXdEw--.29139S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXw4xKw47AFW8JF1rKryfJFb_yoW5Gw17pa
	sxKry3Gr4rJF4fAF4kZFW8Zr18X3Z3J3y3GFyrZw1Fya1S9r4vyFykKr45ZF1UKan3Jw4k
	XFs8Zw4YkF4DWaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zib18dUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlxKvN2sYynKYNwAA35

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
unprivileged local user calling recvmsg(..., MSG_OOB) on an AF_RXRPC
socket to receive an OOB challenge deterministically hits
usercopy_abort() and triggers a kernel BUG() (local DoS / panic), and
AF_RXRPC OOB reception fails:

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
(36727e33dc6a) as an unprivileged uid=1000 user. With this fix applied,
recvmsg(MSG_OOB) succeeds without triggering usercopy_abort().

Fixes: 5800b1cf3fd8 ("rxrpc: Allow CHALLENGEs to the passed to the app for a RESPONSE")
Cc: stable@vger.kernel.org
Signed-off-by: Zizhen Liu <pointerliu@126.com>
Assisted-by: deepseek-v4-flash
---
 net/rxrpc/recvmsg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/rxrpc/recvmsg.c b/net/rxrpc/recvmsg.c
index 0c960f13b5fc..000000000000 100644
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

