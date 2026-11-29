Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795996599;
	b=OAxgymb2/6BS+gqvSvIVZl4aLdAxQ1weyGd5IdIsusAgSCjC8OaDlMRiEiQbr9fR7+uw
	 8l+DNYzk6H5/DAjFODJFOkrz1NpkzqMLDfg7U179Wc3Y/g1fzA+FxuRiiUG+MpDQr2feG
	 fJIllkzjQgrsD5+F3XqagbzSFI2rr5uw+rAsQIUNHG4QyG/Z22KBzY2MUh0RCm/GF46yh
	 hdTyLVQuPjSBtBb3gPlUVl/irWpU3o8NohU2PG4bdigrxy/OiLgyLZUN4WUnp2QRCXQiF
	 KMpOs29TIExdeFC5hOgzAAu9EJG0VDHc8uhfRs//kpX/7nmQ99wGDS4ZvOhhyasYpcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795996599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
	b=b7AkLVz9+gse/4CXKHmbPiilWfhEUH+Wa1l/Pt+f4F6AH5pKcPHe0in3sU98X8o2IuAG
	 rIh0ZQEYJTT4WP2IZqVbx5S4ExRxQaZHF8ETo+UljPGxox1EwPpVydgjoTdBHh2l9oKc1
	 udsE4VYNKjztUIFh845XaX+s4FYv50E5NSzf6jw+9JnoTaDK3MOx59CySiVUF9yacAa9W
	 3RsudKSBXZwBfuUlaECya1ozDVhGRESpH+E64gzFG/MDc55vaD+4HpxNFLGjoJB7PeNG/
	 2GZ6uq2QUE7cEIUOMX52kDrH32m4qxh8posqtpQuki6cWxob+EkEy42Br0zan8+gaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=W3OBEZAy;
	arc=none smtp.remote-ip=209.85.215.226
Received: from mail-pg1-f226.google.com (mail-pg1-f226.google.com [209.85.215.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFD38606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 23:56:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFD38606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=W3OBEZAy
Received: by mail-pg1-f226.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6052043a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:56:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1795996598; x=1796601398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
        b=W3OBEZAyg9M0BN/h8DX+RBTnvV9Oebe/9SM90Juin5IntmarD38s6HCkEMlUFYbfnP
         D4iITIsu8EON10siuSYpsV1MgiO3AHRhxrCnVfVS6HJxzxjubVOtezG0cwv4NdeVJ7/A
         V4Hqa/sF1c5QYLk9gVE7x77pyv9GfTrRzci4SjJRpQBYV4Vxz0wiatmPLUcdl3Q4IRBc
         t3YREJxrpXKsOt+PCUeB2GBaHGkBQOEYPQqc1QENAYETygbCCZyutLHY8u3iiM3LwbBW
         JF+PYCawCwUd6F4/FtjdOcR+JCk+Zc6oTrqQq8NM2eELtQTDqylWUG0RrEO0Glcy+EJT
         rzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795996598; x=1796601398;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ApdBbJ3yMi/WN8mzTwjrkq9JhvtZqkWS8OJcmo4nqmE=;
        b=J5DzdkbZjSyNqnqtVhG0IRhEdjc9pu+xC/+P0jXeYBnJpCktHHsMPBsiBFCH/QOO0w
         6lPhh0lbYURYbK0FUe6buRcEIiCN5WbmDD6TR0bqIUeaEp8mjcF6cMt/ZpmNECqoO7Mi
         Kd15QCzphwckBOcNTTEfmRM9UhjtyBCuX2F58+1Ll5V2eCNE+4oyX7C3W/Q9F9i1zTGR
         HNgd5+TJhR+33zilOOE2LafeQbK3PXBqdTHShiuBhJfp/KCkSHkWGjSk+OIxWyORxWjX
         U1rluEAQ4RE5BgEDwv3YzkYcK7hF0SIT/X3l8hzp+UEPlyKj8Mk6G2hyqVGhIc7uwrpU
         BlHg==
X-Forwarded-Encrypted: i=1; AL+hErFwSCDO/JkMkD7R83zHnRMCbKbG5WvRMcPOY80s823OVt0qXZkxnojBPyHUsLdrO9wKlvPplfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z943QrS5P9aIiBDzWu47ZkKv3F3JaYpqw3AlGl1pW3+MCO4IpCt
	68f6wiKpP/+H+lcoCdwzuRvX12VVdrh3e7c5gMZjdplIZNwK6jX7rpTVMiLqhers0b65zXmNdXs
	rJWjTroP8tH++0LRDlUL+T2RelyQYpasp2KRli4jcaWQ0TniQhQUA
X-Gm-Gg: AZFdTZeMpMRaDhE8bPayrJS9zpSBuQGBx+Ev8oXk5i8Xa3uUHYhui7maAZPS+L0DX/c
	1h8ry+WLjOsb989PRwXel/klYz7JFn4ikoXMXXYFb8peKkbC20pl34DHOT1bCrwEZP+F9mDN99l
	Elx68eFlRBAA5z+IOhqK55mp49oipXFZCYdnuZKTGAH+4SbOUkVWbSjtZpb7hO7uGi0xcBObGd1
	k01I8rUfHzQj3aFMeg413OWC2MomN5cuVYYxeKU+1PmNPzd8zdhG6HcWM8bvGKds0XNhJ+vXaSf
	FN006T+WpzT0cKRSKaqlhdv2alXJjBYFWugub1EGLZcR0OC3h90vaH7bZq4Pg0QsVfW8Dj248l3
	dxZgMN5a9GtwYR9zUTyUXHg==
X-Received: by 2002:a17:90b:3d8d:b0:3b3:b750:d2ed with SMTP id 98e67ed59e1d1-3b41c7b56c9mr32570288a91.8.1795996598156;
        Sun, 29 Nov 2026 15:56:38 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b41ffed164sm9305808a91.4.2026.11.29.15.56.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 15:56:38 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Willem de Bruijn <willemdebruijn.kernel@gmail.com>
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Sabrina Dubroca <sd@queasysnail.net>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	netdev@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] udp: drop skb extensions before deferring the free of a consumed skb
Date: Sun, 29 Nov 2026 16:56:37 -0700
Message-ID: <c3d49b69-bd8d-4c34-b02d-60b64d175610@mid.andrii.net>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

A datagram that recvmsg() has read can wait on another CPU's defer list
with its secpath, so its xfrm states can outlive their network
namespace. Over an IPv6 IPcomp tunnel, as an unprivileged user in a
user namespace:

  WARNING: net/ipv6/xfrm6_tunnel.c:341 at xfrm6_tunnel_net_exit+0x7a/0x1d0
  BUG: KASAN: slab-use-after-free in xfrm6_tunnel_destroy+0x3da/0x470
  Write of size 8 at addr ... by task kworker/0:2/40

Drop all extensions before deferring the free. secpath_reset() alone is
not enough: if a clone shares the extensions (multicast delivery) and
another extension is active, it leaves the secpath in place.

Made with an AI coding assistant, reviewed by the submitter.

Fixes: 6de1dec1c166 ("udp: do not use skb_release_head_state() before skb_attempt_defer_free()")
Link: https://lore.kernel.org/netdev/20251014060454.1841122-1-edumazet@google.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Andrii Tereshchenko <opensource@andrii.net>
---
Related, not a dependency: Henry Martin's "net: fix xfrm_state refcount
underflow and leak in skb_ext COW" (net, v3, 2026-11-25) fixes the
refcounts of an inactive secpath slot in skb_ext_maybe_cow(); this patch
does not touch skb_ext and applies with or without it.
https://lore.kernel.org/netdev/20261125020718.261041-1-bsdhenrymartin@gmail.com/

Found by an AI code review agent. It reproduces on an unmodified kernel,
without fault injection; a reproducer is available to the maintainers on
request. Tested with it on net and on 6.18.y, and with the UDP and xfrm
selftests.

 net/ipv4/udp.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/net/ipv4/udp.c b/net/ipv4/udp.c
index d784faf939c3..365d924c77c5 100644
--- a/net/ipv4/udp.c
+++ b/net/ipv4/udp.c
@@ -1862,6 +1862,11 @@ void skb_consume_udp(struct sock *sk, struct sk_buff *skb, int len)
 
 	if (!skb_shared(skb)) {
 		skb_orphan(skb);
+		/* A deferred skb can wait on another CPU's list indefinitely,
+		 * and its secpath holds xfrm states. recvmsg() has already
+		 * used the secpath for IP_CMSG_PASSSEC: drop all extensions.
+		 */
+		skb_ext_reset(skb);
 		skb_attempt_defer_free(skb);
 		return;
 	}

base-commit: a8710eac64316fc48f29eb3c2ae0746af2100e2e
-- 
2.53.0

