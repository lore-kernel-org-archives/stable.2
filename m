Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024257;
	b=2DZZWmUm2BykU8cKLQa6weSBDrTkzjYEGo6pmFrp0+Zb5Dwq1BuavDhhnjTPcVMlNOFJ
	 EEuKLn+AT7CjVdxzIGs7oS7YAbx+pYXgr1STLHifB+Syu9GEsRKCEva5CStVFe0/I72hh
	 lgHTjjZIDMtuvxu4dUQSIo4FoqYtAQut4nE6ACc6XaMrrpbTqoLV/ZIRx+1COzs5xo63q
	 Lr7EjwGjezVqe4f3tCjFHGwD6z9WX2tHPn/OaF4rJfHsjlHAqQnaXWQiDm0AJ156I642O
	 LF6ZFk9Boo5ZQYRfW9fNGFzglKSfzpOQyb8HGA9ykjV5z2q0f+ILNh2jdTcNqKVuJ1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024257;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PhaVN7lAXfFp/41p3jeV86fv4haAqiNoLeRi6ff0vGE=;
	b=N5ttaNN+5vJfLp7Ei71LcBvq8as5j7uZwpln7FtA6T9zVzCyJKUb2FvgxW/hl0onHKwr
	 go2qrN55f6wChICFVckVFHNbNY4DPCI4ykkMkKyjuumd2Y0/MF46/3VOtIbrJ5r7q3vD1
	 gyPqFgdlC+56WXxYUAigC25aoQAlPMJgyYKICsILZDq9ICPd46h/TkGGIXWV58XF4JXm9
	 m0vvyEeqIXaEOGiZhcI8BnQjjWUaKxN3l+g22/7hy65DAbpXyJoGzUsrUZR2p6tFw+Q3A
	 2SQ9buvSjxHZ6CKUiE5/rOBKrRnR7WwiAPFHvoKjnItWBRosFOzWZcaMvdw41EnRT7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c5wcrGA2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFEC4606A31C;
	Mon, 30 Nov 2026 07:37:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFEC4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c5wcrGA2
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ED5A020200C;
	Mon, 30 Nov 2026 08:37:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PhaVN7lAXfFp/41p3jeV86fv4haAqiNoLeRi6ff0vGE=;
	b=c5wcrGA2QpfyNFTIMbxFpGKDwN4gBWQ/wVbG/iMUuInV5AEC/8OaCtk7gSQGg27GFTeqxb
	c4iKIhIBHdicIHAcO2pn+SVI27vWTA4JtlULgaaP8wYrQejdWEfWfUZBKcA9mC1XkAe/p2
	/kAtX+IlBmQN6p9HbVHhnRIcKWkh8wV6DsElluMlw72XopRJr4EJYoGSq2BZ2BsYSN8GS8
	ITGGGpTmQrf5jt2tMFu+SBNXggR/MBDFsHjw/YdQYz7diY1NbQWo6i3jZKXkOVl9wAd7lL
	BneE/M2pChnwDseoe7jytiP2/1/xRuh1IL1wppGDM7P5rx4hr2edN1RnEJO6sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PhaVN7lAXfFp/41p3jeV86fv4haAqiNoLeRi6ff0vGE=;
	b=H29aR2mdkcevUbgLLvsMqu4aS5KHQDVJ609h01JtJL9jRrL8104MdbQI9kc7pzgOK6iSFs
	yU3DdWNINtJrsxOdJesIRC8ii3rUXVsEkvf/bfCG7gy9Gda5RTkqhopCxkymLkMcLCyEqR
	5JDGYw5SPe3G5G/MKiieVrrRJRwT58badAlW9DlLgTh5RSVSVLAiVHC4J3VA9flr2ffQqb
	1YNCzwo+qz0uo4QHCSqiVO8sdjePgnRWfBmwF/M7tToaxA2jJ/lvBHSno0dFLMLKWGbaHi
	uC57N9mwDjcHFwaVgFCjbuSbsRTUURQGCCOBBxTNXRimkJ0K1RKKkz+HCHEzaw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024254; a=rsa-sha256;
	cv=none;
	b=cmv6/yrbQLtEbIIecrwX7XUNazj3AKxBO9YAs1u5XqfS0I+bGUBVW8ZHbPCq7xBdWWqt9D
	v0MT5vNgDAigrr3+OESLd8RkZlaamesF8iAsvLNCA1vh7pg5IySFvDPxYnMHW0/eA4+u//
	7o9yPz7b5mVDbe7MTMcW8Yd6yCH/IHzrPwxgBsheQHxqLIL36m819fZanj1g8ewltFfIlb
	aJZxYJ+cM3agjdI4E33V+1gj1Zn+Z6wK+YRD56ijctbqtG4SSrodkGhDBNnaekPgF3BEw1
	FJ1nQXU7Ik+9nnJXqtKVZoNEv8zAHxJMM4L/U7Pf6Ru5nZRocSti1lvagqBQkw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:15 +0100
Subject: [PATCH can-next v11 4/9] can: gs_usb:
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
Message-Id: <20261130-gs_usb-fixes-v11-4-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1258; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ZSmwGSbHhws+jIN5Maa+kGO8JPAsYO/SHAIoXIJbNaw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd+it3KZVSfXSq4T5/Yo7GE+Uvj/m2tf5oWygOAv3
 Nq/+U+4d5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAikUwM/x0n7jlzdrX1rnpP
 Xq+Vcz2++72Y2PtQf1/5SYn9+53dE34z/NNaslWHx+lXEA93b9ijA12PGNn/S//8cO7HvIoz77e
 7SPECAA==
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
index 23aff40e5d39..51c61eef98e7 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -741,7 +741,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 		skb = alloc_can_err_skb(netdev, &cf);
 		if (!skb)
-			goto resubmit_urb;
+			goto can_rx_offload_irq_finish;
 
 		cf->can_id |= CAN_ERR_CRTL;
 		cf->len = CAN_ERR_DLC;
@@ -750,6 +750,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		gs_usb_rx_offload(dev, skb, hf);
 	}
 
+can_rx_offload_irq_finish:
 	can_rx_offload_irq_finish(&dev->offload);
 
 resubmit_urb:

-- 
2.53.0

