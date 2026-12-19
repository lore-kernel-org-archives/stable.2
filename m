Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676130;
	b=MHMmeATTORGqr6zQ6HUfzmlaWY7gQXHvxCE0kWFHoETjhBZ8IwrOTAdY3fJP5xNXoM3m
	 cwWBJN6pti/SoBbK9yTIyzW3mj9hDeibwMyJDlSYksdXM8737+EaPRyD/LnDdZMLIZtbW
	 q6RfFBoI/+7vwUdJziTBH0ckPzaDGp//ZOGyD0blXPxhQetiitVkwj+YuFu/yX/KU5Mg0
	 eZKhzHnaXo9jG8l6Fct8ozDdcVY7F+TXbkw1vjtkiE4zgk1JFaqfcH6x4SPehHeA5Y1yh
	 oe3Y/LgMTJtO8R2ZM/6sO324HKYjk0f0CVaQbELUwnGlVFnBwpNJQmy/imsiS+29PJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676130;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=yyy8ZBuJ2MmIqqxPLY9+88IdbZeVmoZS/1kqqu8/GCg=;
	b=GM5bxRP6P80J6/Ct0sG3CS+qi1eO6n5bjl1gd00oz24bdFZN6k5rZMgTyhOplkCusxmh
	 QryVFIUpTQA6v7PMtjwbQjpjAsOh7mAEaMCxVtq60KTT+9pqbSQcpH07g03TjQrNCO7L9
	 8z5N6eayYRv4bS6G78Y7R+gu4V3/iW2kiraBNCA1srg4ijMFDE1bcD8GvrmYVoWP9ax+I
	 wrpkd7Ua/KyhNZy8swVTYTH3J2FGkXL9QYcgSP81vNEUftQPV1Y6eceG1DykNSfKe90C7
	 jgAgP/QeEz0jKshj7znadIyvFHmtC8Tba3T8Hy/0BKePD1rePKvs3X0+/+uHs+7zfUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3zjsS+P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 864E9606A32F;
	Sat, 19 Dec 2026 10:28:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M3zjsS+P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C8301F000D9;
	Sat, 19 Dec 2026 10:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797676130;
	bh=yyy8ZBuJ2MmIqqxPLY9+88IdbZeVmoZS/1kqqu8/GCg=;
	h=From:Date:Subject:To:Cc;
	b=M3zjsS+PoH+cq7MbfahBAs9AocSMKrECtcYop7ta9lBvIFVIY0Qbq2/TIXV5B7gVK
	 gcx7edSqX/GDhcw5jDnopTpyuryblEyooZT5Y5PSrp2VJhOEK3MPHR3+zOBwL69RPx
	 LMbtNXP9Qoq66/hFotE61CMN9UgryHfCNVQ9rAVMn0TYYJLIQ+I3yfVk4UUiEIEd2S
	 N6RZbjx4qCo1mDuRgzUweqiBLb7+/S6P7Xlr4kA97VsZ/E4nsetfVH+27O/IbbZzQo
	 Xv1vCecMo0ZPGShkKAmi4F0C2v6xqn+5N7uVpYxxmOuPOW/iSiyqmkJcl/Y9+daLQe
	 4QBArCbSM0f7g==
From: Joshua Crofts <crofts@kernel.org>
Date: Sat, 19 Dec 2026 11:28:01 +0100
Subject: [PATCH] usb: gadget: f_printer: clear current_rx_req on unbind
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
Message-Id: <20261219-gadget-printer-double-free-v1-1-2c32a4311815@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MUQrCMAwG4KuEPC9gUxDsVcSHdf1bA9KNdIowd
 nfB7wDfwQNuGJzoYMfHhq2dE4WJeHnOvUGscCLWi16Dhpu0uTTssrn1HS5lfecXpDogedGiMUe
 tIfJEvDmqff/5/XGePwTMS+xsAAAA
X-Change-ID: 20261219-gadget-printer-double-free-bc2d23b32f13
To: Neill Kapron <nkapron@google.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Felipe Balbi <balbi@ti.com>, Andrzej Pietrasiewicz <andrzej.p@samsung.com>
Cc: linux-usb@vger.kernel.org, stable@vger.kernel.org, 
 Joshua Crofts <crofts@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797676128; l=2088;
 i=crofts@kernel.org; s=20261015; h=from:subject:message-id;
 bh=2XopYIlF2ZEhmEKK9qFWRAgNI34M+pMZhFheOc2zUIk=;
 b=OV+ZTwec704BD3FpfOl9Gh48q4K/8wWbLoqDbEkkeqhCJTc8bV12uT9czYSk2z5qy/0GW4MQS
 QEo5Yw3FAVmCI/OnnuMvWqoErCylDSguAZLB8slyqZNLpTS0cPgfEj6
X-Developer-Key: i=crofts@kernel.org; a=ed25519;
 pk=RTDOoVwgeL4oFdASj9U+cxJuIjXuXk73zkjnGOJKbEo=

When a partial read() on the printer gadget character device leaves
unread data in an RX request, printer_read() saves dev->current_rx_req,
dev->current_rx_bytes, and dev->current_rx_buf on struct printer_dev.

In printer_func_unbind(), dev->current_rx_req is freed via
printer_req_free(), but dev->current_rx_req, dev->current_rx_bytes and
dev->current_rx_buf are not cleared. Because ConfigFS reuses the same
struct usb_function across UDC unbind and rebind cycles, those fields
remain dangling after rebind:

- A subsequent unbind frees dev->current_rx_req and its buffer again,
  causing a double-free.
- A subsequent printer_read() or printer_soft_reset() accesses the freed
  buffer and re-adds the freed usb_request to dev->rx_reqs, causing a
  use-after-free.

Clear dev->current_rx_req, dev->current_rx_bytes and dev->current_fx_buf
after freeing dev->current_rx_req in printer_func_unbind(), matching
printer_soft_reset().

Fixes: b26394bd567e ("usb: gadget: f_printer: convert to new function interface with backward compatibility")
Cc: stable@vger.kernel.org
Signed-off-by: Joshua Crofts <crofts@kernel.org>
---
 drivers/usb/gadget/function/f_printer.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 10eeeedb8bcb..7cf4ddda37d1 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1468,8 +1468,12 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
+	if (dev->current_rx_req != NULL) {
 		printer_req_free(dev->out_ep, dev->current_rx_req);
+		dev->current_rx_req = NULL;
+	}
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 
 	while (!list_empty(&dev->rx_reqs)) {
 		req = container_of(dev->rx_reqs.next,

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261219-gadget-printer-double-free-bc2d23b32f13

Best regards,
-- 
Joshua Crofts

