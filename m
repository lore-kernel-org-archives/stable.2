Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844379;
	b=RzVlbDTTtzpobFoUJ4KM9jspIc98doa33myZFqDYN95LEjmMuybBeh7f5V0QF9r+jbsi
	 AHjaUbY6gHUTZ8GYIVyt5ZgGqHReDO5b7DkoHODddm0cpB/8eB9OPpvq3gmOclwDk40jz
	 pghnmOUzAzX7mwNGJmdEN7UB/0xRClCwCfghP03YXGYjx44CTFaShwy7uFeVMqa5K2OnS
	 gwaaw7R7QEqHMywa3l1YH2R7qmm2rtGQfD57m3Ka58wlMg6p1yEDNlayljtkNbKpI3Fz+
	 pTwfvub5ClCRqMXJH13aN2UAR299zn6RdJNPwShGUehWejYz2TU9UGO+puAh9u+yTjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
	b=fLCvudKCAvlkkyLUWINSA/wraJQ7RecDIUwhSOBe2IfdsVliKPUcm0o5rOHJQF5Ov61F
	 Lu66DVGsPkRZZvcrYP6ePINvoRS56eD6QkJft/3gq2PkvdUQHmA9Q1ETqel4xBjLxPSSF
	 hbEnTg+IJo0BuZjImbAyVUiEvMRo/5uF9WOSWaqh7SXXisgLILyLdQMPNSIKke/oaxMVZ
	 a3zmvRjc0qZTfqhTr3IWr6ssBD1X8Aw8QSI5bLU/4vReqP2IaHQMeDM8Tk7NgbwpvBbmg
	 5ac0kKjV5QnOSFTTOI80Yr/Gug+x5gDP6/UUiS+7mPu/B41t9HWWzSoLm6fiVCh2B3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVvBz3F1;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21C7F606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 22:59:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21C7F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVvBz3F1
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bbeab7f0c3so3771378a91.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 14:59:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844378; x=1799449178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
        b=EVvBz3F1RI5F+rsVvOzVZrJwFpKKI2WKHvxTf+kxwq9pTf3zCfeGboVWkbeIZzIEA5
         hUrzJerFVLNUIYER01hb0P3yVZkU4XGtoiwSSlmeYMjmoRN/JfYK9ihReRWXtwspbAwb
         GjHV9yD6yEBggu67KDbF3t//DZ2QokVSNsvYFlQdUrFLyvxWpdQG1T3s3Ku3VxYlgNGQ
         Zi1wDYNrOZCa0W633g6W9SjWwJiBmMTshlg3hg7gSuaZt1uAnNaZFVfgT1Hi4vxaIA8w
         Os+xh40l7UYqgGvdDuC6pPwgMRhbo/8PFieoCjNIa3HD5bzKo20XvVlbH/dfNdsZJ7VG
         grqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844378; x=1799449178;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5K6Rj3MQv5HtJNM4LZl9kUeldYoaHSbf+S6DYXBHees=;
        b=xgMmAx082W3yK0QIwMg5MKLqUjrhVhfeYdkVhDNUxw4bid26YAvXju9ygUuA8vQK9F
         5QzbjGNYWLcHBjUtL6tX+qEz/ELswdxbQjhnIl6h7TLbySOpRPpuMiGxmYqMw5QMGdmQ
         ruOfABeLVolrdXs9/AE0kSepqIt7aM+2xKCNONZ4LUsis+JPN5iOxv+7ZWDFUWLxb2Qk
         6zaVcTinvHg4GW8f92VdWwkOl2w+6aDScA1eI2cUyJjPCzj2wvK1gthQJH5fTXWqhQx7
         h1OrmmEronvV4ssL0Uc6aSpLVY90Au/FcLKmNCmtWh1yN7SshhZARk5SsacS1H7Vm2r/
         N8jg==
X-Forwarded-Encrypted: i=1; AL+hErG8warHktWMRUSHedAnhQf/wS0wRtef+auBaylLAUtnXzMyDqXYTyuIGbFfqs0G/CiqAoyisT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKApISmnpKed4yfeAtmzUXyUdPZSqtExqDxPisFhc7IwS2pOkt
	EiAmOv2tVCvNhqzwp6N34km2OjqP1vNPckEKREgfVmDeDiKXS5lZrVVg
X-Gm-Gg: AZFdTZcTK39VfNE2HYhUsB9Hp1nbH2Zw4cXkmN42sU2Ofsy/jy+i3QOk+WcWjDCHf/a
	GdoC3iAwupbokPKZbEI0puFkBlY4CZL0FPtHhLMUa260z816IdfYGELXwNzOARPlnpyRJxQBT9q
	gXqim56/hsRaWErFJRUtjQOEf6KkHNyxCWmsdY7xXMc5tpilnEGzfMuWSt8EcIiioHyhz89XqMw
	9FrJQehAI26qsVJ6yYsO8xnlFZspIZLHU80hzII6m/iTeK7iE12YcO8Ga7L5aYQI1ZGgZtrqlDM
	8Cd4nWf6geBt11FJoyyQMMQwHtv7eW2FmhHGvlzQQPoh+LWJjmG8AO8PJSYLSOaJLLwQmNgn/64
	emBArRP3nVlHDeWy/5ugNrqEBIwlGfHfuX1l/GyXFwidZelB3Pfk89R0hadDQB8forIaeOdYXsI
	LgwddM0BFjDJ4geKDZ561xZf6I7vG58/eCw8TmvvrG27Hy2M91vCNCIeDp4aeUFqZTumWUGEXBP
	lJGjgcyucElgzr+l8JF15GUvoUb9aGocynU1BG9CNDciLFZVIRmYsqrjjiOWc1wouNuszc9aQz2
	Qctrkl4Ie5SlACLGSi7/9ZeT1DFx6yBlcldzsgEU97QXqwJ2DzEpuOzyXWZa5FQFdVxXaYRoiTE
	2nFR2oEOR0u0=
X-Received: by 2002:a17:90b:3fc3:b0:3b0:9409:6969 with SMTP id 98e67ed59e1d1-3bbbb484e95mr16734963a91.19.1798844378434;
        Fri, 01 Jan 2027 14:59:38 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm65150905a91.1.2027.01.01.14.59.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:59:38 -0800 (PST)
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
	Stephen Hemminger <stephen@networkplumber.org>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>,
	toke@toke.dk,
	Vinicius Costa Gomes <vinicius.gomes@intel.com>,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH net v2 2/4] tunnels: drop the conntrack entry of the packet from PMTU replies
Date: Sat,  2 Jan 2027 07:59:20 +0900
Message-ID: <20270101225922.1546-3-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20270101225922.1546-1-sbfmt06@gmail.com>
References: <20270101225922.1546-1-sbfmt06@gmail.com>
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
different CPUs, the old area can be freed twice, or one CPU changes it
while the other already confirms the entry:

  WARNING: at nf_ct_ext_add (net/netfilter/nf_conntrack_extend.c:99)
  Call Trace:
   nf_ct_helper_ext_add (net/netfilter/nf_conntrack_helper.c:187)
   nft_ct_expect_obj_eval (net/netfilter/nft_ct.c:1474)
   nft_objref_eval (net/netfilter/nft_objref.c:22)
   nft_do_chain (net/netfilter/nf_tables_core.c:237 net/netfilter/nf_tables_core.c:285)

An unprivileged user can do this in a user and network namespace.

Also, conntrack does not look at the error, so it has the state of the
packet, for example "new", instead of "related". A stateful firewall on
the host then drops it.

Drop the entry, as commit b58d74963320 ("tunnels: Drop stale dst when
building an ICMP error for PMTUD") does for the route.

Fixes: 4cb47a8644cc ("tunnels: PMTU discovery support for directly bridged IP packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
v2:
 - No change to the code
 - Decode the stack trace, which is a new one from net main, and move the
   note about the AI assistant below the ---
v1: https://lore.kernel.org/netdev/20261229072014.143-3-sbfmt06@gmail.com/

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, with KASAN, on
net main and 6.18.71.

 net/ipv4/ip_tunnel_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/ip_tunnel_core.c b/net/ipv4/ip_tunnel_core.c
index dbf6bbf2511..a5788fbec62 100644
--- a/net/ipv4/ip_tunnel_core.c
+++ b/net/ipv4/ip_tunnel_core.c
@@ -280,6 +280,7 @@ static int iptunnel_pmtud_build_icmp(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
@@ -386,6 +387,7 @@ static int iptunnel_pmtud_build_icmpv6(struct sk_buff *skb, int mtu)
 
 	if (skb_valid_dst(skb))
 		skb_dst_drop(skb);
+	nf_reset_ct(skb);
 
 	return skb->len;
 }
-- 
2.43.0

