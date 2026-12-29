Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555437;
	b=y1x/z5Ga4rhkPiv0IvRR3C9n6OQ+2YmAcxxJ2ELwEoFnoWUAkKO6azkhRRcJd0sAT6Ye
	 T78B8oO2M6HTd+e/dCMGv5vZHoazN10fSAhC7tQm+CYMEmc4dBGaZnAHvMsEBK64hKRCN
	 SGx4QR75nNWWaRwLJGJVcUkfKeMxpc0NNAaIBJqDDonnvZmv7NR6INjGgm+6pSxAguYam
	 wbwL1mCxAUNqAik+sHC5NqIYDpB5H8yxn989aVfxrduQxC5aj0L0Uvcdbx0EKptE6g4It
	 aFcKHeYOjCnDZw40VcnlasnwK+BoVDLK8ZezjYwQdvO2dPK+bPQqwfaQxl+OO4oYfXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555437;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=ucDIJe7eFI86XecyeLAKERS8MRtkekiLwbF4DPOnAsk=;
	b=pRC9cBsWnpz+Klm61NrhTBxh4zyocUAR5RNxsJfHksVnsHWKkvLtfoiXNJyvqFC6KrLl
	 +l+uMV7fgvRoMnnGQbRgl+kPgbDxB5214y4hYAXgj1QBmkjthZO45KAftn4cF6b0/qKoq
	 b56LhnN6EXzEOBV2GDXuGBntZK3BS0qXCliEO5jQx2U4F3304wstypL7q+jl34Nyhhkhz
	 qYehjVU5KizNs7jvC8BNu/OvxP9OZ/LV3aZF+LFh8w6NuWMMisw20HlMy9GgrIVJk7ruX
	 68yIr6j53FpUGah276s3AIE5V2wwUxR3BHqiSlyo2PMC/XHxmcwiU3S8Um5XLdd7I3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bs/BY0Hj";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67036606A685;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bs/BY0Hj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555437;
	b=h8VKFJ6FtBUw8jK3cMm9ShjxUu1Pv6LlAcYmzywSNhljluwCxDxgg3agZ+Lsoj5IlpIR
	 dRcFx8QoPrhlpTz+Sdl+iH/NQJaAMqdu9RbkOeG533TJbXjc4oswnyRcGFyJ+KohDmZlN
	 PWhSlv47ADGx+mz9ZcvE/orx4w8RK50TpRRQAksKL5pNVOnqVVwqklvr3r5xyZS8pCmX2
	 N2TQf07zDFjInfGV22KeSUr4MxTEY8uQDUmQ/and99pD0zVXdNhCgHJLpNEgxIiDsy1OK
	 Qe/El5boNGXtdtoCjNQ3sMIYxCo4LEDARhfZYvhfkFc6KJN3NW1GdN82A2e2gJH6Slg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555437;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=ucDIJe7eFI86XecyeLAKERS8MRtkekiLwbF4DPOnAsk=;
	b=aoLGm8OomQzjxY8EKqLd5vWYsHa45ufn2whZ+WQZuGEcF31g480SpEQuAFH5BEi5cVsD
	 XWI1Ckznkb7YHPL+C+eqd9clGmeyRhtf/cr1s77Nn69WITbF1gAEtHV46Wb5t3+jkxE0f
	 QcPCjClMs5deT7w84/sjV4c78VrSlKiHNQEmE9OQHemsxsVInZ75d2Od6R5tK+miwidsi
	 scoAOMz70O2ddCLgfHemCLDOcMLTXPCpsYMAV3aT1uI62QeSdDtDK1/AKUI1py6g/45sp
	 b42PGu1OgZApAcgntWtqszhVFSEPc60RL9A1o0F9Y3TpaGLcuN1oK99LoUyx0iIgDkQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9A7831F000D9;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555437;
	bh=ucDIJe7eFI86XecyeLAKERS8MRtkekiLwbF4DPOnAsk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=bs/BY0Hjz+kj4oG7xHZ7a+8rPD1ywUiHtls1aeuyP5B9umel92regGGpqUPUbe5EZ
	 wyRX7XAkRaLaK9sFDvtvQiMn6F1dKcM8WnN3b+poRSNZwroib+5kc+0AZ8uJqwyoIG
	 362T0fy3VTFotUtyJT/5Pfv7It0V1JJ+7OjG29VKxVovre2Tn1uqbmoFj5u+tn/QxS
	 KRuOOypa9cDTvP68lNPd1gKtIC9aUrdJttgC8aQJeudbSKecLopQhoLGkunEBucAd5
	 TTym+C5LuCkP0UO5k9+EIww2UJRdW3h9/5pQXD8Tg3DJT4cpBHm4mcwwzO4CTM4S7T
	 muJMrVG0gjGUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2CB03586EF;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Subject: [PATCH net v2 0/3] gre: fix GRO and GSO of packets with a checksum
Date: Tue, 29 Dec 2026 14:43:52 +0000
Message-Id: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22NwQ6CMBiDX4X8Z0fcIoqefA/DYYwOhoGZ/YASw
 rs78Oqhhzbt14UYwYHpliwUMDl2vo9GHRIyje5rCFdFT+qozlKpk6gDorwwPHbCWptBAhqoKE5
 eAdZ9dtyDegxU/EIeyxZm2EBbrXE8+DDvp5Pcy//5kxRSZCZX14vKK23Le6s7MOv3jJAan45PK
 tZ1/QLyppddxwAAAA==
X-Change-ID: 20261224-gre-gro-csum-fff5e1eeaeed
To: "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, 
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>, 
 Simon Horman <horms@kernel.org>, 
 Alice Mikityanska <alice.kernel@fastmail.im>
Cc: Alexander Duyck <alexanderduyck@fb.com>, 
 Brad Fitzpatrick <bradfitz@tailscale.com>, netdev@vger.kernel.org, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555435; l=1590;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=BSFkJ7417MK538Q9co9KYF2jOpRzCILr/YFvHKfOyAQ=;
 b=qQ1XDdEHWZetADt35X/DKso4rG+0B+A5B8NZZQH/h9Qc8OX+vE/EPrrCdrHNBknvBKxoJsjyB
 aG1v6jGdKvPDljFfCUCKduPOwez0rU66rdNqSCJyblI+m0mYGOF4puP
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk

Patch 2 is v1 of this series. Sashiko pointed out that it breaks forwarded
UDP on NICs with NETIF_F_GSO_GRE_CSUM in gso_partial_features, such as ice
and mlx5. The cause is in gre_gso_segment(), and patch 1 fixes it first.
Patch 3 fixes a separate bug in the GRO flow check.

Note for stable: patch 2 needs patch 1 on kernels that have commit
5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment").
With rx-gro-list it also needs commit ab5b219a7340 ("net: gso: fall back
to skb_segment when fraglist cannot satisfy checksum"), for which I found
backports to 6.1 and later only.

Tested in VMs on v7.4. Partial GSO was tested with a dummy device that
advertises the features of ice, not on real hardware, and I did not check
the inner UDP checksum that such hardware produces.

---
Changes in v2:
- Patch 1: new, so that patch 2 does not break partially segmented UDP
  (Sashiko).
- Patch 2: no code change; limit the stable tag to 6.1 and later.
- Patch 3: new (Sashiko).
- Link to v1: https://patch.msgid.link/20261224-gre-gro-csum-v1-1-5c829728dafb@jamessawyer.co.uk

---
James Sawyer (3):
      gre: fix the checksum of partially segmented UDP packets
      gre: set SKB_GSO_GRE_CSUM when completing GRO
      gre: compare the key, not the checksum, in gre_gro_receive()

 net/ipv4/gre_offload.c | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)
---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261224-gre-gro-csum-fff5e1eeaeed

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


