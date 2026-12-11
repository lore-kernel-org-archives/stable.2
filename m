Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996985;
	b=Rk+x9mOaSNFybqUPA3cgFxCAqDc4EFIDYKI6y6sDoOw3+Hb//GenRJe/ORpPzsB6XlIW
	 y/duW+/M3qEgC00AQnqrl/ISKka24KdSZSZn0cI2fzNLqZ7x8yXH8JPIG3h6x3N72Yuej
	 BaP1EFT2HIOdFMhSydeCZVzJ/MejvA7OKT+zPTuQmXMgjVyY5L/pWFwg928tVa06ZC4ef
	 8g30CcFNvRSdsEXEr5gCYEdOU4UzNV9OWIuUNelH3/hSryZB7Nq1d11tYnKGcLZzkqOvE
	 fCztR06arwMUfy5Ybq9rJEdAezFpag8/lw3/gvhC4sWsHUA0rN5gR1uyoIv7RlFnxKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996985;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=e7pZMveg5l7aHyv1o42mjoRLFdG3bZ8vyhP5iLpXvOA=;
	b=XcPj6rB9U+leYOYCsoWA5wg6mph53setYDmQQ7gx/hoW2s4QbJz2kGM90octqV8e0KE4
	 1av2waXUP7x6Y3ggvEv3YTbpIEQNj5GeILpk1V9DfNPlYfjzkylL26yFDtPMLsQemo7lX
	 XdEq7c0rdRrrWik21uiPwCkoToQmlnMN8HVVaEZH4GBpAER2TfoaXMOH1o7Trb3REdBXO
	 sgYbCUiTgA/itCt+giVwhDE5x576dphEVA5rxybNO/qUWWWkh3V3EdO5emgbS4QLEQB9j
	 r056jdCs5sIR7D0w2scYTCkwHPqKusOr7i5FlR9ah0jkyJ4W9DmMDVdlUVChOzA3dPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjDC53Kw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19FFE606A329;
	Fri, 11 Dec 2026 13:49:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VjDC53Kw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C9671F0093B;
	Fri, 11 Dec 2026 13:49:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996984;
	bh=e7pZMveg5l7aHyv1o42mjoRLFdG3bZ8vyhP5iLpXvOA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VjDC53KwRPEcGumEtJ7xFkYBKwh443kSfTdxpWRSiiKD0+9Q6LLFCnezxeMaIh2mJ
	 ELyoTwtiNDQnA/dL8IiFVkMLIQB9oyQmPClvMVLDdU1roPVU4Hx1Oc6gCrr0Umw6Gy
	 BGVFl1HCY7FHCVg/pKBz5N1VMhzj2Vo4cu3N7T1Aef4Vn61vmu5NyEtpjUuwcc4bFZ
	 SrnGLTITkDfpbQyyHmIcIun0ym4X8banD7fmGtfOoS3gN5mh6RNOMoAaS3obi8DkzV
	 3f70e9DUV3GOyxxlPYV0hlkj7xOKZUccO6q3ed0+69vjDHLvWB20JBrDSWpw0XiF7V
	 9E9x9tqiNQOeg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-can@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/10] can: f81604: Anchor TX URBs to urbs_anchor
Date: Fri, 11 Dec 2026 13:47:47 +0000
Message-ID: <20261211134857.3855305-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211134857.3855305-1-lee@kernel.org>
References: <20261211134857.3855305-1-lee@kernel.org>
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

f81604_start_xmit() submits write_urb without anchoring it to
priv->urbs_anchor.  As a result, f81604_unregister_urbs() does not kill
in-flight TX URBs on close or disconnect, allowing
f81604_write_bulk_callback() to dereference the freed net_device after
free_candev().

Anchor write_urb to priv->urbs_anchor before submission and unanchor it
if usb_submit_urb() fails.

Fixes: 88da17436973 ("can: usb: f81604: add Fintek F81604 support")
Closes: https://sashiko.dev/#/bug/linux-60993383-cd44-4ca8-994c-7a7aac385ff6
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/net/can/usb/f81604.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
index 22a6cfa5de9a..fa14b6839e05 100644
--- a/drivers/net/can/usb/f81604.c
+++ b/drivers/net/can/usb/f81604.c
@@ -992,8 +992,10 @@ static netdev_tx_t f81604_start_xmit(struct sk_buff *skb,
 
 	can_put_echo_skb(skb, netdev, 0, 0);
 
+	usb_anchor_urb(write_urb, &priv->urbs_anchor);
 	ret = usb_submit_urb(write_urb, GFP_ATOMIC);
 	if (ret) {
+		usb_unanchor_urb(write_urb);
 		netdev_err(netdev, "%s: failed to resubmit tx bulk urb: %pe\n",
 			   __func__, ERR_PTR(ret));
 
-- 
2.56.1.987.g2ec0ab4260-goog

