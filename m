Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797410392;
	b=o+7wGd+dkv8PlidfrKuy+gLri9i09fYFFvlW60cr2e1l0/il24/5gH3sXF2nTxUFvDqn
	 psCxdSkSmLtU4bHgR7muuNNFZTQGFh2TPUmOp919gfkeW5FzrbB2fV1wj4IJyPDfafW+B
	 eGqsS2qUFpS9KxDilbDOm0pHKs2OBSxPTYgc3W62cyJxF6GIf2VOpLEKPIGZThaQFOul+
	 OK3VBUh4yMhPTMa1gNA2IG6+/+VzC5QPemuGv++4VRfvpwVYdrgLdHKrBxH3pxTSyMt6Q
	 8tbMIoM44e7tUYF1Sck2zlqvmsF2g3csW8tVKI1jtcQsOFs2iOEzhX2GyfFUYYbEmtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410392;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FZ2NtNYnEOhTmiDKes7dMIr0cxmdXMCU3/Z3Ly3TDO4=;
	b=pXAptM6fcdCRY+JOOdMy++iAD++Ccf21laesNfDkl7PRnOcRw84jT5sQHzsT6B/RGzvn
	 udGBH3UCuzUWhAWcQiFBxB91O+JUkVxED3FXJzYj4ODJqKV6F4Vd0Lx5ewOOO6vrkVWKX
	 u3UwzSSbykNKGWRxoMqy+NDeocTGw20ZRH8ID4PIrIg0q5sBBxYDeP66PnTlwffXJvQF9
	 RjB9l6xEyuTc6LDzR9r84mdYO6beFT90jDf5mtn6BiYUjvB9NEIuuKJHUgtxSvCBGcfFc
	 mpFx1SdtdsNtLABztlI6Iimkyt/mxd2dP8uMP9MzkHCWYU4Cv/8RRFQGh2S7y2cOpwA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EskJ85Us;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACBB606A326;
	Wed, 16 Dec 2026 08:39:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EskJ85Us
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797410391;
	b=AbNhHCt9MjzUIopztcOutbmiIg9huyEupvLHd5Z3KF5wMW/sO/Xd6ZgQaL2YTTwW913m
	 6IIVKih6zbKdsue9GpyM3CmdKgZClsdBZtz/EmRiMXxeJRX9K4FzbfsuagZnYwt+zCsKK
	 hVf/1rsPnd4eF7AdGFmmcoJDWUPD/4JF+TR5GzlcoaWK61zMFxcy0w6GMHchMdxwti9He
	 ffelszAP2anKXfmpXGv5y7L1aMCck3byKg+6F8LKSsnEp3U/BkrwfFoCnx6By4TDu/tEV
	 2eG0ohCQU1CXvUgPAp8BXkhlWjmItECLWlmBDuyHTcFiW0UJpS6FHnEacTS8Yie9KgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797410391;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=FZ2NtNYnEOhTmiDKes7dMIr0cxmdXMCU3/Z3Ly3TDO4=;
	b=exi+3LCx8lvwf7zQ0MKQ52R2MzO6kSU9cFdjwLODYiKM2UwENioEFRl/Az/H/GKScmop
	 Uwf1OStvJw6LGI79m6q/7XUMfFc42hIoE8HiMoI/U3bWiTGj3hhy9CQ+4YM5rFl0cd0ld
	 WPQv4wArGdv9SNfzj9pvLSPBAGtLOE0YPgtf6UuJVRKVOVYStBYId8anjOtdd39Iz8Ruj
	 uazYljV0+H9bmizmP7YjkXpFucV3qzgSqNf8IWmCCKfXvQEIIRJjySOw2hgX9sZFmLX3e
	 /+KFZo7TWcefCQNPk5VwBiBu3KgVkPdxYgix35wY1Z3Gprhxi11A98rguwH8gB9CtjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5415C1F00936;
	Wed, 16 Dec 2026 08:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797410391;
	bh=FZ2NtNYnEOhTmiDKes7dMIr0cxmdXMCU3/Z3Ly3TDO4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=EskJ85UsN30z6/bqCzkhzOywkqGK04hEfViVeDmxw20NGRIHr/INgQ+V7LFB5aqSr
	 VQPXFfdLl3IAp+UZOM2so4Dr1sTHiXDkxjHiuo2xGbSkxEa+LLUkmA0IjufUx6bZ5H
	 PjaOzxkUEMJcThm216vOn3DVEOGJeBxFNJC7h9ku8t5w8dJ2WIzMzHYvoam1DKVK87
	 Z5gBx4yZT1v6Z53CqNBBe1Qh98ksl00ndDKIpgmO3j+0rDkJt9jwZckSm8KCzdSeNf
	 M0K6VBRBrDBtbAoAw3WJHw/Be+frpw+utNN9kLrQrWyCHPV4pnR6RTsbTV1wd5LSPc
	 PuUZicnjpVDHg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C30825457B;
	Wed, 16 Dec 2026 08:39:50 +0000 (UTC)
From: Anh Nguyen Hoang via B4 Relay <devnull+anhnh.4work.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 15:39:49 +0700
Subject: [PATCH wireless] wifi: mwifiex: Fix skb leak for intra-BSS A-MSDU
 subframes in AP mode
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
Message-Id: <20261216-kbug-l3409-v1-1-eb268a11c2a8@gmail.com>
X-B4-Tracking: v=1; b=H4sIAFROImsC/yWMwQ6CMBAFf4W8s03ahTTBXzEeWrrAIkHTFTUh/
 DtVj5PJzAblLKw4Vxsyv0TlvhRwpwrdGJaBjaTCIEvekfPmFtfBzHVjW0Otr0OTbAoUUYJH5l4
 +v9kFb8k8syquf6NrnLh7fl/Y9wOYhxUweAAAAA==
X-Change-ID: 20261216-kbug-l3409-2963a4d0da2b
To: Brian Norris <briannorris@chromium.org>
Cc: Francesco Dolcini <francesco@dolcini.it>, 
 Johannes Berg <johannes@sipsolutions.net>, 
 Amitkumar Karwar <akarwar@marvell.com>, Cathy Luo <cluo@marvell.com>, 
 Kalle Valo <kvalo@kernel.org>, Xinming Hu <huxm@marvell.com>, 
 linux-wireless@vger.kernel.org, stable@vger.kernel.org, 
 Anh Nguyen Hoang <anhnh.4work@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410389; l=2606;
 i=anhnh.4work@gmail.com; s=20261210; h=from:subject:message-id;
 bh=8cFhgLjouL5aZyCLVOFf5yLFenc000TDMJw8iVPnstU=;
 b=R0HCDMxvYyV1vTd+IKJwAGmgpoenQWdFZhLXrWLzEUQoNIePENd6/7yRdH/eiI3R1TTiCAhDP
 PRGohGCh/k0DC6dpi533qs8RMacUROG4AK/WZK+gmUfbSSbAGV0mSEv
X-Developer-Key: i=anhnh.4work@gmail.com; a=ed25519;
 pk=qep3A1lIz9kbrRbJzMKJBUqwrN9O7QoQUSno6aVko3g=
X-Endpoint-Received: by B4 Relay for anhnh.4work@gmail.com/20261210 with
 auth_id=1820
X-Original-From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Reply-To: anhnh.4work@gmail.com
Content-Transfer-Encoding: 7bit

From: Anh Nguyen Hoang <anhnh.4work@gmail.com>

When an A-MSDU subframe is addressed to another associated station,
mwifiex_uap_recv_packet() queues a copy of it for transmission and
returns without freeing the original skb. The caller does not free it
either, so every such subframe is leaked.

Free the skb before returning.

Not tested on Marvell hardware. Tested in a KVM guest with a test-only
bus backend that answers the firmware commands and injects station
association events and received A-MSDU frames, with hostapd running an
11n AP on the uap interface. On the unpatched kernel, 8000 subframes
sent from one station to the other leave 8000 skbs allocated, kmemleak
reports them, and a guest with 1 GB of memory runs out of it after
about 95000 A-MSDU frames of two subframes each. On the patched kernel
no skb is left after 600000 subframes, the copies still go out to the
destination station, and KASAN reports nothing, also when skb
allocations are made to fail.

Found by a static analysis tool.

Fixes: bf00dc22bc7a ("mwifiex: AMSDU Rx frame handling in AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Anh Nguyen Hoang <anhnh.4work@gmail.com>
---
Pending series "wifi: mwifiex: fix UAF and ext scan TLV bounds checks"
(https://lore.kernel.org/all/20261125210038.1277960-1-elkin@google.com/)
touches the same file but only mwifiex_uap_queue_bridged_pkt(). The two
do not depend on each other and the hunks do not overlap.

This patch was drafted with AI assistance (Claude, claude-fable-5-2).

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/net/wireless/marvell/mwifiex/uap_txrx.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/net/wireless/marvell/mwifiex/uap_txrx.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
index 318bd4ed8399..c0ec3679f5f8 100644
--- a/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
+++ b/drivers/net/wireless/marvell/mwifiex/uap_txrx.c
@@ -325,8 +325,10 @@ int mwifiex_uap_recv_packet(struct mwifiex_private *priv,
 
 		mwifiex_queue_main_work(adapter);
 		/* Don't forward Intra-BSS unicast packet to upper layer*/
-		if (mwifiex_get_sta_entry(priv, p_ethhdr->h_dest))
+		if (mwifiex_get_sta_entry(priv, p_ethhdr->h_dest)) {
+			dev_kfree_skb_any(skb);
 			return 0;
+		}
 	}
 
 	skb->dev = priv->netdev;

---
base-commit: 08d0d57c8b4e3bb880f959d2ef94c67d4cce8a40
change-id: 20261216-kbug-l3409-2963a4d0da2b

Best regards,
--  
Anh Nguyen Hoang <anhnh.4work@gmail.com>


