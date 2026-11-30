Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025827;
	b=I3CZaNcxN8GnsGI6D+pr9ZT3J9Ck2wMN4ql6c9FuiuWs66FfJeobpKXV5AG2TFFmiQgG
	 JdKnItC2qg6CxbpvIhDidXAjviIygYYD4SizjaQrAvlCupBMjaXv6AbGfpzwyMLtMoYKf
	 7iW1Jl9mll2Hbd/Q+jGoE8RFkYZd9p07suQt4WTQecHYwRuVlQukgZ92CcGWSHdRkQlAi
	 fq4ScB21W1YboLUsusIVPyT4PL68LMoSXNrm39TLAX5h4MClSduVWqgiLXPBKUk41m1JV
	 88GNn6YzkUwHYIBL7XwjrgodPhfH5krdE3x2XMOpO16UtOsIeRvsgYbHoVW1UFXgjkA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025827;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pKLvpj9xNhwl1tXvO04S8j+JpRfTNZXZKeahWqg7guw=;
	b=MDgAPLJKcbZAjWbSST2J0tPzv7wKqa1p8x6HSQQidM1JvkSqOiGMFZORA3CXfhDX01Sn
	 X9q8FuMCAiYZ9XhVTFk62J43jT9PMj82Klrw1X8i3OaPt3a3Q3cAleh0ZGvBtB4aGQu/A
	 KX2goMilrj73JpGC7X6aGjVFNM+1dyr+MdfGo8fVldY+qyFhwGFRZ1dmnOkJqtgi/v0jE
	 qzC81/BoE/b+wN5HwYmQuU1xi/q9VrYw/WJ3EDgpcv7YxULSZW+mg7XUr+fbXwkk13M3+
	 ZOYEHVbkRax2YAGS7GxdFHvPIsZY7B8F4BLrDmmvUe7zLKUTokotOgQiGFg9gXgZUjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O+EJ78PM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31211606A33A;
	Mon, 30 Nov 2026 08:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31211606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O+EJ78PM
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 75A97205A98;
	Mon, 30 Nov 2026 09:03:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pKLvpj9xNhwl1tXvO04S8j+JpRfTNZXZKeahWqg7guw=;
	b=O+EJ78PMhWZXOz9ZcvrAnOqi7lTInrpAhIqOFZkv45ulHupx0P+urUlWyRcej32i/a+kRa
	mHRdIhEAZAhL0lUShFyJ0RtFKWJCEp8dQSCrnO/jZuNlS6g9bEch95syHPJuPkN3IZZyxg
	ruyufa0cUdLBL9iI63u7oK8637QF2X+zjshQxwKPws1TE2szSAOgp8thlpxdEvScHWo7fu
	kyCwR02iwKF29vzYiP2C11aGakQ+H4isUE1cgkuHBBw6p9fTmj7eH0tHH1MIa7YiTn2t5O
	RpZSxhdpG3WCbuwWUjNPgLJXkcFMgUuBIw7IAe96kmmNR8nGiDia1wh6sIwIHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pKLvpj9xNhwl1tXvO04S8j+JpRfTNZXZKeahWqg7guw=;
	b=Aonqzqu6zQ5kg0HSs7/IMELYVXkFsmE7hTf0+95w8ccyZ+hAkLkEERIYGP9D0aEcLXcUzP
	2wIYvQZcGkCVwrtAJM8AeoZ+N/WXuBmABjqZwCzny7zcf4fykiwvn4P6h+ghFujcYMLTPx
	mUNzm8oq1GWXDj6pNZ9EY5gVghTyt1yGoY/ShpUVszeQc/TkZCbT7wo7yt/SYxWpuhLEk+
	KiFsjtPKF188GyE52BD5SKOIIaKKdzOziNhtSJ/XqgB9QNteNXkw+/1WqGw6Z0htkGuLVx
	yXQs9ba+NalK7XYNG7YBp8DyT+QXVagPJKBKEG3RlynKMQ7sHTZDWUB2BQi4Dg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025825; a=rsa-sha256;
	cv=none;
	b=gDD772yibO9AIE5iT/KrlRBiA8U/JSLG9ENVXFVOpy4QdsPyiet0laJr/51Pj2g14a4/V9
	lQq4MAjESzC7/rJkv1+Wn92uLBgUw1i80C7V7AaHMxhNvQ5gdjGzEEjegcV2KC02fEBWfl
	iy+l126KMgAvOE2D5ksNhAFRx/JbPKDCt/XYoDfNcb6pNZ9dhz0T6gL1tm9W1/ljrGUk4H
	7vFjI1SPVLKm5XWqYaD2bu6ACvdqvcCuaeQnLSHKLnatTWpOuqHnTV8ZFoqC5L/XkGP2NO
	9//TqnHxSKWS1D95N/4VnWvldAHhsxFMKYmRbYca0OzW4rp99x7PvWJfu6H+nA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:33 +0100
Subject: [PATCH can-next v12 4/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): add missing call to
 can_rx_offload_irq_finish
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
Message-Id: <20261130-gs_usb-fixes-v12-4-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1258; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0z4VI/jGxQkbeHtFTqpX9VxjwWrSVYENCUagwBLhfg4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b3put5S9pGGbkvO/ToFtaQdijNUg7NOLP+Ut/434
 8oNMZmxHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjIRwlGhhed20/GuJxj9fkW
 XvBsh1z/tUvsxZH7f2pyWN8LnP/pyH+GfxYbSg2//I0yCnq31P5SUJDL0RsK992r5rd/zpA/aJ+
 RygwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the overflow flag is set for a host frame and the allocation of the
error SKB fails, the URB should not be resubmitted immediately.

Instead, call can_rx_offload_irq_finish(), since an SKB may have been added
to rx-offload.

Closes: https://sashiko.dev/#/bug/linux-441137e2-cd75-411f-9ff5-dc4d473c5ddb
Fixes: 24bc41b45583 ("can: gs_usb: convert to NAPI/rx-offload to avoid OoO reception")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 6571ee0dd90f..890389a1fa31 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -742,7 +742,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		skb = alloc_can_err_skb(netdev, &cf);
 		if (!skb)
-			goto resubmit_urb;
+			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
 		cf->len = CAN_ERR_DLC;
@@ -751,6 +751,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		gs_usb_rx_offload(dev, skb, hf);
 	}
 
+can_rx_offload_irq_finish:
 	can_rx_offload_irq_finish(&dev->offload);
 
 resubmit_urb:

-- 
2.53.0

