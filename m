Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798153094;
	b=Noejx1PhLUUeC+RFCKB6YD08UTonCCEgZ8mpcL+aIBExupQ9W6FKwPoRJR6EcqVuGJ5z
	 KFitwYPrjr/U55F6sovZBt+z2+jXEBK2+1Mdcr6Ela9i5w2qavYDgARc8cA3qj54boHSe
	 I1950sSepcoO0Uz7sCYWSvMg5tMDbziALRPpj5ZXBjf+ydLOJI3Rq8aUE8dORY0WuRg58
	 PkiXvee1XeVJBika6RgheSNy6y+eQbSvbyB9zI5ss2u1zBZ4SBjeZ0xbeLYaGdmb9NxdK
	 lsEVh6vNtDwPfbaqLDXlwFx9GU0nZIQxfHCgZH/M5XbRMcIltxYBLibKtrVHGXbLr4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798153094;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZC5iMtK9rZahtDYGyiBoN1Dwmnh0JL53Ja4JthnfyGw=;
	b=vnfjKfIGl9LAs/0rqu6W6EQ5olouv3EKGvkxYL3YGvGkzLdbFoHXj76nRV4D0DmexF0v
	 Y+ZHnCZppgpSI8+NVrZwqfxHTArMRHBjKKuocSsd5x8gzn7GaSf99ZmOHurVLJn0B9I61
	 DhRAqxBbaUpWE9iHHGE9TAOK/wvsUl51gCmza8HAvfPWWL89lYlMgKRF6lFqQQbgwRpQo
	 7eBy8LL2MJlYOaFkX84zWL120qivYOi6P5DEFCdpmV9U4J/WkZw6UMuOqKxAWVha/L1/8
	 vwnrCFxfCTlHE7XvKuvmyi4QZxhC/+DgeAfuR+KgcTMkN39gwk/xLnstJB9ux8VLtmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzBLWmzj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 746FA606A31A;
	Thu, 24 Dec 2026 22:58:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzBLWmzj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798153094;
	b=0JPO8ARqj7uum3qd9tctPb/DZi1wuzyMQw3gDAl7TYAnx6axOP9D/d/ROdkymHOx9Av3
	 lAjTz7jTpYipfMDRrSx5ok9cKxAO80nZTfIodaSDLaa0y70ifEhoAo1LqWdVRr3vuzI1u
	 Nix/xmP/uzU4inAQvAytaA79kJlN1g/MFZlG1UgYCNA6SGSL9r+XqR+xE0Su44wjpoJzm
	 z8UYAxxGA/StxUy2S6CTw8PdPrObcBHQYh8EuI+UZOtP9FuLfBwGIiF0EX0s0ylMWeATF
	 RaaneLl1QpgL0fkFpSpPigJzxswO3SZANAsk0iMKzMwYJBucULbZCU4rM8240U6jRdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798153094;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ZC5iMtK9rZahtDYGyiBoN1Dwmnh0JL53Ja4JthnfyGw=;
	b=s9mAxjzhf+taVUB7VhBMc3ecywL0Tya+InFDy8Jnxhnm5FVSLY88tKIHY78nBSxdRmge
	 9rOGMXjGeTnWRw/OufS6qfiqdrKB3Ra4RjszXqIqpDXqcGa07l6rSYw4bpI1jkeuemNQO
	 48fwHoRDsUcqOZEkBRwDE303yq+q7P2zFZA88bnOpsyv6T0dzz20NpLJeG7bGQ0e7AhPG
	 o4O467GFZ9dLKhpYcRw/l+S2fA2uVhG9AVj5mlb9Z5rxCHRwbMO7UuNeuxxWnGHVKB9GE
	 JXCMhDdHnluqKHBH2CmLw18qh8US0ys9FgF9kjh2mHZLWhZ8fgG08zWPaBw0WeYS2Sg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8DA631F000D9;
	Thu, 24 Dec 2026 22:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798153094;
	bh=ZC5iMtK9rZahtDYGyiBoN1Dwmnh0JL53Ja4JthnfyGw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=OzBLWmzjJw979inwpMd0GCs6Tc4xyzV1W8hsajMRVlg0TWEWpBJ1tcI7X2WYmldp7
	 LZnelcvhPd6yax136tL0GjrP3cCnXTr74i0nVRuHqINZ8SZeAlBzIHUQGCAlfUN0yK
	 a3H3MKNFPlSNBXXBH4XkcpmTQE71aewSWD3d+1qOV/m0rhLJ0KpmXZfXBlcRDsiu6B
	 owFPSRMhPp6noyA3dGbnwgDH/gQ6BNh79MpKL7j+Dx/5mPcskI156mktIxNrYd40um
	 ksfW8OhA0GK7jZ7nbQKCqPYAyK9wb0M7uMwLbr3IiJkFlK3kEn9mEfxfo98h7q0jbo
	 y93ZGx6DdA+kA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3C2E57704;
	Thu, 24 Dec 2026 22:58:12 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 22:58:10 +0000
Subject: [PATCH net] gre: set SKB_GSO_GRE_CSUM when completing GRO
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261224-gre-gro-csum-v1-1-5c829728dafb@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMQQqDMBREryKzNtCE6qJXERcaJ/YLRslXKYh3b
 2oXs3gD751QJqHiVZxIPERliRlsWcC/uzjSyJAZ7uFq69zTjIl5i/G6zyaEUNGSHTkgK2tikM+
 daxC5of2fuvcT/fYL4bq+mo3JAHUAAAA=
X-Change-ID: 20261224-gre-gro-csum-fff5e1eeaeed
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>
Cc: Alexander Duyck <alexanderduyck@fb.com>, 
 Brad Fitzpatrick <bradfitz@tailscale.com>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798153092; l=2815;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=0ILCRN5DA/29yAoueGGzT8wAGTu7L2JSuftOE9HNU3s=;
 b=b6czimRuLpIrTZCFR7DzIekIvK8lDlLeHktPfhFIn0gfOuUEeTrPRtV0IYkpwymxihI8vFqep
 AkI7DT8ZYVfBL0VajfRQ9Pd0SZwboBevtEDii0hmr6lY4dl/UXPLDL2
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

GRO merges GRE packets that carry a checksum, but gre_gro_complete()
marks the result as SKB_GSO_GRE even then. If the packet is forwarded
and segmented again, gre_gso_segment() takes need_csum from
SKB_GSO_GRE_CSUM and leaves the GRE checksum of the first packet on
every segment.

That value stays correct for segments of the same length. The inner IP
and TCP or UDP checksums cancel out their own data, so what is left
depends on the length. A shorter segment, normally the last one of a
train, gets a wrong checksum, and a receiver that checks it drops the
packet.

Before commit 2e598af7135d ("gre: Use GSO flags to determine csum need
instead of GRE flags") the segmentation code looked at the flag in the
GRE header, so it did not depend on GRO setting the GSO type.

Set SKB_GSO_GRE_CSUM if the GRE header has a checksum, as
gre_handle_offloads() does for locally built packets.

Tested in a VM that routes trains of 15 full packets and a short one.
In every test where GRO merged them, 38 to 40 of the 40 short packets
left with a wrong GRE checksum, and a GRE device with icsum dropped
them. With this patch all 640 packets of each test are correct. This
was the same for inner TCP and UDP, for GRE over IPv4 and IPv6, and
with rx-gro-list. A TCP transfer of 3 MB through such a tunnel had 22
to 47 retransmits before and none after.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 2e598af7135d ("gre: Use GSO flags to determine csum need instead of GRE flags")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Note for stable: with rx-gro-list, this needs commit ab5b219a7340
("net: gso: fall back to skb_segment when fraglist cannot satisfy
checksum"), which 6.1 and later already have. Without it, all segments
of a fraglist packet get a wrong GRE checksum.

Not tested on a NIC that segments GRE with checksum in hardware.
---
 net/ipv4/gre_offload.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
index c8129782d39d..98200c4dbc13 100644
--- a/net/ipv4/gre_offload.c
+++ b/net/ipv4/gre_offload.c
@@ -242,7 +242,11 @@ static int gre_gro_complete(struct sk_buff *skb, int nhoff)
 	__be16 type;
 
 	skb->encapsulation = 1;
-	skb_shinfo(skb)->gso_type |= SKB_GSO_GRE;
+	/* gre_gso_segment() only updates the GRE checksum of the segments
+	 * if SKB_GSO_GRE_CSUM is set.
+	 */
+	skb_shinfo(skb)->gso_type |= (greh->flags & GRE_CSUM) ?
+				     SKB_GSO_GRE_CSUM : SKB_GSO_GRE;
 
 	type = greh->protocol;
 	if (greh->flags & GRE_KEY)

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261224-gre-gro-csum-fff5e1eeaeed

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


