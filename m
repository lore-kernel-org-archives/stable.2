Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798103346;
	b=ZEWAnKGimkFIKdVIv6B5U66i0DKu0MyFh9FoHAmfxSl4I1PZHBxp9Qcz+7FqVACR3Xa0
	 D6sQrkFB0bsg1ulU4qGjwrriUqJ5mWDLyLZRLPdQebfns9iALc86VtmlBpTiV1PzOOr+X
	 1Nm/0Swo4MsaqD0/RmVFbperid+dZCdYUJm78wS9uzzmHNrt9NgVY1i0XBAAQdODFnJDx
	 UuZuR1RvyebWO12nZXD4CFDQHEY7NPEYbD82NGU2q81ywM+sumZosVNM5KMM8uVC/bjdT
	 +WoWH6CX/vkUW6aE6ZTzUjKErR5k4AUPNtdyP0SrYtLVDIR46cERFynGkNlE1sRcdrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103346;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hI3KK16wY0p4beHy/PMRr5C8EftD84MvOKgGAGguTpA=;
	b=R+eQNRB7JxPv/uOS0DsbQR4QO+/w0IHYWqBhV5D1mMZUCNz1C/4ABoDfzyrvCoK8oS2h
	 EJ+YZVrl/UgFNFIGf651ZKENiAveMZyOeCVFJiO4ygFFp/BD2GzPTsv0jlJETe0r6I7et
	 Kk3Qghz+Ka5o+BV2qxL8IcJ2wAEfvpUy0Dlx1ok1XMIEtfTP22Ei8CoEGw7wAGMBrsMub
	 hKj3skPuovgzd9guukuWb2DY3F6iDUyn2DLTurWWPiUYN5uLUy4vylB2OPFw8liebiRyo
	 AnLBolpwxI3w3vrwuL2UINaui7gGdHtsVNJEoHi5zQMm1ejwMcDh0lcEv6jI9ofPl1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBLjQZjl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D333606A31A;
	Thu, 24 Dec 2026 09:09:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hBLjQZjl
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798103346;
	b=mkhpkx1H2QX4SkWaFND6U4ALh8YQcV6CYuqWuwhBOPGnx1aPW9VpjmwlSaDJImvdCAom
	 QcyexgiA0CH3rDGLVaNw6agTcHEGXvb1UrObBAaap6lwWMBQqWf+zt2lSjX7KglO9BBn4
	 JbLoDI5g1YkS4s1UjsSpY1e4N0+el+YLm/9ZOSRRKyO4RGmw2Cy6RnJSpw3091ogcZ3d+
	 AwBME1d1rv7mkQWXAt01nzkw1Nl7MoPUs4S/HHthd7ajOU4lP+HoXP2dr55XEPm90HQaU
	 DYtSfBoVtyiPg6TPa+SuB1LrMmUKOX+AEcbO5GDig68tvsAQs6ES0Y35UmrE9ivJsgg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798103346;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hI3KK16wY0p4beHy/PMRr5C8EftD84MvOKgGAGguTpA=;
	b=WlcGkWq0zAYvB0ZnKydI6Ph8/eH56lhhxw0I/y3xH+ymOn8koDouwPsSWjr59MSVDnbC
	 wNvce7B5R8Xxd69Xy9pJWXVJg+WHfbISEsYK4rR40tJAsPvZ8VaIp9AvzCMwKfv5Om54e
	 O4EoCAcUVpYY58T7VsMYnVTf/iLjrBy3oe36szSVTXfVHx5ePoiRZp3oxU7zS8pRKtlbA
	 Zeb5SG05RNesPU2UX84G2/gwQOS7Cbphr4+l9D9SQqLWh8/tzuoTfSIXDKyRLScDK5UQs
	 ajOWFL7pMd7wNngLiYwqtDsyoiq+FFzJw+M77lBtvh+ScrKmF364uJ4hj1+4CqnmG4Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7CFB01F000D9;
	Thu, 24 Dec 2026 09:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798103346;
	bh=hI3KK16wY0p4beHy/PMRr5C8EftD84MvOKgGAGguTpA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=hBLjQZjlb0exSVDGz+7sDXDBGedyrJHIA/M2G6WqH5XIshUJLmmYRIICUrrnbkv6b
	 ekXnf+z7mO9Y4Pmq4wcSuFWofcqv+33qnwwGFrU1DBijQ4ZLvIStoSS01GEAXqKzVn
	 ps5gM6dLtAE94ZI/DGsbt3M+24m66DnxcFp5Dn0W7Fr8d6brcGTm1oBzXSjN8n1OAi
	 5Q6XffjoxoBurDQlOhl3Ef6CpBFf4JLmpa6wzVmdBEIg0DjmZqHi5hqE1pGMwux996
	 6RKtE10FDG+XWlYEYBtURklt+Y5IFq+PGaD1EMYvhjAvgFWNhE+8xkVhHbkhYU2RpC
	 al3s7qmMCPdFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CEB0E57457;
	Thu, 24 Dec 2026 09:09:04 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Thu, 24 Dec 2026 09:09:02 +0000
Subject: [PATCH net] ppp: do not overwrite the frag_list of multilink
 fragments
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
Message-Id: <20261224-ppp-mp-v1-1-87254b45932a@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3YKCAt3cAl2ztOQkMwtjI1MDE0sloOKCotS0zAqwQdFKeaklSrE
 QweLSpKzU5BKQEUq1tQAgiJdwbwAAAA==
X-Change-ID: 20261224-ppp-mp-6fcb68325049
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Paul Mackerras <paulus@ozlabs.org>
Cc: Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103344; l=2882;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=uNpGjP5860GtVYYHxhRzCzKWKHsfu70iMxTro7TA91s=;
 b=9zniERpDkvxRMYdHxV3RavXilX9AzTRqcWYJHSZJRrtQ/ZG/rG/Eab6zWR2vL1pDYJJmp+tGq
 cbEe7Fy9CEEAG67ssWDdh+yg3/9OowHdETkV0BpcIbukP+Hs7VYwgjN
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

ppp_mp_reconstruct() rebuilds a packet by storing the second and later
fragments in the frag_list of the first one. It assumes that this list is
empty. It is not when the first fragment arrived in an outer packet that
was itself reassembled by IP defragmentation, for example with L2TP over
UDP: its own data is then on the frag_list.

The old list is overwritten, but skb->len still counts its bytes. When the
packet is forwarded to a device without NETIF_F_FRAGLIST, skb_linearize()
runs out of data and the kernel panics:

  kernel BUG at net/core/skbuff.c:3058!
  RIP: 0010:__pskb_pull_tail+0xe3/0x550
  Call Trace:
   __skb_linearize
   validate_xmit_skb
   ip_forward
  Kernel panic - not syncing: Fatal exception in interrupt

The PPP peer controls the fragmentation of the outer packets, so an
authenticated peer can trigger this when multilink is enabled and was
negotiated.

Linearize such fragments when they are received. Also unclone the skb,
because ppp_mp_reconstruct() writes to its shared info.

Reproduced over L2TPv2 in a VM on mainline as of 22 December 2026, also
with a CHAP-authenticated pppd session, and on a distribution 7.0 kernel.
With this patch the same packets are delivered intact. A reproducer is
available to maintainers on request.

This issue was found and the fix written with AI assistance (Claude).

Fixes: 212bfb9e94e8 ("ppp: Reconstruct fragmented packets using frag lists instead of copying.")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested on commit 82b2a2eebc with KASAN, using network namespaces in one VM.
Fragment list support was turned off on the outgoing veth device, because
veth has it and physical NICs generally do not. PPTP and L2TPv3 use the
same receive path but were not tested.
---
 drivers/net/ppp/ppp_generic.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index bf8885314465..4a2f31c71511 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -2703,6 +2703,13 @@ ppp_receive_mp_frame(struct ppp *ppp, struct sk_buff *skb, struct channel *pch)
 	if (!pskb_may_pull(skb, mphdrlen + 1) || ppp->mrru == 0)
 		goto err;		/* no good, throw it away */
 
+	/* ppp_mp_reconstruct() chains the following fragments on the frag_list
+	 * of the first one: it must be empty and not shared with a clone.
+	 */
+	if (skb_unclone(skb, GFP_ATOMIC) ||
+	    (skb_has_frag_list(skb) && skb_linearize(skb)))
+		goto err;
+
 	/* Decode sequence number and begin/end bits */
 	if (ppp->flags & SC_MP_SHORTSEQ) {
 		seq = ((skb->data[2] & 0x0f) << 8) | skb->data[3];

---
base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
change-id: 20261224-ppp-mp-6fcb68325049

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


