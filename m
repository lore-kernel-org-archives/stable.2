Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797342185;
	b=yRiqY3Q233HD6otcNSGRYc9RkbwCBVopI/+ZkOlPPu00anSnZdNkyvfJqbO/nOJHzR1v
	 QtterzaShtdqBGKWUvyASNd0gaURQOK7KuI/LYGEC2hDre5tsGi42qsWJRKVFpyG8gHZu
	 P8ixvlG62szdVctWg6Pqw/JV1fqbiPWw8jyyasn06S0tgncWkljLfmLTBjI73SfuJRJtQ
	 GN1tViYFRCBpNnqXydKCUYwQvtiqVkPJbmYpd+BYDgdsV7yJndOzomxcpscydBSSVNkq2
	 baDLHhm6B4skkYMUWehYmHwWr774Xpvu/P3OvSMdQc3Jf/rXM2JpMLnDvcz6s4pd5rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797342185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
	b=GuCceN0SxK6IcpQukPQFnb1F+us9K727jyO1nB4fq9c2FLtCBAW1Mj3YwW5wZIbD8SFj
	 30b71QOZD1hPS/AMlMP/Nd7Q2g5TKEkejl+N8u/P8aHG8DozaluD5oHDEmIWvZKk2lpl1
	 8ppq/3xPe/qDSwN7dAhrG+ZT8UVj0J0lVluvmEheStE0obvgwbO5neqQ2JpcSvVidVy9Y
	 nR3SxpmzeMTtdYXC0Yp2EfrjYP8c6TE5SemiuCNUR2ctYCv6R3tlc7eNpMOg15wM3PWze
	 AfgyFPpgaq7su+dksiZh9tArPC0Xx0kyLCpqI5azWnXR9TnpSyyML+HqY2xMDmg5QAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudlinux.com;
	spf=pass smtp.mailfrom=cloudlinux.com;
	dkim=pass header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77C4606A32C
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 13:43:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77C4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudlinux.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cloudlinux.com header.i=@cloudlinux.com header.a=rsa-sha256 header.s=google header.b=ZHJOjtnS
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so318589a12.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 05:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudlinux.com; s=google; t=1797342184; x=1797946984; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=ZHJOjtnSxtHgHaSewHc9TGsEWxxcz4auQ+MM9MGV5tumY8n/o7U6/QBRsm+dTwh2b4
         qhyEfo4hIAmYcb63HMLc2CKqzkGUruXYQrpXvEZjSehOy7at1R4QbvAuxFN50C5CkYNi
         CeB/mQ6O473xYMNco64PLPappEJzfbvJi6+c9MOjfow8pBvra4Ndrz1Fq23A49mfnaOd
         SSBG0tg1yqzKTpAjXSnqSUovHCdWcX/WY1jSMUmvr1wI7y096zPT1xmM0AytuMNDfuuM
         jksyVMvJSMQJi9ow7yND/K5QpLg/61zHqmA6s8BCIJ+waOsgI6x9QOL8ih5XanKvNsPI
         InfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797342184; x=1797946984;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Iq7JK20rgrLZ02Vopnv0TnxDR572FmcT2voiPjjofI=;
        b=twDymT/7sy5pHs9qUrYmJP4ieNqN9AEDd1VOWwYKKWrTk/L+2ezxPfOSoJvO6IgvSC
         LpLjnsw+xYZzIUqZrdvfug89vIabwm0zxFRfDAyVFkKk2H1gk60qkNkllQn4F+TaxQFO
         BybGjPjpaOG2ZVIdbXK0pSE1aBfw43HHy6+kK8N0MPxTwAm5tKxdpzC/2UyTwtT7KpRV
         xMX3t+Cu+8F26eqU+QAItEmkMoPyrQBCexqcnoexqs3XR7YecYP2p9pv+e6KD+OtUvUu
         Uxha1vGFiq48HLP2GlRVs3DkfOX6+P/Edk96gP0GlK7IzT9Fo8Obz/qMT/WkVVfn3fAu
         64aQ==
X-Forwarded-Encrypted: i=1; AL+hErEDgOaxrcbeg9iItPtqKxRY63wkipdhR1ZMFJP5qjtfSmsPUBau34rlck1Q8W6/jtj14pM/Cm4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGADbplRSG57ks15zg/zxyVC8c16RXYeyI8onq/+H9BlxZa8rlv
	Jp/PpV0enVzoaJ8MSJnLkEqG2i2Ygx6pi2QZnUfb3s+prtVF7JhAyLXchn634i8liNk=
X-Gm-Gg: AZFdTZdFuvv3VVqmf2qnbtlLDMPlPsIQOB/TU13sLvVt88wSM9rhPWIZcAuZGAmQDdy
	SpiL528Zsj/kI6+Tzoh8XYOKI4AWgWB4rXl/MMR4ZNyWG0DyATPiGbhEL/4Q0WkUQw6bGJNPM4Z
	EHCTqT52jQz63GW4qZQUBg6hv7xtLfredL++IR6JhJmcNuP2Z8jR05A/3WXOZ2G9XpWw84p/pa1
	TJrV1p1FUJobIXm9c+F5DwiMIsEiVap0TKzREXz3t7YDQFfThUE9cWGMD5Bzn5G8hp4+KT7Qg95
	IG3zkyKGJdbvEvS3ivwz/titIs9O0cZUnnNXceEF0HW7+fu7uZ8Di/bRWUwdC49v/ZkddzHavQ4
	fH0aJAsku5YPxh+n20ArFn3eh5MItF8jAx7LBXnvwfqSaI/m6Yo9kl+nYMtgRNDm+EaUEc8t5Eu
	bYkdJBrZKrwQkRwGKwErPO5ofwQTBjZ+KNBovLlSGu7P1/5VbqvOBAVvXEMCeyv9HAJg/rX0sxc
	hbA2FK7ZNAqg7BzU1HeXxjrkyfyxV1LK/rcedzxoMg3QBS0TBiSMdXfzsfPPhtNfxLN9pp+1Ati
	vzUblFZPwuQ3Ub33ILowHStiWSFnad4tVxDd6CMePu4P
X-Received: by 2002:a05:6a21:ed13:b0:3e1:9071:acb6 with SMTP id adf61e73a8af0-42341a253f9mr9329704637.46.1797342184067;
        Tue, 15 Dec 2026 05:43:04 -0800 (PST)
Received: from rmustafin-laptop ([2001:fd8:c304:de00:4b07:c31d:c6c8:dac4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c8462575sm1716639a12.23.2026.12.15.05.43.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:43:03 -0800 (PST)
From: Rustam Mustafin <rmustafin@cloudlinux.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Rustam Mustafin <rmustafin@cloudlinux.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec v4 1/2] xfrm: use the frame's own socket in the too big checks
Date: Tue, 15 Dec 2026 20:42:55 +0700
Message-ID: <20261215134256.1953484-1-rmustafin@cloudlinux.com>
X-Mailer: git-send-email 2.52.0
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

When a frame is too big for an IPv6 tunnel mode bundle, __xfrm6_output()
checks sk, but xfrm_local_error() then dereferences skb->sk. A UDP tunnel
such as vxlan passes its own socket as sk, while a frame it forwards has
no skb->sk:

  Oops: general protection fault, probably for non-canonical address
  0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
  RIP: 0010:xfrm_local_error+0x92/0x190
  Call Trace:
   <IRQ>
   xfrm6_output+0x599/0xae0
   udp_tunnel6_xmit_skb+0x713/0xd90
   vxlan_xmit_one+0x1ebc/0x3490
   vxlan_xmit+0x1369/0x6540
   dev_hard_start_xmit+0xe3/0x5b0
   __dev_queue_xmit+0x18e7/0x3550
   ip6_output+0x360/0xec0
   ip6_forward+0x1573/0x35c0

Call xfrm_local_error() only when the frame has its own socket. A
forwarded frame then reaches ip6_fragment(), which sends an ICMPv6 Packet
Too Big. Callers that pass a NULL sk, such as ip6_tunnel, are not
affected.

Call xfrm6_local_rxpmtu() only when sk is the frame's own socket. Before,
if the tunnel socket had IPV6_DONTFRAG set, a forwarded frame was silently
dropped, and a local sender could get the tunnel endpoint address.

Found by an AI code review agent. Reproduced with KASAN on an unmodified
kernel by forwarding a frame through vxlan over an IPv6 ESP tunnel. With
the fix the reproducer no longer oopses and the xfrm selftests pass.

Fixes: 1620c88887b1 ("xfrm: Fix the usage of skb->sk")
Cc: stable@vger.kernel.org
Signed-off-by: Rustam Mustafin <rmustafin@cloudlinux.com>
---

Notes:
    Assisted by Claude Opus 5.5 (claude-opus-5-5).
    
    v4:
    - take the IPV6_DONTFRAG path only when sk is the frame's own socket. The
      skb_to_full_sk(skb) check in v3 could report the tunnel endpoint address
      to the sender.
    - keep the sk check before xfrm_local_error(). Without it, as in v3, a
      sender through ip6_tunnel could get no error at all.
    - add a selftest for the vxlan case (2/2)
    v3: https://lore.kernel.org/all/20261207141707.927138-1-rmustafin@cloudlinux.com/
    v3: add how the bug was found
    v2: https://lore.kernel.org/all/20261123104236.4179425-1-rmustafin@cloudlinux.com/
    v2: also use skb_to_full_sk(skb) for the IPV6_DONTFRAG test, as the
    review of v1 suggested; drop the code comment.
    v1: https://lore.kernel.org/all/20261114125552.1319352-1-rmustafin@cloudlinux.com/
    
    Tested with KASAN on 36727e33dc6a: a frame forwarded through vxlan over
    IPv6 ESP oopses without the patch and not with it. A too big frame sent
    through ip6ip6 over an IPv6 ESP tunnel gets the same ICMPv6 Packet Too Big
    with and without the patch.
    
    Not touched here:
    - xfrm6_local_error() reports the outer destination when the inner checksum
      was done in software, for example for a UDP sender with MSG_MORE through
      vxlan; the same without the patch.
    - iptfs_is_too_big() has the same mismatch (IPv6 oops, IPv4 silent drop);
      it was pointed out in two reviews:
      https://lore.kernel.org/all/20260908224856.1591189-1-kuba@kernel.org/
      https://lore.kernel.org/all/179369310739.488856.16665150928122536725@kernel.org/
    - skb_to_full_sk() can read a freed listener when a bpf syncookie request
      socket is redirected and queued; the bpf_sk_assign series handles it:
      https://lore.kernel.org/all/20261119142231.2612515-2-razor@blackwall.org/

 net/ipv6/xfrm6_output.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv6/xfrm6_output.c b/net/ipv6/xfrm6_output.c
index 44b221a09a0c..0c1359155599 100644
--- a/net/ipv6/xfrm6_output.c
+++ b/net/ipv6/xfrm6_output.c
@@ -88,14 +88,14 @@ static int __xfrm6_output(struct net *net, struct sock *sk, struct sk_buff *skb)
 
 	toobig = skb->len > mtu && !skb_is_gso(skb);
 
-	if (toobig && xfrm6_local_dontfrag(sk)) {
+	if (toobig && sk == skb_to_full_sk(skb) && xfrm6_local_dontfrag(sk)) {
 		xfrm6_local_rxpmtu(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
 	} else if (toobig && xfrm6_noneed_fragment(skb)) {
 		skb->ignore_df = 1;
 		goto skip_frag;
-	} else if (!skb->ignore_df && toobig && sk) {
+	} else if (!skb->ignore_df && toobig && sk && skb_to_full_sk(skb)) {
 		xfrm_local_error(skb, mtu);
 		kfree_skb(skb);
 		return -EMSGSIZE;
-- 
2.52.0

