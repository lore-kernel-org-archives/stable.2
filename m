Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065320;
	b=4q5usS5kRWKQxPAOR3UJkWr2KfCmqE/x+5uC8gb8NETnlGZ2EbK/rle5WsiiP+vFTTjX
	 dpV5IYqnpny/Vz44xTAN5BBkn06NTgPckod/oaXZqnQrk0w0LuQSDZGgNIj9k5UU/q8Cx
	 Z5u8vigRUOzGgybt85JEQaWoykUW3mY7rvJyfiFqW/35kj/i1ZhrNDYEaxI+LhjcOTdLl
	 KtR/atLCB8I47z8GCKxDhPqaOnkdF2WJxSMGj3gX+xUL/1S5hjkVLy40pui8N5vWtP+LR
	 JV4G4DHsgL14qzkh9OoSM//xCB/2bPLMowngNx1vqIKRQlkZt1n/o0vsGttu+J22AOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065320;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Leecq4Js8EIDVlrAVTaBZiZlF9d8dZCQTlscSP70JT0=;
	b=Q/+htvF+GEaMXth3xASZT22R58soaf5hEyDr//LscQpNE7taVXJLJpuEYmqnTJ5/iuIw
	 FEySHOYyv8y+TOkkl8ISDmN82BMSRNco7kov3WlfasiVs6RJ7ZdnWFEI2gUKl3d2E7m8Y
	 e4tmjaHV5sUAr4nWk6EGKo9eWYE1aphxMdmPWMha39hNyomdxbBEnfyJwwM1pVp0nXhds
	 lpF+qGzYNpe6XhF98aVItaZ9HOWJo/zsMzYvn58K8C4BTQUp5tik3wsqQy+l2segeCihK
	 lg36e8VhnjfkG32qJRQqXVuUGCVK6+AVRHoidj12vppAJNNALUmm9ESC7JLh0k35r9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iIiCUJcv;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EFEB606A31D;
	Sat, 12 Dec 2026 08:48:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EFEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iIiCUJcv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Le
	ecq4Js8EIDVlrAVTaBZiZlF9d8dZCQTlscSP70JT0=; b=iIiCUJcvJjif9P0bGJ
	+LU2rWC5ROeWcWMzqgAbHRXUXuW4WNRbOZXntJbMIS0v0hajL5lYTGZbPjHUlzMY
	Gz6Pl2hHG5rEcTjC9qVylA92CZAed17E7MmQZZSQyL98xE2wp0lk8IN2KyXylifY
	3c2k5hKTV18bbcpLNbFarOn1c=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g1-1 (Coremail) with SMTP id _____wDXn9JBCh1rYFCsNg--.19661S2;
	Sat, 12 Dec 2026 16:48:02 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] usb: gadget: m66592-udc: guard against empty ep->queue in IRQ handlers
Date: Sat, 12 Dec 2026 16:48:00 +0800
Message-ID: <20261212084801.58866-1-zihengw03@163.com>
X-Mailer: git-send-email 2.43.0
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
X-CM-TRANSID:_____wDXn9JBCh1rYFCsNg--.19661S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWDtF1DGFWUXr1ktr17trb_yoW5uw13pF
	WrGa98Cw18tr4xuryDKF17X3WavFs3Ary2k34Sy3W3Cr43twn5uFWjva45Z34rAFZ7GrZF
	qrs8tF4vkr4xWFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jC7KsUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gK0BWsdCkJPMQAA3d

In m66592-udc, irq_pipe_ready(), the M66592_BEMP0 branch of
irq_pipe_empty(), and the M66592_CS_IDST branch of irq_control_stage()
all unconditionally call list_entry(ep->queue.next, ...) without
checking whether ep->queue is empty. If an interrupt fires after the
queue has been drained or dequeued, list_entry() produces a
type-confused pointer into struct m66592_ep.

Use list_first_entry_or_null() in all three handlers, disabling the
corresponding ready/empty interrupt when the queue is empty (and still
invoking transfer_complete() in M66592_CS_IDST when ep->internal_ccpl
is set).

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 4cf2503c6801 ("USB: m66592-udc: peripheral controller driver for M66592")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
Changes in v2:
- No code changes; resent with the updated r8a66597-udc counterpart.
- v1: https://lore.kernel.org/r/20261212040251.44470-1-zihengw03@163.com
 drivers/usb/gadget/udc/m66592-udc.c | 32 +++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/drivers/usb/gadget/udc/m66592-udc.c b/drivers/usb/gadget/udc/m66592-udc.c
index d77c11c4e..87102da31 100644
--- a/drivers/usb/gadget/udc/m66592-udc.c
+++ b/drivers/usb/gadget/udc/m66592-udc.c
@@ -904,16 +904,25 @@ static void irq_pipe_ready(struct m66592 *m66592, u16 status, u16 enb)
 				M66592_CFIFOSEL);
 
 		ep = &m66592->ep[0];
-		req = list_entry(ep->queue.next, struct m66592_request, queue);
-		irq_packet_read(ep, req);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct m66592_request, queue);
+		if (req)
+			irq_packet_read(ep, req);
+		else
+			disable_irq_ready(m66592, 0);
 	} else {
 		for (pipenum = 1; pipenum < M66592_MAX_NUM_PIPE; pipenum++) {
 			check = 1 << pipenum;
 			if ((status & check) && (enb & check)) {
 				m66592_write(m66592, ~check, M66592_BRDYSTS);
 				ep = m66592->pipenum2ep[pipenum];
-				req = list_entry(ep->queue.next,
-						 struct m66592_request, queue);
+				req = list_first_entry_or_null(&ep->queue,
+							       struct m66592_request,
+							       queue);
+				if (!req) {
+					disable_irq_ready(m66592, pipenum);
+					continue;
+				}
 				if (ep->ep.desc->bEndpointAddress & USB_DIR_IN)
 					irq_packet_write(ep, req);
 				else
@@ -935,8 +944,12 @@ static void irq_pipe_empty(struct m66592 *m66592, u16 status, u16 enb)
 		m66592_write(m66592, ~M66592_BEMP0, M66592_BEMPSTS);
 
 		ep = &m66592->ep[0];
-		req = list_entry(ep->queue.next, struct m66592_request, queue);
-		irq_ep0_write(ep, req);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct m66592_request, queue);
+		if (req)
+			irq_ep0_write(ep, req);
+		else
+			disable_irq_empty(m66592, 0);
 	} else {
 		for (pipenum = 1; pipenum < M66592_MAX_NUM_PIPE; pipenum++) {
 			check = 1 << pipenum;
@@ -1165,9 +1178,12 @@ __acquires(m66592->lock)
 	case M66592_CS_IDST: {
 		struct m66592_ep *ep;
 		struct m66592_request *req;
+
 		ep = &m66592->ep[0];
-		req = list_entry(ep->queue.next, struct m66592_request, queue);
-		transfer_complete(ep, req, 0);
+		req = list_first_entry_or_null(&ep->queue,
+					       struct m66592_request, queue);
+		if (req || ep->internal_ccpl)
+			transfer_complete(ep, req, 0);
 		}
 		break;
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

