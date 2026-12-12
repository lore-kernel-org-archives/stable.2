Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048216;
	b=zB1zpWHJ4gFu3Ez8ZvQ7/I9LC1HmDc8YspdaO/JCDQhtsoYeoeE/f2SjPnNVtSJhNzr5
	 zaXzpaD/VuzWeKhpl1wFlH/vXN0rOrc9J6VfKO7WPYzr6WmBM8W2CgkdepHjnaT1v3pXy
	 +agWW467wRt6PUNRJJTw5e1BWVVD+CwgU8/VPHyq19yAsQl0CRwJCFT56cC6wQgoKd6d4
	 dPpN63kZmheova94m8fTJ7Gh3tXXPAhqtS/oJiTDGkstWwUAHXpGjSjYtpFIA09/YKHbt
	 RhyAo6OHvbBZSs6X6mi+edlmmJTsfBkt5IS0KLcLVJv0PgvS3JkGJ+rXr1oAKtLi54A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048216;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=5dmqGUL8Ud2BqKtnGDhjDBDPplEbX3+/GHkyn6R6U3M=;
	b=GDtm2ATK1mc0LdctGGrQh/cSlVt53qnRBX6RbY57MwRtxkO3BlBUE8Uj+GftMYT6z2n6
	 IvupcRKXij737XleT1s4Qa4kV9+g6UwOZLOVSgC/Te9LVsyEHuV26lAIEk2Xu0XZvaNlu
	 3V+639Krs5Zt34I/kcMWtMtYsGxbPgynS8ZdVjBOdhVU7FJvzGU/W+8h4MbGy+SJrwg1M
	 LIwsrmRjmFeMXONLAjfZPstoQEz565jMPoxL9EMqeYQovDo5xEIidnQ1s6orvZ/zHs/MV
	 igoxq6D5qYcrL9LThZZ2VutyTIsAGMuHvMWAmYnxANcX7C3KekplEqEBwmccuTLioeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gs6HuGl0;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52966606A31D;
	Sat, 12 Dec 2026 04:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52966606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Gs6HuGl0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5d
	mqGUL8Ud2BqKtnGDhjDBDPplEbX3+/GHkyn6R6U3M=; b=Gs6HuGl00YDGA7x3Ym
	okWwZHcOSnhsjct8APbolQi9isoe2vvHyjrIA8RL/f1b3qRm7I2JwbzjexdUEe90
	l1b4Zhjnu8tAC1qU8iILf6zGISQiypDHeQPQVsHKmjnWKJzyUE+pRQ2182oe61LN
	X6bf/2+PtSphL+vswrUifmdwQ=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nJrxxxrKNN6LQ--.5353S3;
	Sat, 12 Dec 2026 12:02:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/2] usb: gadget: r8a66597-udc: guard against empty ep->queue in IRQ handlers
Date: Sat, 12 Dec 2026 12:02:51 +0800
Message-ID: <20261212040251.44470-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212040251.44470-1-zihengw03@163.com>
References: <20261212040251.44470-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgAX6nJrxxxrKNN6LQ--.5353S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4rXr1DCr4xtr43CF1xXwb_yoW5Kr1rpF
	WUGa90kw1UXrWxur18Ja47XFya9FZayrW2krZ2yw13ZFn8J3s5Cw48ta4FvrnrCFWkArsF
	gr4Utan7Kr47JrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07b89NsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QzuP2scx2zLHQAA36

In r8a66597-udc, irq_pipe_ready(), the BEMP0 branch of
irq_pipe_empty(), the CS_IDST branch of irq_control_stage(), and
sudmac_finish() all unconditionally call get_request_from_ep(ep) (which
wraps list_entry(ep->queue.next, ...)) without checking whether
ep->queue is empty. If an interrupt fires when ep->queue is empty, this
dereferences a type-confused pointer into struct r8a66597_ep.

Use list_first_entry_or_null() in all four handlers, disabling the
corresponding ready/empty interrupt when the queue is empty (and still
invoking transfer_complete() in CS_IDST when ep->internal_ccpl is set).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support.")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/usb/gadget/udc/r8a66597-udc.c | 38 +++++++++++++++++++++------
 1 file changed, 30 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 469075b06..1a3428331 100644
--- a/drivers/usb/gadget/udc/r8a66597-udc.c
+++ b/drivers/usb/gadget/udc/r8a66597-udc.c
@@ -1104,15 +1104,25 @@ static void irq_pipe_ready(struct r8a66597 *r8a66597, u16 status, u16 enb)
 		r8a66597_mdfy(r8a66597, 0, CURPIPE, CFIFOSEL);
 
 		ep = &r8a66597->ep[0];
-		req = get_request_from_ep(ep);
-		irq_packet_read(ep, req);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct r8a66597_request, queue);
+		if (req)
+			irq_packet_read(ep, req);
+		else
+			disable_irq_ready(r8a66597, 0);
 	} else {
 		for (pipenum = 1; pipenum < R8A66597_MAX_NUM_PIPE; pipenum++) {
 			check = 1 << pipenum;
 			if ((status & check) && (enb & check)) {
 				r8a66597_write(r8a66597, ~check, BRDYSTS);
 				ep = r8a66597->pipenum2ep[pipenum];
-				req = get_request_from_ep(ep);
+				req = list_first_entry_or_null(&ep->queue,
+							       struct r8a66597_request,
+							       queue);
+				if (!req) {
+					disable_irq_ready(r8a66597, pipenum);
+					continue;
+				}
 				if (ep->ep.desc->bEndpointAddress & USB_DIR_IN)
 					irq_packet_write(ep, req);
 				else
@@ -1134,8 +1144,12 @@ static void irq_pipe_empty(struct r8a66597 *r8a66597, u16 status, u16 enb)
 		r8a66597_write(r8a66597, ~BEMP0, BEMPSTS);
 
 		ep = &r8a66597->ep[0];
-		req = get_request_from_ep(ep);
-		irq_ep0_write(ep, req);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct r8a66597_request, queue);
+		if (req)
+			irq_ep0_write(ep, req);
+		else
+			disable_irq_empty(r8a66597, 0);
 	} else {
 		for (pipenum = 1; pipenum < R8A66597_MAX_NUM_PIPE; pipenum++) {
 			check = 1 << pipenum;
@@ -1369,9 +1383,12 @@ __acquires(r8a66597->lock)
 	case CS_IDST: {
 		struct r8a66597_ep *ep;
 		struct r8a66597_request *req;
+
 		ep = &r8a66597->ep[0];
-		req = get_request_from_ep(ep);
-		transfer_complete(ep, req, 0);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct r8a66597_request, queue);
+		if (req || ep->internal_ccpl)
+			transfer_complete(ep, req, 0);
 		}
 		break;
 
@@ -1418,7 +1435,12 @@ static void sudmac_finish(struct r8a66597 *r8a66597, struct r8a66597_ep *ep)
 	}
 
 	r8a66597_bset(r8a66597, BCLR, ep->fifoctr);
-	req = get_request_from_ep(ep);
+	req = list_first_entry_or_null(&ep->queue,
+				       struct r8a66597_request, queue);
+	if (!req) {
+		r8a66597_sudmac_write(r8a66597, CH0STCLR, DSTSCLR);
+		return;
+	}
 
 	/* prepare parameters */
 	len = r8a66597_sudmac_read(r8a66597, CH0CBC);
-- 
2.43.0

