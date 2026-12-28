Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798467810;
	b=VLioat/gsIK/CoCyhQlJ48yz/iGP/rwWh5GOBa7eb4UdwWN1ERsmpy6QmQAohheycbIC
	 QE8dWdRsHR3RRniLCKsEBVgFldjvM/BaJXeD/VPpZVaDSuTEXWKFBYc37y5PnzxB2iUK7
	 i2l4bIISuJFLK9M4tEmbmKI0vup0mXuxAxGUmV+uyF67xV6e7wn6GSQ0uFvGaJuAkuvJB
	 BpcG+ZaNj0WiA7g6sJ8j6n9gnzmcVsqoX9cMBy8ctv+CZ9vS/nDNeXemJLpMAqlkyjJnx
	 1mNoCfxzvzq53xngUiOpllvGJdR/iIiN8oM2AUXTbYyYJJ/ymU62EljMItzTOizPavw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798467810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
	b=xIi6MhzpqScJyx+vpitlSKL4czapVJN7PVVAg/eEyaRdFUaIPqTYrzD1XYqCEzmGn15V
	 bVAIdtzXLkQpwMKsoRKc0Z8sCkRa8lxOcKBtUf2Hslw0BM9hNLJfCcATWjEKGGWqx/Mok
	 fuRd/toI5kZBFqNaC/pvRrMtRamv9jT0deLSOjIyOv4X2iUN4CE2Ef47a/jBpgZO4RxU1
	 VSuFQx84SmAuNQbE0US6Wv4JSnOwoubezejJCbD7a9EwQnNQ7OLThrN/PKqTzGtakm33/
	 +JAAYm6d8RdGgo0PlkeXnnzEI7irGwr8qikShf5FR717/+/Av1krMZDi7QyXT8Uxz6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mX6Z+f+W;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0469D606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0469D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mX6Z+f+W
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6cf7fdc7806so5629683a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:23:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798467808; x=1799072608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=mX6Z+f+Ww9lDYyIqxEuiduZiilFDqXrkXCZbSHRA6Elzbv3cdVejCdZDLebGGDIP8T
         MO70Sx+7Q8if3zJDArf3XcMiz3pXRKX1+f2jlx3yTmUfvZQauIYdCxLNmPLVW87+Bexi
         tnCzNImRP5HRskOBVY0OJUp6zJ8rQeB2ff4HuO759GdZfvhGVC84BnIkU7HZ0yAzoZSY
         SukWX8P/Ry1M52eDvYDSFQMNogMYnruCvt5tEByPOr8MlQ740g1tlx4xpSL87y4nqhHr
         8NWvM38WCfWmArAZWnOu7yx5vUEIEOJgsWX6yujZRfrKiICKLKTBmbOeKJIa1pnHkLcK
         ME7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798467808; x=1799072608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tN7ORaTRs1ojjv+pznBat+S6Za+IOHosWchZ9GrjmAk=;
        b=WyBv+dWEgwyMqH01p3Q9Cx5a5RBdJTwh0ftmU93H25qoUVROmbtJ93DytlyjonYOOT
         3NXSvsOIe/y3k71adw8WIdPnBU2VQtMD37Z3nNEKEjmStFE1AV5Y4Dql7tSIF0bfBBNs
         M4s5HBm5EKBPzbxgxBiLjnupk5q95l8GR7051VefcZcTwn+ig1wV22vEFGG5b7GURCSY
         VxdzK3vjGHq4yCCcXXYtonUhQg6ruSNb3d3IyrNOZMatSXnPCXxRdgecDHSx9mKagQF1
         TQ8a3e+OxSTSbmVdocyCjrOSuDuUteHRezyt0BS7LgLQuVYv4bp1tkbY1bz2u0vsiywp
         NWgQ==
X-Forwarded-Encrypted: i=1; AL+hErFovV+FuL0jWloXCbnZ9z+6GmlWA76nRgu/baI4/GEizOulG5K224Lkc6TjJNIJaJuF9BSne1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbdTCMVey0ZiDw2U0qeQ9uXHPiVLIpfbGyrvI7FYWG24iWsB/N
	EHfWf/ztjxI5pcRxGBbCeeGafNxdPxMzqnwDLuoLkXnyfNmnVbLbt5TyU+f7G7Qz8A==
X-Gm-Gg: AZFdTZe0M5pMbLY5Rd4WMSh2ptQ2TUUq9aRrwjqbQTT8Ec2+pgMhLw/j3aGMjRqgeUo
	yAGyLkCQ+jsWOIN8u8e6iQVzzcadgCdoloEtGz5/t52EeyZzNqFGrrdEhkI5i8dgCV/InCbOtUc
	nlXTi/n2D11jdPuuHcpHxMgv6F0wNQaWfFoEQb9p3HB69hEPdtUSI78XGST6dJlIpfORT0AWPi0
	9ni8S3c/Qx0rUEssfUy5jSsk9voanlg7rzNtmRH+as0pSQfVuSr2ot4AqtgpeOoiZW/onohL2jJ
	0c/28omx7vRjAmWj1bOysaUKaGV3DyK3jKMzf7E+r70W9VD6EzD0uOFtl0Q04zSy4VDM4xNVXs/
	6sXgYQvwvou4iYROLCIm9Xvqarkbxv7ZFX9afrpXQZJdW2qfmtRzyf6yKXUWi3/9ZDZLKQ+P+Iv
	RJ3j/ZwBGM1GZhq2KNFzT+kVXAEoyG23ScqIoJsIAWfiYLSglkPj+4FSrGPK0UL/eXlbnrsMXJ0
	eEtwKcHPoAXegTF8Hnwa//I5BInR6535qAloNDgAEJBfIXijZZFMQzGuQjOIpJH2RKm88MJbSQU
	sxEZyP/qhOA95ySKg3qVQSpO0yIo3afRwQHczIwvup9mK+vLQCi7zOHqTsQswInCxzxx3uMEkPq
	pzZUFpKk6FyDiuQhSV7JBlvMW1B73E7WL+UnC7NW0tDG8lSKf8GWerAV5L/jAYlUo4Fa+OZK7yX
	dRN43nQtjNSd5rGggJZzDUVigJITYZ3WSG1gllENzdHTEMOQ1KJSYo36tM8fjliXIG2Rt0XNAcZ
	GYCKfSK3SOCy5sU42OTVUvTRojtuJXNVr3+4uixi3OYU9frw2wc78plF3gloxEqDmUz759MD/YW
	kQobVses+pEqTpIT938DmO1PV7viNSx2Q2Wnm9Hchq8unJk0GsPyV/zKBWs/wgY=
X-Received: by 2002:a05:6402:3553:b0:6d3:bb8a:16 with SMTP id 4fb4d7f45d1cf-6d3bb8a074dmr8871745a12.19.1798467808205;
        Mon, 28 Dec 2026 06:23:28 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff347.dip0.t-ipconnect.de. [84.175.243.71])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d15ff4d300sm6971373a12.32.2026.12.28.06.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:23:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>
Cc: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	David Ahern <dsahern@kernel.org>,
	JongHyuk Kim <malhyuk97@gmail.com>,
	Stephen Hemminger <stephen@networkplumber.org>,
	Cosmin Ratiu <cratiu@nvidia.com>,
	Sanghyun Park <z2ad0nam@gmail.com>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH ipsec] xfrm: make the head private in xfrm_output_one()
Date: Mon, 28 Dec 2026 15:23:25 +0100
Message-ID: <20261228142500.xfrm-cow-v1-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

The mode and type outputs that xfrm_output_one() calls write into the
head of the packet, but xfrm_skb_check_space() expands the head only when
headroom or tailroom is short. Another clone of the packet sees these
writes.

tc mirred can send two clones of a frame into a vrf or xfrm interface
with a transport mode ESP SA. For the first clone xfrm4_transport_output()
moves the IPv4 header to the front by the length of the ESP header and
the IV, 16 bytes with AES-GCM, and the destination address then lies where
the second clone has its version and header length. If that length is
larger than the second packet, skb->len wraps in xfrm4_transport_output()
and the ESP header reaches past the end of the packet, for a frame from a
tap device into skb_shared_info:

  Oops: general protection fault [...]
  RIP: 0010:skb_release_data+0x7f/0x170
  Call Trace:
   sk_skb_reason_drop+0x53/0x150
   xfrm_output_resume+0x254/0x650
   vrf_xmit+0x3b5/0x4d0
   dev_hard_start_xmit+0x5e/0x1c0

Other lengths crash in the AES-GCM code, which gets the wrapped length.
An unprivileged user can do this in a user and network namespace of its
own. With IPv6 the second clone leaves with a destroyed header.

Let xfrm_skb_check_space() expand a cloned head as well. SKB_GSO_ESP goes
into the shared info of the same head: set it behind that call instead of
in xfrm_output().

JongHyuk Kim reported the crash on 6.12.123 for a vrf and an xfrm
interface, found in an LLM-assisted code audit; an AI code review agent
had pointed at the missing check before. I confirmed it in QEMU on an
unmodified ipsec tree as an unprivileged user: a vrf crashes in each of 3
runs, and so does an xfrm interface when nfqueue holds both clones behind
the header check in xfrmi_xmit(). With the fix neither crashes.

Fixes: 1181412c1a67 ("net/ipv4: VTI support new module for ip_vti.")
Cc: stable@vger.kernel.org
Reported-by: JongHyuk Kim <malhyuk97@gmail.com>
Closes: https://lore.kernel.org/netdev/20261224125300.1460537-1-malhyuk97@gmail.com/
Signed-off-by: Julius Bairaktaris <julius@bairaktaris.de>
---
Up to its v8 this was patch 1/3 of my net-next series "net: keep the TCP
fixed-ID flags on the header they describe" [1], for a packet socket that
reads overwritten headers. Since then SKB_GSO_ESP is set behind the one
xfrm_skb_check_space() call instead of behind a second one in
xfrm_output(), which expanded the head twice for a device with
needed_tailroom, and the patch has a Fixes: tag (both Sashiko). IPTFS
writes into its packets before this point; commit 3a27b953b4878 ("xfrm:
iptfs: don't modify skbs it doesn't own when aggregating") fixed that.

The Fixes: tag is the first device that gives a cloned frame to a
transform without a copy; ipip, gre, sit and ip6_tunnel checked
skb_cloned() at that time.

The crash runs were done with and without CONFIG_INET_ESP_OFFLOAD, and
with it on ipsec-next 4d12fa4df5c15 as well. With the fix, a second clone
that waits in a netem qdisc leaves unchanged behind vti, vrf and xfrm
interfaces, and xfrm_state.sh passes. My BEET series for ipsec-next
changes the same file and merges with this patch without a conflict.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/netdev/20261218102241.3268842-2-julius@bairaktaris.de/

 net/xfrm/xfrm_output.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/net/xfrm/xfrm_output.c b/net/xfrm/xfrm_output.c
index 8a627819578bc..b48cb9238ac9d 100644
--- a/net/xfrm/xfrm_output.c
+++ b/net/xfrm/xfrm_output.c
@@ -36,10 +36,11 @@ static int xfrm_skb_check_space(struct sk_buff *skb)
 	int ntail = dst->dev->needed_tailroom - skb_tailroom(skb);
 
 	if (nhead <= 0) {
-		if (ntail <= 0)
+		if (ntail <= 0 && !skb_header_cloned(skb))
 			return 0;
 		nhead = 0;
-	} else if (ntail < 0)
+	}
+	if (ntail < 0)
 		ntail = 0;
 
 	return pskb_expand_head(skb, nhead, ntail, GFP_ATOMIC);
@@ -574,6 +575,8 @@ static int xfrm_output_one(struct sk_buff *skb, int err)
 		}
 
 		if (xfrm_offload(skb)) {
+			if (skb_is_gso(skb))
+				skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			x->type_offload->encap(x, skb);
 		} else {
 			/* Inner headers are invalid now. */
@@ -830,8 +833,6 @@ int xfrm_output(struct sock *sk, struct sk_buff *skb)
 		if (skb_is_gso(skb)) {
 			if (skb->inner_protocol && x->props.mode == XFRM_MODE_TUNNEL)
 				return xfrm_output_gso(net, sk, skb);
-
-			skb_shinfo(skb)->gso_type |= SKB_GSO_ESP;
 			goto out;
 		}
 

base-commit: 40f7f119586979589eaa2d7943ada386cee8f16e
-- 
2.53.0

