Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111867;
	b=eeGGFyl77FinWv4LLuxodallHdqbZvGvsvL2L7seUFfAE9I2Cb2UOlxsLtA7KzNmxOJg
	 tR9HTLjSnnHoOb7JYqXYjd0MGZxoiGNYa8hExMMd2jsZa+uzg/8DxUgnvuPrEQJV73NrA
	 WdftbyPIW78IrqVv3dp7gADHyQQQ1I9TP84V0gvyHdWEzyhP3w25EzExjI6X5j71DJvE5
	 vLqD3T9xsAtezABvR3uSaNAvZveLxxzx2EjbFBrDh+aTL0SsSV7tSENMMFW9EtfUZF8UN
	 KqyqIWJroYuPySMMqkShyivDPk6voK+jmRpluq7HVmD0U7aamv9gXIXfvpi4MJRRq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
	b=vbSP0vy3XGIPbAKXMQ4WLdUCntZmNdil2GgBhLrbg9FZPlkhcwlAi/PcDab6zAp6JRZw
	 nr4eNyAFH9blWoT9ZNvdnTY6DRnSst2+MEKPH+Jc79IARhhmMVgJVicLDUVkvSJbzxGAS
	 cttjPIHTEbj/S0B/IDu+nY4qWgIR9Z9iNhIN0p32jkCm8rHJCNJRsCBuObtAM5EGn/zsN
	 i75opwxV6IXN1jPhSvhHekyCyeqlzxxtFIYBTy1dm6MwQUbTwPRsNfO+Jf3KwAt5mpM4U
	 E5xazdrbplxTrylk7VT/NXjxtH/2RXuTK7Rmv4PxCCiU+nt1Ah0ivvxf+60tSO1zO3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="K0d6/MzD";
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14937606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14937606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0d6/MzD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso15780346eec.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 23:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796111866; x=1796716666; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
        b=K0d6/MzDiOXdOEcyHhsXEeJ9kOznobJeT7YAqSoEOrSw12Cx3F46XMvHhCwfsyb5fj
         TIJ4PTrj4y2+76HwaxglPrJVxIPSma08yTP0ILEOgBzLaJYIBuY4D7FvInHQkYswcnc+
         lU9ig2WxNx1Xpua/CUWZ+K+Gm7zn4FAY4CAOK0jbbBTNWU3J5tEGPGiP1llQgXicVJFW
         4a7h7ZPztg7zwjF87TUq3y86pP+dNJp9sMcAcloahbT9sY5jaz8T24PMLPVdwBsFdTJ2
         E9kb4P7dpECPApCAhHRJ0w8NNE/2Az3O5HFDMDtt0a6j2knT4YFfuscMQ+TxHMtAznYm
         CXRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796111866; x=1796716666;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MONZdEku5HVj5ezhmFClOUpIzykrax+77+Z7AM41gMA=;
        b=KKe9EIOtNsOwhcClAMZCKlTAkt0WEiYpDlgcpIARDqNIH3y5AKk8bMuy0VNQl6adjB
         neM8TvMjIJXKW3+hiZ7JaxoIGJexwnW2QDNVc9V3PLidV36a5UvqHMMKNInUJqgElSCb
         IfghdJMqYiCvlsHBRm5/oG1RJwrKeU7KL3DUfsJ2j889j2j1LxBWHYhlGruyQijmg6HR
         HS8/YuugTJK9dfyQSGh+E+WtnHyd8Un2Pn/Y1a3BFx/TwverdW0hKPe7wDa0STCJqWYD
         x/b54T+TtyEssqP7BpMi+XfwjCAhBhwsan2RqK9Iz13R9uDa04FlD0j2/knSMuepcRIo
         ynbw==
X-Forwarded-Encrypted: i=1; AL+hErG72U32X9GuQKQd4DtfibrpwdTPEZL9UX1+hiRfhpDUxXw+1PSi6YojLF0cHucRVTaB6C7BRG4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+4WGDG8gcYIYs7dskB2wy1/uT0/m1VLOM13zf6HbbMh1FKWKia
	CR8IfoFGONVbBFk+IGPVOqlYRIiCHGUUHBIUObVManv9auf7AqC1wezB
X-Gm-Gg: AZFdTZcW5tLicyo3ZkQLGPQoZKnGumAgh+PFZLRqGhTv3/hbHoOynAQRZoaFubIruLO
	B75U/h/tjIw648UzQvCckmCy5nACbrYsBnursr6WjcNnHijInDc+2YLAR3kILXbST2tVtNmLQfg
	5GABm874s5Hsa00qpYemBJ0lF4aUcMC6Yv/RaCZAAioNHb7dZ8fm/kNt9Hp8ks45WK9GybM3E8B
	QICEug0akhAv9VL4KxD0VwoYUTOpyE0/spzDAYErNfI3ZhxAC0YLBtfxpnpGggwOOkm/pdnzyHx
	59MLlm+RHQgcXsUfvEa0l5FpVeEosiyb7j3WVV9afhOEGa5a7HpjasLUiq098G4MEjKtslLoFPL
	14UShJKXj5Pwqhk0s9tdB2evVi7cfXnA6bXdU3Comif9MnXbeZdYgrap65PPn0W35RgNBfGysWu
	k7XbjzRI7BqhD7oZPPqwetWjQQBU+uO5+KTH2gS7pDy7O35gnDSXwmAbu2CmDKRc5oaE5R82Uul
	85QnB8sNl4DUWvVhBQuZrG5nNZLLqLzTcoHGyya4n5xTc3K1GgppXAjQNxQ+xvKdw/gxgpK4Q9c
	1r6JWag6ZuUvedh2V0ESZXat1DAsawERf97pruNXu3kPMb+pxuI2QLP97qdCnsbenR6obVdOq3D
	3X1OTLH53a7YvFQFAxG6T7DeYrCtGPUHRvltwkSyWRbAXEQToCnXaqO2a1E7Nbug2UzpEhEig
X-Received: by 2002:a05:693c:37c8:b0:386:a0d1:1b41 with SMTP id 5a478bee46e88-386a0d136aemr41166110eec.34.1796111866048;
        Mon, 30 Nov 2026 23:57:46 -0800 (PST)
Received: from localhost.localdomain ([38.114.108.154])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm112046693eec.6.2026.11.30.23.57.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 30 Nov 2026 23:57:45 -0800 (PST)
From: Jason Xing <kerneljasonxing@gmail.com>
To: willemb@google.com,
	magnus.karlsson@intel.com,
	maciej.fijalkowski@intel.com,
	sdf@fomichev.me,
	bjorn@kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	Jason Xing <kerneljasonxing@gmail.com>,
	stable@vger.kernel.org,
	Petr Oros <poros@redhat.com>
Subject: [PATCH net v4 1/2] net: reset the mac header in __dev_direct_xmit()
Date: Tue,  1 Dec 2026 15:57:30 +0800
Message-ID: <20261201075731.36746-2-kerneljasonxing@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261201075731.36746-1-kerneljasonxing@gmail.com>
References: <20261201075731.36746-1-kerneljasonxing@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compared to __dev_queue_xmit(), __dev_direct_xmit() is the only open
gate for skbs whose mac_header might not be initialized. A few months
ago commit c2707480cfbf ("net/packet: reset the MAC header on the
packet-socket transmit path") solves the case where AF_PACKET skb can
miss resetting mac header if a few conditions in packet_parse_headers()
are not satisified and it will cause out-of-bounds access.

Similarly, Petr reported an issue about AF_XDP path where copy mode
can also trigger the uninitialized mac header problem.

In reply to Petr's patch, Eric suggested to add the reset logic in a
general layer to stop future issues like this happening instead of
dealing with scattered cases one by one[1]. So anchor the mac header in
__dev_direct_xmit() exactly as __dev_queue_xmit() does, before
validate_xmit_skb_list() so that ndo_features_check() and the vlan helpers
see it too.

For callers that already reset the header the operation is idempotent.

[1]: https://lore.kernel.org/all/CANn89i+aacS2PfaMXnimzGgbCLz-JSnqo6QyoS122Gf+kxya3w@mail.gmail.com/

Fixes: 35fcde7f8deb ("xsk: support for Tx")
Cc: stable@vger.kernel.org
Reported-by: Petr Oros <poros@redhat.com>
Closes: https://lore.kernel.org/all/20260817153957.3177627-1-poros@redhat.com/
Suggested-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Jason Xing <kerneljasonxing@gmail.com>
---
1. this patch will be backported to stable branches to fix the xsk problem
   and will also be merged in net-next. In the -next branch, I'm going to
   follow Eric's thoughts to handle the mac_header 'issues' from the driver
   side, and then finally remove the guarantee (reseting mac header in the
   core stack layer) like this patch and that af_packet case.
2. this patch is also a prep for the second patch in the series.
---
 net/core/dev.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/core/dev.c b/net/core/dev.c
index 3c58db732761..6ea2fd3506f7 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -5149,6 +5149,8 @@ int __dev_direct_xmit(struct sk_buff *skb, u16 queue_id)
 		     !netif_carrier_ok(dev)))
 		goto drop;
 
+	skb_reset_mac_header(skb);
+
 	skb = validate_xmit_skb_list(skb, dev, &again);
 	if (skb != orig_skb)
 		goto drop;
-- 
2.43.7

