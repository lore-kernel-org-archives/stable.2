Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024257;
	b=BwfzFAoofmA2wyIMYRbjU073nvThW8rGhNMRQevZXtbe6q1InRaICLSMuVbdAIYd4DQb
	 p9bAf7maFaClOU9h0qUJisLVpwBxFqi70+r06JYQGb1EMfLmSP+W/CBEwHgEqk4/WWhiv
	 IvNIT0DQO/spAPksDM8a2eKbAqxS8EiSR/gZ43PJnusWebAFulhNabjCMLgc+dfwEc9dk
	 Xgg+Anwy+6E4dYZn3oiFazO2NX0QJI7LJQxovTpfIbrXELcl94/3Z8S1fx3YSE8TLgH8P
	 mLt/MpZUrlJxSV1VvJKrLFny1S1Z+V9VENjDcfmmwGuvdRM3xKUpaAsRrlKzNLlJZ8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024257;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nqvHjKbqGbSD5ILUjuI9igh76MAtktkTUYF5j80d47o=;
	b=jX1OWPG54aK4bgasGDBL3dX/bubLOZcwUNdIWbLeVIOE2bnBn7T4XuLqhZonQo8avZ7S
	 ZndGjxyo3IU025OAF3zEobQH03l+e4cZOml0AZhmEKPwd8HDGWYHcfhDloCNiJA6bcykl
	 kKgyVaLBeWfoD6Lh+bTJAGLM/gKWEBAdh7C7Y7alTAFXPd+aNxR4/yDUWRpGZSMI2RhjX
	 oS36kjPvJ2Y14p6ERULDBm21oUPwKjmqod2+/THwhcr1IZSUTw8/DSG8iMcw3gpckLEz4
	 BeGiccBqNzN+qb+/qkddXl7FztqkuuGMrz9iAGYRNOHq9Moiq6BaEVHflQqBa013Ujg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ImldT1y5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFF76606A327;
	Mon, 30 Nov 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFF76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ImldT1y5
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BC915201F03;
	Mon, 30 Nov 2026 08:37:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nqvHjKbqGbSD5ILUjuI9igh76MAtktkTUYF5j80d47o=;
	b=ImldT1y526FDJ1l1c6O4Otmuf6VgcjjQjUkmPLapXU/iPD7PTnGgNyvcHKAYYoRAw6j3Yh
	t+j9Bk8N6DFagtkWHpgV4rVSxV7qCu59LCEPxeoCRkoCZY80XkdUmpetijQqEYvQEwtf1M
	pjbQ6ld65cYG1KqnYHsjZsqiCR16TRAVsqP3H1vX/xgyO+Rs2qhfQsmJ0hFfnCoxm186oQ
	wKD7oggbTZuYd5eX7NrYCuOJ1sY5XiE1jRDjQzlfUtypukE+h0Dfll3/XWmsguL3+yOCtD
	bbNZkIfGs4/Y7+GSMuoi4971KNzSkNsgMGydvfvMlxJdi6BhUonZOZmCneN55g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024253;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nqvHjKbqGbSD5ILUjuI9igh76MAtktkTUYF5j80d47o=;
	b=HzIdAPqWG9KfZbDc+/DcBgPMYttrZ3Uyk2CoUvjG2tKFWgct1MJTsAv5zs4GIZ2boZ14qX
	5L5XqQE+kqjeHuSIvEyd4/PEuI3i1pViKnWSrMnrYHiNGhVkUZy0sKihuv9CC5odfM9/13
	dVOuCB3E8WcyCDtqbAx01oWKbq2L7yoUAx0JW9fL98V1OJM7Nr1qkbFP0QU9JcgM2yIm1X
	JMBQ0u/OwbzpYvHKa/4mv8h0e0e5J587GzggrBOARaxnpLvckyhY8KIYB9wcXqdhNiDMAb
	7vs1bbJUYmnoCdaUarfFfCHHRX9a1GPueraqrokgBcxNMcn4twlKFDBWNzJc8g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024253; a=rsa-sha256;
	cv=none;
	b=QYDKjEad/W/f+rdUWVQrbrUeMoxB51yt31V6udyAqjN0NXty0hleS1yE3T6DANAhNQChna
	5xd22J/GCibwAAbceIxIcn3l2JJl3083puQfmGyCXOyArM9qw1NUIejNMbUIKzkAxw3qZm
	KW/b9lhBAJnYDRW5tAq1ljxjHO8pHwK7N88oBPXMZg6FFS/USYoOItw3epa0lwxzFela1Y
	1huYzeOjaiHQgnwvZSh+8AJvTnoG5oxbh8JS7UVu2u1w9Dk+UpLVXkV4o/z6ybqTUERtuo
	HgHVBVcbykO0IXwWWdT7cE5cZ1W8g/wYIpO4PUlQw4yHg9IELNPTVLA6wcjFfg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:14 +0100
Subject: [PATCH can-next v11 3/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation
 fails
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
Message-Id: <20261130-gs_usb-fixes-v11-3-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1951; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=V7IDiVIie371QqNsZQjtvBJhHNrr7J3c/beyrHjbIXI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd/cPy+g55aPkOAvuRm80VN+pi3hmt3wc9rvyyXxK
 /dHLHNx7yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEmgUYGf7X6nXuaFlXr14c
 4nQ80Olz742TaSd+plqfT+yxXrX9/jZGhnNbOm14jlexTQl/dHbD1mlvCo5vCZO21WJk4N0i5bH
 uFTcA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

If the allocation of an SKB fails in gs_usb_receive_bulk_callback(), the
function neither updates the statistics nor checks whether an overflow flag
is set in the host frame.

Instead of directly resubmitting the URB, first update the dropped RX
statistics then check if an overflow flag is set.

Closes: https://sashiko.dev/#/bug/linux-7b3fe6a0-4628-4d0e-aec0-69f4bf8ad5d4
Fixes: d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices")
Fixes: 26949ac935e3 ("can: gs_usb: add CAN-FD support")
Cc: stable@vger.kernel.org
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 0c65db9bbd30..23aff40e5d39 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -673,8 +673,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	if (hf->echo_id == GS_HOST_FRAME_ECHO_ID_RX) { /* normal rx */
 		if (hf->flags & GS_CAN_FLAG_FD) {
 			skb = alloc_canfd_skb(netdev, &cfd);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cfd->can_id = le32_to_cpu(hf->can_id);
 			cfd->len = data_length;
@@ -690,8 +693,11 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 				gs_update_state(dev, hf);
 
 			skb = alloc_can_skb(netdev, &cf);
-			if (!skb)
-				goto resubmit_urb;
+			if (!skb) {
+				stats->rx_dropped++;
+
+				goto check_overflow;
+			}
 
 			cf->can_id = le32_to_cpu(hf->can_id);
 			can_frame_set_cc_len(cf, hf->can_dlc, dev->can.ctrlmode);
@@ -728,6 +734,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		netif_wake_queue(netdev);
 	}
 
+check_overflow:
 	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
 		stats->rx_over_errors++;
 		stats->rx_errors++;

-- 
2.53.0

