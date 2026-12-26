Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246588;
	b=xonU+n12oye0xd0+M0wGMsEICxtpT8X1nohTGB0sCnJZRzHa9nxbhMMvY9tqCofYv6YX
	 cC1Cz5WMB76Yn2oBSgqr9Zaf/f3ExI5gQ3jOtAXq3QBT4YuzeGQdg2qbYJVqdp7QAxUEV
	 9fLUcZacBQ4C3x0slLw+pXQDFaXSsQdfebRI2v2OK8Lfngoug4eGf3fnS42gkhppBKFnf
	 Sad3ZOvRAR7XCYJCbah3ApnP+t/E5VckRGkMtZ+/lwzjjc9vMEBQ2QhLmBsrlF7U1kffd
	 uGw6kFTvwtCDquPidtBXDucQ3aj7Knaxguh4+dEJ4qFsrRdCU2Uel1JvgZUBqGXKPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Iz+swfz5sRzVZ7MGdaaeqX+ugUESehWXN+magcMcuD8=;
	b=XJHfj3BZ8ErRE/Ujc9iSDKoJKftjygsrEaipjZf7JIaONuvGi5VBhWPbYq4dr1zt7bj1
	 fbFMo6/vSTs/1GBwIdTHPCol21Q6FLCo9aPaz1OQ3xNsIY+yKaL4vejLSxe3QVRYDxSUn
	 19Ib656Htsu9rpO2GZdQ4yOZ0BxeTaeTeOzD+sYoitynBzP6k8ykkYfCjaKchrMtfhITD
	 Obt5Gj1QFhe+rrIjk1Iatz2OEmMJI42bLGOo8AseRgDrMdhwFD0W/FpuFFrLCrv15ck0M
	 YwYCCLh37O4D2ry+2qgMFFlq7xc/3MxKSpTOb6oEkzE4AVqJYDDW4U9LUPeYQfpp29A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n44NRSIq;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1BA606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n44NRSIq
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-15ea896ddc8so4484026c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:56:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246587; x=1798851387; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Iz+swfz5sRzVZ7MGdaaeqX+ugUESehWXN+magcMcuD8=;
        b=n44NRSIqoeTANbPRXoMMLyNf8iVH4TgUIHobw1ylgc1YIGmNESxIqrHcOlD+ew/KwX
         ER1KdVbtr29pZ1z5d/F5o7oiBR+GWqiFjv+orHL71IDWSKy3kv7p8P7iW5JUWZlP/LfL
         h4FNKmVI/KZOqEMy5+gzKI6/WheQR8mcVse1n9ILMEJwL3igvTM+ze3zWdVm8AfjKq5t
         F1SilqO8r3/jETnzyFozrtC3S/80s9tYXfwpMd9aUkPXPMQ+wjZCPbfnoKiWJ/r/3hfF
         kfcZh0ejomK13Ee3QEF9HNmenTVX5xuZ5hQLKMpzj8INAjgs9BorkIlirQPRKgx5YYxv
         jtMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246587; x=1798851387;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iz+swfz5sRzVZ7MGdaaeqX+ugUESehWXN+magcMcuD8=;
        b=0GTTA2vTXI6t3PU6vFIoWCX+6HM9WqM5iqLVAuN4b/IMW46JMam4dX+44/d+ui7n9k
         tRSQGRm7vvWv7USMsYLyVGBaMyz0zUezO9Z2guQMFdOCcNLW9j52C8qP1DKzZGpRdcWc
         Jwx7Xdqj4EIA3NgXciYfHL3ajIsDNTZVJl1nDl7KA3M/Sja+4F/qzl5Jd+TOPl/oW4gP
         vKMnCrZvuywAo6GfGmX/jNg9/hYzYbWRGfwIETP/W1IrfopY5pg5BT+zdJOn7Eq0rVZJ
         tplv+7yj82Z7CXRhFmJMNzeBu54I5tKFIAMBYWDPQelcrAf8dT2gcUuiEhr2FjyEOr1E
         JP/g==
X-Forwarded-Encrypted: i=1; AL+hErHpvfQFNJSCkIM/Lu2Yke5jywHokvhJEHpY87WdfOfeuJqaPJVv/QDYzvnJm7BUgQe1DLh0IMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFmVWKiSVmc8gtUkPm/JdsS9MeD+YC24OmPcCxPvApun/rXEAdq
	TA7xx/2M+QbwWyN235IQj45Tklm/t2dVYCPvmzuyqjLQvQvL5B7WWT4=
X-Gm-Gg: AZFdTZdBZ9Fa2d+x1pSz++TvfjgJAsB5f65xHM1rYpTwY7ID9QVY6p9aKTz7VEw5+t7
	1e+9MUvXa5DxuKJoCo+/d+F9WAUd42BCfvUzTQMJMBuyfbo8jc+gGvDY6/G6chB8xiUIePNfFor
	GNjF2qvLVuPacoN5BvAGjkBjR82H8KetJMBpjTCdrpewqy7qgCwiqc4v/OdRVGuVvh/fze/jSR0
	oVV1zFGBQ4wOaq58NZH8UlzYF8AWuZ7OjosQz+RR6uFeB66k3JoiXuYBH0Xnwxbp/8zNhiqUDXZ
	tpJHUEtj261qlz4g0YNcNFEoiyljFfEPAuukoNrQU7D345Bgw2piz8L1XY31mPIsC3MuRJ5bW3s
	ygk1Gr7U59d9e+pmXP7CO55HNvT2u0E/Q3+C8jkOo1msd2WQMtHb4+oWbM3rGqM7SkYOFHUyeZG
	p1PWeTvblmHFhsuNfbKL2dNnFoKBQycbUzqMZR/apKJ0+PeuSYN13YWvgdgxlE6WXu/RSFBMF55
	8IxHLWwUMSpw10zU59LC8UPK7Iwf85rwhmieZgZdH68MsTQV8W/hP27ANrcQGGjDzUj48ILTVDJ
	BmY3wNvkyOZ/nSilJnJFqKdQYxhJp/9KnyEWNYS4+GdE0Q==
X-Received: by 2002:a05:701a:cbdd:20b0:1b7:7637:2511 with SMTP id a92af1059eb24-1c9b731b75cmr12038214c88.13.1798246586516;
        Fri, 25 Dec 2026 16:56:26 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm65076235c88.0.2026.12.25.16.56.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:26 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.4510-4-zeroxjacks@gmail.com>
In-Reply-To: <1798246576.2665-1-zeroxjacks@gmail.com>
References: <1798246576.2665-1-zeroxjacks@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

printer_func_unbind() frees dev->current_rx_req but leaves the pointer,
dev->current_rx_bytes and dev->current_rx_buf in the printer_dev, and
configfs keeps that structure across an unbind for the next bind.  A
read that stops with data left in the buffer, on a short copy or at the
end of the loop, leaves all three set, so the first read after a rebind
takes the freed request and the stale count, finds data that no longer
exists, and copies to userspace from the freed buffer before adding the
freed request to rx_reqs.

Clear all three where the request is freed, under dev->lock as
printer_read() reads them.

The three fields and the free that does not clear them came in with the
driver itself, and moved into this file unchanged when the function was
factored out.

Fixes: 25a010c8c1a5 ("USB: add Printer Gadget Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

Note for review: the receive side is where the use-after-free is shown.
With usblp on the host side and the gadget bound, a priming O_NONBLOCK
read on /dev/g_printer0 returns -EAGAIN, which is needed because
setup_rx_reqs() only runs from printer_read() and printer_poll(); the
host then writes 256 bytes, and the gadget reads 64 of them, which leaves
current_rx_req set with data still pending.  Unbinding the UDC frees that
request in printer_func_unbind().  Rebinding and reading again, on the
same kernel without the series, gives a KASAN slab-use-after-free in
_copy_to_user() from printer_read+0x387, with the object allocated by
printer_req_alloc() from printer_func_bind() and freed by kfree() from
printer_func_unbind().  With the series the same sequence is clean, with
no KASAN, no BUG and no WARNING, and the read after the rebind returns
-EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index f24b132..b0f4a0b 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1500,7 +1500,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1550,6 +1550,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1557,8 +1561,8 @@ static void printer_func_unbind(struct usb_configuration *c,
 		printer_req_free(dev->in_ep, req);
 	}
 
-	if (dev->current_rx_req != NULL)
-		printer_req_free(dev->out_ep, dev->current_rx_req);
+	if (cur)
+		printer_req_free(dev->out_ep, cur);
 
 	list_for_each_entry_safe(req, next, &rx_reqs, list) {
 		list_del(&req->list);
-- 
2.34.1


