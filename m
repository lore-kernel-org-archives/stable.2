Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798247461;
	b=hgg7nRjjSIouZLWARUcGks8sFmJjoi3Ym0gBSpUTgaJ8eIdAAyjYrU78vJWbA+5Zn01z
	 9twfPNUacI/fYullsINU6EeN44gq13yGatcf3PxRwCNicGjvca2P1wY87by3M2Ii5Yp90
	 9FcL4EdJCUcvAA8xYZcjDtZ9owAPOIB56mm6AZKqHFMOm/7Cs0egjwfoHoQKVsqOXOzdR
	 803Sa0LM2OWE9NnpccXccAKR5E9B3RBGrN3RZU0X18fCF2TG+NA4lITkwLWB+a/fJKpsT
	 c5NEefigxzLWIkqqTfxUIgiaiHCvo4pvodPgocB49oRPWgdhWGa8tD8cW6KG+QBtBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798247461;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
	b=HOL0qH6U/joumI4QtEkONPwQK0II6iwpvzX8+G8BoH+dBczOK0igpeBKC1eSWVS1P9yO
	 r3JBkUHPrg/fCMP+Adu5Af3mhG5oYyu8Nmmz8XHRJA+mwOBrTJ8MM4P+ccpVIxSXR9r3n
	 7cNTZ4vzqYCuUT2LXTZ2k6z7ZR9TQEu4iLwkE73blOBS+6rIBxmxS87O+eg5DE3wGT6ZP
	 lER45sRugu6LbA2hBMqgBmhJoQjbZDn3W76aLLRaF5OmzQGW9djwWnWbFoLl9LRClzFLL
	 u4J1PaeWd2kdVorbTZQBe99/RONvgg4ISPJo+MAeJt2a6kFNjcBaBOFTaivQoEgi9dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifcsUmRJ;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB8D606A320
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 01:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EB8D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ifcsUmRJ
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-38a456f1491so1637257eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:11:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798247460; x=1798852260; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
        b=ifcsUmRJolomW9bWY5cWrnpvNTXzI/7urrtNY2yd97VhC5sKUjHFOhFqffYVdU+Kps
         016l4CahHL652J7Ui9q4+X9keLtKo0jM3CEdht+iorFgqbpRSV/9arXqEioxNiBBcYqU
         YLDh2tFsawJiUmcLM8EaT0dI9yF/xIqdotr0bA5KkRJUvY3tetU0MRYcrHAGJwXObOz6
         jQKoddx9sX5XRkvJ/H1B7t57oLwiqrwsoLIBBTOFL4zzwgkiQVFW1FkuxSwMaEcJ7Q8w
         tf0hO5gPNvStmvNAyf7QcxI0abdxRyjCiGwwCP54cUm91qB5bI/tJ2mxRq69LgnqQXD3
         8lOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798247460; x=1798852260;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4AGyAGd6CIItxlSoSVZ7CRd6rmbWYh3Tk6ynYdGfJ4=;
        b=HOWUQqW9f5nvdReAzCkUI1Gyqp/r7JsKpAv4x3+vM/hMWrfSMPS2ki4njxTaOW72p8
         EoVxeTgVy2HnH/vSSBhGjtBrHOdMkabNaLyo1/9vGFMfd8v2L/G4eWgoR1NW3+lRZCw1
         Lb6gEB2ANKYWmnlbiRrn/Km0Vz/BoHCgRV2Mzkr01tlygvRBkeZQ7V4ry4GbTb0PnDbJ
         LwnfJvyy5itsY8TIinETh8CxvG+WL9wTz+yRPXUYWJfgupPPJgzVUw9yuk3CqB9W4QV4
         8y7uxzn4hWHhOQpQXMUeKzXC/RRgOg9zZ21+I9ddg3kHyl7sTLICaQwnmUsvWeoi0eYV
         nB0g==
X-Forwarded-Encrypted: i=1; AL+hErGZ9M09oGNeFcRJry31FDdfuMXETJGLnKIblecHgG7xr+7YWRlhS6YfpJk8VLt91GTO1twxuik=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZr5PyVTsSL61GlpV5KfsZsb+T3QU8a7NJ0xIBfj+uH4VRJiRd
	4qg0gtVpk5yOrDb2U6SyV20PKwL8MKODGGBvAvaw4ayeTjMoE53i+3w=
X-Gm-Gg: AZFdTZce9gwgpcr54c3fvf3KU8Nu1Ab+ldivQBfC0Q+VN4y4eh3WrKals3FcSxXrgZS
	5FSBRZ26F1m/q4OYoYRtT01flNMSkM1hBcGNSafp9Rbcy5fwhjQoaBWLTEbQ5x8nIxNzj/0TGpx
	tl1yBiXE7qkdLNIkGJnZfreE8DWhUwiDe5NV8H8IzMbIpdjpsYsJqFH6SnMXhIveIAeLNLnwbPL
	tG9l7YICGMSwPSSbZuNQqf+DUOMYj/TPQrOjqG158wkc6zz0Ch66qBDDWgoGj3KJbZTEQdC6s21
	NeQcAz+Nkjm2/2T1S2a81ZDmeVRS1WAey0G0FyW1LS2XTnsoNFlkh5IP2DNdPGnI5xQDF2gjo70
	l8Y72/5yq8NY4iQgyYeQ9/VN/XOyMdqVb3VL8zUkq+wkNseskuJWf/r8fxr6jEYvxppPdXSWeR2
	YyrMz3Vpzh4YO5RuCAQEMIe8SYRrNWGAq3454TPh129CuOOXlbfdlNbhk7uxXbruiuCKr4Bwg3/
	eCyDDavVyrVG7emzVqPZy/lE1yyo5oBde3PO/TarTrrfW8WXUtQBo59NivWOq2ZIJIYUYVoLb4g
	2asDmgrDJ5+IeE8VAYWM+XCAr6B1AQrqL5n6gTHje+tSuQ==
X-Received: by 2002:a05:7300:6da4:b0:38a:68b2:729 with SMTP id 5a478bee46e88-38b277cf83bmr18092477eec.25.1798247460400;
        Fri, 25 Dec 2026 17:11:00 -0800 (PST)
Received: from [127.0.0.1] ([144.90.86.40])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d20786ef2sm18271061eec.7.2026.12.25.17.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 17:10:59 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org, Rohith Kollalsi <rohithkollalsi@google.com>
Subject: [PATCH v7 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Sat, 26 Dec 2026 03:10:53 +0200
Message-ID: <1798247453.9304-3-zeroxjacks@gmail.com>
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
index 3d703d6..37f463f 100644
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


