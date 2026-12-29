Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555438;
	b=UGHb5Q7w4W01feCFOc/6wmMmZXc/DHkN95bDAhaMneZpNKM2SF58Cw+OuogwZG6gunnB
	 nsBWSmLzxMnaSQyiVn6QRmEOKMPkeuZDzWlKPoYqHvIEtdYAqqkWjnaqydeNZNfefEH06
	 2FKi7gvHCIUhE0CDl2MSq/zRWweKMfzU48mshEEe3eH5J0zWiVxvTOLRBR6/UeU9U5jwv
	 G/uDbbabkn7DeLapUGrzmHtJEefuYMjpMg/WgBeBn3zPbD8wta/BccTEcBWjJ1DMbyXWs
	 yGxX/GoD5P4Qd4L/0yB6YRJ8TASr/kyAl/6QCKgxspXE+aKKwm6cAov7m6g3yzdh3TA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555438;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PK3ph/MFo9WwgEoBMKEp2pHg6c7O5Y3KsYFSwB/lU+E=;
	b=oSfNdCo6z7efbJaW7D8N5IdcwMisLjyDmUtNQ1IdIHkeIa72DghVirMJD+86pkV+WK6M
	 AuTDUyyOPEUKOhhF9vSH8KvHuAw659nQT0QUmjatfir6O2r1J85zhwYa0G2Gkg5OMq+4g
	 vd/yjFa32tKG9zPqNdE/6G0Uz791p/qYlhi5X8tEF3P77+DCJQfSurK/XQVlTdLDpIrCl
	 ToifosJ6QFM8hLCBOmcGcmA9VXyvkTt4GMymmRqc/QpzoRqbokV6yJsXEGNAJ+d1HeOvi
	 xfOryHLkjOkMwpybNngFEdg58uM8V1wXJcq+vCA4Sq0amG6LHBU3DDp/juhw6RvZNPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAbDQouo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F24F5606A69A;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cAbDQouo
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555437;
	b=RGgk9dbj7i1QS6WgrW6JOhrpLGPU6k1Lc5+MghPq2Rx7JWQfazzcXHwzkIn3/NU/0HqN
	 /IiCNDqFQwW5OAdfKybrkIKeUsXAVvDlzx1M488qvLm8A85bDBOgFBegYmkrIvZnj2oyG
	 D/7fw3w2U7r0+KYo2z0sWg5t2mbBhcOyjiTCuCLhohxznX614nydjgb0OtqECWRxLGq4l
	 i2hEouomCd1m9eueW7u2+yKArWwY1xqz93qjiseq1bFxHZlcqtZ8hVULefOzQpNjj8Obh
	 5yzdIWKoVuHHomrz0JKTa+PeeOjuJLeSOilFQzzjUiwHzDI4729g63XYbyx0sK/c3tA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555437;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PK3ph/MFo9WwgEoBMKEp2pHg6c7O5Y3KsYFSwB/lU+E=;
	b=e0VQI+Vwm/9hiXemR/Y0kp1rGkVeIX7P4pxhxuqZuLNrkD30i5MkRB3cYUBjYzPh9hWQ
	 XOm5/EsDTLFCvYJ3HPxTObFF/mVEm1M5k1UOfmWhzsVqfyK3VcjZw4WDW5x3cXQSj5IJY
	 ylGtW/7FCzjIhwaM8Aph5jeMIqrCQ6yG88zFehpyV9RTuq6UAyZFhH0h4c0i/z/FhdWUk
	 cObJj7aIUWUwyKhBbgxM8ACSUMfaDAZYO2pJc5ZDNNueOZhtYuMFfazF6+b4wWmP/NDAy
	 0WLzuepZ7OatOHaXtEm9AkY4HTc3fJQ7qUU8bfcZzgUvM2HVM4HymL4gJ6ZHyI7Vu2A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5D6041F000E4;
	Tue, 29 Dec 2026 14:43:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555437;
	bh=PK3ph/MFo9WwgEoBMKEp2pHg6c7O5Y3KsYFSwB/lU+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=cAbDQouoITqDPGLAVc7xJO48pTF/QvQV3edYTS/cI4FDBPIg88Gxc0njXUk/KI5qy
	 nheWu4ODzCusUIo1k2MgnDdpt+76+R/k6ObGS6O7N11TnMfQzvCk1ZSgeV++VxARS5
	 I4BgrJ6D1gryuX5RwSbktHD1DOrpsKbEgqkEr1otdH4yEZAdlbssbyeE4dzESWXOaY
	 b03f93oPCmgq2slkrwhkswQnC7Fbp1ijYQl0yXiQVwuFp6JggOLL0geYlLM6lDfmVG
	 O4M27DvuoAyPdRD3RMeIBN/F2KM/LYGIzHBttEmIiqokCrnY1NCp6IuA9itCqCCK8W
	 hA3wbFFxUjIXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DFBE258701;
	Tue, 29 Dec 2026 14:43:56 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:43:55 +0000
Subject: [PATCH net v2 3/3] gre: compare the key, not the checksum, in
 gre_gro_receive()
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
Message-Id: <20261229-gre-gro-csum-v2-3-5ce71096ac65@jamessawyer.co.uk>
References: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
In-Reply-To: <20261229-gre-gro-csum-v2-0-5ce71096ac65@jamessawyer.co.uk>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555435; l=1876;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=73SryXTO0k3oGssRtq245kBTxxPqQ3zmQTAXoa067PQ=;
 b=zQi3xXZbFxuQGuo3pv368TqCYUVrJQjLJdA0Eq9ut9yPKHk2alS4E3HayV32oXtqkgdKc8isu
 MddsApjvGOVDWESGcusu3TKLNpK8u/jV5k48mzlA284f2ZLbvGIhWNq
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

The checksum comes before the key in the GRE header. gre_gro_receive()
always compares the first word after the base header, so if a packet has
both, it compares the checksum words and ignores the keys.

GRO can then merge packets of two tunnels that differ only in their key,
if the inner packets look like one flow and the checksums happen to be
equal. In a test with keys 0x00010002 and 0x00020001, whose sums are the
same, all 80 packets were delivered to the first tunnel. Each tunnel
should get 40, and does so with GRO off.

It also stops GRO from merging a segment of another length into its own
flow, because its checksum differs.

Skip the checksum word if there is one. With this patch each tunnel gets
its 40 packets, and a short last segment is merged.

The fix was written and tested with AI assistance (Claude).

Fixes: bf5a755f5e91 ("net-gre-gro: Add GRE support to the GRO stack")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179849878938.2435140.8491465395640622703@kernel.org/
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 net/ipv4/gre_offload.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/gre_offload.c b/net/ipv4/gre_offload.c
index b5dbde09fd1e..8a92cd357220 100644
--- a/net/ipv4/gre_offload.c
+++ b/net/ipv4/gre_offload.c
@@ -216,8 +216,11 @@ static struct sk_buff *gre_gro_receive(struct list_head *head,
 			continue;
 		}
 		if (greh->flags & GRE_KEY) {
-			/* compare keys */
-			if (*(__be32 *)(greh2+1) != *(__be32 *)(greh+1)) {
+			/* compare keys, which follow the checksum if any */
+			int i = (greh->flags & GRE_CSUM) ? 1 : 0;
+
+			if (((__be32 *)(greh2 + 1))[i] !=
+			    ((__be32 *)(greh + 1))[i]) {
 				NAPI_GRO_CB(p)->same_flow = 0;
 				continue;
 			}

-- 
2.98.0


