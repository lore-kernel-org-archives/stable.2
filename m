Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796428611;
	b=0s0dZevg4LCCOe3v+UVT8Q9qs822skWSEYHSuOnZlEGeF787VQQzkAqugm5w2AzIVKPg
	 sQFtiIWfWflNyyO1d//nxANL4GQzE6T2KQOD3FC60Q/6LtTxuav7g3shK6dh5P02b6hmN
	 ftqxjkh6rKLF8xwejQWkbfjv+RGNfyjKOutTl8vFbj6obtQpoB44zfdyqa9+x/HmYGc47
	 rmQ8pLQBQXUfsmst2tvSrayUa+88BZgnSdWNJztQKZMXLU8NQlngDBHyhnuXVvpGqI70y
	 +YQraAFJT93FiHacwsFhDQXMhiafssZCEFsGIXjchsA9OEi6kQRYO5eq4vuMPw9yW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796428611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=goYRIGyF31ie137V4SzWUcuUvkmDJ/HxHzjVcvwGld4=;
	b=cK+blJowAIdJ4WuGwamL9U4u8SRWwG013cV5Qnr0+F463tA3kMqmIjPpFPHBu1wBZCIm
	 NLPjvFrqZddyrdLCyAihw++KiNHsmbhllDDVJxBQhke2ERfQ+7yY7N2yagEC6tDI1zCK5
	 O4CpCxfO6DQjyVFLO88ll+oqEoFQuCjCUTo+Uyu/iFdvf3Arik6gsKWw2SCeyIAH/eSbh
	 fASsJdGsgWqqpq6BshhXsesfqNI29DF6bTQSpNthuAULxmX5V3L5HOHH2RqH+4ZejFlQl
	 FBp6mx7HOGabjrWi1jM39jK7c7smiaKArRcErf0QVTyAtT9IJpJHVReOUUnNuK0lyOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GTXrHgfF;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E89B606A687
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 23:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E89B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=GTXrHgfF
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-387504e1934so1623380eec.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 15:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796428609; x=1797033409; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=goYRIGyF31ie137V4SzWUcuUvkmDJ/HxHzjVcvwGld4=;
        b=GTXrHgfFESz2+VtXhDFJ+nnFlaeMjzQiOFan1XETSUjxggOix0Njz0HmfYC8+SQd9F
         9TNFuCq2VWHC8WyCwwOCGDFbk7qxOKS8XbKRaCt1qwX6iAj9vdESHoJRJhBgJfppAdwv
         BCe28dVesHNOnl9Rrh8dXbcD5ghRtTCZDqcoEV1Z+rbpZgjgVY4fHfE8h09jY1E6Wa1y
         iG9c2++hzetwwNxyn+WCT2QrpM9PCdcXnkZ6noHwC80rcVbzdUDf6bzTh218N8fPO5A+
         gSbQ6fU7YY1XBLotFLcPVMlc7EmxsxvcYXmlYwZgfpTxrXYfgjv8f+lqAhKlyTBF5FMM
         0tVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796428609; x=1797033409;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=goYRIGyF31ie137V4SzWUcuUvkmDJ/HxHzjVcvwGld4=;
        b=KCFPUmQcRl/24bUckQl6PNpPlOhImHbeyMYFM6e+xI5Z3pZVAfuW/Ez3fOIcsdXvkP
         xMqdLwFVmsnltkQKQrwwSTkyD5gtst7sQ4y3g1vBdudn/DCdGJ3MFR2fQskRz6fJ3amD
         cEwJsTBs3XCRiMcc+Bx9kXC5fmEKp9uihdXFnn/mbgTiGZVsxxupG0X28rxoo4Lr6xce
         XpaPAqTKSFeSuf+eNrLDz3kj0iLrgVq+fpDFbyRRBqIexwj299WNOIWnCY0bdgJuk0ry
         /Ui0gJjuG9uO9FWY8lc7aOy+fh449R/2InGkUi5+k01to6j72e6M5d39K3v8VBxy2NLE
         uj7A==
X-Forwarded-Encrypted: i=1; AL+hErFwYN1mPkjzwYOLZ0Nw7qhDGAMeL/vVWhJ6sY31qOaZI1qciLa98BVOqn0A2lafyGhTdRzIDuw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNwgqsEzq9t2Ehg1iRZa8iRWDxU5lDN/JEzIf5CX/8qU8tlHHo
	uO0NPQqOEKxMtljWuxqoKJ14zMB1y5LfsrN6MCPkjNz9t9jX7nOp//1e848dWcHavF3Vp3Uj1ki
	LkaInMCdLtQzvA2qwcSiMqabq11jlIgJFCZ85uO95V02HyIrkTjA2
X-Gm-Gg: AZFdTZd5AOj8+yMXrzT8i2dn66VavWCzx8IUzPFvCohDwnhXuZqoWmQprMQQS3ZWcWn
	EJj6+87LVS+jZFEl8pZcg7R/C78ZWS8imWqqmI19aD1ikMgT1fxA1WXJfhyDBgOraxuMZMSYfuv
	nSUI9uIgnG43RYzKbOOO2sKYZI7YT6J1Zf8i44hPdhrfVgq6dBtVNWocOEDHTRZZSlLOfmf0DsH
	VBHoKngj7ZoP/gOVqNAkuL526SoPaQjN9h3QAKpAv/LGxIyo1Ue9HVvdSznFvYX9SukprTKEtbI
	eHx/yQAQ1jZ9cIJEEGAGkkwW2jTHz01KhjN4moHcNzEsSTdpfWAQa2fvKXviQkoNT32Nn3We8EB
	7JIzSM0huHBYQcRqM0NTK
X-Received: by 2002:a05:7301:d80e:10b0:386:240c:19d6 with SMTP id 5a478bee46e88-3875212bcb9mr3259867eec.6.1796428608720;
        Fri, 04 Dec 2026 15:56:48 -0800 (PST)
Received: from c7-smtp-2026.dev.purestorage.com ([2620:125:9017:12:36:3:6:0])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875217d854sm552485eec.4.2026.12.04.15.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 15:56:48 -0800 (PST)
X-Relaying-Domain: purestorage.com
Received: from dev-rjethwani.dev.purestorage.com (dev-rjethwani.dev.purestorage.com [IPv6:2620:125:9025:23::2ea])
	by c7-smtp-2026.dev.purestorage.com (Postfix) with ESMTP id 00807400F2;
	Fri,  4 Dec 2026 16:56:48 -0700 (MST)
Received: by dev-rjethwani.dev.purestorage.com (Postfix, from userid 1557719937)
	id F1DA7DCE140; Fri,  4 Dec 2026 16:56:47 -0700 (MST)
From: Rishikesh Jethwani <rjethwani@purestorage.com>
To: netdev@vger.kernel.org
Cc: Rishikesh Jethwani <rjethwani@purestorage.com>,
	stable@vger.kernel.org,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Ilya Lesokhin <ilyal@mellanox.com>,
	Aviad Yehezkel <aviadye@mellanox.com>,
	Boris Pismenny <borisp@mellanox.com>,
	Daniel Zahka <daniel.zahka@gmail.com>
Subject: [PATCH net v3 1/9] net: don't fragment skbs that still need device crypto
Date: Fri,  4 Dec 2026 16:53:48 -0700
Message-ID: <20261204235642.36653-2-rjethwani@purestorage.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261204235642.36653-1-rjethwani@purestorage.com>
References: <20261204235642.36653-1-rjethwani@purestorage.com>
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

IP fragmentation runs before TX validation. Fragments can lose
skb->decrypted, allowing PSP traffic to bypass encapsulation. Copying
the bit would not make kTLS work either: only the first fragment has
the TCP header needed for encryption.

Reject marked skbs before IPv4 or IPv6 builds fragments. In IPv6,
keep the existing Packet Too Big checks ahead of the new guard.

Found by manual inspection. On two mlx5 hosts with TLS 1.2 AES-GCM-128,
IPv4 FragCreates increased by 50 on the NIC and 26 on a macvlan
without the fix, and by zero on both with it. The IPv6 test still got
Packet Too Big. PSP and the remaining IPv6 paths were inspected only.

Fixes: e8f69799810c ("net/tls: Add generic NIC offload infrastructure")
Fixes: 659a2899a57d ("tcp: add datapath logic for PSP with inline key exchange")
Cc: stable@vger.kernel.org
Signed-off-by: Rishikesh Jethwani <rjethwani@purestorage.com>
---
 net/ipv4/ip_output.c  | 8 ++++++++
 net/ipv6/ip6_output.c | 9 +++++++++
 2 files changed, 17 insertions(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index d42d776af273..36ae3d08742a 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -770,6 +770,14 @@ int ip_do_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	struct ip_frag_state state;
 	int err = 0;
 
+	/* Still needs kTLS encryption or PSP encapsulation, which neither
+	 * tls_sw_fallback() nor the NIC can apply to fragments.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
+
 	/* for offloaded checksums cleanup checksum before fragmentation */
 	if (skb->ip_summed == CHECKSUM_PARTIAL) {
 		err = ip_check_csum_start(skb);
diff --git a/net/ipv6/ip6_output.c b/net/ipv6/ip6_output.c
index 5887e537f662..637a3d23c4c2 100644
--- a/net/ipv6/ip6_output.c
+++ b/net/ipv6/ip6_output.c
@@ -937,6 +937,15 @@ int ip6_fragment(struct net *net, struct sock *sk, struct sk_buff *skb,
 	}
 	if (mtu < hlen + sizeof(struct frag_hdr) + 8)
 		goto fail_toobig;
+
+	/* Still needs kTLS encryption or PSP encapsulation, which neither
+	 * tls_sw_fallback() nor the NIC can apply to fragments. Checked only
+	 * now, so that an oversized skb still gets its Packet Too Big above.
+	 */
+	if (unlikely(skb_is_decrypted(skb))) {
+		err = -EMSGSIZE;
+		goto fail;
+	}
 	mtu -= hlen + sizeof(struct frag_hdr);
 
 	frag_id = ipv6_select_ident(net, &ipv6_hdr(skb)->daddr,
-- 
2.50.1

