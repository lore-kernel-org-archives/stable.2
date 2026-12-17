Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797545737;
	b=HCHKSkKAH4V4S7WT3s1pcaDETSUCSIilIt50n8yEGTMpbZMkcqnr8dCLl84Apn8Z5Ehd
	 i5VxuHppQpGbh/uTRujYNKUXXHS0IAJKcUNMXbvKh+3UQkClYfPLPEt0d+alt5wqFdzow
	 iFh9wxB4amvPfjiXRp8Sg4qwwCebv8ihTVw0yCixyX7FthMvj/JsaZg1ILpJxTmqRr/D9
	 C9D/BzkKKBi70j9Z7DVrd8vlJsFGcVAU/swBzbJDfe2RuTnhqHvPpi2IT0gXLNiZL+DWg
	 iAKozr8qOdTmOAR91mEdeU1dnqcqu2TR1ACMqlcoxMq8WyVAGayWPXEk0BAlVP67E2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797545737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Mailer:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
	b=o1FE8n4nBwlfBSb+Dp2WHx3fgA3zP3O1M8ZiHqRM81QWZguZAaXr4JtMY/rq4g0Qmi22
	 XQ4s2UvrOw88VOjYYdKDa3ygbnSXG2B4IAxy8x7ZAGBdpLM21QnODfRsgB53DOp5fgTMr
	 Qv0HVB1D8Kk8RoZDpPwVq8vihArpAoTRDsTcgIYqJAvnLxpqE5vKDUb76c4FgfwngrAby
	 y5aZXUDU98Lyav3Dl2kTOaGFz5kobdje+Ukyl2bNVRGhTUv60P3Yx5e6CDDZj+IBZ+avy
	 KNEUbJKoNlgJ9p6384oc1h6fJh38D2OJcRZsRUa9Jed4jkqb31iDRLeeJpg4UKCIcHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pqq4CS2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E78BC606A334
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E78BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pqq4CS2Y
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3b931543721so799187a91.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:15:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797545736; cv=none;
        d=google.com; s=arc-20260327;
        b=q1OVGqrXiMrhdWGgAqL8viBgQiLArpKEkMylsI+b1iIqjUtVReMprGY4aYvx61jpGM
         ev576Gjzl6aW5kW5TGTMvCwzj8lYCcZVEOhVerVWEFDYBdUjRQD9lKYl6bZyUYMJp6vT
         7QcMO71NAx3lsAq1wuL03wSVklh1KKC1Ro4rUhJ7VV98Rbzw4zQLyx1p3GJrd89uLfhA
         ocpMDmDkOHM3YNNIHq3R5HP7yIg/WP+evHaC9yYcsKlSSQgmF81S8G29/4hMrVLweNRo
         6up+bCfiXQ9GdSx3m/uHHhI+75hp/O5nsw3EjlxpXXG4Xjm3GmFMjNONrzGgxZuv8bJ9
         2p2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        fh=ZnbZTu/MrbYeZMj7B39ZA3RWba19XnAkeoJ685E7WKs=;
        b=GEBbtFV8iDLC1MUwH9DXuSfLhrCPgsV2jy2LVPiGovVHK2RTBrm6wsexzqTnkM8RAz
         m7TQqTjrr7/8XAAS3QH3/fs2FW7j5EJ13nONBl3kJyFsPcG+GiLreLeeecHhYS2P6hN/
         GICGQO2AKZYSMzEPTUqRZalcU9Z+Kw+7Bddoovii+54u2tKhhRABOplOHjErzNKXHfZ2
         Ph2uelawhvXephu0p8lhKsQhbdMh2MNwS6nRHwxV8s7M7uI43fynO8lRPiH3ltnjsYaV
         M3XWr4ui4oSy/TOj5npeZCaDz40EHVqkB1H2UHmuKw+pzOXeNhYSvWd8i5RpuSzwRmZC
         K7+w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797545736; x=1798150536; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        b=Pqq4CS2YyHc2voiqHnIqa8NidtuhdwgIaFUIBTRxL1BPWL1dH1ZddCCCfxLaxqzZUQ
         5Zpx0Zq93i6BhVrUDnXpDUQrTl9h+VxxOZijUA6CHwhh1XhB6TSenK90TwjwiX+5wAP6
         qxDOvN+sscTXFkqo5A3VhlK/WLjnCP0QCyFN3xTuqVl0u8FH6vbzH7luRe2t5TumNoKI
         wX5mWVPQpf+9Hl/9Br1Bo1L2STGYcZzos+6Qk8Fr+tIjffYbbwnb1id25oKBMewPbQoX
         aaH5AAQWOGWAkQIk3B7YOHFklo1dMbUq4D6//ThsZ2CzC6wpc2r/AMf/Q+Htyg90/XzB
         ll9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797545736; x=1798150536;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8jyYwdmW/pdyrqxEYHJ5AUki9z9JF+ng0u8tEBjfHDg=;
        b=yB9DCFq8Te2dXmmBQ/QEHHSt8m5Dqsv8ljT4/3bzhPQXtDm2h7bPmoJnYJLsYettYp
         /ZiXixPlzQWFlIAbcA9XsAJscl1QzhatGah99c0lDmj/4UvjUbWrztIA6vjSJuFyPahW
         Fevj7IemvmSMGMeFt87cTj/eVsaC2JaSFVTAmNTaxPVe0CDwjddWFt+XBjR4tLNkvNka
         OlcEcbQPgGFdjWTemtlODwTUFdPwC0v9srjsFKh6d1/rb/3nOxuVFoEDGsZvIToSoFco
         8bKaxZ7y7+Ur9BeGwPxmZhaMb97qbTUt2bm1YX3b/Uf0vTnOzp5eVcpAHkXxpBehcmtP
         ByUg==
X-Forwarded-Encrypted: i=1; AL+hErHxNFIcNa2RdLM1X4WNzLSG0PtHRVWQTwNKTr1QNd3TvTtVuwA/blVY26szYfJc7sQCy6zKmyE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG7TEAUEkkKsHIor/dvI/YzEQdmiE+dX3crSMSB0CIwypWx09lm
	Z0vQ7GaDgYQiF+lWovmCPyw2xBg6qBmEzBQIWaw5M7gFGBiWNoVX9nIXgBpE0hoQn95NgN61D57
	ApemVkjw35eN9RcDjDvLUv8vGRN8KeVE=
X-Gm-Gg: AZFdTZdlXM/gXV0sRRMIIkapWAiM6qBqlN4T+w2VkuSVrLY3BXxEp6XZdR7oIDRbSc3
	uRZ+J+ea54AE4GADupDA504s25Mp8lcN+v0hFUPAilTjf20cwdeV8QBCS2vkmXLMCQx4udok/4l
	1qrafxIra+QKxSXKt/5yf9DqEU0tzIhW8In6naFzUmX+Yzrp3evb8zCe3PpBNqO6qxJyO2bxoCk
	5RW4XrXqHepD8+uq7VlYJnFcjxovPpD93BNz2l5GkPM/ghRgBHvIr/2E9+bPBNcx2vj4cANl5eo
	iigwg16j/GM+wH9ZKYkZc9e+qLV+xcCNTYDImQ92xGeGR5lkSMWlq6v/WWvKuz/VMXrmfDjECMD
	S6uiv+PqEXPnKypMpRk1XVH2891PVcVpRpR9F5RHWQnYgCLpdwst2lpXzxE7vGNBZN4+rWn1oO8
	ulsPqo
X-Received: by 2002:a17:90b:2f0b:b0:3b5:776f:b4e8 with SMTP id
 98e67ed59e1d1-3b98f6decd2mr71315a91.65.1797545736284; Thu, 17 Dec 2026
 14:15:36 -0800 (PST)
Received: from 697753085301 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 14:15:35 -0800
From: Jialin Yang <zeshimengxin71453@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
References: <CAJ5MVFLC4jO_y3jLg2GEfLiUfBrrajr1hdxc_zKnzdx+v8UNPA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:15:35 -0800
X-Gm-Features: Aa3M54qOCMbuAQfjCO2-MAYnsdCukMwjPE2KBxrVVaRbFYQZfN9K9YloChz2dwE
Message-ID: <CAJ5MVFKLGvT-001BqJPoSZM7cScd2mNL0PTMvj3LJCubhV8Onw@mail.gmail.com>
Subject: [PATCH 2/2] misc: fastrpc: release unused remote heap on reboot
To: Srinivas Kandagatla <srini@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
	Jianping Li <jianping.li@oss.qualcomm.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

fastrpc_init_reserved_mem() assigns the Audio PD reserved-memory region
to the DSP during rpmsg probe, but driver remove does not run on reboot.
If the Audio PD never received the heap address (audio_init_mem is
false), a warm reset leaves the XPU assignment in place, so the next
boot can hang when the HLOS accesses pages still owned by the DSP.

Register a reboot notifier that returns the region to the HLOS and
frees the DMA pool allocation when the Audio PD was never initialized.
If audio_init_mem is true, leave the region assigned because the DSP
may still be using it.

Detach the cached region under cctx->lock while checking
audio_init_mem, and recheck the region under the same lock in
fastrpc_init_create_static_process(), so userspace cannot start handing
the heap to the DSP while it is being returned and freed.  Unregister
the reboot notifier at the start of fastrpc_rpmsg_remove(); the blocking
reboot notifier chain serializes unregister against an in-flight
callback before teardown clears cctx->rpdev.  Register the notifier only
when remote_heap_size is non-zero, so channels without a cached remote
heap do not register an unnecessary global notifier, and unregister it
conditionally when notifier_call is set.

Fixes: 9e47ad9c562e ("misc: fastrpc: Allocate entire reserved memory
for Audio PD in probe")
Cc: stable@vger.kernel.org
Signed-off-by: Jialin Yang <zeshimengxin71453@gmail.com>
---
 drivers/misc/fastrpc.c | 56 +++++++++++++++++++++++++++++++++++++++---
 1 file changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index a0249f101..a95c5429d 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -16,6 +16,7 @@
 #include <linux/platform_device.h>
 #include <linux/sort.h>
 #include <linux/of_platform.h>
+#include <linux/reboot.h>
 #include <linux/rpmsg.h>
 #include <linux/scatterlist.h>
 #include <linux/slab.h>
@@ -326,6 +327,7 @@ struct fastrpc_channel_ctx {
 	u64 remote_heap_size;
 	void *remote_heap_cookie;
 	bool remote_heap_assigned;
+	struct notifier_block reboot_nb;
 	u32 dsp_attributes[FASTRPC_MAX_DSP_ATTRIBUTES];
 	struct fastrpc_device *secure_fdevice;
 	struct fastrpc_device *fdevice;
@@ -1624,6 +1626,11 @@ static int
fastrpc_init_create_static_process(struct fastrpc_user *fl,
 	 * initialized memory pool.
 	 */
 	spin_lock_irqsave(&cctx->lock, flags);
+	if (!cctx->remote_heap_addr || !cctx->remote_heap_size) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		err = -ENOMEM;
+		goto err_invoke;
+	}
 	if (!cctx->audio_init_mem) {
 		pages[0].addr = cctx->remote_heap_addr;
 		pages[0].size = cctx->remote_heap_size;
@@ -2641,7 +2648,8 @@ static bool fastrpc_has_dma_pool(struct device *dev)
 }

 static void fastrpc_release_reserved_mem(struct fastrpc_channel_ctx *cctx,
-					 struct device *rdev)
+					 struct device *rdev,
+					 bool skip_if_used)
 {
 	unsigned long flags;
 	void *cookie;
@@ -2650,6 +2658,10 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 	bool assigned;

 	spin_lock_irqsave(&cctx->lock, flags);
+	if (skip_if_used && cctx->audio_init_mem) {
+		spin_unlock_irqrestore(&cctx->lock, flags);
+		return;
+	}
 	addr = cctx->remote_heap_addr;
 	size = cctx->remote_heap_size;
 	cookie = cctx->remote_heap_cookie;
@@ -2693,6 +2705,29 @@ static void fastrpc_release_reserved_mem(struct
fastrpc_channel_ctx *cctx,
 			       DMA_ATTR_NO_KERNEL_MAPPING);
 }

+static int fastrpc_reboot_notify(struct notifier_block *nb,
+				 unsigned long action, void *data)
+{
+	struct fastrpc_channel_ctx *cctx = container_of(nb,
+			struct fastrpc_channel_ctx, reboot_nb);
+	struct device *rdev;
+	unsigned long flags;
+
+	spin_lock_irqsave(&cctx->lock, flags);
+	rdev = cctx->rpdev ? &cctx->rpdev->dev : NULL;
+	spin_unlock_irqrestore(&cctx->lock, flags);
+
+	/*
+	 * Driver remove does not run on reboot. When the Audio PD never
+	 * received the remote heap address, return the region to the HLOS
+	 * so a warm reset does not leave XPU-protected pages behind.
+	 */
+	if (rdev)
+		fastrpc_release_reserved_mem(cctx, rdev, true);
+
+	return NOTIFY_DONE;
+}
+
 static int fastrpc_init_reserved_mem(struct fastrpc_channel_ctx *cctx,
 				     struct device *rdev, u32 domain_id)
 {
@@ -2893,6 +2928,16 @@ static int fastrpc_rpmsg_probe(struct
rpmsg_device *rpdev)
 		goto err_depopulate;
 	}

+	if (data->remote_heap_size) {
+		data->reboot_nb.notifier_call = fastrpc_reboot_notify;
+		err = register_reboot_notifier(&data->reboot_nb);
+		if (err) {
+			dev_err(rdev,
+				"failed to register reboot notifier: %d\n", err);
+			goto err_deregister_fdev;
+		}
+	}
+
 	return 0;

 err_deregister_fdev:
@@ -2914,13 +2959,13 @@ err_depopulate:
 	spin_unlock_irqrestore(&data->lock, flags);

 	of_platform_depopulate(rdev);
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	fastrpc_channel_ctx_put(data);
 	return err;

 err_free_data:
-	fastrpc_release_reserved_mem(data, rdev);
+	fastrpc_release_reserved_mem(data, rdev, false);
 	rdev->dma_mask = NULL;
 	dev_set_drvdata(&rpdev->dev, NULL);
 	kfree(data);
@@ -2933,6 +2978,9 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 	struct fastrpc_user *user;
 	unsigned long flags;

+	if (cctx->reboot_nb.notifier_call)
+		unregister_reboot_notifier(&cctx->reboot_nb);
+
 	if (cctx->fdevice)
 		misc_deregister(&cctx->fdevice->miscdev);

@@ -2946,7 +2994,7 @@ static void fastrpc_rpmsg_remove(struct
rpmsg_device *rpdev)
 		fastrpc_notify_users(user);
 	spin_unlock_irqrestore(&cctx->lock, flags);

-	fastrpc_release_reserved_mem(cctx, &rpdev->dev);
+	fastrpc_release_reserved_mem(cctx, &rpdev->dev, false);

 	of_platform_depopulate(&rpdev->dev);

-- 
2.56.1
