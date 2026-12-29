Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798555388;
	b=D8Je2cJw9i4D/mt2GqjMVLFJgf0GXhfmpP4ccXCuGG0cM4NUaLJPyGN6O2Xn8pV33BRu
	 BlXBHQuV8YKh4n+9HQJxJAzMq7l/ffM1pmrXXqYaKGGrpzXB3cLjn5wUWQL/gBbigSpem
	 SM16VD2q2uJMpzqJ6rrYzL29dxNIp1f3y3gRwu7Pcp0xiwZcnyiSo9E0kfp42x3Q/+/H6
	 CJm2kUxp/Dbjs8rTAGrnJLLd3dUnLG0QgfVa6ZfoJQagrOueSnIB7dvECIAgzCkmLHV3C
	 oZXQaBAIBMllLp7JfWkkzzgTKfHGuOH+XWD9+TXOsXG2laA0NmXdlTTQ3JhAYvvOmIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555388;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhOxxqEJHFktTqK1lK9CQuGpqGFmBZp8uFN1nUMVzv4=;
	b=PlKYy3BRI4jFNc07WEzzb8emM4lMjas6n9Pcl5baEUgFzR3+WRL33+FPbIp3tYPZw2j6
	 RCrSt+95Smpf3s07Qgzah+QiXMgz15TZbEU9DgqaIWPBQKuXcW/qNqRFvUIoKaVCgPtKc
	 fPOw7MC0UqiaYsxcyTp9AxLCtwybgPzjK4ypMiwKtMafozS/pIoaBgsiq779yOtt8iYI3
	 Qkcy3sequ4LwiX6AxYc8Vs+NHdN3hP496mCoEFU+hdUsS5XR0lWtmNZD5LfDcTD/IZ8PN
	 PL8+Pv0zvpPK+p0cj88NGvCQgI7/23EIPrF6iyMraU3l28yyMqgd5O6RNvWP3nzAB0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRHFuqF4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47A4606A692;
	Tue, 29 Dec 2026 14:43:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KRHFuqF4
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798555388;
	b=hUl/epOUDrhaX7XXutLup6vXi26tkS8KrC+IxdU6Qds/L+Na/HSbpKleb+De9jBO8qFP
	 IjsRc1XaxfJtuq2usbUU4U2fJRo6T5/M5veNR/FkoPzQo5ci1cYYFXlC9bffM8mzhl8Vg
	 3z5U3MoJ2izYyM9HTiv9PqXkXbnQ4Lg4fvtWTyz3st5pEt45TQuo+Umk1jT6egYB1ysmx
	 066syCLlIj0CQfodEKv4WD+4e7EGatIThxaXap06OVR6jGrugo9CHWMGTi9AHltkcd/IX
	 KXyqXu4WLzLSvgEmVAyud1FFDtT6f7fDwe2unnibYZyjoCxgmWlBd/GcHDql723udRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798555388;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PhOxxqEJHFktTqK1lK9CQuGpqGFmBZp8uFN1nUMVzv4=;
	b=ASHzQz7xHJLocfXxm6ndOEbLItRpdBtkTbSwK8ODL6Fg8vQp9JcgU5DjuUASKBDOAU5b
	 3Y3LDur6BsJVSG+Xr/qV1H1M0e3lxE2IF1rJMrE4rHpyL3J5BLGpnefDI4SlFdG5I1ciN
	 6b0QCSkqLxACDdzA+fl0R1diV2IgQxewlKyvH50UfZLeEF6eaSZuWubInMHXcEJKj229Z
	 79JlIfT/paexjnJAYn03+Z1nNze5Kkbsvlb02LLAHq4TtHkgBfG4GD7ZrG1ohGHMKSAEN
	 WspV67OYgF4JxEJqCdjzroa0+Cwob6UzoGwOCqzKelbrWenZNGcHSvjUHbwS/045TzQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E1C351F000DE;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555388;
	bh=PhOxxqEJHFktTqK1lK9CQuGpqGFmBZp8uFN1nUMVzv4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KRHFuqF4U5qRrlD4aSSwhGUWgvRUfNaDLKcx+JVNTAVrNEg4vtINHU3AhXE2JAkIW
	 7k8kGendmBKxUY91+qst4qGqfiUm4HFNzeezPefMlUdPfNHWgxr/ZrCBYzsQ0xFvuO
	 CDajNRJrqYnY8eO/ctDFKQetcBWehbio73wOCXV1xieHUC7Y/4wnPqeKbuLXIMmuww
	 gxs1Oi8+CiOJR2Q+bkzuR854yIleoFcxHFpz826i+rzudpb2ihaSyN1LRB86rtftR9
	 xuXLMkCQEZTQLdGUy50/2KlmA4Uo34n1qFSBNI3d2H48N6G8/E1t2QrGsArhOFgupQ
	 29bqg9mp2dMGw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D854586F4;
	Tue, 29 Dec 2026 14:43:07 +0000 (UTC)
From: James Sawyer via B4 Relay <devnull+james.jamessawyer.co.uk@kernel.org>
Date: Tue, 29 Dec 2026 14:43:02 +0000
Subject: [PATCH net v2 2/2] ppp: fix use-after-free of the multilink queue
 head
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
Message-Id: <20261229-ppp-mp-v2-2-1c8347fdf5d7@jamessawyer.co.uk>
References: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
In-Reply-To: <20261229-ppp-mp-v2-0-1c8347fdf5d7@jamessawyer.co.uk>
To: Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Paul Mackerras <paulus@ozlabs.org>
Cc: Qingfang Deng <qingfang.deng@linux.dev>, linux-ppp@vger.kernel.org, 
 netdev@vger.kernel.org, stable@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>, James Sawyer <james@jamessawyer.co.uk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798555385; l=1754;
 i=james@jamessawyer.co.uk; s=20261203; h=from:subject:message-id;
 bh=9qcfWbb0HP/vsZY2n/cXNSl4ZXsNvlKt4djn32e1uB0=;
 b=HwznxflfpEMCI3KJYcWrGNawBZJBceGCXu7hZ4MoN2n0I2BfZ8dz4txzT5cN/vjkfu/bx6IfR
 HfQe1kYpVC7CZC1VqS0fHIKX9EHyv6FdnLBbRPH+7C8CXW3Bd00cA8P
X-Developer-Key: i=james@jamessawyer.co.uk; a=ed25519;
 pk=97d0xHacZOmlJXs5Pj8Vv8mVWW2CBNhqBLMVT3VQjis=
X-Endpoint-Received: by B4 Relay for james@jamessawyer.co.uk/20261203 with
 auth_id=1733
X-Original-From: James Sawyer <james@jamessawyer.co.uk>
Reply-To: james@jamessawyer.co.uk
Content-Transfer-Encoding: 7bit

From: James Sawyer <james@jamessawyer.co.uk>

When ppp_mp_reconstruct() finds a fragment with a sequence number before
the expected one, it frees the fragment and continues. If that fragment
is the first on the queue, head still points to it. head is then
dereferenced when a later fragment completes a packet.

A PPP peer can cause this with a duplicate sequence number when the
bundle has two channels:

  ppp0: ppp_mp_reconstruct bad seq 2 < 3
  BUG: KASAN: slab-use-after-free in ppp_input+0xa18/0xec0
  Read of size 1 at addr ffff888001b05b6c by task python3/231

ppp_mp_reconstruct() is inlined in ppp_input() here. The kernel panicked
right after these reports in both test runs. With this patch it survives
the same fragments and delivers the packets that follow.

Move head to the new start of the queue before freeing the fragment.

The fix was written and tested with AI assistance (Claude).

Fixes: d52344a7ae8a ("ppp: Use SKB queue abstraction interfaces in fragment processing.")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/netdev/179844971018.179043.15342045624587635919@kernel.org/
Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
---
 drivers/net/ppp/ppp_generic.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/ppp/ppp_generic.c b/drivers/net/ppp/ppp_generic.c
index 5264bc6f17a7..d05c03222971 100644
--- a/drivers/net/ppp/ppp_generic.c
+++ b/drivers/net/ppp/ppp_generic.c
@@ -2852,6 +2852,8 @@ ppp_mp_reconstruct(struct ppp *ppp)
 			netdev_err(dev, "ppp_mp_reconstruct bad seq %u < %u\n",
 				   PPP_MP_CB(p)->sequence, seq);
 			__skb_unlink(p, list);
+			if (p == head)
+				head = skb_peek(list);
 			kfree_skb(p);
 			continue;
 		}

-- 
2.98.0


