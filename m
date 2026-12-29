Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528826;
	b=JB2LewUP674A6dHkKXHROIr9mdFgZUkb9nj2KKcpyy92Yza7UUxognMWVTO+75f3HQmA
	 kSRHb87l7/IH+JBHLM2kys1egeGHEpa2d5iIsoAGAAgt1/bVvSUfTXdoZkt0jF0VdxRLI
	 0lJOUug4EGEYUaumI956lQXP7UA9I+EMhi+8aV3kBsob/xoJABPFp9X+73dTyoQc7oatr
	 AEsltixsNBl/uuMbj8BfX38gmJvLLtpWPGjs75pD9W+u24YKhleeAFrropvg+QUIxXtTd
	 ALbkIOk+gWqpgLXVRiwN1S0fT0DRKFLykpbt2s4A52P0fiWUVqua75vlJPuL8pIwW+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528826;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
	b=H4fwbfLfcllTQBu4+OOTr8vvg1aRGSWc7w/mHz+CvpV+tKflmKRlygcIHW2pi8snDrrS
	 NoIBaAf9jWZspgEgpDRBsQg49bd3mwgpUGC0q4RZJja1RJKcn5bc4CF76cgVKxdWJzGnn
	 /OWqI4zK37Z6qk8Vf6jJL1w8B2WfIcrFf+7VpOzN8nzPJc+dxGzYP0JeplNxzgrJjrIav
	 5T4DmegEWLzMGsKN8M2dKYoo3POIsG8WMzc1i17Oal0ggJecmIqsgDS6joYy36WxP9Wyx
	 jIMk8R7AGefDP7JtCQ6DbOP4MrdzhDtDHOP7enuEV+4T8PCk6lSJYoe4JzmhQV/VKQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnnD5Xi9;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0750606A683
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0750606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JnnD5Xi9
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f77259413aso31238445ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528825; x=1799133625; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
        b=JnnD5Xi9tFptTqBEr3bXL+e9D5dTsftAme9YE6idh8T0Ie1Qsi8sz/aicVvkEhOEGb
         otMImk/tVrCDoceksjE5MbSAVhrj8RsMh1y9U/E4UlZsVsxXN1jE9lFNGKlaXeGzeV3n
         oe0Mdrec+5qT2ECVWC6R9Hy/l2ExJ3WgbJiHmy/71IGC68Pecqur3Yu5GdeQ6OcwWG1T
         Nt9pQUkiUshKJgRxEHthUsKZesqgMconVdq1pLOlygqgq8U1ufhmFyhseDCkkvMHNuC9
         JpglpfS2TROeE1zrp9Tfjr2cHCQwRoMuReNpSMeW4JoGNbmPyJMJSQV3oJ431jkN6LE1
         4ZiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528825; x=1799133625;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zEetC7MvudaHmizy6fYjrCH7AafnC2+9MAJWFSFRlLk=;
        b=VtwlhfZcCHGN2Z3sf5Z1GvZBQ6i4IWWbIYHqOcx65c0BJyOs9x0KQNJ2s4CihD/vZR
         eVFAE7aQJ3uq//WeffJBrBwGYqQan8mqKCoxl7eCtpdk8dSwUYhDTmY4zQoYey2V5Unz
         klTMdQKYcU0r1fC0xdzAc5KJjvY1eMprqtzLLEUzatot4kNQSExKLZJassJ4j6lEIpAv
         SHl9lEdJQIbOVjl51vujEL91luq16YlMnGKt6Rrh3iXrAxObTd0Nu8xheSKfhTpZomNm
         cFDmwCeFKAProXTMr/LCvd2VnNHCuJSIp/TXxi8F/o9lhLaDOyLwkwpSzsGUH0aC/k9N
         9KCg==
X-Forwarded-Encrypted: i=1; AL+hErG/w8+n6uIJSGmm54OYYCAyCJRUjXg6oo1MHhy56Gt43tHs1+r4vsw07fpsjizC+9d22bSiL7c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTlYM9GO5/piS+h7stB9Ksxqk9NT++w+vni4etZxithUfO9esN
	MSzJ2HkhbwP//oVgAyLhC7ubcK4Z3yHVLvKP6qkeZsM62eWI6sn3v2ha
X-Gm-Gg: AZFdTZevtFo9DYJkoDb9tGYUkIbkQd+VEnHgrcizuZh82srrw2qxFq2FeQrVSx4hbH/
	ZFXvCurvAml7xnvFwyHQnQmKuLFgofGP+dBZpRghS8pMoEKb7TDwQwaDhW5hb25bkx2eycvTt7N
	Lv+H9srI3A2o3/JmPVrBE7DGBhTYMii81PFyIIJiDBnzLdEd83hCJgbmLqhdgRmdaFi6XUCHlVM
	nIXhe1AS/6n4KHe5hTMxoaD7ixm1QKb+Y9M3wxKRVAi99uTsec386hLFbXD3+MXg0nFBRWI4t0F
	agOMZz1oeoqDs09fnzVPGU1wPNRGMFpsYMElmal89khoJOQPqBx1KGAKtepGIXkb8klbZr8xALx
	29+lGUbz0LS7FnmSIVyXHNsH9w3JRI3lnOtiWTZT0t5P4Ao4Z0WoXMXp6vrzExUPS0qZbAH6ivE
	e7FNnG8rq8gusppAh+kqJRBkPZX1RcTT3WEt34h8EpVStgw4Syqd3WQgEbs1r1CJI8VbzE1u/LF
	0Lg8s6rSElT2PZvLW9amh5jHoEOR0nCXb81hJnGsYeZ0jxCLWG4OACvpM9AQDi3Ya31g+Ety0qP
	QMeQFk2ZkidS1Hj6B0/3uK6dgh7umOby80Pb3yLjszgjclS1U76Rv0n6ZGyjokfmCD8=
X-Received: by 2002:a17:903:943:b0:2f7:2f2e:4286 with SMTP id d9443c01a7336-2f772325eecmr175788485ad.24.1798528825300;
        Mon, 28 Dec 2026 23:20:25 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:25 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Eric Dumazet <edumazet@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>
Cc: "David S . Miller" <davem@davemloft.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Florian Westphal <fw@strlen.de>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net 1/3] vxlan: drop the skb state when the encapsulation is bypassed
Date: Tue, 29 Dec 2026 16:20:11 +0900
Message-ID: <20261229072014.143-2-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.143-1-sbfmt06@gmail.com>
References: <20261229072014.143-1-sbfmt06@gmail.com>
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

If the remote of a VXLAN device is a local address,
encap_bypass_if_local() hands the packet straight to the receiving VXLAN
device. Unlike a packet that goes through the tunnel, it keeps its
conntrack entry, route, extensions and mark. This has two effects:

If several remotes are local, each of them gets a clone with the same
conntrack entry, which is unconfirmed if tc act_ct attached it on egress.
netfilter treats an unconfirmed entry as owned by a single packet:
nf_ct_ext_add() moves ct->ext with krealloc() and takes no lock. If RPS
moves the clones to different CPUs, the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff11000009cf5400 by task swapper/1/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

If the two devices are in different network namespaces, the conntrack
state and the mark of the sending side are used on the receiving side. A
"ct state established accept" rule there accepts a packet that is only
part of a connection on the sending side.

Scrub the packet as iptunnel_xmit() does. Do not do this in
vxlan_encap_bypass(), because a path MTU reply needs its tunnel metadata.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 9dcc71e1fdbb ("vxlan: Bypass encapsulation if the destination is local")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 drivers/net/vxlan/vxlan_core.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/vxlan/vxlan_core.c b/drivers/net/vxlan/vxlan_core.c
index 33a5fabfe7b..e0dbb266e7c 100644
--- a/drivers/net/vxlan/vxlan_core.c
+++ b/drivers/net/vxlan/vxlan_core.c
@@ -2376,6 +2376,12 @@ static int encap_bypass_if_local(struct sk_buff *skb, struct net_device *dev,
 
 			return -ENOENT;
 		}
+
+		/* As for a packet that goes through the tunnel, nothing that
+		 * the sending side attached may reach the receiving side.
+		 */
+		skb_scrub_packet(skb, !net_eq(dev_net(dev),
+					      dev_net(dst_vxlan->dev)));
 		vxlan_encap_bypass(skb, vxlan, dst_vxlan, cfg, vni, true);
 		return 1;
 	}
-- 
2.43.0

