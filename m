Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798284056;
	b=KG4aZw+m7f8MbasNuKUTS9UidZe55+pNHm//Qt5HpHw/NOOICZJ8QfvPCB30DqTtW21U
	 2E5PtebHXQ7rXSrP0yNlQ+tPOUYMTdvNil/UT3LnZ0xs9jlI5xbcCp0ghMxyxjaevx2kW
	 vw/1Tu0fDhqWYAAZ5oD8AmFA/KeY0UTBJg+FUP6mOS+IBgYNGj28FKRjtPeMkcJwLLEje
	 KTzciEEvVpspllPndYl11Zucrh2wDuItY1COd2s3F/ygmNvAwH7K1xjP6tWaD5rIXFIVd
	 j3mxkwiGyI+LYqjyJiOx/NftVaYZZIuvl4WAo6u1F72JfcNevOhp9zHJnoI2V9SlUKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798284056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
	b=XonLZAx79142r29ubO6ZP3iLmsBFOd+q33j++HCpaJvh8jVs6f1danh2znlhvBBkw3u8
	 duqp7NixcS843Y+sP6VlkujOpr9z5wMhTHCpxpUvVcWUmKbbSMKJBnY1XYt3NWdXrJYHU
	 ycw2C4jCQm5Wzo7QbVEN5Li4sXBNxq2C3f+M2F8HznE61FBpIZMvxikbQHaG6K8TnyJPI
	 jWxeumRr9yvHaQui7t/1HCOZm10YCeqb8lLdaFrJFZu+2cMcgrim6VQQTLkF4eqrP5Zsg
	 /ii0xaf8KhDkIhA3dAHuGPZdvDIyQSMZVqpjSY4v/9nXhVhgRKCCvMS5cXWlo7oZ1Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7Aaaspx;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF16606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 11:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BF16606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7Aaaspx
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3828812c88.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 03:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798284055; x=1798888855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
        b=G7AaaspxlOjbY3E6Na0CPtQ0NuAGhJFxxrToc1wH4iPi6n/dznDZBqlC2MF//T0C1n
         40G6C0/t9qChqXtqNCU4YrRsW0WypLLq1gzdAgdBXkNkqCL79ghMkBRVz2ZvDI9ErGPR
         WiiCW/hvy7ofg/QaSFdlw2wTMRyCQ00Yn69o9kRSroHAHBpS5pfKmWxEyap+t09SVSmG
         FLl/2P4V01uwdFi24abdfQC2GSqDI/DhawPb5gYJH/0DaQyG6pUegWFWpOgLJpYq6j28
         E42soKjZYr1vQrsmV0v93H+UtoLx8kW3V1DAqHhEPN3waFPo4Q7krkMe4fap1Bv5ljo8
         hzJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798284055; x=1798888855;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tfjw6jQfg4kRJ8SsjErclRF3tFkAJRWS7oDKbYjKBhA=;
        b=lltJazCZAZudad8RjQ6KQ7+eXuVuizA7O64SpRX4fhW5vEC+IS5uel8omtjrNvQl+7
         iDvC+STYTEwzX/Wu+Rg3CMOiDhr5ic/Oah2h8x0bJYDx6ZBH+F4Pa9O0JUdbAc14qMQe
         WHB+zs9M9iQX1AVe1du2thkZLw0nq74U8fKzAds1pZuizomR/9osfne6Wj4Cd+RZHqlC
         yEAfmDdKJs2qoh096wl9QjAd2JJlZ9Kzw7zUFn/mRWlYZErB4m3fO0u7giwInNDdmlXA
         dxSp1t1+SGWfxabqd+jjV64Q138dyMPyVzMvVW4gh0ur2maoX+T1fVfraM9SBJI0jytW
         5Fyg==
X-Forwarded-Encrypted: i=1; AL+hErHzAbqNXavQacnIAzrnRHoL18vFEaDNu7NeUCPCsdrz4Wq3B0O2iPTLUjvhZdy6fMim0WXIS5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7jZbbCACbQawjxjSg2Y0dY3OWzEiNCveECLT1MQitKWgzDdtu
	+TE1ZMOCZlW9FZV12PIwzFPGhKt96i1e4vReKLhuqsH5jF3Woj2oQs4=
X-Gm-Gg: AZFdTZc6/k/XfOFjwQkwSEK6CcCmh3HLchQhzc+6aanmM0bEy+hwtgoZyfBbUiMdLJF
	X+I69u1mjD+r9trQOpBS+/uLJWYwmj11ihZiGSraLom+TqhtmVWqexgIJkSiu8iz/HmMRw9aWe1
	0nZEIlk8msVn/+oGk30OyjIs/7U0ruIWsDV/mGYmpGkjAIWWx2OS7zxlwWZNgoymsw2NnVc7BI8
	//xVWrXBjFWbdzewZY+tBKwm9UXyZ/Rs9zX2VejU7qOvK+9O24bJ55qOEI5sZyv7U8gFHfTxMmn
	MzbuBx8k8QAz32vetam1Xjud+dl3qmLULZn8nUAQ0/9knnYUdNJvXLcgZFKj+iG7EmcX6waTecp
	o2EmU5yl5lNsRiSr1wVf+5n2cPHmPbe2ZmaCed0F6LL5IzHGtUqXPvEduyUNzcUClzmBrbkkmj2
	HEQS72Ux0jl1erfClaHC57WLfYFOdmbeJMYgS/tL1OMPcgsYc4mHQM1lFtbK0J520XKKZvWPNvi
	si54zF9y/uXNjddARA9ysArmH8gm0vweamKZnEkGys539ntdwzcJRTJKbTkIYMn1gZcRCZ2YQms
	nsjFbsVHSrDw2axJMft0WiQh1Lt5ptCri8ZJKMMmtaX3RA==
X-Received: by 2002:a05:701b:4582:20b0:1b5:aa3f:5eda with SMTP id a92af1059eb24-1c9bbc5bb1emr13222946c88.13.1798284055177;
        Sat, 26 Dec 2026 03:20:55 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm64267788c88.12.2026.12.26.03.20.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:20:54 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v8 3/4] usb: gadget: f_printer: clear the receive request that unbind frees
Date: Sat, 26 Dec 2026 13:20:44 +0200
Message-ID: <1798284044.7463-4-zeroxjacks@gmail.com>
In-Reply-To: <1798284044.7704-1-zeroxjacks@gmail.com>
References: <1798284044.7704-1-zeroxjacks@gmail.com>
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
index 8febe73..5278cc5 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1541,7 +1541,7 @@ static void printer_func_unbind(struct usb_configuration *c,
 		struct usb_function *f)
 {
 	struct printer_dev	*dev;
-	struct usb_request	*req, *next;
+	struct usb_request	*cur, *req, *next;
 	unsigned long		flags;
 	LIST_HEAD(tx_reqs);
 	LIST_HEAD(rx_reqs);
@@ -1581,6 +1581,10 @@ static void printer_func_unbind(struct usb_configuration *c,
 	list_splice_init(&dev->tx_reqs, &tx_reqs);
 	list_splice_init(&dev->rx_reqs, &rx_reqs);
 	list_splice_init(&dev->rx_buffers, &rx_reqs);
+	cur = dev->current_rx_req;
+	dev->current_rx_req = NULL;
+	dev->current_rx_bytes = 0;
+	dev->current_rx_buf = NULL;
 	spin_unlock_irqrestore(&dev->lock, flags);
 
 	list_for_each_entry_safe(req, next, &tx_reqs, list) {
@@ -1588,8 +1592,8 @@ static void printer_func_unbind(struct usb_configuration *c,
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


