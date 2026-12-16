Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445488;
	b=1LYwaXKKDpWPpzZL1qL4zs/jDPTY0icoU0GSXuiWn6GsahneDe8Yf/OLZmSI1tb80E0g
	 Bg4x2wTlZL+J8TPTA2RNRMGnjue7qvxKFee1ndnp84ylBXuGnQdqWXspHpDNC5T3U/TsO
	 VL/StLdl3f1RI7S/yi128os/mdbQGSunh5G1cbBXodjICzXfzy+FfHW2sxZ4CW0YWgxWw
	 JoeL8L0x+ubT1ElwFYE+wXpnxbWlXMKI4+CBI/hwbvbdIvY71iiFMCYUtdgb3UzmVp0Bc
	 qPQtYK/cnmAh+eA6A7s1XFCGIocaL8mIDrgtl1Ys9X9vUPDJvilfwrEC4Dm29JKW55w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Estnm6At0dES6DANtmFcWTYcyrVcwPj82S/MB5swEqw=;
	b=papkRgbk1Q1sE7NvT8JiChVK0eq6cU7FM4TznUkxCkT+JTMZCdCgTrNs4jFa3Dg9Ul6Y
	 GHCn9wmZ+hlO69vKG9XGIt7sANe7Z0SLnoSsTU+5aRtH+Ygow1z42tb8vLL6S2Tp+Ethz
	 F3JSaShT/LO2mFIKPMK2zMs02/uF2kipNxz/uz/W3gtajDNRcrtHcqWJtcne4h8g7JlHQ
	 uWyaYLxf2A8cpmD/ZYHR14lkb/j8XoxYAkd43fAl7JlR1Slq30QQxfSYuQDSTnItNT0LG
	 AbgPfCWvdQzXPQPFsLwmwkxuKzLfPi4av93PaB6SDRW6mlNwisXDB2UvnIXKpHakKsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdG9oYCk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7AC606A320;
	Wed, 16 Dec 2026 18:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cdG9oYCk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFC5D1F01565;
	Wed, 16 Dec 2026 18:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797445487;
	bh=Estnm6At0dES6DANtmFcWTYcyrVcwPj82S/MB5swEqw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cdG9oYCkt1X62ee9sWRvg6KNurstnU5adQoFK6Rdxs7QfnUq6ck4xR0sTD5t9Yf4t
	 PjKx4baq2HuyRf0nTOKKXrjiVeNXEcv1gtaEb8/YtoHmDKc6dCjET5UNvyolqLzgNE
	 grHEjjwovn5O4MXkc0aL+TKUpTZsJA0ZcaWDdd3lyVNzQyZs/6TF7VAASHdr7251ca
	 bmaR7YXCbro2vFIGPVwwGkX1bpYJSLqpg94VpnDB9NQbgiPFdUMRfHOdvu1uSc+ScE
	 sZiYZ2yHL14wjrJ6Ai6sEbdpnGkAM99S3ccw6RzKvZ1WPUvcQyQdlIdCwTdWRI/Bse
	 l4fxRGJL9lzyw==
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
	stable@vger.kernel.org
Subject: [PATCH net 2/2] ipmr: do not keep skb->dev in queued netlink route queries
Date: Wed, 16 Dec 2026 19:24:36 +0100
Message-ID: <20261216182437.466120-3-edumazet@kernel.org>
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

When an RTM_GETROUTE request with RTA_IIF targets a multicast
destination that has no MFC entry, ipmr_get_route() copies the request
skb and queues the copy on the nl_queries list of an unresolved cache
entry, until the route is resolved or the entry expires, ten seconds
later.

The copy inherits skb->dev from the request, and ipmr_cache_unresolved()
sets it again. This device was found with dev_get_by_index_rcu() in
inet_rtm_getroute() and no reference is held on it. ipmr_device_event()
only removes the vif when the device is unregistered, the queued skbs
are left alone.

ipmr_cache_resolve() and ipmr_destroy_unres() later send these skbs
with rtnl_unicast(). netlink_unicast() runs the socket filter of the
receiver, and filters can dereference skb->dev (SKF_AD_IFINDEX and
SKF_AD_HATYPE for classic BPF, __sk_buff->ifindex for eBPF). If the
device was unregistered and freed while the query was queued, this is a
use-after-free read.

Nothing needs skb->dev once a netlink query is queued:
ipmr_cache_report() runs before that point, and the resolve and expiry
paths only fill and send the netlink message. Clear the pointer for
netlink queries.

Regular packets waiting on the unresolved list are not changed by this
patch.

IPv6 is not affected: inet6_rtm_getroute() does not set skb->dev on the
skb passed to ip6mr_get_route(), which then returns -ENODEV before
queueing anything.

This was discovered by an AI coding assistant during code review, while
analysing a similar issue in inet_rtm_getroute() reported by Manas. The
issue was not triggered, there is no reproducer.

The ipmr and fib selftests (forwarding/ipmr,
forwarding/router_multicast.sh, fib_tests.sh, fib_rule_tests.sh,
fib-onlink-tests.sh, fib_nexthops.sh, fib_nexthop_multiprefix.sh and
fib_nexthop_nongw.sh) pass on a KASAN kernel with this patch applied,
with no new warnings; they do not exercise the device removal needed to
hit this bug.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
---
 net/ipv4/ipmr.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/ipmr.c b/net/ipv4/ipmr.c
index 9c7c8a74c988815593119d94161e23a228e67fdc..4fb9d156b93abd0436f58362cf22aba0c7934400 100644
--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1230,7 +1230,13 @@ static int ipmr_cache_unresolved(struct mr_table *mrt, vifi_t vifi,
 		goto err;
 	}
 
-	if (dev) {
+	if (nl_query) {
+		/* Netlink queries can sit in the queue long after
+		 * the RCU section ends, and no reference is held on
+		 * the device: do not keep a pointer to it.
+		 */
+		skb->dev = NULL;
+	} else if (dev) {
 		skb->dev = dev;
 		skb->skb_iif = dev->ifindex;
 	}
-- 
2.53.0

