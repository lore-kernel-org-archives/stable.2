Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798842111;
	b=NCBVuImGOz1lgTWdWO+Qy3XYIJFwfkJYqKPIpfDRB8VZTbUGxKb3JoBENUG11Yj1cTC6
	 HJ3TqcTg7l/0T/KyfvpgishXJtc/BqPryXZmK5O38/LE3DylAFU7P7fqt7ovboudqP6z0
	 LW4vLB1b5rSOxR59QMUZB1HFWbPMmMnwfsbu9fxkDvxcTSmslBlRkIqHdy999y6t813xq
	 W1C+1kEwSovep4Gf9rIVDNYOCSm/BuhB8qE91pimkuT7YGtjjTxYq9U93F9w1mR6sn3YV
	 nH8KwwOt0ChJPV/Lit6/ep+YZgnQ8eXhapAkxn2IN2/+pb6arOHa4rqhch2qhmFSPFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gY8MFj1T7I3Pswk+/38AvZeyUrI4MrD7Le5M4UBbtt0=;
	b=kR5VS6fE5dE6vgghtElr2Dlq7Tg31PcO/P57iah+Cl81lw4GqcMcmirZK8lYk5nItIWV
	 nKLSi1OYz6/rRQs0gsfXJ606tMjwOdG1pG8v5srRT8rJQ736X8amMvigh92zPUpLIs8tM
	 SOL2LpR2/TcrcJWbpRpH6Tb408gtuzydM5ny+EZjVJHivTGD5goPnzmqHE2pIFeSPFbLB
	 x9e8JAXc3fDoy9RuvMTKw1vqGN/1iS6a07CC/cP1HpBf5mXCcYBTOxSVM8lu95DdwROS6
	 mw53s7bYZrpaY8LWZJ3i+m4rVMzDEIR6FlBKzBfbU8BWgkGaJRSPEWwg5Ov7DHBZbVw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKAbB9H5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3EF606A31F;
	Fri,  1 Jan 2027 22:21:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DKAbB9H5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798842111;
	b=fFNFS+y0mCf2BBgpxmlg0UjSGwmcF/7XHL/LO6wop6M1H7KbxY/VPtxyDZvsgOtfVBmm
	 Nz/qdtnG5vNDQ909iVd6qIIxtlpixQMNB0vLYEYKtFev8HWjYWdHBaxmdVxZ34flgvWxT
	 oyZFtUieBHMuM2wNMLnTuxZbWqxL7AD85nrxjoFTnBQBkQN0XiOMeFgI0tnes0ABZE/H/
	 1LWZ7RPu7cKsYRa/+9UF87bSDPEX/Uk9mbERP0gRfCrT7YBNhWEWCNEWna+AORgfpPive
	 vl8f0PTaLgu9WzKnJIcnBQhwxSfCK1eBTJgrsIVbxo7IL2EgvuELDsfj4v1sOhNfAng==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798842111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=gY8MFj1T7I3Pswk+/38AvZeyUrI4MrD7Le5M4UBbtt0=;
	b=2HoWmj0EEFduGb/WWVF++Syhcf+A+ZO5sK4oT5S5pinMMl+qu5ZBx9p/9Dny9g6UM7Jw
	 K5tRCLrJe8X81Dbfg9aIV0e9z8EeOgkgJPNR4Wqg0hcjdL/HtVBv+JEHiTm3JeXjINWLu
	 hezi9WarnVmQTPVUY2PYuyLr10mE1aqJmcRjvABpVx+rr2iZZ/Er7b7zmckSsNyBhkVcX
	 MljInzNvvOaC6/Tr7PEqgtCpnnrtBf0K1NJX8MtS9aHPNsqD9urwHgRO85+EwooRqb2lL
	 jIA7lesh9zMWqtChPXucy160DJvMr7i+eNzzYPhy5ks+yj73yx1nZAb06iOJ/2gZqYg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F01951F000C4;
	Fri,  1 Jan 2027 22:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798842111;
	bh=gY8MFj1T7I3Pswk+/38AvZeyUrI4MrD7Le5M4UBbtt0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DKAbB9H5LaQakVCx4P2w1EdxNqH97CcPfVHCDOZHTaPErVXkarkslh1ch+AYFswS+
	 DAHoM3jRFzekL/2EZ4NKgT6FDkGIzOFTuUhay93ExD1mFaTRg8WH0NfaFgSFltH7+r
	 2PMcf3ChLg9HJaejJraCLTQ9F5h0Qpvvi7opPBh8SHh3vkjtjSFmJqkYTFBZru+VSd
	 BHYiMf2hfkPpx1ti3HzX6fjoB60CyOhfTm5VWkxCjw1BBDnKZ2s1jEhxHBkmJgHE3D
	 WaDGLx69adVVoYspBjGdXOl8Cy+g+ubzkqoyFnr5IBzZppXDls/h3tkXlk7gRKsoZC
	 zgEnTBPnC4j2g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 723EB58F20;
	Fri,  1 Jan 2027 22:21:50 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Fri, 01 Jan 2027 22:21:47 +0000
Subject: [PATCH net] macsec: drop transmit frames shorter than an Ethernet
 header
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
Message-Id: <20270101-macsec-short-tx-v1-1-9f97a4b40706@jamessawyer.co.uk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBAFf6W8swvZKhH9FfGQpqtdwVSyqRRK/
 93YHmdgZoFJVjFcmwVZvmo6pgp8aBCHkJ5C2ldG69qzY8f0DtEkkg1jLlRmOnp/unAfuPMOtfp
 keei8HW9IUnDfpU3dS2L5v7CuP0D3Jpd4AAAA
X-Change-ID: 20270101-macsec-short-tx-366491da1b60
To: Sabrina Dubroca <sd@queasysnail.net>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Hannes Frederic Sowa <hannes@stressinduktion.org>
Cc: netdev@vger.kernel.org, stable@vger.kernel.org, 
 James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798842110; l=3179;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=S0YuWW2wgXvtALSfQReiXIE8gw71CZk2lpW3B5cosm4=;
 b=nrQh7G+IWZOoywk+TqO0fnlW/eWWjGWq8O/13EJMziGa4kJefS9ysJmVeWIJ56Pes+lQGoRZD
 QOsN1Iip37wDdbr90qGfbE4xR4ESKTb2OSQy1ULP/22CMffHZCU55sU
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

macsec_encrypt() works out the plaintext length by subtracting the SecTAG
and ICV lengths from skb->len, and passes the result to the AEAD as an
unsigned length. This assumes that the frame holds at least the two MAC
addresses. If it has fewer than 12 bytes the result is negative, the AEAD
is asked to encrypt almost 4 GiB, and it runs off the end of the
scatterlist:

  KASAN: null-ptr-deref in range [0x0000000000000008-0x000000000000000f]
  RIP: 0010:memcpy_from_scatterwalk+0x132/0x350
  Call Trace:
   <IRQ>
   crypto_aes_gcm_encrypt_nonlinear.isra.0+0x8c7/0xf30
   crypto_aes_gcm_encrypt+0x7a/0xc0
   macsec_start_xmit+0xfe5/0x2100
   dev_hard_start_xmit+0xc6/0x510
   __dev_queue_xmit+0x146a/0x3650
   tcf_mirred_to_dev+0x906/0x1220
   ...
  Kernel panic - not syncing: Fatal exception in interrupt

Two senders are known to get such a frame to a macsec device with
encryption on. AF_XDP in copy mode only refuses empty descriptors. A tc
mirred redirect from a layer 3 device, such as a GRE tunnel, passes on
packets that have no Ethernet header. In the second case the sender of
the tunnel packet chooses the length, so a remote host can crash a
machine that is set up this way.

Commit 1d5e2c57e9ff ("macsec: reject frames that decapsulate into runt
Ethernet frames") added the ETH_HLEN check on receive. Add one on
transmit, before the frame is encrypted. Use pskb_may_pull() because
macsec_encrypt() moves the MAC addresses in the linear area.

Frames of 12 and 13 bytes did not crash and are now dropped as well.

Fixes: c09440f7dcb3 ("macsec: introduce IEEE 802.1AE driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
Tested in QEMU with KASAN on mainline 4282ca8931bb, which has the same
macsec.c as net. Without the patch an 11-byte frame panicked the guest
through AF_XDP (3 of 3 runs) and through the mirred redirect (2 of 2).
With it, frames of 0, 1, 11, 12 and 13 bytes were dropped and counted in
tx_dropped, and frames of 14, 15 and 60 bytes were encrypted as before.
Short frames sent to 46 setups of other virtual devices gave no report.

Not tested: real hardware, MACsec offload, and the nft fwd action, which
looks able to pass on the same frames.

I found this bug and wrote the patch and this text with an AI assistant
(Claude), which also ran the tests. I have a reproducer and can send it to
the maintainers off-list.
---
 drivers/net/macsec.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/macsec.c b/drivers/net/macsec.c
index 57a4e2be2af6f..3f6405a4a4d0c 100644
--- a/drivers/net/macsec.c
+++ b/drivers/net/macsec.c
@@ -3519,6 +3519,12 @@ static netdev_tx_t macsec_start_xmit(struct sk_buff *skb,
 		return NETDEV_TX_OK;
 	}
 
+	if (unlikely(!pskb_may_pull(skb, ETH_HLEN))) {
+		kfree_skb(skb);
+		DEV_STATS_INC(dev, tx_dropped);
+		return NETDEV_TX_OK;
+	}
+
 	len = skb->len;
 	skb = macsec_encrypt(skb, dev);
 	if (IS_ERR(skb)) {

---
base-commit: a3aa9c4fb37098bc972a552399045aedb911300c
change-id: 20270101-macsec-short-tx-366491da1b60

Best regards,
--  
James Sawyer <james@jamessawyer.co.uk>


