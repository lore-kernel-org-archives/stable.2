Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797966378;
	b=GKvcp776LikaetiPnGOiNwaZ0PEqepGSDk/2oNah7GG/jUj43es8WUkdp40JFxQDY550
	 O+GvwGJC9pWtA+oCGJxV8j1Dpbvjaoz9A9ni9oMqauGdy5XXGHYO1b3W1q4010paC8URD
	 QnfjjQ3jykEUyooITfstPfztUj6k4f7XW46K6L7gsVjJScGc3sNfn2R2+oxxFt3JgvGhD
	 NLIijuE0HNa0L5qh/oYZx1APiLYiApadwkED4KgssNs6wobgtkO5WNK4x6AdLKg1o3m7o
	 1zmLmzJvb+oa8Q1OGlb939r8cGOjOezNk0CbF8xn6ItS+gqOdYar1jTejw06QRdPgcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797966378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
	b=mWV8BlAvzyZW2d9FIIIiq5Oc/MmEwSxQkMx4xNvoy5wE8cj6jnLQUNeLqrKTBfJkX+LX
	 FkBHrtA1uHQatzEe7dWZF0uwfgePIWpQLr8fDKkQDRt0EVoeB/+Pn+mj71XVakMzNFB24
	 AlFT4ZhkVP5UNIVUAmhp1lLGWbiMxSHyF4vFRUwMABnU832lwX0e4l7QCpqxIbmNfYosj
	 4MaTR9A9OXAMONpDHSP4N1t0JIvwrit8AmP+8K7KKx+vr4sF6Q3+trq/u8AE7DTtyVcnt
	 XW8+yzMJyoSL9atIwEv1wEuYK1TXOrl6T9WGcLuBhVffHkuF/ujmxkKEoxUMrV3tipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3q535St;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD0D7606A334
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD0D7606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t3q535St
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so1454824eec.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 11:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797966377; x=1798571177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
        b=t3q535StB26MsM70bfOyOxr2njIEFsXy2+JiI9kc0x5vWLYUMzT8eLkQ/5p9aegOIl
         CEQDSGngl4s3kOVDL5OZfehnlf70w91MWG88A1xPjM6mmkZpGbaWk6cp4ci7bpnm9exH
         /25NK9Trq9RqqTgo0CBIbVLlc53xdYf0HpLr5ZnP3aeDawdzwjet7RRXZZ/zs7m4eWou
         81eqmfrr5kk+AAOf1H5JNcX2szBJBxGLc2Egn4oFm7/eEToNMeijCaDEqeAp9dMUEVac
         YLN0E7QoX9o3p9Le/xlT+Ngq5zJnOjx/H4m1JhTn0Ri0tPlXI6jCdvAvLknV8hVdV8Ee
         wi6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797966377; x=1798571177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dQ2sXXulVae0+inDxydBg0wSiXH5gq7+lN2RgblKqHE=;
        b=j0eGylF4wwy6Hw0Vd1syqRdtVFvebpXbEZXEpjCK3yskJ5kngdrb0x2rt5tA11Wbz8
         hrkCqZzPuI9coQPHBtxDs8mx/Yanb/8JJKpTb82JsWb2KxpbIhtfGZEdU1q0sJGULumn
         D1bt4c0d1WgvbGbKirdO1sRs2xRDXI2fz84y34SML2KZHbUrUzSds2sGNkTv/R3LP403
         O813plJoVGqB57Ap6G4cKB9c89cXyLc3VgNriqC4ltA2aS5YiiKpqMgnb2of72X4tJEt
         qMQm887rUlDaU6TmqqVrJ7rim5baF6csO0eHCuZAZCfRTifNbYyN+rL+7hMvKeCcnkkC
         UceQ==
X-Forwarded-Encrypted: i=1; AL+hErF30gFpCAwp7MmfXZQZDp03nUqxv60mzC8kWkDTKYHy1LQG+S0iaF3FCzjWhp+pavvIS+ucolY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEuIFCH5+QsyLpV7L8yLDBynzm995Ts4X1dE90X6UEWX/HgqtIa
	WKcFQoVS5VwKhDnL6TiueJgaAfqcgePLc7AGh6bVZRtkEuRk/pakEAYD
X-Gm-Gg: AZFdTZc74j4T43o2SaBM+81TzLF6Zhl3hIKMxHZ6rN2jFOOqqYf1Ehw5P8/Xny4TGAj
	zte5LCEN5VAmYM3PuSWSKKfYYWp2iTsy9NJTB2PtyN4RcJl/Ypt5Wv9iimtZ3n83eBBSyTVAiMj
	uiT8HA3BM/vAXtrxXuQtzFGFaostI7BoMJV+QL0maiiHqQlAjiAaso3/soSNvLKVS6r57+UDGqN
	Npv3m9iMix3csr8ayGXM99eTbguJwTWWiC/ANaCvVd40sIz31F27kz3LYgIYX/NkDOBHjt6JKJt
	YulhkUgVuJMmD6ucGM+5/MADCh1BUaEvkRD+C6AGfjo5wTj0cFryct/rG+TzokkmgzGgCUHqZ1K
	xF1US8hKYw/r0DDD8DwrkLMcWRsYp1OCoWVk6nS3ClNEAsYRk/7M9mVtpMA8wu8jb3SiBtjtQuv
	5xTnBAshyq+t+6U7w4vG2LKOsdhq3qkWlMz55CtrbM0FRo0xcCixnnqQEJLwSRwrCEwFvy3WAUf
	QUbw4yi0II8DXAed9PrZl8ywWdzMdQkb4/no27FCoL3JR3HRL76FHayvI2FkP/5cAUdmaUS8cmH
	naVl+yK90I2c9aggc5TJbavpRFeEOFqTychV7qhxuPPcy6z0ifuuDU1vjPUGNZ9BvsVuXe0tBux
	vLX6J3nfW1t3RNt+htSARz9w=
X-Received: by 2002:a05:7300:fe0b:b0:38a:5399:166e with SMTP id 5a478bee46e88-38b1830dd23mr3577069eec.24.1797966376620;
        Tue, 22 Dec 2026 11:06:16 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38adaa0ad4fsm9843551eec.15.2026.12.22.11.06.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 11:06:16 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A . R . Silva" <gustavoars@kernel.org>
Cc: netdev@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	co+beaa1ed2d7aaec16@bugs.sh,
	Ido Schimmel <idosch@idosch.org>,
	Hangbin Liu <hangbin.liu@linux.dev>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2] net: initialize ICMP error queue opt_stats
Date: Tue, 22 Dec 2026 11:00:15 -0800
Message-ID: <20261222190014.1231546-2-bestswngs@gmail.com>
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

ip_icmp_error() and ipv6_icmp_error() clone a received ICMP skb before
building its error queue entry.  skb_clone() preserves the complete control
buffer, while the IP receive paths initialize only the portion aliased by
sock_exterr_skb::header.  The two functions initialize ee, addr_offset, and
port, but leave the final byte containing opt_stats and unused untouched.
A TCX classifier can leave bpf_skb_data_end::data_end across that byte,
forging opt_stats and making __sock_recv_timestamp() pass skb->len bytes
from skb->data to put_cmsg().  For a non-linear ICMP skb, this reads beyond
its linear head.

Use memset_after(serr, 0, header) in both functions to zero everything
after the saved IP control-buffer header, and drop the now-redundant
zeroing of ee_pad and ee_data.

  usercopy: Kernel memory exposure attempt detected from SLUB object
            'skbuff_small_head' (offset 72, size 59964)!
  kernel BUG at mm/usercopy.c:102!
  Oops: invalid opcode: 0000 [#1] SMP KASAN NOPTI
  RIP: usercopy_abort (mm/usercopy.c:102)
  Call Trace:
   __check_heap_object (mm/slub.c:8146)
   __check_object_size (mm/usercopy.c:258)
   put_cmsg (net/core/scm.c:276)
   __sock_recv_timestamp (net/socket.c:1061)
   ip_recv_error (net/ipv4/ip_sockglue.c:550)
   udp_recvmsg (net/ipv4/udp.c:2034)
   inet_recvmsg (net/ipv4/af_inet.c:896)
   sock_recvmsg (net/socket.c:1159)
   ____sys_recvmsg (net/socket.c:2918)
   ___sys_recvmsg (net/socket.c:2961)
   __sys_recvmsg (net/socket.c:2993)
   do_syscall_64 (arch/x86/entry/syscall_64.c:94)
   entry_SYSCALL_64_after_hwframe (arch/x86/entry/entry_64.S:130)
  Kernel panic - not syncing: Fatal exception

With HARDENED_USERCOPY enabled, the reproducer aborted the unpatched kernel
on its first packet.  With runtime usercopy checks disabled and KASAN left
in report mode, the same recvmsg() returned 59,964 control-message data
bytes sourced past a 704-byte skb head.  Beyond offset 1,024, 58,932 bytes
differed from the prefilled userspace marker, including 6,288 nonzero
bytes.  The patched build completed 2,000 packets under both configurations
without a forged SCM_TIMESTAMPING_OPT_STATS message or sanitizer report.
Networking selftests were not run.

Fixes: 4ef1b2869447 ("tcp: mark skbs with SCM_TIMESTAMPING_OPT_STATS")
Cc: stable@vger.kernel.org
Reported-by: <co+beaa1ed2d7aaec16@bugs.sh>
Suggested-by: Ido Schimmel <idosch@idosch.org>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
---
v2:
  - Use memset_after(serr, 0, header) and drop the redundant ee_pad and
    ee_data zeroing (Ido Schimmel).
v1: https://lore.kernel.org/bpf/20261111170528.495116-3-bestswngs@gmail.com/

 net/ipv4/ip_sockglue.c | 3 +--
 net/ipv6/datagram.c    | 3 +--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/net/ipv4/ip_sockglue.c b/net/ipv4/ip_sockglue.c
index 90d0b5bee68b..baf90e063ae0 100644
--- a/net/ipv4/ip_sockglue.c
+++ b/net/ipv4/ip_sockglue.c
@@ -419,13 +419,12 @@ void ip_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
 		return;
 
 	serr = SKB_EXT_ERR(skb);
+	memset_after(serr, 0, header);
 	serr->ee.ee_errno = err;
 	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP;
 	serr->ee.ee_type = icmp_hdr(skb)->type;
 	serr->ee.ee_code = icmp_hdr(skb)->code;
-	serr->ee.ee_pad = 0;
 	serr->ee.ee_info = info;
-	serr->ee.ee_data = 0;
 	serr->addr_offset = (u8 *)&(((struct iphdr *)(icmp_hdr(skb) + 1))->daddr) -
 				   skb_network_header(skb);
 	serr->port = port;
diff --git a/net/ipv6/datagram.c b/net/ipv6/datagram.c
index a6fd6bafe9dc..524e8da31db4 100644
--- a/net/ipv6/datagram.c
+++ b/net/ipv6/datagram.c
@@ -330,13 +330,12 @@ void ipv6_icmp_error(struct sock *sk, struct sk_buff *skb, int err,
 	skb->protocol = htons(ETH_P_IPV6);
 
 	serr = SKB_EXT_ERR(skb);
+	memset_after(serr, 0, header);
 	serr->ee.ee_errno = err;
 	serr->ee.ee_origin = SO_EE_ORIGIN_ICMP6;
 	serr->ee.ee_type = icmph->icmp6_type;
 	serr->ee.ee_code = icmph->icmp6_code;
-	serr->ee.ee_pad = 0;
 	serr->ee.ee_info = info;
-	serr->ee.ee_data = 0;
 	serr->addr_offset = (u8 *)&(((struct ipv6hdr *)(icmph + 1))->daddr) -
 				  skb_network_header(skb);
 	serr->port = port;
-- 
2.56.1

