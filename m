Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798228706;
	b=Tt1WLIltKGW8RahfmJGYb+CZ38mDAodJi1GHX6rTVYWUevzr3MXc+zG8wRifBQMMjd20
	 6h5EDoFOyHlv7dKAun1U5HmzvxYGA9ZE5n0otD97VkNM+fO/pX6xawmtLEbXw6mfu2EAv
	 5+VUjELSzq60g+5N5thsfQ3/DV4UEp39fzqgUrm4SJohj1bkQ6Cya5bnGGzHiP7YPKxAp
	 ydG6KQWCZrOCk/Gca8W+YoAITRvzL2zvLLxIG/ox05qyZmITwdKad0pHljyZQZkqY5hTX
	 gdZZNX1edefxwNOHjsms/C93ypEJdynlRWjMfgRV3Rre0XkkJ3zPcz/IRrMAogE3X5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798228706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
	b=h8j6mqYhe9mfL1dwyn0+nlGkhA92tLHR7xa8Rj5dInwH3bYP0jeKfUtcRaHOpo/T7Rdl
	 oPwiufl4srXy3wmXvjyvhRz+OXlE7jnV6mcgXS7pmfaT9FysQ6TrGxiTQZoggb1su4ebu
	 YibEMOlJLkJBpSD5rv8xOyv9Z3MI5FwRbfLzNA+YahnRNxpytUMVmmxlcvQnGjytQGTCB
	 ATjCba9nnDaMmPKvdSXw899J9OcKVO8l7397Ae9FQ5gOmYvZWF1VW/53HvuVAPLWmCmkk
	 Us3PCW+wsNzOckIjuQ6XiZGc9pT0QdhTPROt7wr201DGQXkiLA3Juh84z2XaDQTaSKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nytc5rOx;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB4D606A32A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 19:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB4D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nytc5rOx
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2293502a91.2
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 11:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798228705; x=1798833505; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
        b=nytc5rOxG96IgEa/PYxCj4Bv3Y2bICQjLArajh+hFTcBCeMY+xrwgdkjtKOxLja0ce
         /VYI4OegzEoCIoWJBUFYv/56olg58v1iQcu/8KCHmgYjIAsWwc0248wVDvAz0jWQfTJc
         7IhxTi+IT2AX3XnrmOmZWX7GERwfPQux61v+7fnaFE2NOuJ9t8z2y3qGAWq+oCwA6A6w
         me86UqHvUHrzeM6UgTNNvFpbTDi0n+CP99IEDMbWsW/UMSwOYSJdbYDbaRBxHtmaADp8
         /8y2vo6JK3/JreqFCT/0skMkRbSxTlThKqrzrPLHg6gLlmJJ1fd1HLVG/CzhoMdXoNDI
         FHHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798228705; x=1798833505;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m1JHV4ph7qvDhyFD2zZSnA1ZycMrfQL/Qp0HII4msww=;
        b=wuQzpjZPY098HEAZef+EYltCmPHOBkSXX3xOdudwOeVpyHgkktFGLZ5eoK8k2HWssr
         7/XZGFCl/D8HHJPuBh1xelMpsjRszy39z9/fNteTpQ+Ty3uUP7y/1ik2SY5DI9U+Y8P7
         j0UG4NXKY4r8Nhvz7UPZCvoV+n+0DaAUlohUTUSVr7DLUT3uwPTSdTTn2xwe1KDP2/p0
         c2tKSPw7mqSCgbv/E3MLAXgjK8/MoF0GzuJ364ccaFY24vnqHoOOeipbCu/QBO9w14EJ
         JPIs71p5grz8FeZn55fkIdP+JbhIBn+PdlBnVDQjhXq4lS3xDiPu6BQ2/o2PSJR6nESl
         PSDQ==
X-Forwarded-Encrypted: i=1; AL+hErHYYi6SZMxO2KK7Ky62ptRt0DdEV6CxfEfcp0hcDnl9h7Z4HwcXqJz9/rTbfcskBxenQiDQdYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWINAt9Z9JnRMz9kAbMKuukcOCjygW2ZL8kR8C0W5xKT268SAB
	zqug9OSY9Co++l6/LbBUBftDkeXFBcztRL7HU5/Xp47E/rWR+FaUqMY=
X-Gm-Gg: AZFdTZcyOEG3TQgmuOiqMSna3sw6EhRq4JzJk2I140H+xGyfsRDKz9z1nrUhvwZ7wDt
	nECpGJZlH4WiZ8xAiuJHwLmc0GvoSXM3u99Xkxr3oNeGfmQQZsdSdxLdqYt2wxYrMLhvSfIlGmV
	GhH+JjGVlcsI+y20C4UG98RTuaPUskMP5sjUxajqtprhHoq4fFYDsR9IOlTQT1TnIZeOfYx4SNp
	F7Gm1yhNmU9LNX1/mhWRPNmXDjb4K5r7DRpQXzucz6KAM8UPbYt494IakNwe8R2BjWTS39X/Fxg
	7Io33PzIDFsSGveTH0VHgLO2njT1lr2dITBB/tJ3zou+V9BwhayIXk2Al4KCGNwaEHRIwYW7Ou4
	AH0r2rq8nzGkBAGYuHmXfvRgeMq+oDMBWQPIiJ+ANuoWhhAITU/bGehAdOyPxrpYZB5z8h4Gt3B
	5Jf9rKLOr+0OZq43tIw8ixFYIGjYC43CRGhYgkG0difsgTLVxP7Ac1t/zMc/hRA1kBe6jiTteIY
	agYFDNVAdt2egij5/5VMuLV+pu7p3xHLvbNaF/fjhObbmOZsurYKQo1OAfJSZ1ez6TWoDNM9Si+
	zv3X76tb4iXmNxHEKRl2pSGT+SiN8SNXUwKvG/yXW5lwRRyoEJgzQ4UQ5IitxKmYp65S8ZlKnsa
	X3/JlWTroWDc9VAj8bPNmxB7yBm4QrXc=
X-Received: by 2002:a17:90b:3b8e:b0:3b9:7d36:bade with SMTP id 98e67ed59e1d1-3bbbaf8d676mr10285066a91.2.1798228705218;
        Fri, 25 Dec 2026 11:58:25 -0800 (PST)
Received: from [127.0.0.1] (ec2-44-250-209-150.us-west-2.compute.amazonaws.com. [44.250.209.150])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm15061616b3a.6.2026.12.25.11.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:58:24 -0800 (PST)
From: Ibrahim Zein <zeroxjacks@gmail.com>
To: gregkh@linuxfoundation.org
Cc: linux-usb@vger.kernel.org, Neill Kapron <nkapron@google.com>, stable@vger.kernel.org
Subject: [PATCH v4 2/4] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 21:58:19 +0200
Message-ID: <1798228699.1786-3-zeroxjacks@gmail.com>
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
index e0df46e..cad7b8c 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -547,8 +547,17 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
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


