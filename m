Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445484;
	b=NWl9swERHFDCaRqQ9t9zT6dGidOc4KU6YsiiomrCCDWDCxGzri5vbFw90rJYzGFu36Bh
	 hm4neXc3DGgvnroBULo6N1wAE+tE3rrA9FzELz8+NDwkfYxKzNQw1Y4cu2WCUcZJAIm3k
	 SXNmicP5vj7wir7MDrOTcAUHoI2uNrdcfVNANofAEwja1Fof0uPvLWcqWQnV61nQH8Zr8
	 kjKojvV80XKZdVxF6ucMkMdy8C3HsMUO6GIOjQd9FtHyH7M2t0sD+ak930FENpBm5GOMh
	 bQod21uxhrkL3Yq8ljJ4b459sEDf+ouUgiBhj+YlQqbXDVss+eT/eXqrHhSchlsze7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445484;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tdeUsxuhxJRMWD3gXlgJ/pdy4RFRSQrRAzuCueJhaoo=;
	b=ORoUP19VbTCexMkDcsw98bv9J77UzgQ+MrlhCwIc0nL9U0eJeat5MBjHKyZKhoLQqv5j
	 j+oenQqLc638wNEPRjmY46bViDOYgGuZzZ7I6pP3kTzEhI4uV1TZ51cn+J8m/d2L6zvON
	 VlCSGsMSQDS/DRHvJJdWtRXGZouIHhax3h2HEnnB7CRoUuF4KlcbfiaOknBjnxZbGM9Cx
	 o/GbmXJqH437IwNK6IzGquEvaHV5tD6qP/k2gdjkLSoV5aMiVTkJ/+18P1F6MA9/jX8WW
	 hUjvywF8yrD+fFVwtTw+WNNlEOwEajFnhzhLwX75HR8Fbo1Rtc3EhB7XIoEKi5bJEHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHghZj9h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F2F606A324;
	Wed, 16 Dec 2026 18:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EHghZj9h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2631F01565;
	Wed, 16 Dec 2026 18:24:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445484;
	bh=tdeUsxuhxJRMWD3gXlgJ/pdy4RFRSQrRAzuCueJhaoo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EHghZj9hEneJs086WAoEHvixYawURV7a5LcOOqkOQh80nIO8PWJ+tkUQClL14ETtm
	 KY0mtt0LVJs8HXlbnRssjJDoLxECZGPdXsmB5NdVSE4fM6aR85pVg5z37g0hSJLLi3
	 0OKGgvjxM0woo+FtF3ho3LGdfYKxvRMjO0eEX/h7JldXIT2tR40B7musDSuwhXI572
	 DBNSmYEZPp5tPylkkWc4QTVYqr7/+tfDKEzV2zuVPw6QC04n/RznpELLQXI1tnnKef
	 Aw1nZobu+X2nRjoFjwOdBJ2yCZ3gaRf61KIwODEKl27JGwqAbn4W3ejFa3aIH2RKk8
	 SClqsQoRjZzjA==
From: Eric Dumazet <edumazet@kernel.org>
To: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>
Cc: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Eric Dumazet <edumazet@kernel.org>,
	Manas <manas@hacktron.ai>,
	stable@vger.kernel.org
Subject: [PATCH net 1/2] ipv4: do not leak RCU protected skb->dev in inet_rtm_getroute()
Date: Wed, 16 Dec 2026 19:24:35 +0100
Message-ID: <20261216182437.466120-2-edumazet@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216182437.466120-1-edumazet@kernel.org>
References: <20261216182437.466120-1-edumazet@kernel.org>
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

When RTA_IIF is provided, inet_rtm_getroute() looks up the input device
with dev_get_by_index_rcu() and stores it in skb->dev without taking a
reference, so that ip_route_input_rcu() can use it. The same skb is
then recycled to carry the netlink reply, and is passed to
rtnl_unicast() after rcu_read_unlock(), with skb->dev still set.

netlink_unicast() runs the socket filter of the receiver, and filters
can dereference skb->dev (SKF_AD_IFINDEX and SKF_AD_HATYPE for classic
BPF, __sk_buff->ifindex for eBPF). If the device is unregistered and
freed after rcu_read_unlock(), the filter reads freed memory:

  BUG: KASAN: slab-use-after-free in 0xffffffffc0000668
  Read of size 4
  ? sk_filter_trim_cap+0x41a/0xb80
  ? netlink_unicast+0x2a1/0x870
  ? inet_rtm_getroute+0x1866/0x2290
  The buggy address is located 224 bytes inside of [...]

This was safe when RTNL was held for the whole request, including the
rtnl_unicast() call.

ip_route_input_rcu() can also attach a not refcounted dst to the skb
(skb_dst_set_noref()), which similarly must not outlive the RCU
section. No reader of this dst was found after rcu_read_unlock(), but
there is no reason to keep it around.

Clear skb->dev and drop the dst once the reply has been built, before
leaving the RCU section. This has to be done after rt_fill_info(),
because ipmr_get_route() still needs skb->dev.

IPv6 is not affected, inet6_rtm_getroute() allocates a separate skb for
the reply and does not set skb->dev.

The issue was reported by Manas; the report does not state how it was
discovered. The reporter triggered the KASAN splat above on v7.4-rc7
with an unmodified kernel, using a bridge device in a private netns and
a socket filter on the netlink socket; the race window had to be forced
from GDB, using hardware breakpoints and vCPU stops to delay the
requesting task while the bridge was deleted. I do not have the
reproducer. The fix was prepared with the help of an AI coding
assistant; it was not tested against the reproducer.

The ipmr and fib selftests (forwarding/ipmr,
forwarding/router_multicast.sh, fib_tests.sh, fib_rule_tests.sh,
fib-onlink-tests.sh, fib_nexthops.sh, fib_nexthop_multiprefix.sh and
fib_nexthop_nongw.sh) pass on a KASAN kernel with this patch applied,
with no new warnings; they do not exercise the device removal needed to
hit this bug.

Fixes: 394f51abb3d0 ("ipv4: route: set ipv4 RTM_GETROUTE to not use rtnl")
Reported-by: Manas <manas@hacktron.ai>
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv4/route.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/net/ipv4/route.c b/net/ipv4/route.c
index cd69242afab07eb228bacbfdb661a807cdc9b34c..fdd14460bb18cad470c4f33366847d88371c64a0 100644
--- a/net/ipv4/route.c
+++ b/net/ipv4/route.c
@@ -3495,6 +3495,12 @@ static int inet_rtm_getroute(struct sk_buff *in_skb, struct nlmsghdr *nlh,
 	if (err < 0)
 		goto errout_rcu;
 
+	/* skb->dev and a possibly not refcounted dst are only
+	 * protected by RCU, do not let them escape to netlink.
+	 */
+	skb->dev = NULL;
+	skb_dst_drop(skb);
+
 	rcu_read_unlock();
 
 	err = rtnl_unicast(skb, net, NETLINK_CB(in_skb).portid);
-- 
2.53.0

