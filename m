Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797048189;
	b=4+fPrwmwfSKTWKuI1HMlyCeb5dDtMwnbwyNdSe+Tjpd/RmTN9sNGpxsplYhnjtFxEymn
	 JoHJB/Xe+4cMrQ5dHMEGpFl6WVtOD5IRIPawwFKTm62B6cMV1wHT5IFN4pRSJBbKWTBm/
	 B8AsUjejDffEWMqL3OPyuZk+3niJJawvHtViDfj0JcJ1Q01o4+H47bGD3v5v+q/R1VfKm
	 EzE/LwE6cROyT2Hcav54HaQ2taSbHeLd+f3O8Gu8Ptonx9kUo3JQzabAEo2JNdUfGXYw3
	 AYALmMkbV4xlcBkVmgqEDhufQrqdZS1DbaIdXF7yAChmdXjHc1AHQInltkcX62GCo0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797048189;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=k6+LyoNALKAtWpvU3IRqF664hmXl1zUIYC50VeKuGzU=;
	b=pPgeJqTT1G4nvnPTbLYQGGZYpqgS4gY6O559TQXuIkECfQQPhFYw9btFEAyidJHJKqWO
	 oZbLys3fziYEBz0ihGq+lE9zWOR7vLyOGV34kqsEJ3Isqu1wL3wv5gztSswDC2CNW03oz
	 8r/JHdznejqqr/yQyRXYChNWf6pNjm1JFA18QBrBoytFjeC3+nnX88ZR1/oKNw9QYNIoo
	 tTGw73ljFITMiiFk4+DsVlvL2MN9dinXhOsbBm+nv9mdIpNrQPfxcQ9VMQdTDdLoR2mWc
	 Z2fY2CXPMCh7TiI4KTzTbzPUxSB22hnD2iXPDFXwW5+PNBi0QYoRura5uV5pRSEXbLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n1f00qO9;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CC0606A31A;
	Sat, 12 Dec 2026 04:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81CC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=n1f00qO9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k6
	+LyoNALKAtWpvU3IRqF664hmXl1zUIYC50VeKuGzU=; b=n1f00qO9HbqgALpGh6
	0Z/oIc5qnoYB6Yi3fW9iq+obXqvnEp3VpasWZdPBqIsM+zxgP8AW4yozg5pxguSV
	/gQvuAvtAEpw5vF24ZweUI6z7yzAALPkWd0s9rXEkMVQ2VqxyOpPV1tpeiOec4xG
	hlitrWm4mC4cF1ZTg63xoKJbA=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgAX6nJrxxxrKNN6LQ--.5353S2;
	Sat, 12 Dec 2026 12:02:52 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: m66592-udc: guard against empty ep->queue in IRQ handlers
Date: Sat, 12 Dec 2026 12:02:50 +0800
Message-ID: <20261212040251.44470-1-zihengw03@163.com>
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
X-CM-TRANSID:PygvCgAX6nJrxxxrKNN6LQ--.5353S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFWDtF1DGFWUXr1ktr17trb_yoW5ZF1xpF
	WrGa90kw18tr4xuryDKF17X3WavFs7Jry2kw1Sy3W3Cr43twn5uFWjqa45Z34fAFZ7GrZF
	qrs8tF4vkr4xWFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jKUDJUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gzuP2scx2zLcAAA3U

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

