Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796354077;
	b=WlrVlzSjNbWQ0mxXuOXhnnrENxCI+Jrgh/XM8zXkxiMwH9x4It/bqUxt0c+bUFZICU4p
	 OSBcKs9pLF3OAvGAO3kPZvWJRWiaz1f7Q/6W+qGa8qw9bocm7KNeAcrG8OBX2Rb9vDCPU
	 UIhas1ntJBOH4unCoUz4LHisqVrJsPS1Oh5FDLUOhYvmaDdOfmutIIXIeNF9Jrdj5//Bt
	 bHKThcrGoKz+lylSpAoufoI++mNp5pKCLjqEPkX6MYxNw95TMp46QrYTw/H6G+ZYiLAq0
	 gu4Z6CBgQfZRUiePLAFlzdkjYkstoZWUwwnG5MdEufLHYHI7KlVC9uiB5cK0cq0Q+3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354077;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=mb4lX6O1U/TIfEvTbzRWfxRYNS7YriVRYnUqg3gee70=;
	b=xeN9tjlkZ1HWC9Pf9hZgM+OomWkFooaoEV89Sao8A+Hpk2Q4hhU+W8U0QN/kuxI7Gb4y
	 MZDiYuz2bTSGdmgrt5EBVwEWJ8ZAMBPH45+rWMxxO+2m+17CdwVKbcQJLO6teKoxY6QGN
	 hwG32BGB8RLMip8oAQF6nA5MTrz2iyFxfgBYKtSU3nt8yqnwkNvUEWPg1hTuBSuiYsD8F
	 qp+c/oPCQ5Fx6Af1Bz5YLuPk7gWPPmAsC4kWTe9s+DvqtcOCnBhWvP6yuccx0E8S85XAy
	 OSzX5hOg8UKuFORwoc+Yq6Cpf/8VaGzLcH0v06gAAE9OfYJEbFO1DvDKvHVfATyPEQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CNzULhLf;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 915EC606A32C;
	Fri,  4 Dec 2026 03:14:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 915EC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CNzULhLf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=mb
	4lX6O1U/TIfEvTbzRWfxRYNS7YriVRYnUqg3gee70=; b=CNzULhLfU7iZ5Sr7jA
	J0tFsAHBYxPjJQLXOpsRK1IUC/C6N6yNbSbRFo89jrCQ8fKFLhObZCUgeG7v/HbZ
	S1/XryRhxS2XWvmc4wdghtZHj/6I5zhaLR7EPZS/o2SdOu4y0MMNwIiv/MNYjOvJ
	/S8cte8AiqtXmOabEHGpzCGBY=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wCHjxMKMBJrLCX4MA--.50052S2;
	Fri, 04 Dec 2026 11:14:18 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Valentina Manea <valentina.manea.m@gmail.com>,
	Shuah Khan <shuah@kernel.org>,
	Hongren Zheng <i@zenithal.me>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usbip: vudc: check ep0->req_queue before list_last_entry() in get_gadget_descs()
Date: Fri,  4 Dec 2026 11:14:17 +0800
Message-ID: <20261204031417.1758713-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wCHjxMKMBJrLCX4MA--.50052S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ur18Jr4fCF4DGFy7ur15urg_yoW8Gw1kpF
	s0grWUAr1xXF4fZry0yFs09a4F9wnxCry7KrySk3y5AF43Aw4q9r13t3sY9rs3ArWkZr42
	gF4qqwnY9rW2vrUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jmOJ5UUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7gptvWsSMAqkzQAA3e

get_gadget_descs() drops udc->lock to invoke udc->driver->setup(),
reacquires the lock, and unconditionally calls list_last_entry() on
&ep0->req_queue. If setup() did not queue a request or the queue was
emptied while the lock was released, list_last_entry() computes an
invalid struct vrequest pointer from the list head, leading to memory
corruption in list_del() and usb_gadget_giveback_request().

Check list_empty(&ep0->req_queue) after reacquiring udc->lock and return
-EPROTO if no request is queued.

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: ea6873a45a22 ("usbip: vudc: Add SysFS infrastructure for VUDC")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 drivers/usb/usbip/vudc_sysfs.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/usbip/vudc_sysfs.c b/drivers/usb/usbip/vudc_sysfs.c
index 47f3a7d51..531b16958 100644
--- a/drivers/usb/usbip/vudc_sysfs.c
+++ b/drivers/usb/usbip/vudc_sysfs.c
@@ -44,6 +44,10 @@ int get_gadget_descs(struct vudc *udc)
 		goto out;
 
 	/* assuming request queue is empty; request is now on top */
+	if (list_empty(&ep0->req_queue)) {
+		ret = -EPROTO;
+		goto out;
+	}
 	usb_req = list_last_entry(&ep0->req_queue, struct vrequest, req_entry);
 	list_del(&usb_req->req_entry);
 

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

