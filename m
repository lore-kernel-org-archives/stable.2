Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795966457;
	b=G6mTlgZY5qPeig8FVHyayAijHbYIh1YAUvNLS1x5aabftX9/YJaBoUCS2J2+yQiu4g7M
	 bZOMW/ToYNHCLUOh4UB0Ux8fAje1txHeXlQpaTbSEyf+FYTLokR+sAztYYoP0/kmbrbL0
	 f/xDvoz+X1rEH33jSnD4pJq4q0oa4JTEzWySeAZ3nxxMqDXWlc4XsdNP4nt+VcbRxKcH7
	 U3ovBjEfv9NbTpgay23zY24+zHZyiQsVyas1T+x7B9S5fyo9QB0XcoLTUX0id7djagx4j
	 zcSb2D7gKNU89wCATv8NEWIPM0dGSP+mg8ZbuymC6gCl23KUmNChGXFUpX+nVnmqY5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966457;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=fcW5G2tTsm3LrxD6wli98IqQAQvlTgLKgaMVtpxBxrI=;
	b=w+VWuxeLpMt7lSTtZudzwrjEaqwrwo7LSF+ztUONaHswYyIvGURBH+j46NIOwI+ncFEk
	 1yc1ePMBbY8oqpGN91cPZ1vipKPHZa2wTMvkdGFZUZpbUy356CgNbNY2vbD4u3wj/MgvR
	 XaYupvCEYO6zHnOO7bnN+BA7IZZLY0KlFUm7X5BJdLlIsOjS1R5cFoW+g/m8TA2f0tGKg
	 OTAStx3hmPC8ykCXqXGBpyscAnxNMUuCRUieGHexEOylWfAH98VV6/ofHDDW4Ib2cesaR
	 is0wh8pLZAFaHmkUpb35A2IZF4Z8fDs0UPU3rNCTU31OpHPjuhL6v5/L9GKtr0OLtYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UM7beKh8;
	arc=fail smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4A5606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 15:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UM7beKh8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795966457;
	b=rnz063rdGk0iWBX0Zs7i7HLuqZlsAyZD2eTBYjgWlSDRNEB9Roq0O7mJUnMcubrwKKir
	 RpBsa5J4m/7wDBxWWyT5Tkqs7A42bj9JozRROQDPOKndezMiDeDg5govbTMivOdRgOf+O
	 6AR+zTEI4BtsqJCOIIXGC8xSww1dZijukPdBjdSnn9CQBISRfRjaDuiarFWnpSzlvlEnT
	 nBoTuT53lKDwjTpGmWDn1FIfQWioKU58sUBsmdtrmSgplX3PqHNBwiMDfrpHSP0KU8Qxf
	 zvGU+1YRflKwly5dhzi9N/rUGBHdFSOZbfFj0Z+5dqhfiFUmRcvJ7nO/cSVmf4PXz3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795966457;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To;
	bh=fcW5G2tTsm3LrxD6wli98IqQAQvlTgLKgaMVtpxBxrI=;
	b=qtSvZ/A/9tI/jb/3VtAWXpWnMNZjtMxJTW7otm15VF0jJILod0XLu6zRVwctq/3KQ1NJ
	 rr50yuvZ6+If/KT3MmGvOmL8xHLfMhXSP4+ffYnAuQo/MUKeKh4z4WdH1BW5yPeKCd9H9
	 XSJzN/2BF/ePo7KYqhlhjxcGFqzxs3YGgKTKnie4rKQv9YY7RTwoBnqQ7QwcMLsWSIHBW
	 HytobCQlus6jntyyJGnOIKd7C79X05RvJwBOrWmOmKHiBs850cCCFAt7AE77GtKRCwzqr
	 DDFNz7TLMYMQ9IEYM+E/UF+r+u1X9lVb3R0dE64fRdZKHlPKd7z/Oe8hEB6McOZIopQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 91DB81F0089B;
	Sun, 29 Nov 2026 15:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795966457;
	bh=fcW5G2tTsm3LrxD6wli98IqQAQvlTgLKgaMVtpxBxrI=;
	h=From:Date:Subject:In-Reply-To:References:To:Cc:Reply-To;
	b=UM7beKh8QIf4/ZjRdBopMWHMO4Dllthul/DOK6m7hec/v/7K/Q7r7XCEzBIu4dAau
	 +s1pcDUN/OAuS2wvMFKVDvlOKYuk/BZ7mehUJziswRnt+Ty9Tt6izJgGYjUPQFVflb
	 U/dFXDiGGRC1H0F018wf/4zTgI2+hKiTANYMtUWZyuounzPGRg82KiL4w38tbKjTUV
	 ehdpZ5AMHLL1e0V18GF8W13qMskU2V5+KT/sEVBE8OtJQIEyrELtzA9OReMZijuHZ/
	 f/I0ABJEjNk7bXv2OXNIozu0cDFTk1UjKQBE9vTo9J0L0gCQxVoewTWFLo4VRjRSjj
	 CSVZFIlZ44p1Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1C0924E4FC;
	Sun, 29 Nov 2026 15:34:15 +0000 (UTC)
From: Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>
Date: Sun, 29 Nov 2026 15:30:55 +0000
Subject: [PATCH 6.1.y] rxrpc: Also unshare DATA/RESPONSE packets when paged
 frags are present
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
Message-Id: <20261129-rxrpc-frag-61-v1-1-49b8e1820511@certik.com>
X-B4-Tracking: v=1; b=H4sIAC5FDGsC/1WNzQ6CMBCEX4Xs2UVbYmN9FeKhP1uoMYVs0WAI7
 26rJ4/zZeabDTJxpAzXZgOmV8xxSiWIQwNuNGkgjL5kkCephJAaeeXZYWAzoBJ4drbT2l86Fwj
 KZmYKcf36elCtaN9w++H8tHdyS3XVojWZ0LJJbqwoU/LLND2w8uPfB+z7B0z/GXumAAAA
X-Change-ID: 20261129-rxrpc-frag-61-5cb399d83cfe
In-Reply-To: <2026051117-cassette-storeroom-241e@gregkh>
References: <2026051117-cassette-storeroom-241e@gregkh>
To: stable@vger.kernel.org
Cc: dhowells@redhat.com, jiayuan.chen@linux.dev, imv4bel@gmail.com, 
 torvalds@linux-foundation.org, linux-afs@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795966254; l=3514;
 i=dickson.wu@certik.com; s=dickson-b4; h=from:subject:message-id;
 bh=OhcqZAGbUP8wJPzC2lQriiCwetIzPFh9pxYjY4sB7sU=;
 b=93M4upNBZayQ0VFZqOHBk9et2Rxy0F0J3CkpEkGuOeGniIW0yQfcvindaCxVzsJEyCRPcPtYz
 l7JuEw2efMKAaBRrSmbg2XsCWMMcizfl3cZz9gWD1xPYkei3ySBXWVs
X-Developer-Key: i=dickson.wu@certik.com; a=ed25519;
 pk=fxH7FS4FdojeJSGLJzgKdfO51Rvr4EW30yinj2mc1vg=
X-Endpoint-Received: by B4 Relay for dickson.wu@certik.com/dickson-b4 with
 auth_id=1647
X-Original-From: Dickson Wu <dickson.wu@certik.com>
Reply-To: dickson.wu@certik.com

From: Hyunwoo Kim <imv4bel@gmail.com>

commit aa54b1d27fe0c2b78e664a34fd0fdf7cd1960d71 upstream.

The DATA-packet handler in rxrpc_input_call_event() and the RESPONSE
handler in rxrpc_verify_response() copy the skb to a linear one before
calling into the security ops only when skb_cloned() is true.  An skb
that is not cloned but still carries externally-owned paged fragments
(e.g. SKBFL_SHARED_FRAG set by splice() into a UDP socket via
__ip_append_data, or a chained skb_has_frag_list()) falls through to
the in-place decryption path, which binds the frag pages directly into
the AEAD/skcipher SGL via skb_to_sgvec().

Extend the gate to also unshare when skb_has_frag_list() or
skb_has_shared_frag() is true.  This catches the splice-loopback vector
and other externally-shared frag sources while preserving the
zero-copy fast path for skbs whose frags are kernel-private (e.g. NIC
page_pool RX, GRO).  The OOM/trace handling already in place is reused.

Fixes: d0d5c0cd1e71 ("rxrpc: Use skb_unshare() rather than skb_cow_data()")
Cc: stable@vger.kernel.org
Signed-off-by: Hyunwoo Kim <imv4bel@gmail.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Acked-by: David Howells <dhowells@redhat.com>
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
[ adapted to 6.1.y: copy DATA at input; RESPONSE already private ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
---
In 6.1 the unshare happens once in rxrpc_input_packet(), before the
packet is queued, so the extended check goes there. skb_unshare() only
copies cloned skbs, so it becomes skb_copy() and the original is freed.
The RESPONSE half isn't needed here: 6.1 only has rxkad, and
rxkad_verify_response() already copies the response and ticket into
private buffers before decrypting.

Tested on v6.1.193: W=1 build of net/rxrpc/input.o, base vs patched
with the same config, no new warnings. Both kernels booted in a KVM
guest and registered RxRPC. I didn't exercise the shared-frag
decryption path at runtime.

The backport and the test runs were prepared with AI coding tools
(OpenAI Codex agents, with review by Claude). I went over the result
before signing off.
---
 net/rxrpc/input.c | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/net/rxrpc/input.c b/net/rxrpc/input.c
index 721d847ba92b..2c9da0978f75 100644
--- a/net/rxrpc/input.c
+++ b/net/rxrpc/input.c
@@ -1313,19 +1313,21 @@ int rxrpc_input_packet(struct sock *udp_sk, struct sk_buff *skb)
 		/* Unshare the packet so that it can be modified for in-place
 		 * decryption.
 		 */
-		if (sp->hdr.securityIndex != 0) {
-			struct sk_buff *nskb = skb_unshare(skb, GFP_ATOMIC);
+		if (sp->hdr.securityIndex != 0 &&
+		    (skb_cloned(skb) ||
+		     skb_has_frag_list(skb) ||
+		     skb_has_shared_frag(skb))) {
+			struct sk_buff *nskb = skb_copy(skb, GFP_ATOMIC);
+
 			if (!nskb) {
-				rxrpc_eaten_skb(skb, rxrpc_skb_unshared_nomem);
+				rxrpc_free_skb(skb, rxrpc_skb_unshared_nomem);
 				goto out;
 			}
 
-			if (nskb != skb) {
-				rxrpc_eaten_skb(skb, rxrpc_skb_received);
-				skb = nskb;
-				rxrpc_new_skb(skb, rxrpc_skb_unshared);
-				sp = rxrpc_skb(skb);
-			}
+			rxrpc_free_skb(skb, rxrpc_skb_freed);
+			skb = nskb;
+			rxrpc_new_skb(skb, rxrpc_skb_unshared);
+			sp = rxrpc_skb(skb);
 		}
 		break;
 

---
base-commit: 1ca1436ccc68275d0b43b6a730b3940fcc46b7c2
change-id: 20261129-rxrpc-frag-61-5cb399d83cfe

Best regards,
--  
Dickson Wu <dickson.wu@certik.com>


