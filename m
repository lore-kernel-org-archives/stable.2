Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363734;
	b=FCzFfV79bDQ8fgMdXR3Nh1NwjrROdV+agrGfuZgQXOvGceCB7w7qtIi03NwctR/2VOJx
	 DcT/Pb8IKxBcxcYDRKDaTL6idTaTP08IvGraK/t2g+KImM01SX8KGCBYjhllJ9bn70maF
	 voru0HAQOMLt7/8X5Qzck2phCcha42ZqzwEuttrhtsUBsYnIc2gwJXFkOdsBZC1pnqRu7
	 Sz9iZKEdIr0VN3hGJBn3/CHU19JhROqzVvryLM4VFTLWebCwNgTgPCR9wjenGGYq1AtfI
	 Cu58f5KuAblkXT7PbWtMGvVC5joI7aJ5zX9nidy8UJlyb5Va/0hrbhLlT0c5x1TYxHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
	b=FmXZdR6ah1xtbyJ3ocngfmjybnq0L2hHbaUNTsOCITIOl1WF668tzbRQCjl6tnKerwHm
	 g1Cyg37aFxTTP4wHcQngofvRp32J/u4YY1UjbncE4rRDsP8sBDWxhTKmL7r3cm/SUZNo4
	 wdrN4qI2mXqZXhXjPIv0UWVHlB+/HUgswUpIO0ZZep14ezahyVBBdJZecrnTeSjoVMVay
	 D8NR9My4JxeH/W5AKyJWyTGOZcXBDX1JHrAlm8fNa/riQRRR50v4/Te6JCetRac5vl6Rq
	 XwyVQA7MDKX0tiMn1kjVTVaOiSMljsN0mSxhGLMW+KfHWkyqmkkorfsJKgwMYO/QWhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CAA606A31F
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 09:28:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2CAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UIBMdMU4
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a2a394335so5924513eec.1
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 01:28:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363733; x=1798968533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=UIBMdMU4TiN7etcyJL0Yb2/4ZvNGrlrkfsJGz63yBAtwRTpNdD63PkqdeRG4Yn30NN
         SHqrETitpTxAtFaRTNJ+OlKwBhYEYeKdcyKmmoW4CUrOW69C3Kz6TQVt+5CVT9Wwq2+H
         tXskkdmSlOiTSKsqPOPZFFm8ZfsEb8sntsmk2Tn7UbrG1wOpAg1bZhAkkSIlVGnHZYNC
         QrUCDR0yaRryjk7iWjOsD0NX7X/w0z0ywJejuHmGjsbFTNCamLs382vBJPB9AtsEu7Iy
         2VgmlXgWv6sSb95gon3X0mIS0y8m8GPSvawy6MNsR+TfqtYeEvxeqHNaeor27EvvFHS3
         ydJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363733; x=1798968533;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZQhyLxZHHjMZWQWmh1PDkbNX6kvTggUwICh9UEyC+/0=;
        b=r1rPJbuGUPYwLMJfHNgNoOlgmTU3bRgQoxbw3M25tSdTGUJIAmR2Qw+5J7hrcgelRO
         c6aVyXKkPkrVOIkRGF1L/9gryC3v59kpyC8DMAwctjJgBWApOKAGjQod8xQGZ4+SAkKK
         tW47T2UQmh4V7sTFbcdlzs12pUs6QlM/Rk8Txask3aiCT2qWb88PZWoej/7z1CXXHavO
         JKKNiT6SD55WhPdvYmjKVofKJSH/K7v9PF/JnAeL16aV+T1ky2boPshtYnBHqS9uFFtj
         owzpNzfN0ZNRtNe3eFBTJohLOfj8rKzPbtxmOM+pBFhcHUFhuwjBBpWPhQWsEaPnPW7k
         hLuQ==
X-Forwarded-Encrypted: i=1; AL+hErFr8GC/Ct+lt8ohHAmXdpm3SC6fi4rDF+WdDL5moRKZogg4EvxfPxSYoQwkAkV32zFgctvRxdA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFElx2qFNzdBBkUKuu3Cf3GybHEuFAKqusNHN8nFbSVvWVIwOMa
	9RtbFeCZHRFeGiFqLV9lLzT/Zfp1wHKjYr+Wk2zU3WBspXRQHuzSOffw
X-Gm-Gg: AZFdTZeoF4IK+luqEGqAbLltEbXjS6dTA1Aef7J52go4+b8U6DvAy01zI6kbCiv09Mo
	L3xyvy7RpgnBEwpEENkj2KJjyGn7PrANhM1O9N9HAE1nmjIPxrM3DuH+Z3fE7R8qdmhzFlyeDNU
	fB+90Z0VyMR20QlyCPPgN36mWFoS6Zky+6fotTzJxfNhw+dtvymbsJtCENtVFAaPT1njI4LRFjw
	qmwl96se0ut1DRZq5GEvPOVmf4Vap5WWKx+1UNyNNIDNwdXj2suBDdwJm/6Xc8wot1CFFXP46ns
	cTnufm/7Woxl1Hm7SAzIkpy+8zisQEy5OAeXMRpWV7jlA2bjA5i+/W1pRrBc2KzZ9CtybX234zO
	fhS4zq8R1Pm1Hw9qtCxVrhgtMTtep3DObF9Y0oBHHGB4MZD9iLKMdD4sIvqu9jJC9lQtN8mTC5E
	mGrrx27VC61oe74Cnmivz6wVcMavPg1QM6yUXFnTvZpSu8sROSwt5+r3jw2KaZ0q1phhAhhDXCd
	hxpAo9LNasJvDOAYpkr3/A86K8oAdGCHanRelnnxy5+YP0aEPGfioJZRfPRdWFImaCt0PGo/hJj
	nmdOs5ZeHyWjM1MfxOZl37CrzXLEZX5D1HTcgwyLFByL8ol+P288r4qnoExsnoCRkGuNry1gNRL
	SjYpjVXZdINWnxplC1oohLgamc/zlSaQTEnoF1YScBbJ2
X-Received: by 2002:a05:7300:6d95:b0:38a:45de:f6e0 with SMTP id 5a478bee46e88-38b18231d6bmr23574035eec.6.1798363732543;
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d065532a6sm41851943eec.25.2026.12.27.01.28.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:28:52 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Daniel Borkmann <daniel@iogearbox.net>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Cc: bpf@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org,
	co+388b6aaeaf83499b@bugs.sh
Subject: [PATCH net v2] netkit: limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netlink policy
Date: Sun, 27 Dec 2026 01:28:28 -0800
Message-ID: <20261227092827.19088-2-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM accept any u16 value up to
U16_MAX and store it directly in dev->needed_headroom and
dev->needed_tailroom. An unbounded tailroom forces up to 64 KiB of
tailroom reservation on every locally generated skb, and when
LL_RESERVED_SPACE(dev) exceeds U16_MAX (for example with
IFLA_NETKIT_HEADROOM = 65535 under userns CAP_NET_ADMIN),
skb_reset_network_header() truncates the 16-bit skb->network_header
offset and leaves skb_network_offset(skb) negative (-65536). In
neigh_resolve_output(), __skb_pull() converts that to 0xffff0000 and
moves skb->data ~4 GiB past skb->head before dev_hard_header() writes
the link-layer header out of bounds:

  BUG: unable to handle page fault for address: ffffed1040930001
  Oops: Oops: 0000 [#1] SMP KASAN NOPTI
  RIP: 0010:eth_header (net/ethernet/eth.c:86)
  Call Trace:
   neigh_resolve_output (net/core/neighbour.c:1632)
   ip_finish_output2 (include/net/neighbour.h:554 net/ipv4/ip_output.c:236)
   ip_output (include/linux/netfilter.h:314 net/ipv4/ip_output.c:437)
   ip_send_skb (include/net/dst.h:471 net/ipv4/ip_output.c:131 net/ipv4/ip_output.c:1536)
   udp_send_skb (net/ipv4/udp.c:1212)
   udp_sendmsg (net/ipv4/udp.c:1494)
   __sys_sendto (net/socket.c:798 net/socket.c:816 net/socket.c:2281)
   __x64_sys_sendto (net/socket.c:2288 net/socket.c:2284)
   do_syscall_64 (arch/x86/entry/syscall_64.c:61 arch/x86/entry/syscall_64.c:89)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:121)
  Kernel panic - not syncing: Fatal exception

Cap IFLA_NETKIT_HEADROOM and IFLA_NETKIT_TAILROOM at 1024 bytes via
NLA_POLICY_MAX() in netkit_policy, leaving ample room for tunnel and
encryption encapsulation while rejecting excessive reservations at
device creation. Found with LLM-assisted review, reproduced on an
unmodified kernel in QEMU, and tested against netkit headroom/tailroom
reproducers and tools/testing/selftests/net selftests.

Fixes: b9ed315d3c4c ("netkit: Allow for configuring needed_{head,tail}room")
Cc: stable@vger.kernel.org
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Reported-by: <co+388b6aaeaf83499b@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Limit IFLA_NETKIT_{HEAD,TAIL}ROOM in netkit_policy instead of adding
    skb_network_offset() checks in neighbour output (Ido Schimmel, Sashiko)
  - Update Fixes tag to commit b9ed315d3c4c
v1: https://lore.kernel.org/netdev/20261220132659.75794-4-bestswngs@gmail.com/

 drivers/net/netkit.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/netkit.c b/drivers/net/netkit.c
index 0753c0b531c6..edc07d646e1e 100644
--- a/drivers/net/netkit.c
+++ b/drivers/net/netkit.c
@@ -25,6 +25,9 @@
 #define NETKIT_NUM_RX_QUEUES_REAL 1
 #define NETKIT_NUM_TX_QUEUES_REAL 1
 
+#define NETKIT_HEADROOM_MAX       1024
+#define NETKIT_TAILROOM_MAX       1024
+
 struct netkit {
 	__cacheline_group_begin(netkit_fastpath);
 	struct net_device __rcu *peer;
@@ -1254,8 +1257,8 @@ static const struct nla_policy netkit_policy[IFLA_NETKIT_MAX + 1] = {
 	[IFLA_NETKIT_MODE]		= NLA_POLICY_MAX(NLA_U32, NETKIT_L3),
 	[IFLA_NETKIT_POLICY]		= { .type = NLA_U32 },
 	[IFLA_NETKIT_PEER_POLICY]	= { .type = NLA_U32 },
-	[IFLA_NETKIT_HEADROOM]		= { .type = NLA_U16 },
-	[IFLA_NETKIT_TAILROOM]		= { .type = NLA_U16 },
+	[IFLA_NETKIT_HEADROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_HEADROOM_MAX),
+	[IFLA_NETKIT_TAILROOM]		= NLA_POLICY_MAX(NLA_U16, NETKIT_TAILROOM_MAX),
 	[IFLA_NETKIT_SCRUB]		= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PEER_SCRUB]	= NLA_POLICY_MAX(NLA_U32, NETKIT_SCRUB_DEFAULT),
 	[IFLA_NETKIT_PAIRING]		= NLA_POLICY_MAX(NLA_U32, NETKIT_DEVICE_SINGLE),

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.56.1

