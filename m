Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798230768;
	b=DgUdrHDeIDNZZSafvB7G0uZl83TKyq+Uv9KdFZNWWoMOHBwgiO0PiMmZTxxfbh258UIz
	 N75QC7/Dnv2Mewr9KFwQpg+uvA7OKzAEMYCUTFNvqYlBSNGrdtr9ZA4oMS/bPpBUx8ARv
	 bJPANVHZ03RA1a3TkDk9VnHE0e91TEEADgSDaCQTQL0v8dnsGmrWslQhPtntd6726+jK1
	 5R8UfMtHCMBKic1Cgu+w89sJd6f69xFhJniCG016ilu1MbW/EOkuDK+wibddCQKvwq37u
	 TrtFAecmudDl1uUyaHe5Ft6d1taZ1J2o1cSMPXrwLjTr4KOSxD9j4NFbF2nvHad6xZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798230768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
	b=A+WVaFkqd+lhZAHDfGU/ElvRSspNJHDrbtvMOTuIkzzA8luqHUPSpa4XahDV3lulzx14
	 1I7bvoKT8Hed5LH1RfGyZ4sboEUaFnS5M5xiGbg+6J+oW/gDdnfgOrz5kAOpvnIBniIhQ
	 EHmVeIq0QqkaE7gGYumOwL4Gcg4UUjhgYXvk37IzRSp6uLpELdDIeoOR7Hazgh6a4Qwwl
	 SGM24FjxOiJUVGkUQ7i5Fx9XbtemB7SEBznK9H1ADJmrW5a8wRT6p3rAJUwA01P1tJlr/
	 J+BAYpb7PwSZBGWGkGq/jt6psWEsyD9LzotbmmphxMek5Q4QcarkwnHATqBxQhWddYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdh2qcqc;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69B2C606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 20:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69B2C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdh2qcqc
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8f23caebb97so2427647b3a.3
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 12:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798230768; x=1798835568; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
        b=jdh2qcqcN5WQC4KBlCGRfSOYbCA+oY2G7dvqKtL9vAlyfnaGobOca2GEV9q30FPaxw
         KO8kQXD/vIxX3dgLVQHH12OhTTxhe1g6eLez2reH8YVKxmJRmjauB6Jks4dK1o2Z+g/r
         Mwz/sgIREmLwjTz2ZTXzzbXeBMHrJFaMpPhJA9ex4vlq16B3Cn7/XDAfU7UJ3ixiKgPC
         +nhuxTeWRoBK0ZU/tfdwwvru/NROo5QlYxUyhv2Xy21tLCjHHSv44SRkPk9KE6eB7Auh
         HOMWvVvSmH3KBRB0OWJqaD2KMGswqbTa6LjgC0cWDmi9zopqpwT3piT6GzMtrYu35nH7
         1iOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798230768; x=1798835568;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4RWpi4rbgbqE2bo6uE1F8+Yek/f/BuZpYGFaPXrwBH8=;
        b=dGZ9Aes9NGMcp/LdvNbmyxpZHP04F2ybLbFaQ6zRphf+9xgAAuI3PbCRHRkrDv0+NZ
         dUwdjaMpu5CZQ/DrCJ+dAIeQz/i62DCh7v0b/ONMK+L4u7CwAdpO1fnm6hQZ/nZxfRl1
         zruZc75WRen7KGpB+Ra6eBRH2EJli/d5bICjvm5jlgJ8o8STP+ZS+z4BDuX5B/KzVWHb
         +ENKLI/b4RPDxNdaMWGXCa+piVWUDuuW9haw069NsF3Bb1wRZEik45jTc/csGYWtt5FZ
         0rAc7ArrvS7HBSpDRs335BPohFd7Q3vbkxtFxR3JE0NQuVTAhupe1FGCGhvliTL9O4Oe
         8LXA==
X-Forwarded-Encrypted: i=1; AL+hErFhk9bnAM8L9e9eDb3BXa8Y72neDFfnlMaeUnIM1xollwnKoAGOqJjaIWwyw20H+fAeaAr0hMQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZjUPK/1qm86Wyw6cOVrZDgsopBDh3CJ2yRRlgbzwOOHjKwXVO
	zsP4sJvArx5cggWlt0owZV4XlktjWoM3H7mJbyJkwEZvlqk94cM1W0kYCaTRYo0Z7/Mn
X-Gm-Gg: AZFdTZdUMI2TYu+qkrXboSxbqsd5XuUVRTH3caMG0sVmh1dhYaxMgVQZr3WM5aYZwpK
	5hQ9rZna3biFbp6vNELFzDSDlxd+CQVQJJJddd6+7mi+ZZlqkDneOok9a70b9P+EQfWt16XOzi4
	I9JVC9rvCz8JN4NiGcxHxw913jkRX+Pz/e1l5XfuXZHl81DVgRsJyvISIUXJ3MMW7icU6PpFKjx
	/oVn9e+WyUptqeTeOSUjPBCyBqUvyivBfyxEYU25obruZ47pdDQU2i7cVUYj6ZxBGLx1Oy1Lp2U
	whAsLD7uxscV9b3eiyJfaet3yJZaQODVZOD4F940AZWeQJsT4yVW3yNfF2iRRiHHNgl6Sg3o2vS
	/FzOzpft/QENheo7MczKY+D0m4lZIuvP5jUHw8M2h6dGhWhuUNo/rlAaa7md5AdKARqtB+iGy6D
	r4TVtFDu79cma+2iKeSxyWbfzssyewhOiJwAD+MQ3zJNvbHmfnXwNrdTAtw5UtBwaYRCD5s6Jar
	SVwqmxTv5EsUjISx8ucgv1m1ykKfjOzsiLjOFOJEi86BaEYzcLkVTmzmY/PDHpHst5p7hrMyd3J
	18WQe36jA72srcZbnRWr5IzDrzQfIfzc7FgNQ4SHhag+kKI=
X-Received: by 2002:a05:6a00:1823:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8f274e264bamr10205086b3a.34.1798230767671;
        Fri, 25 Dec 2026 12:32:47 -0800 (PST)
Received: from [127.0.0.1] ([64.70.115.175])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbd3sm15187412b3a.54.2026.12.25.12.32.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:32:47 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v5 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 22:32:41 +0200
Message-ID: <1798230761.1558-3-zeroxjacks@gmail.com>
In-Reply-To: <1798230761.5755-1-zeroxjacks@gmail.com>
References: <1798228699.3530-1-zeroxjacks@gmail.com> <1798230761.5755-1-zeroxjacks@gmail.com>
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
index ffcd705..9a73003 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -550,8 +550,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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


