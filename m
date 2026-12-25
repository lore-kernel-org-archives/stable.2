Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228708;
	b=DciCGK/uYLS/1YelLgxbh9PgJqZ3zzIZxmOytmkYWxY0OcD94qbEiMnHvAHoJaP3FGED
	 QnVQ6H9kjTeE3f03S5KiZGiZUNYrygItjg7XNKS3W6/5QroZ+y0prOKotpsbmBNdiDHam
	 g4F6cmXNTDYfvgbl7kmsWV0ZjKjoxLDzAG6MRt6EJ/rvANpHOZ4+lTZ/q2gm3gdxKHfXk
	 mhQW4lcFmKXBhkNruyjx2t1q1EgEz3j9b+X116Qg/DS93Hp5GGx/p1Tl5fQXaEDR/JUia
	 lQuSLQuaSI5sMDYap34wv8o31FMGosd3cYjQyUpM0TAq0lCKjzAX6TD1SidviAeFe0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iX13pKfqME82kuB31sOz4iqUNs80g49YzUuSuIbIwCI=;
	b=o0pWa5mqXnpP1j9qXNjs8kShGVGXVPqVDUHHYeCgYRxyTjQ5FVAu2ecBVEUCu3ndqzfs
	 w5wF1vYGwxJ6leDS5r1fsL8xQqT8lkq0Kfn2r058gb1IGN4mSGVReBCvITHYJ5hYyvqrg
	 ixBL6H9QMIIWApEx+czKlImpuhoVXrtIQlg6aNCfl33gxHQ+mn5345AWW4eMlqR8ujZ2p
	 0aWwlGFKZA8bT1660S9obKxrUBv+ez5KAUp3T7M7b3dSUW00Em9TZr4GHZNpSRWoo/Isa
	 PDKhbk8yFOJFYUm94WRIdeD139Til1aXhKdhrjvzt9YBJC0ICVbwoYLHjalG5+Lgmgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnKyCGq7;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D7B606A320
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D7B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RnKyCGq7
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb7f66702fso1683379a91.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228708; x=1798833508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iX13pKfqME82kuB31sOz4iqUNs80g49YzUuSuIbIwCI=;
        b=RnKyCGq75COXyG5prR5YRH0NadCQSjjGuHpEI/k/3LVyaVf5r0Vu+rOuchwwNU0/KJ
         xU/LJjPJLfa2E4mM18cH95Nyf61jnEO/aRwoJjgbIldUHLkkLm1qEleYLSFo+Z3VKaDI
         pZ8fL8nhCdFW63hmxlH07iQxGAnayn4NKL4FBeHBhJxKfNzL3Slw2/6LfsuyUDDBqCNm
         D4c2LluJWZxKzpBLY8jXHfkcuy9A3BPhgMmRTt6ThglpyPrZ03Fu71oxh+EgwIKvHDD4
         az/caQ8U86W2z0UDgSlTVsyxKP587k3y2VY39FTOE0AGv4cXnTJPsC3M7dsetFvJokic
         g8RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228708; x=1798833508;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iX13pKfqME82kuB31sOz4iqUNs80g49YzUuSuIbIwCI=;
        b=SAOLzR2A6X3pBkYmLG8WyrKUDITCA9+dScwSq/A3/h4UYQfjiyllzThjrol2l+s604
         vgnvw5foRx8E9Bs6ZPpBJcxCEC5/8hhszewUOvJJr7vGthxH5Xi0LOgLGyOv1N9YccyL
         feg3VtFSQTpUe4jBwFSk69OrOwt7GWcVmfxec/xJmjWnXpuWTz7NpWM2rhsKZWYHNITV
         JQMpiTEhGQmiOkfO18VzOksK4BGavWM7Q7UEDQ4e6KXmdiCzix+1tvOaEsMGR4zwJVBT
         mipVAkHxcyHR2Q/lDhNjZ4obK0kpfmMCNPrNsdjBwI0+yQv5yTHPXXeJR1WoM67EGf4p
         rnyQ==
X-Forwarded-Encrypted: i=1; AL+hErGmUIEkiX0yEtnCp/Ck7b8vbRHmlD7h/rtBOMkg00VVyO6d8r3KshvaByF2vApgcILndrBI6zI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9306MkUs/88BuNL4QvC+xpmWjkECW8YMNdBO92GKzhw68g2Cf
	DsrxVmqmnq3v0nOBkMPngc6+DSrJR5oZnJ5sakNfztGHlCmALbRUYf8=
X-Gm-Gg: AZFdTZftOz4/SrhKgatl9QLQXmYgoNWb8WhVDtzJx5emOpoaJPk5/WrbDNmXYccfjtl
	ofEwexmiZh9QGZb+Nce9rimky2kToHkaXbR83VXe2WHmeKQ7uQcne4UP30GUJL+j+56NBXF7Q12
	xj+mGWde2agizb4lDZaM2O3SZy26RORfm+w7lPBzaSNrLyZjz0CMFiun9bhNq2XHpsdu0lfV2eh
	QxTKod7Jm9JKNyi/ETDy/AqLTgR6GOymH7924zZ7VhgP8E7nO7Sxy1cZIP723dfkb4Gac5GLCdE
	NES2/mxQ7WtoSwWKiLAghGCRS3wnTm91U6kfhwV1kYieC+UwjQt9fpGtFOnysBL8t7winjpOX+t
	LlOvfT53XoQU5G7kIPUAoObxvNXmd18+YhQmJS2QakFSUUVEoBPXBiSijt0KwEyt0GCNn42FdKH
	nKkfUJjk81x7fs4qR0edFYBkAqP2C1jJtyHsKF2UX4k5HGtxcCXSPUsCcqgZCvCtyjecEfL42Kb
	369m3/Q5aR2YrW968RwDMsjQRXLcP5ig9uW1tEfVYzFsvvjjEIgQDJNX+8BOgMEARzaItyp0nCj
	CJyN6r4j6/8DxfqTSpU8jj4M1BAR1FQ6TSRu9VgROkgSpb/6Q77Xfc1zpCQFXwuYYtML8PZLr3i
	TmCFtG37Qpk4Ht6jVgDCJx+q8Q/QI+5A=
X-Received: by 2002:a17:90b:58cc:b0:3bb:fd77:b9ee with SMTP id 98e67ed59e1d1-3bbfd77bd64mr5829934a91.45.1798228707920;
        Fri, 25 Dec 2026 11:58:27 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6f38fab0sm29160058a91.1.2026.12.25.11.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:27 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.9063-4-zeroxjacks@gmail.com>
In-Reply-To: <1798228699.3530-1-zeroxjacks@gmail.com>
References: <1798224336.9820-1-zeroxjacks@gmail.com> <1798228699.3530-1-zeroxjacks@gmail.com>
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

Note for review: the receive side is where the runtime evidence is.  With
usblp on the host side and the gadget bound, a priming O_NONBLOCK read on
/dev/g_printer0 returns -EAGAIN, which is needed because setup_rx_reqs()
only runs from printer_read() and printer_poll(); the host then writes 256
bytes, and the gadget reads 64 of them, which leaves current_rx_req set
with data still pending.  Unbinding the UDC frees that request in
printer_func_unbind().  Rebinding and reading again, on a kernel without
the series, gives a KASAN slab-use-after-free in _copy_to_user() called
from printer_read(), with the object allocated in printer_func_bind() and
freed in printer_func_unbind().  With the series the same sequence is
clean and the read returns -EAGAIN.

That run had all four patches applied, not this one on its own, because
this patch depends on the unbind rewrite in patch 1.  It is the only patch
that touches current_rx_req, current_rx_bytes and current_rx_buf, so the
result is attributable to it, but the run does not isolate it.


diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index cad7b8c..f8735eb 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1487,7 +1487,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1527,6 +1527,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1534,8 +1538,8 @@ static void printer_func_unbind(struct usb_configuration *c,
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


