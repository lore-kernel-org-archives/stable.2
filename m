Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065309;
	b=Pr2rYR91OtF1feVmtXuvLGdHXQsnRbIR/P6hV99kKo9tvwGzsX3m+EGy6IbjhoCLa/ws
	 UJRulZMYnSRxRWXn1RJ5l72LabcMmYm0J0bKMyPCac5AnepZPN9cEB/4C92sa3IVAHEHs
	 vHphbmL3E4TyLRKnYEtw8pap6kXQCHT12U1dcEjPIzvvUarVgzm9dpt5JFv4Ekk8Cyq3v
	 L6pHvwacAvPFPOzOyLkpK/b3kDytC76sCfnw7/4iYX9mdcDV3tYg0OsmrGANVqvR6eXJG
	 Z4OVUgn+lpypkkOg8di9HKGjt/DTDI5Thk7HfkYvGgeT5FTz2p4TukFJlGuZjtpqCSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065309;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=qf1tKWRcVNqb+TCBJ1r/EIrYr50ZGag/X9zITX3O9/w=;
	b=zNx0JPiGshPJkLXLQgzDi5xU47ChX86ZZwz7F6wm3kxRjqng9P8mL88LUMPEzMpCxWJb
	 ky4A5e5s47iAxdVs02bhQLC3+DwY8dkPPHl573BNS2mMfD7yZmLE+2JECIGmEB6puSRav
	 b1oqhYfFIS5f1CEzrEpymJk6G8DBnSRPj2fOHs8FHsmXI/hVfTJYYjp/qqu65Wx2UHaNZ
	 Aemn8+6DlMjDOVafy3WO+B+W1BfIYfe2GWYMK/djEQrGvpkZVCskrP8t/qEnEkzYoDglg
	 2sUdN2Ie9TROMV6cJkfOTIAFzEZyQc2PfgIws3WizUS4zZvWkF1DYTs6r+OjDTivR/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="Px13W/QY";
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1590606A31A;
	Sat, 12 Dec 2026 08:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1590606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Px13W/QY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=qf
	1tKWRcVNqb+TCBJ1r/EIrYr50ZGag/X9zITX3O9/w=; b=Px13W/QYlcyFahz5+d
	DYj1antbOxtiMbDUz2v25nmOx43RaNu402is0FHSwzYDaNcV5+3nHscivx6dBtwQ
	N0+0+iJjgDgPBfDdOqGFmgNKKcM2uaWBR+VZWGz1hBps5a+rl2Q+ow1R58Udwm2m
	Jiy2UKiYH+5OUQnlIKefSPx2c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXn9JBCh1rYFCsNg--.19661S3;
	Sat, 12 Dec 2026 16:48:02 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: gadget: r8a66597-udc: guard against empty ep->queue in IRQ handlers
Date: Sat, 12 Dec 2026 16:48:01 +0800
Message-ID: <20261212084801.58866-2-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212084801.58866-1-zihengw03@163.com>
References: <20261212084801.58866-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wDXn9JBCh1rYFCsNg--.19661S3
X-Coremail-Antispam: 1Uf129KBjvJXoWxZF4rXr1DCr4xtr43CF1xXwb_yoWrAw1UpF
	WUGa98Kw4UXrWxur18Ja9rXFWakr9ayrW2krZ2yw17ZFn8X34DCw40qa4Fqr1qkrWkAr4q
	9r4jyan7Kr47JrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07bbBT5UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QK0BWsdCkJSLQAA3f

In r8a66597-udc, irq_pipe_ready(), the BEMP0 branch of
irq_pipe_empty(), the CS_IDST branch of irq_control_stage(), and
sudmac_finish() all unconditionally call get_request_from_ep(ep) (which
wraps list_entry(ep->queue.next, ...)) without checking whether
ep->queue is empty. If an interrupt fires when ep->queue is empty, this
dereferences a type-confused pointer into struct r8a66597_ep.

Use list_first_entry_or_null() in all four handlers, disabling the
corresponding ready/empty interrupt when the queue is empty (and still
invoking transfer_complete() in CS_IDST when ep->internal_ccpl is set).
In sudmac_finish(), check ep->queue and clear DSTSCLR before touching
CFIFOSEL, waiting for FRDY, or setting BCLR.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: c41442474a26 ("usb: gadget: R8A66597 peripheral controller support.")
Fixes: b8a56e17e18c ("usb: gadget: r8a66597-udc: add support for SUDMAC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- Move the empty-queue check and DSTSCLR write to the start of
  sudmac_finish() before pipe_change(), the FRDY wait loop, and BCLR
  (Sashiko-bot).
- Add Fixes tag for b8a56e17e18c (SUDMAC support) (Sashiko-bot).
- v1: https://lore.kernel.org/r/20261212040251.44470-2-zihengw03@163.com
 drivers/usb/gadget/udc/r8a66597-udc.c | 39 +++++++++++++++++++++------
 1 file changed, 31 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/udc/r8a66597-udc.c b/drivers/usb/gadget/udc/r8a66597-udc.c
index 469075b06..9be5512b1 100644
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
 
@@ -1404,6 +1421,13 @@ static void sudmac_finish(struct r8a66597 *r8a66597, struct r8a66597_ep *ep)
 	u32 len;
 	int i = 0;
 
+	req = list_first_entry_or_null(&ep->queue,
+				       struct r8a66597_request, queue);
+	if (!req) {
+		r8a66597_sudmac_write(r8a66597, CH0STCLR, DSTSCLR);
+		return;
+	}
+
 	pipenum = ep->pipenum;
 	pipe_change(r8a66597, pipenum);
 
@@ -1418,7 +1442,6 @@ static void sudmac_finish(struct r8a66597 *r8a66597, struct r8a66597_ep *ep)
 	}
 
 	r8a66597_bset(r8a66597, BCLR, ep->fifoctr);
-	req = get_request_from_ep(ep);
 
 	/* prepare parameters */
 	len = r8a66597_sudmac_read(r8a66597, CH0CBC);
-- 
2.43.0

