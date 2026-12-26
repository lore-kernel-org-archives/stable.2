Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798246584;
	b=SP2gPqU83pyLLEgQFewF3nQ1iziNQJtXarDr0/1/s7c19DHRW4K22ckQkNluYbAaBj3M
	 96hF7xpjM0rvZarQFeCogn2fHawQDxAy/2KrnVaNPovg3wqyFrbc+3e161Oo97hzs/CLd
	 LkiH3kspd/UJmqZQjWvtnvG1KaWm7uw0aFzYnBnUJcl5eSre1t47zpbvc1P4bgqbUjylE
	 XgNaI0KzMUZgw88g1J2oeC5/h4XoP3YZ+T7c5mgFTmit4GG3Z2QTj6hWGr9XmyFl8b8rF
	 6LZhkFNG2zqMcyBY/UZO23R3IvqGXUTL9Fk5tYfZG12l5dB7NKK1VYjHTORUYHWHZHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798246584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
	b=W1L7tMGRdirDH0aSopFqLB62Ee3at/4QbCHXUY0mJDTuV/5rGV98JS7wAbdWtZceBm9p
	 L8GPJmicFuYI8d5ARQmUxxgef0/+j/FuZnAZ821e7YEseKafSpjJryJ7KGBqVfVGabOIh
	 LVvIAUTunow43OVKUBBoiJFD7hj9OPzkWSAAZl/UTcaeIZyA7gyRWnPExG/7uu9C876WG
	 GtjW3o9PlehCbM42hrj/NHrWQdrasPb3KLXDDOCL/IMfrZMVfkH1CQupasFxmg0Xuqc68
	 jR+Z/MLrgM3Ls+kws4vi8PcOPqNnLfFR8ShRV1LzdO9jDgY9m2ZUDAuhywInREGeaOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdWFJEEr;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90535606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 00:56:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90535606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fdWFJEEr
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so5269479eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 16:56:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798246584; x=1798851384; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
        b=fdWFJEErtCaD5lEwRd8pDZPeR6N2mpsl4GsyQakmjrUl0xE/OJ2v/qsMb3ZPTbPy/s
         /tdr9+t3p5SkTDp5FXqxZq6RvvXGKB807UyskjqeI1/FOb3zDTy1/xv4xhGd4nMHyxYG
         nubGhfzIsEg31ZXvehh6vM/kCeIXecthnxfSssdiPysDThx4y6jipmpvDtZTIQQ9qW1z
         ljJN5j8w8DIBbN0fHXxtvNabnm+NZFT7lok8+oKUhV5zo4y6FA8607lf8IL/8h93CHu7
         Zlws3chxnh7hb++f47qXopHmeApE4eHv7m8EugGaLJ5S0uxDMj8L6dufKa9QEZOkvT4O
         nzRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798246584; x=1798851384;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x+gNNitVOOD5mwabJMppsihJvsvQoCU5Mp01Xz1zZLs=;
        b=LV7F5H896MH2BS+gkJn2gHea9ywoCVpR1zs23SsYSqH2equKcPkvOWGzdAikaUzwGL
         fKfoN7+BvqjK/fTGPvkND2g5toHLGnXrcGgxfvCaFBWpezGSRIeT6E2VWa62njMuslBw
         36fjDsQ3QR2oe4L0lZ1zFI5vzA2rIz9TXR9ymRciXlw/5ERyfio/rTbKB/GXFhxZIK5z
         RmzbDxBgufb5JYQTF2tPfsXQJTDlEAlj8q78Amx8SdFG11YjWxFrQsUXUnfRUGzpgq8A
         ui3A9SeCojY2oO9I92lA3ecejeL9oQ8kgiDmmcoBh5Bt7jvCvqBOuIEb3fI0X5FsXrHc
         sxfw==
X-Forwarded-Encrypted: i=1; AL+hErGYbzQlasLi+igQm4IMPYJeCQ26XkdXWzlXFlxE51PZv7Lfu+eKcTvQyw0xdKkFVDfskpmHe5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZyXfX/lE3uyf6u2lqpB5TymBBMy/4t7Bj0R3SSJ4nQXIRLLgh
	YtOg+0WkYvXDVII61EFidyyxIwKJTvdOx3RZ+ndb+ldXHXsiap7IZJ4=
X-Gm-Gg: AZFdTZdd9f89JWTzYXJCW3FpecgBG/uIorYtRdz9i0+jBt5wrjx+bIAqkSz0n5Kyuhy
	fk97Vkty7UnFNM8vTwdhPyks4ssPHhgb2cqYSAecn4T/1VzdMHkiIDkm1aN1qFYZbZ8OWFkhwmA
	wo0a49ppB9PT+6Cu5RN/M1ciWjRu2swcIprULkU3x5LTEE5EXiixES8FRBcI5aEuIYKSeD5SJNa
	oPXmw48p9B5H4jYpWe+dGOgkP6eDbAQamf0na51mlxVVdzGAIC718UWpU9C3Uxh+EhH52oGxgFZ
	ZECg17iX555VT+dRxh7iFlMfOt4AkoE0BbYz2oq74k8yDzdjG5j/L6JitMVT4MiJK2+/WXUx7Vl
	sCwE2xw+qTUymxLKsMQuW0cxrejl0OluDNP4am7lDzRN92EWCMera9FBk4QEN2obfl49WotklIs
	KDzHhJaxfOuef+vZWBpeIbYgUaBY6UFZ4A11qGvl/oDlWcvCHkltAmndV5i7nbhpO4OmCkqT/US
	3AGx+o8sHhIAps2A1kk9XBbooufIIFhad1WzQPMqLSfxyFmL7pzGdA1+Sjaq7YBchjQHOU+13QC
	QGrD+AnYkMVA/3G8EP08eiz9DVAiX6g7znqm2XPiOEnhPDR+oFqTkwq7nfsylyTZyes=
X-Received: by 2002:a05:693c:37ca:b0:38a:91d3:194d with SMTP id 5a478bee46e88-38b2785a78dmr19261444eec.9.1798246583627;
        Fri, 25 Dec 2026 16:56:23 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38bfd67a38asm41495833eec.3.2026.12.25.16.56.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 16:56:23 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v6 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 02:56:16 +0200
Message-ID: <1798246576.2017-3-zeroxjacks@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader leaves through out_disabled with
that request still in the local, and printer_func_unbind() frees only
the requests it finds on a list.  The request and its buffer are lost,
and after q_len of them rx_reqs stays empty: setup_rx_reqs() has
nothing to queue, rx_complete() has nothing to complete, and reads stop
returning data.

Put the request back on rx_reqs where the copy loop can leave with it
held.  The wait before the loop cannot leave with a request in the
local: it is entered only when current_rx_bytes is zero, and
current_rx_req is only non-NULL while current_rx_bytes is not.

printer_func_unbind() does free dev->current_rx_req; what it misses is
the local, because printer_read() cleared the device's pointer when it
took the request over.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zein <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index 4dabd29..f24b132 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -548,8 +548,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
-			goto out_disabled;
+		/*
+		 * The interface went away while the lock was dropped for the
+		 * copy, so current_rx_req is on no list.  Hand it back for
+		 * unbind to free, the way printer_write() does.
+		 */
+		if (dev->interface < 0) {
+			list_add(&current_rx_req->list, &dev->rx_reqs);
+			spin_unlock_irqrestore(&dev->lock, flags);
+			mutex_unlock(&dev->lock_printer_io);
+			return -ENODEV;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1


