Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528829;
	b=LnaNkSccTntSySL9l2+u/wTYO48UkjXH/er9inLwFoQkmUIdF10n6PIHBfm9Z1SSLSg3
	 iLTgqOmZYPBXk8HYnlFdM5gEaZ7h08C5gzIhBiyaYhMubEJ8XUvmJev+/4dApSnD3vHHy
	 lifYe2ajfL8U0/FxhZ1yBp7WNdSgjzAYpcPmuxs7k0EUeLQTXZ/jt+Mp3bS9LDHLHAvFb
	 9mvcLxyz9Rt7vV7hGU1LfLdXfCwkrZo7UDD4BZav5QXfCUwVRivqhLcwBTMJWx8hfY8Fv
	 MtlXtH2JOahMr5aamhrVCsaqO+e8FNxqdfPQmU2/l8QvMfAtQtKdiuzo8n3eXSWeNIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
	b=UKaFfIWn40UInOiZEQ/2pDLVvrtvyW18R2dj8ibPZXKyPHMhZewhK4hc9jYaZYnVlxc8
	 bZ6G/tdPZE/6W+42c29JSO4AFhjQQ6UdxDJl+J5POaQKgKkeWdb6ipD0B2g7Jpi5J06AT
	 m+E9uMXmvsJhykLyzqjulr33F5lPOgN5HypSs+H0l0jqaI20zfmJZ7rGXmfpiaad+NmZI
	 Zi82y1Wcm6/xs2JGEQxNgCKddvwFnbBNFjUib8+nMlCUpVJCUDMb1bAkyW72VZhb0KeJn
	 nm8weyVf4IU1FyS0H0qqetaUUxrT9FQREKA9d9jpKMosLFZn9S2Qel/98/22jfxBRug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5ix607x;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C4A5606A330
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C4A5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g5ix607x
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f71330bc20so51527415ad.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528829; x=1799133629; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
        b=g5ix607xL0srlukvMeiVpC7z4uHmUUiJ3IaSpd2YdZIQvpGTkznQOks1O95DuXrcMM
         05f8QdoC2bmMIk6X2G1AyJWwUsBK7UET6lFXMtBTm5u5bkomUQbBqqdlWH9x/Nu428xD
         BeOvIVI7dhJNmgMmATPiUnS3urO1su89x0ji+ZiCFCgq/UYjyZePfIzAxHaeA08DqbDV
         iqSsTq/BeS6gSD5ydWGFtlrlrjvZveIsfIHTWd8fFVUKrDp6GNB8WyCuwzGiClqOI/Ai
         KamSQxz7Ic0R1RdrAkuks5ykYvsdEzDE0uFbGWdSOAv0Bz4yc/Tz+IVI9xydwYS4T2of
         QnqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528829; x=1799133629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ek4GzapnXhaq81DvqEDtszwqWP44LqVt6jc67wxtB1U=;
        b=tDq84rXqpHlMDkGEpiyic37gtG9YhpthVa7UGUZ+Y15ANYA38t7URstGpqvyqnW+mQ
         8Zc5gO1EyXbyMShWRICnUDW4pu3WcBlV/HswOF09q3Coe2HYF7fcT1IbpBmNtiFFffFT
         JI4BB5q86Jqx1VmqcZFGIJ7GTN1jEGuo8ITbsq0pe+lMjpwa+xpiNbhrJ+lnoW4EFWzC
         wMElabIsPhdQfLpj48+3+dA+C+vvBUTklv8BqRbWNw7p4Tu7NBMIy5KJpL+6H9vhyOol
         0WE+nuncH5OlFfS/PJNNqvX86+LOjFoGauPIfsEo1b7z6+M2RRo8ezxCAFIv2MpU4f4n
         BzUQ==
X-Forwarded-Encrypted: i=1; AL+hErEo5mRQ1cyFBWvA6j58gHzO0KetOWPVUAsR3ISLv3ZfZGITiraKiYSdci/QzCR5n8SRhKPFhbE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGafvMNXHdx/RL3jXBnj37VE7z1Os3rkDnkXZULhjW2IGHq93mw
	Y/Z4GOlKksVCg0TSX8vH0Q1DXV+erimi7cZymMdnrilEcGGqndrW5Xc0
X-Gm-Gg: AZFdTZdckqbCTnwvDq8r6QahQ1Ypxxplm8Hw4Dkuit/Jilyw3B7a1S6hKZsNBaTexv2
	qReWDgMX6FCMDBRY05PK3J2olDWCUS1fRC0JRpZX7FoIulHsQbxLJ5WNDBoOxbAxpvzPBDPu/Gk
	DpPT5pqOX+LRp7Kg4lfqM33pqJ79PBeqe8kIeRaKcZQE/wkTyTOvKgG//JtIoFS2JcJxCpKMZMV
	NvgBBzyQ3fZowY4JLu2S/tYs9+8qu5mrKVXRURBv5wKn8aO6SHqLSp9GtMdYIRh/Nixo4vUNCfb
	Mu50c8sgX1u9Pbl8S0N3ADSw8/9GfQSEcWFC0m0MfX80Wk8Dk2t+qreE/zZ3/aPCQM87C0cX9Ky
	X1dhLiGD0jjqSS43g6s6v20oHPDRmmeV6hel7egntuKUA7lAPL5TMV2hdhQAlm8AfCj5/4xdcWc
	ra2XIyd7AgrCCaj0NNiaLyf0Gsx2lXckfLYUsCMx9Wh1GTj6roln37wk7B6UJexXvoGAH09B7Kd
	wWv4KZRp7lOVk8sGdbvAlrc0dYhGJ7f35Tss1Fz6yN+B/IWH1fq1/GeSmBd+w6fulFHeyN4R4bk
	tdHSEKfsWrOAXKb5/X/kGJA/0EzTK/Qv9T49cixDnAjCoryS/PF5w2gLFuqGj0lPXA==
X-Received: by 2002:a17:902:db0a:b0:2f7:6018:ee85 with SMTP id d9443c01a7336-2f771b06aa4mr189978745ad.0.1798528828976;
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7c58b880fsm82071825ad.15.2026.12.28.23.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:28 -0800 (PST)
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
Subject: [PATCH net 2/3] tunnels: drop the conntrack entry of the packet from PMTU replies
Date: Tue, 29 Dec 2026 16:20:12 +0900
Message-ID: <20261229072014.143-3-sbfmt06@gmail.com>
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

If a packet from a bridge is too big for the tunnel, the ICMP error is
built in the packet itself, and the conntrack entry of the packet stays
attached to it. This has two effects:

If the bridge floods the packet to several tunnels, their errors share one
entry, which is unconfirmed if tc act_ct attached it. netfilter treats an
unconfirmed entry as owned by a single packet: nf_ct_ext_add() moves
ct->ext with krealloc() and takes no lock. If RPS moves the errors to
different CPUs, the old area is freed twice:

  BUG: KASAN: double-free in krealloc_node_align_noprof+0x12e/0x350
  Free of addr ff1100000a495000 by task swapper/0/0
   krealloc_node_align_noprof+0x12e/0x350
   nf_ct_ext_add+0x170/0x320
   nf_ct_helper_ext_add+0xe/0x60
   nft_ct_expect_obj_eval+0x1c5/0x5c0
   nft_do_chain+0x28c/0x1700
   nft_do_chain_inet+0x183/0x3d0

An unprivileged user can do this in a user and network namespace.

Also, conntrack does not look at the error, so it has the state of the
packet, for example "new", instead of "related". A stateful firewall on
the host then drops it.

Drop the entry, as commit b58d74963320 ("tunnels: Drop stale dst when
building an ICMP error for PMTUD") does for the route.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71.

Fixes: 4cb47a8644cc ("tunnels: PMTU discovery support for directly bridged IP packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 net/ipv4/ip_tunnel_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index 6c2855adff2..244e415fccf 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -278,6 +278,7 @@ static int iptunnel_pmtud_build_icmp(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
@@ -384,6 +385,7 @@ static int iptunnel_pmtud_build_icmpv6(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
-- 
2.43.0

