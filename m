Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218219;
	b=butXfng7/8sB5jcmg01NiuQDMup3zvcdB/I/sPWB9uvRIAWsbzHEVkwCHnHyrm/nb4xQ
	 Z8hTVeAkTqEX2+ihX8PuQHs8NagvJSZTrEcJJla6SlgQoiaRmH19f91jek60mkSenjiKr
	 ITkVKbK0k8EMohKnPH4iddmLLY+Y084ZwGDxm5wyzi3Sljj7p6kE+iOA3DAZXkhARf9GV
	 qzkL0SZUtcLFRV62tw0NECa7cDkHbXl37pHaaa8T7NShcxvY/fEWXnum5Y4hSa4ksfXqg
	 ntm3lHWC4zlSlj5bcoQ0WUVpdPoJprl2NJTA4et89U3lYSUsEoc6GZo59AXJWCwqkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218219;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
	b=e7G9Df0ur5CcytVXUHwVPLpzoHGh8kAaFxhfgY7MohgGuSsEdmo6uGOcRbi4FEnTQtLF
	 O+AtsnKkaNrj6uLkyDZ+qHVWNvIE4pIe6vl6A0LflSXd/O4umdAT9WzLIOeGnVVgcsNg4
	 xO/KiqZKd00qaw0m3JJkmMZdf7e1N6jXaQd2WDs+bR/2gwHW7fWeE95Iqs+ZTcymCK6dG
	 n0oRe1gPQuPjjb0IX2TbgishZ+LWPXsaE0i8vNbSY44YLpHwXxtDrBeyFnu6AG/hR1Wbn
	 yA5KrHvNg/mM0FqABx7RYthtVm6R2UkUbGqU5YIP69kFHccqdrrnxE/AATn2C3hG8HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFeNmPpG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4531606A329
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 17:03:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4531606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uFeNmPpG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38d387cb0a3so126808eec.1
        for <stable@vger.kernel.org>; Fri, 25 Dec 2026 09:03:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218217; x=1798823017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
        b=uFeNmPpG6fSd4V+l/Zq21MQvO1GM944b3VH8UX34zv/kYtD66J1K5MvJa65tqRUq4t
         VFqexescP06dfJZaTf+7wD9Z5q3RdMdlAOBE/HUpxyR/cR94KSHflK/3PtQjfRnkOYYH
         fdNd2ObCzpWnfnTzrqQDBMqUKk7jDlUmtIF1sgkiCgetLtRGy8tVVsBd6vMm+DGAAaxT
         FYgSEXT+V+UyhIUz52Vqgtte+LpBpfjc8F4Pjig5RAdloCyENprbhMfuRBns8CIIfdw1
         1yT0ObdV4FlHIO8ep2qeUV1o/kiM8LsWQ29l7I+sxRZ7M8uUKlV8PgCI1eqU80RGeTz/
         9xXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218217; x=1798823017;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSPintOZK0AokWbMTa8lBaDyjNJtJ9kyQ1cYoCeVfaE=;
        b=NMjn7udgwvqGdzWWYKcarY6Fc+GTX/ltrRGO4JGPqshklTuSlzLTTVBIaOx3wD5W7/
         Yf4bmb8pHG2GFixknNy/PvUdWcnaojNgHSEEs3ZeL1Ql1GdT4nBYOe2XWz8CuZmI7xwT
         ZUu0iZ7O44Kgd1eY6D2wekG5SRMzhDF9AGlHtvGl4Cjq31/FUFFHLf4PxAzc6Zw3Z/7l
         bzAc+DC1Zm8AxsVA2pVGVGMcLMtbWrvxVXGeNg3U/5Sjjwvq2Ay+thxhM0i/6Vdaa0t9
         uJG7krmihDVaCI8gmsVfOJizJJyyt1pMU2SeAEDiywVBroF80NkrZzifnQjKK59+gewP
         Yqsw==
X-Forwarded-Encrypted: i=1; AL+hErExrJ7tCZryR9b3XHOEAkp2Vkaid4lygSHnH854Ys+SQWPZjIwSeTL3+7J1lXDt/McolHdUsoE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZkPU2nJKmuo7a2CLiO0En+u5HXxDMBTEPHzor4GBMDf0pLeuz
	CRwi95Ojs9xye606YVO3lalEU/OUkW02yfdRUfOo8YnyM9w/pki8lYM=
X-Gm-Gg: AZFdTZcf7H/58h83/6KL6o1t0p5+uSU2oXWQRQGTca4W1yySilPxE4R2+8ex3A4iZTs
	90GZO3naHbIYFMlDeikBiJS1bWD2pC1ARXI4huN8vz4GpgTyjTqFToXlmWXlKjuVmi4OmQzVhbR
	Ho9YGjHqDWfi+sLwGf8NQl31Yu1for1Aihu3jWDrbbWdVUKLJxWP5GExkUr+B+Icsi7JmWcoMMy
	9dOFaomiUDQplVYdEvtUuFn9OndwPzu6N7tQAQGMTF8heBWz1fIV2HOp74uGf4cUmjMn0wlaJgI
	dhz0PJ9O18Dq42O3ycSZqvpqyEBKu0RNN+js6JfyBFXkmB9WEs/FOt+cFHCD1V8j28wpFQ6+b+y
	WJketkZi3+qrg5Hj4l8ieISLdIz+cTmO20n/OXwCuBLWhYMO90YSHG+5jMVemHhmuW5L01FYxvC
	t+txv4z+eiCNfOZ8uP7aPxXlY8iSje3qu81RbKkwQCXQaMBPX0eiCN5RHrrhvbOD1IZOMlWsTVH
	oQKZC9i8ojTe+ZimtPW81Ev8U00yhcpXiz0xg6JF3KJiWcXenhKiywHyg50MHRGqy37L9jBgYIo
	qlZ0r10fHDzhKeo3I5pcYbN66HyVblv8uBIm6rex1akn2K7ltc5at31ZNnc=
X-Received: by 2002:a05:693c:2202:20b0:38a:b07b:555 with SMTP id 5a478bee46e88-38ad4a4976bmr14236964eec.4.1798218217400;
        Fri, 25 Dec 2026 09:03:37 -0800 (PST)
Received: from localhost.localdomain ([144.90.86.58])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm31302827eec.16.2026.12.25.09.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:03:37 -0800 (PST)
From: Ibrahim Zain <zeroxjacks@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	Neill Kapron <nkapron@google.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] usb: gadget: f_printer: return the read request to the free list on disable
Date: Fri, 25 Dec 2026 19:03:35 +0200
Message-Id: <20261225170335.1019-3-zeroxjacks@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261225170335.1019-1-zeroxjacks@gmail.com>
References: <20261225170335.1019-1-zeroxjacks@gmail.com>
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

printer_read() holds a request that is on no list while it copies to
userspace: it takes dev->current_rx_req into a local and clears the
device pointer, or takes a request off rx_buffers.  If the interface
goes away during the copy, the reader jumps to out_disabled with that
request still in the local, and printer_func_unbind() frees only the
requests it finds on a list.  The request and its buffer are lost, and
after q_len of them rx_reqs stays empty: setup_rx_reqs() has nothing to
queue, rx_complete() has nothing to complete, and reads stop returning
data.

Put the request back on rx_reqs at both places that can leave with it
held: after the wait on rx_wait, where the request taken from
dev->current_rx_req sits in a local, and in the copy loop.

This is a separate defect from the one fixed by the previous commit and
not a regression from it; both are the same pattern, a request held in
a local while dev->lock is dropped.

Fixes: e587a7633dfe ("usb: gadget: printer: fix races against disable")
Cc: stable@vger.kernel.org
Signed-off-by: Ibrahim Zain <zeroxjacks@gmail.com>
---
 drivers/usb/gadget/function/f_printer.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/f_printer.c b/drivers/usb/gadget/function/f_printer.c
index cafad1d..cce3d76 100644
--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -495,8 +495,11 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 				(likely(!list_empty(&dev->rx_buffers)) ||
 				 unlikely(dev->interface < 0)));
 		spin_lock_irqsave(&dev->lock, flags);
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			if (current_rx_req)
+				list_add(&current_rx_req->list, &dev->rx_reqs);
 			goto out_disabled;
+		}
 	}
 
 	/* We have data to return then copy it to the caller's buffer.*/
@@ -542,8 +545,11 @@ printer_read(struct file *fd, char __user *buf, size_t len, loff_t *ptr)
 			return -EAGAIN;
 		}
 
-		if (dev->interface < 0)
+		if (dev->interface < 0) {
+			if (current_rx_req)
+				list_add(&current_rx_req->list, &dev->rx_reqs);
 			goto out_disabled;
+		}
 
 		if (!copied) {
 			dev->current_rx_req = current_rx_req;
-- 
2.34.1

