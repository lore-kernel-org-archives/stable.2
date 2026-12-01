Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123347;
	b=SQmdZXiG09ww5fOrnq5RqijPHFVPx0Ft7F/Upgl5msQYMsbigwc4KCOO6MJPMLuSok12
	 0GB32ZwWkKyiayBbuYixeFg+/4+ze8vrLXkz0jxRPoVa7ZiDS9RL9fKSRfVnIynjQ3Kyh
	 RqfIj5yiX2MYYTUqkK55GMj6+GQrELXsWuf2VeH20dmXl3Wuv0KIxRgqA5bldizIDAXs8
	 rBtwCR+0ABmcRCI2rMKGvckr1nopDmP/5zt86fBZf+oP6cxRPNYRfxjOMZTlxZgRrC0vy
	 tZnaxkRUQIQWixaXtghyBMwa8RdMEwpe67Z4SpzGYh8wpZLnSsyFb2jPf8NBYTGkGIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123347;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BRTErHmIPuUo5YYlayOJq/H+/ZAeUQDpW6PgH7TrV2Y=;
	b=i3mapc/PdX8xZOOVUraYDMe3nBIq/Q9WUyms79WvYPLz8EJjd/6QVsJtPweTi4E2KCG5
	 6PtMQzumwdzrDtWD+IqfpPQjnumHNUHA7ZtGBSaNEOYtRlONDiiPbl7tOrZOCzRlW7ghT
	 mPykjGPhQCgFMinEqpDeV/x2mDd9OQ071sxTJCIjaHBZZOnXn8wP0G8aESIrEZoB5knCB
	 Lj3lhEF+DWtUsRR3Ih2Buu8hQGLdSrFAysFApKYPBqzyarlFotj/JqzL3S9denFUCOhPx
	 4kwyiLRBAwFpZT5iJvVOsB+VKgrF+oqjW1I5fOZkG3myn4I0q6CwS2NhtfER7kzVpNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Z3CcZvSh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E7E6606A32A;
	Tue,  1 Dec 2026 11:09:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E7E6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Z3CcZvSh
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D45F3202853;
	Tue, 01 Dec 2026 12:09:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BRTErHmIPuUo5YYlayOJq/H+/ZAeUQDpW6PgH7TrV2Y=;
	b=Z3CcZvSh7wMIG46WSZZDyY45gkuoTpDrh//kuEtpkbvIuk40bVVNnVGSch/CLvmD5I7PZg
	RSbL5LtctyZ4l/IYnX8/I9HsFkVzZ5FPP3QLptSaQ+BBO2k9eir23j6xMzxMgZ2fPmQ6CI
	Un338OaXJEiUw+deh6jCAknoua749PL3xRuaFfVEuNSbFy16JcHQfKstEuJlTDpLDTWZqf
	POHKPmpHHxDNTtYF/NvsInqKf7uwnq6dsp3KKHPQNdPOU7XbG8EUZNqJ1i8f8KItnFyss8
	gELdTVz2KfFyeockOWlg+7yyA0OnmfG1YxnxuhXLYDW9BjTzkQjUB/DrdnWhxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BRTErHmIPuUo5YYlayOJq/H+/ZAeUQDpW6PgH7TrV2Y=;
	b=BTg406Au+vHxL90EomKuRNq6zImdFOr5ISu16hj1afn1JDxfo44nTtNlkPOrZ5tA/uXR61
	IkSXPadwinrexL9X6ltRVmqc/WEtdRLWzChvctkECXjNnWhq071uep9Vak/jmYECY7jw2a
	rtRMGlTB3LPYtajZoO7L0L4l2yZJD16hi8pK4QyekMQ6dDYlv33Vt5nr00s4eT8omBRQgO
	bGZAYppITquAeH1IES67GqBy/YSONZMtQ/sIfyU/B5WRK46t3Q4Fc6RnayG1MHOsqMtAsI
	q7YPV7IKKg/gatAE2rVeP52jRVvE1oYaXHq3dPrPIPSWUILJcQ/50cH/7c4Aog==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123345; a=rsa-sha256;
	cv=none;
	b=CS7lAjQE5LVsKw+FOsfXb2w5zFKVKH3pGLQXnuKC2f1BJHStD4ylzh7i34WWja7ozaylwp
	ZgWJ+svaeE5F5Y7wL55Nm0+3/PLfnKHWuIRt2emE/mtRJ8RwEqruaQfmyGPE/5m8M3aYaz
	1UuEYZIhU8QSifQ/lhuxhwqbuf2noRcFsjoF9iIHN/Wk2VOyJJzlGUGlSEhgojQIj0LIXm
	gXAAWJo1dbkGOS1kLJ7gy2VN/NNb/hRJX0MOJ5aYkrEC9f/6B1UVcONfncCMO1xFMKoUkT
	MJxBJmRnqp6xpr/KGc6+y+p3dKCoKDKXxTZH69ppu3FhnRY4rrXdGq0RCH92Bg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:49 +0100
Subject: [PATCH can-next v13 4/9] can: gs_usb:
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
Message-Id: <20261201-gs_usb-fixes-v13-4-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1258; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=PeQEtzMXpg11WhGjwawFFPU3uB2CsS+VAObrWC/E+To=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3U8KM33A+eW5yXzOg/Lv/GU1Tks/NR2hqqm3+w39
 +NakiZJd5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiJu8ZGRbb8Rvqflv2dedj
 E7vpxqmtkUknVpqWlbAUzZvwM2Pml42MDD+eZ7++sb28c9mNfwz6FYvnWPk08ojaO30O2rWU4+D
 2Kh4A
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
index 9dceafb92352..06bf0580b3aa 100644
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

