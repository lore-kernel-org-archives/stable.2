Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717469;
	b=EDS7zlyBftlTDED3LjMGL4CilOVW0M54jwj3sYDITKmsI+0MCrLJhgsbXCEVmltaSRSH
	 VjDMxMRb7Xib//qUnd+XaQwfsuWc0ZpXSUTKVl7bJ0fT1Tp5QpRyf+cg7tCDb1fi0dLjX
	 MlGMngCZM5ih+4b/GT81tgU5+C0c8mYUmJ7ptZPxPVWFnrgyPhhxzidgsB3rf1y9S+lo8
	 EUSfQxUrSZIhdX3Cck7QWqgFBOnA9Tlq/jXuOVZowwbTXuMXrrm8MkvxbgnLVzA69W1U7
	 HEbYtbzM9+dkmYHZIai2s+QaJ/+D2LRO32Mr/Q0zaFh//aRMEtIkdNB5QRR7c4Iw2ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=t3DxYxWXVcSluwe9nzVp6+L08AoqbYKlrXYS9pySb5M=;
	b=II03+HAtaaDNsl8Jl2ybWy4rOWlsIaOf4TIR5ttqmgjG1DOtWjWNrxzXsJfhPfHWyWjL
	 xF5BNedD/XugkmIBEz7GIA3SblTGVMEIo/OntB7EA4PKDx4Tx0WDW1jYR4agvWMmfT04e
	 kOSnPF/FKT1N8msBSJygMmg5u6QRdVfTIITpIzyE+hMJ0wloEi/B6dyX26ZrzRbAItu1X
	 DH6ElOEDDEFnEq3jXmmDv/2KevZ+oFxae2WqJwUIswekirUkx/k0MzH9CDDwfJb9jaVfU
	 wsMDr2ekCtsgGBH1HsKPocO246y6ofxHTIvBJeBXFsxxXYx9GrxY+DAkMVbgPMUApaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwyXATS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 351D0606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 21:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QEwyXATS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 798EA1F000D9;
	Sat, 19 Dec 2026 21:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797717469;
	bh=t3DxYxWXVcSluwe9nzVp6+L08AoqbYKlrXYS9pySb5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QEwyXATSfVAgV70D2PIZ8BvgjVOYuUkWFpSXYROeKILRIDVlEYWOWazInUMElCd2L
	 UfzVteAoFJ2GgBDkWu/MM3jPx40c67DB/gNQvvYf09E0r5W5XASZarfuAbjTER0cIl
	 xpGFIB0Byv58ymTZpX3+imk2yBMBM7RFt/y+VCsSjKEb05MEuQ4mXtc62PbI0JaaoT
	 BPbvP8eFUaep0vzBSXMTQ1IcYzv7nU7LIbuCTGUvzyLFaCTsendK40WrcitI+TPPS4
	 lPLqmHWW/hTkGWi5p4NgmYgBE8Q6ZhELWxYX3/oafzZOXJqlxHgNS/+v6DCXrHDktn
	 SrZoLjDZelQKg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Wang Liang <wangliang74@huawei.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/4] net: ipv4: Remove extern udp_v4_early_demux()/tcp_v4_early_demux() in .c files
Date: Sat, 19 Dec 2026 16:57:44 -0500
Message-ID: <20261219215722.2886974-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121949-freestyle-wielder-23be@gregkh>
References: <2026121949-freestyle-wielder-23be@gregkh>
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

From: Wang Liang <wangliang74@huawei.com>

[ Upstream commit f58abec23da51f03ffe25f9464f2ce2d1a2a592a ]

Function udp_v4_early_demux() was already declared in 'include/net/udp.h',
no need to keep the extern in 'ip_input.c', which may produce the
following checkpatch warning:

  WARNING: externs should be avoided in .c files
  #45: FILE: net/ipv4/ip_input.c:322:
  +enum skb_drop_reason udp_v4_early_demux(struct sk_buff *skb);

Replace it by including 'net/udp.h'. Do the same for tcp_v4_early_demux().

Signed-off-by: Wang Liang <wangliang74@huawei.com>
Link: https://patch.msgid.link/20251025092637.1020960-1-wangliang74@huawei.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: e84bb99b8176 ("tcp: fix IPv4/IPv6 type confusion on receive")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_input.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/ip_input.c b/net/ipv4/ip_input.c
index cb26d9089b124..0d97ebc3cf751 100644
--- a/net/ipv4/ip_input.c
+++ b/net/ipv4/ip_input.c
@@ -141,6 +141,8 @@
 #include <linux/mroute.h>
 #include <linux/netlink.h>
 #include <net/dst_metadata.h>
+#include <net/udp.h>
+#include <net/tcp.h>
 
 /*
  *	Process Router Attention IP option (RFC 2113)
@@ -323,8 +325,6 @@ static bool ip_can_use_hint(const struct sk_buff *skb, const struct iphdr *iph,
 	       ip_hdr(hint)->tos == iph->tos;
 }
 
-int tcp_v4_early_demux(struct sk_buff *skb);
-enum skb_drop_reason udp_v4_early_demux(struct sk_buff *skb);
 static int ip_rcv_finish_core(struct net *net,
 			      struct sk_buff *skb, struct net_device *dev,
 			      const struct sk_buff *hint)
-- 
2.53.0

