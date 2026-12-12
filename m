Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797064610;
	b=lRtBAo42Ar6KPxvGxd4gAswRVUPTVqB6jks696yD4BgZL800ZLflfVJcUoLHoIhue9UI
	 U90XrocVmddrXQVvXX2DofvGu810bhq5SHfrBxat2mdT0MdZrL64ZHkW5Z3c/AyjKkI2s
	 jUyL16gXR+FnTuH4SdoOkQasPBrKAgKD7VM6u8olZWfYRYcyMQgmq2jgSHMMEQRB+Xci5
	 G8VQlB+KYvPfzewZ/HG68T6Y6BRdJsE9rDrE27AXN+QrRF6LmsAu8PshDr2nOMSkE2MkX
	 04/n84bADr7tCI8zPR4DfF/gZlpzzpOp7OC9JhnXYXCCMiCl1hzeILMvdZaNdBZMvEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064610;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=;
	b=W1qvOexaY9S8XyRAQHvI2nVzQKFSom5DoRChBirKEF5okNezZ/eTz8qTh7HmrxDvQtsq
	 QHl3usAmQuNLr3BIzWKnxNbsJlgoi4QlKPGo0udAiIUwWnuaPSRIdRMBRLO74Lsj7GIE7
	 n5owQ7HHeVuMJHrD3CNrVw5tfb7voX8DAhf00EeDxGigFENbOLEIEXvnB2GhdkOCU5FjM
	 OPt3NMn1txfw0OxCCu71mTkFq0J4SXiJu4k6Mebh2dwwlPto19IIhj8Sh7g7Bd2IUvsFR
	 jOl5BvDSq7VdxYGIa0931/p0bVB2aqotX5cgz/3FMnD89pPeqsIMR4zGqFXSJp4rMcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=f5+mCRsH;
	arc=none smtp.remote-ip=203.205.221.164
Received: from out203-205-221-164.mail.qq.com (out203-205-221-164.mail.qq.com [203.205.221.164])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72536606A31D;
	Sat, 12 Dec 2026 08:36:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72536606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=f5+mCRsH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797064600;
	bh=W+JLi1fWLNvl71ejTuD7bt03j1gj/sp79PCiOozxUCk=;
	h=From:To:Cc:Subject:Date;
	b=f5+mCRsHqvpEEaA0XTciNu4zIx8r61/c++aIXix41tfarLNpErwFAQeDchEqZUcp9
	 dsNUPlVvVgZRxIyXsIRrwZFbo37PnoypBc0F+iqFsZLnq+KS5WdCa0rBz0Z+g+Up0L
	 yxoluoi8LtFkL4ENLv8YOxqtq1qahREsmsR3CEjw=
Received: from inspur.tailcf5bc0.ts.net ([58.206.232.74])
	by newxmesmtplogicsvrsza63-0.qq.com (NewEsmtp) with SMTP
	id 92521CE4; Sat, 12 Dec 2026 16:36:37 +0800
X-QQ-mid: xmsmtpt1797064597tjc93y67g
Message-ID: <tencent_E0C0A2744C4441B061783EE3587ED420FD09@qq.com>
X-QQ-XMAILINFO: MZtEYADUG4AgzIvZUFpUiWrv7i2xokZQmjFmUFoIuWKbMwPU0UAj4kauvUQHur
	 X89CQuD7SYPf3VgByoxRIxWE2KQV5rwJ341FOaEDsajHSPpeG9bMFdoninmRPvApnHUEEeKehMo3
	 n95+vgWj5ZK/k2j+Y0c1YI8RVboKzQxHS8rdczuLYneYu9WMGDVVRYyHqoGArEVRgG8pIv7fpJJ5
	 5Sc7vDgoOSDf+lBE1JC/7vYi6SVc8Omv+cCkQVqjiAD+psjVmSyFV8NIk691htLVxjHnbCJU5U91
	 FMQGkUBgGIn9W8qyqTGvXK/iCNPDlPyTRZG+7CFIZdARLw9xyDeFuCaHJv8NzcMBBM3xAsEyMXi2
	 As/7qJRiohxKm740Tw5m/hXftrWQ+vpkBmZO5w/8aZn/x7GQolJVNmUbUgDmpx6o68+P/HarfDqg
	 X3w+ozdgl8XjuqBuNqzLfvFTdtRH/10XWV5zmw/RojYsvcoPxkpSxYJOC8zEGms/GTNGD9sc32L5
	 zXBiCHoeZuDaHl6ck6NVxeweGeOeP0nu72lRe/C6HKbEm19LlzIpkGELRp3VPUXqbbRymNSyFS/t
	 Xb3NW13EmsRwcP3Z6J17zJmP1SeHLfK9mnuj4ZIrEBbLYsWMF93s/ANcggDNV/uF7/tyrR9GIenm
	 qixj1TdNv7JoLc6lP+BZ6HIvVMLbxKedpnNE0Vbw6n4BIUbM1IGBGAaZoz+Xblbo8aOub66RVOIe
	 qve6YIMXhA6K0IA3I0hjCyPcApZZMQenBdWfQ8kgnKhYJmuOA+aNm+6gXLi6HaCqM7UTuyiT+L5v
	 dnvaZqMkT2VexorwVB94+MzyJTc4HA8Wu8iLPtcSu96yMKN/W/0ec8XE5Pnbqabtd8xQgY0oVO27
	 lo1u7Us0pl3aXr6HOfJbJpwDJf7oa1oPi8jVBv4RkEApHxYBuflZzvfVEG1i+7QHhUTwXYLZzFLV
	 UX31HiBRVc436qzyrYL6M4qpZNiDkO9Nsuigd48KKZjYdPD2z+cXLq+Rxj18QB5IXUBRkerq8feY
	 RGcxqoMMlDAeqIgQMyhtebICrf1L1DOzFdBJdnUVWpvpUgANr4yQO4mECFUMShEY4+OLuzmg==
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Lingfei Cheng <chenglingfei@foxmail.com>
To: Neal Liu <neal_liu@aspeedtech.com>,
	Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-aspeed@lists.ozlabs.org,
	linux-usb@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Subject: [PATCH] usb: gadget: aspeed_udc: free IRQ before releasing the DMA buffer
Date: Sat, 12 Dec 2026 08:36:15 +0000
X-OQ-MSGID: <20261212083629.1113216-1-chenglingfei@foxmail.com>
X-Mailer: git-send-email 2.43.0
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

ast_udc_remove() calls ast_udc_cleanup() before devres releases the
managed IRQ. As a result, an ep0 setup interrupt can cause
ast_udc_ep0_data_tx() to write to the shared endpoint DMA buffer
after it has been freed.

  BUG: KASAN: use-after-free in ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
  Write of size 2
  Call Trace:
   <TASK>
   ...
   __asan_memcpy+0x3f/0x80
   ast_udc_ep0_data_tx.constprop.0+0x37/0xc0 [aspeed_udc]
   ast_udc_ep0_handle_setup+0x41b/0x4c0 [aspeed_udc]
   ...
   ast_udc_isr+0x2d9/0xa00 [aspeed_udc]
   ...
   __handle_irq_event_percpu+0x1a7/0x6c0
   handle_irq_event+0x65/0x100
   handle_edge_irq+0x235/0x4c0
   ...
   handle_irq_desc+0xb6/0x100
   generic_handle_irq+0x2b/0x40
   free_pre+0x98/0xc0 [l207_udc_env]
   kprobe_int3_handler+0x2ab/0x340
   ...
   do_int3+0x28/0xc0
   exc_int3+0x1bd/0x3c0
   asm_exc_int3+0x3e/0x80
  RIP: 0010:ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ...
   ? ast_udc_cleanup+0xcc/0x100 [aspeed_udc]
   ast_udc_remove+0x8b/0xc0 [aspeed_udc]
   ...
   </TASK>

Call devm_free_irq() before ast_udc_cleanup() to unregister the handler
and wait for any running instance to finish before freeing the buffer.
Do the same if usb_add_gadget_udc() fails during probe.

Fixes: 055276c13205 ("usb: gadget: add Aspeed ast2600 udc driver")
Cc: stable@vger.kernel.org
Reported-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Signed-off-by: Lingfei Cheng <chenglingfei@foxmail.com>
---
Tested on Linux 7.4-rc6 (292ac9b693fa) under QEMU using a simulated
device and interrupt injection. KASAN reported the use-after-free in
all three runs with the unmodified driver.

With the patch applied, the test completed without the use-after-free.

 drivers/usb/gadget/udc/aspeed_udc.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/usb/gadget/udc/aspeed_udc.c b/drivers/usb/gadget/udc/aspeed_udc.c
--- a/drivers/usb/gadget/udc/aspeed_udc.c
+++ b/drivers/usb/gadget/udc/aspeed_udc.c
@@ -1472,6 +1472,7 @@
 		return;
 	}
 
+	devm_free_irq(&pdev->dev, udc->irq, udc);
 	ast_udc_cleanup(pdev);
 }
 
@@ -1573,6 +1574,7 @@
 	rc = usb_add_gadget_udc(&pdev->dev, &udc->gadget);
 	if (rc) {
 		dev_err(&pdev->dev, "Failed to add gadget udc\n");
+		devm_free_irq(&pdev->dev, udc->irq, udc);
 		goto err_cleanup;
 	}
 

