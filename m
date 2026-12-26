Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247465;
	b=AuzPMEn/m8J6BfcdD/H4H9DlegdVY8/v2xUxgjrkCSLROTn5BcLMe2bAhcGoy6Gi/1md
	 kzwqBYCsIwZIEC570EInCbPcW8iNa82ZHxSeLsE5dM3pnqHu3fFUkivFTjJLtKvBDXvrv
	 yJmjhLSito1z9QJtd3pI4hVECZ2bkywj1uTzLGE9bl65p8QWohGk4kzE+VcCY011FHlrY
	 CI+DGvyDEv7IosjxtQFh/2tTv35YFh+66Pc4QXmKFVe2rvcBssij5JdqvF+dFUSc0eAG+
	 jTFZZ5nORtZSmt2Pie6ouHeU6cmMj/BmS6vc4DtZuhvQgV1wU/Vhu1klgY8Y5o+p/IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
	b=f1NoMpxyScVi1evkC++yotCivaj9WmFaQe/Y2pw/VJNQJUb78L+1/dvAGDqtPrCePH/O
	 lnxi3bAsZppjfibp+ckKPb1StTDiTSHysaOYfMDV9sVtL6vm56UbXWDAAwcynel2jeQce
	 ZidhGH18DL90Pv9ahyNK+b7n4ubsPaVAhoBKvfzn3LPY/cdOWFqnGFzmmLhh6Sm3TSz/1
	 qdsnwGHVxSDYkMXqGE7L02ms/il1VONwhIv8XP2bLRDTkwqUs28Cy+rfUazfvYJ8CaXxK
	 Ess+uJcDEvBVWuPuSa5Z1PU29HCmfbQ31cXmUUsigTsA31Kl8tQZg1WTv02Gze1zs+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecyXiypy;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F665606A327
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:11:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F665606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ecyXiypy
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso4117983c88.0
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247463; x=1798852263; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
        b=ecyXiypyHBEZqwS0aRB5MvjVoCj/m1MqayMHLwDQSvxeSb+MMSDLrCNEq0umYSoejs
         qzCXrlP50Xj58j8/C/06BG9tFBtWgMT3Ru9qOUOmQ9DffmI6EDIXxQytdKNPKv5hDe2J
         uFGZdFU9NZMRnZbq8Pnc3fhAiHMTAoieIElAZiYMXEWDxsRREwyDI6VkUGaPeWqSQiOL
         mwcU7VbZvQ7goxr1Rso2xQZoVCoU6B0yBXYH25vI/xAWgNiaPK0VMe3dEWBAGB6vM/2k
         xZdS599uPp/G8xoVgpRuJNXBdkkT0zOwPsGDCz7vC02bnU9hvf1nQyj2JfctlRnMQrqT
         NeZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247463; x=1798852263;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aT2myUavfRg0bfujuzjEi+jGxVly5+DSkcvLddbx9OM=;
        b=vT85Al3foLnwBSSqHah0Qj9fOKATtiMVyEyMAfhJX2XQ7J+jkx23/vZHucO20Q5h9x
         XuZlnEOtTPM/HSRR2IUkVei473p5TQuS7gZh2Z2QnQr3gJG0AJkDj+roxF2gw355xw9T
         U+DjTjM5UrcrmouDLTqJ1+LhEacMyplEwU6o4fvermgIYcWJeFhH1aAgYm2OdyB/v2ys
         dflX9ufsCBKHOcCGLLj3qjF+gWmV0PGwD56LruxN8+XZM4T1sGXcdVaYojlz4YnkNWpm
         xgxMN7Y1eR0bEUvKLa4GK/Ts1CxGJmqFT1qRtS18vAoiNrFQu367MmN0KHEpUoNIp2Rg
         9P+A==
X-Forwarded-Encrypted: i=1; AL+hErHVsOxs6wEmfkCTWgEBodMu+MYlLBJMw2McfIIzicLfy2AaAtMEz64hWSERhfElzAO/itdshy0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTTEwokqRm6h7gG9vBmqSqFgHtw1LYLdAs0J1z/u1NFrwn2Gl+
	nIzXjbIT2Zv5jNO8nDkQ8ZoYVm49Ptqvl8OxQHwX4zN4CrnmXVQlSoI=
X-Gm-Gg: AZFdTZdscXV9/cIeW+FHMRh75yekrjWoM3CH11Zwf5lIzgxPl6co2i5gi15Dpx1j9dJ
	JohNGPqsP8jdNNBB3fBd5zEcDjYqWU/q+Kbg9vyVIcbpJ1VI5nm9p/hl9FCzD5EESatiOyyBxqU
	e0Mdr0vQ1a9hc8vvqLThddKUGMtCW/bwtCfO8UYObLt/9rfvGjmOmiYvDUS29mibabvdddVO215
	q/h6DJZvRongrm0ze3R/+JHKpzl73SuN9KQdGWZjWBZRAD2scKyacBKG7N7DAjO8MacxmJpgrVT
	GRajLBBCtlBmzxvLj4h/Q1qgQ+kTlaCVu8jHsrJkbLE6FvrvLASu7jMo1d4NqZFzoREvet7QxUn
	c2IENd1vx5hghYZRUdcH40HysR/gkSyUxGG5ynqSfNQsuQB9qNlfnFFUuxGJBCpGQa1rS7bElM1
	5Jkh89+44VTSMHCdZ/5lqoEeFGIc2RFHByrOQYpJ7xW+PfXDG7DWH43zbkplLnHZeJCbShNKcwl
	qkcJsmEsDBWe9Booy68KKvAinB8tkLBqJnjOVBEBD9MZohpSIwcuJuKAeowt5fqbmKkafd++o68
	dQmycG5IjTu0KPE35Q46Y7561KvFtoiDYkwYrpxVWVkTLw==
X-Received: by 2002:a05:7300:80c2:b0:38d:1580:d24c with SMTP id 5a478bee46e88-38d15813734mr13024338eec.21.1798247463350;
        Fri, 25 Dec 2026 17:11:03 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm12691753eec.9.2026.12.25.17.11.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:11:03 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.5810-4-zeroxjacks@gmail.com>
In-Reply-To: <1798247453.2630-1-zeroxjacks@gmail.com>
References: <1798247453.2630-1-zeroxjacks@gmail.com>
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
index 37f463f..defcff3 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1510,7 +1510,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1560,6 +1560,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1567,8 +1571,8 @@ static void printer_func_unbind(struct usb_configuration *c,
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


