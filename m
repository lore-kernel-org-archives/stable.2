Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422655;
	b=ybEKvvYabTIp1J6eZxgPjPiiBfPguwbYNNbYG68bgjnps+OqZ8Ur8Evfu32ogJZ/OND2
	 ix6sQDRDPGMNx6OZT3hgfaCoJWvBeTZYLLRPLTWk6E9POS//Dlc9b4IYJSQ3upAuOeyQf
	 kDFiyMWn8GfgHps08NqGq5Qz4xH4JOC7pm9SU50vvkNiEP6zFAhWmebSomaFKfCwTSglZ
	 cd3FI+/jfckFQPSG76jXBwXe6jagxW6k6qAKXHapo6r17+fqFNYNIjVYNxR0/gGdg4PHH
	 qkMOBNQeOAmfU+BxN63+g37Etu+1o5VPWIFVgpQLNXoY5JEU35fdw8r0XYWyQpxMvxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422655;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=w4vAaLHo3YtcMwfWgtFcn8/W/sU5bZMnJxWyX3WqDCE=;
	b=oR1U35Q5WUIQz8auokkwePnyxF7WtwDtroAZpKqrqYMl0819wxyahAkmpiFzU8r9JRxY
	 +aJ4wnwelxijIwlbVSXI3ZuXxBinDwHyBjNE9VNFkXEv0RMXHDw/vq6L0MQh/20ahqooT
	 nI+Tfn2yVwkXLy/29rk4PtJ6MvmihMXN3nh+47hmewKzxd8kpEsDVvHtaFech9rtnZuui
	 p/F7e1JxEwQrm8uG8Q0O2EMj4Ay+R7cMnUWCvptlZzwJr6jsIMvxjn9ladTvFaFcUK80E
	 wYSHq6xxYXhHFNuZeAOwxyTnNmsHAs0nVx06hhuaVjn3TnEsM6CGRzSbqXPyISjrgcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsuRht4t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE37606A31D;
	Wed, 16 Dec 2026 12:04:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lsuRht4t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB4D61F01566;
	Wed, 16 Dec 2026 12:04:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797422655;
	bh=w4vAaLHo3YtcMwfWgtFcn8/W/sU5bZMnJxWyX3WqDCE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lsuRht4t5j5czkpTRyfVIz6UoPdyWDgesZV+FzX5AfeTkC1nBytdKRovTFPX+QOp6
	 Ivq11AwlP4yjHWGlC72NeLlFZ+fS5tMYE/WDx5uFjymRreNHzfNW+EbRb1vry8ySZS
	 P6HWUQN9jJwZBalJaDIxFODO6e+/Rm8BNvtpyyCBabJgbtubmha2kQFQ8blA+bjxOw
	 XT819twzZgNrCPXUcWZ9VW3hvQrXW7ywcVAP3zXAE7kyCcd1TGO+3cFCeKZt9vGNLi
	 O/I61BvO+8TYgmKR4NSKc1Fol1KdCUFENGeZY7u4TsSQBvXe/kGrKm7P4v6o3aDoyO
	 19NdeWSMZVYvw==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>
Cc: Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	stable@vger.kernel.org,
	Manas <manas@hacktron.ai>
Subject: [PATCH net 1/2] tcp: do not let tcp_data_queue_ofo() drive sk_forward_alloc negative
Date: Wed, 16 Dec 2026 13:04:03 +0100
Message-ID: <20261216120404.199298-2-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216120404.199298-1-edumazet@kernel.org>
References: <20261216120404.199298-1-edumazet@kernel.org>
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

tcp_data_queue_ofo() reserves memory for the incoming skb with
tcp_try_rmem_schedule(), but only charges it with skb_set_owner_r()
at the end of the function.

In between, skbs from the out of order queue that are covered by
the new skb are freed. Since sk_mem_uncharge() reclaims eagerly,
sock_rfree() can give back to the protocol the pages that were
reserved for the new skb, leaving less than one page
in sk->sk_forward_alloc.

Charging the new skb then makes sk->sk_forward_alloc negative.

A negative sk_forward_alloc then confuses tcp_wmem_schedule(), which
can return a negative length to tcp_sendmsg_locked(), triggering
a WARN_ON_ONCE(bytes > INT_MAX) in check_copy_size():

WARNING: ./include/linux/ucopysize.h:57 at tcp_sendmsg_locked+0x1150/0x13a0
Call Trace:
 <TASK>
 tcp_sendmsg+0x2f/0x50
 __sys_sendto+0x20f/0x230
 __x64_sys_sendto+0x24/0x30
 do_syscall_64+0x91/0x550
 entry_SYSCALL_64_after_hwframe+0x76/0x7e

Call sk_forced_mem_schedule() before charging the skb, as done
in tcp_collapse() in commit 031c403d13e5 ("tcp: do not let
tcp_collapse() drive sk_forward_alloc negative").

The report does not state how the issue was discovered. It came with
a C reproducer using socket filters to drop selected segments, so that
a retransmit replaces a smaller skb in the out of order queue while
the host is close to the tcp_mem limit. Running it in a virtme-ng
guest, on an unmodified kernel and without error injection, showed
sk_forward_alloc at -17235 in SO_MEMINFO, followed by the warning above.

With this patch, three runs of the same reproducer showed a positive
sk_forward_alloc and no warning.

Fixes: 4890b686f408 ("net: keep sk->sk_forward_alloc as small as possible")
Cc: stable@vger.kernel.org
Reported-by: Manas <manas@hacktron.ai>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv4/tcp_input.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 61f42203dd296eebc8aa9b4bf404af228633647a..d3536018b4670492aa969dfed297b4e2e345a31c 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -5587,6 +5587,11 @@ static void tcp_data_queue_ofo(struct sock *sk, struct sk_buff *skb)
 		if (tcp_is_sack(tp))
 			tcp_grow_window(sk, skb, false);
 		skb_condense(skb);
+		/* Covered skbs were freed after our reservation, and
+		 * sk_mem_reclaim() might have consumed it.
+		 * Make sure sk->sk_forward_alloc can not become negative.
+		 */
+		sk_forced_mem_schedule(sk, skb->truesize);
 		skb_set_owner_r(skb, sk);
 	}
 	/* Net growth: coalescing can charge nothing, and covered skbs
-- 
2.53.0

