Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795958737;
	b=jbtWVniFjKYcO4NXWnpGEBcAr5rCxciRXBPJfvxhFrISAFpijn2ZXlbulp34wxSt+/AE
	 R3DI1gCbs4gJYCtzGgh8L6x3W5yChAK1180/lt6vpfaQC/j+drT2LdDeIrRPqcrteiYUp
	 KhcE1s29S7+Qa+Ghk5r5sk6Jhl6KQ0ucNenLis4o3wKspytlsjIqVDTBzvJ4cScVFviaR
	 mJxDLMXDJKK8kA+UDxlffIIgmcIHykChTlVDaC6cyo919k5k7RgIyFQmKHtyekO/YffsO
	 a8uZsxVcb3DDe3wGLlsk8QK3JolGpstG22OzTl5UxTRKHFJ3liiJFbaagWoIEQm3Ftg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795958737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
	b=5DHJrK0SyTFXdBRj7bON6IcJZP1OfTP+EZt6zWH0bp5hsyi8Z/WgX+5/ogfxBfRIVISF
	 44c7cOCpSD5/kFpmSEasBncgr6EulRh1+vRluz3vfxt0pt2zYyVREZNLjwTgvJTpoeVHr
	 QFIQx91bWog3IcpahvWekhe2lMLjAmcGrF2nQBxhJ3Luf1PnzFWDxSNT98rmZ5pl88j/9
	 d/FXsIreKv7Z2zhANRXuAc5aSQls20IO6SyAy2N/u05PTIPdAnrLcWz0HZjQJ5JiWfhFS
	 6DFjZV4GXyfIb09w86KDBR6+PaYShJNCtqZALhAjcD7MzYtPE0q6gKMHnV2n8uKS3Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346A4606A323
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 13:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 346A4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PA067Sue
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8a05b210703so4422946b3a.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 05:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795958736; x=1796563536; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=PA067SueiLV5jwxq+044nitFoRMcu8TrAhjPpmlHDkKqXII3ilmSPMVsr0G9dDP+3q
         Uk1e05eTFZnaHqADYuD5Q9IOZkJOIqSdm2DNj0rfZM2RXpowsGZAJeZJdAH/NZ+Gg6PQ
         VQHHiBPRH5E8hZeodYN3A/iuTTeq8wJv6lqRsdh8DxjIcOMcm4BjiURXThjyX/wcxQDM
         vAkqp6uMOIVPt1Nrl6HCblejthai+BJ1SOx6jaxkOoY3JBJGfr5WHPCSSdJfed1n2xLq
         GvFk+6KQNj3VT9Hfl99agZIOO5Hf1KqdR7k3JF/xzLDoRFOajIusUKI85+LCu59eC8aQ
         hMxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795958736; x=1796563536;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FwoFiahUVZcaaX5N5cfSTO7qj0y1qaTyEO+LrGCbO5M=;
        b=2kLr5ungjpq/ZwOKbzS9XjEPa03Hts2XQMTBLyRKnsDDNsld9vITuxAIJ4qJkP1FwZ
         Di5p37BhCWnlXLLVbZZxkH9NQy0qtfp0B+/ijI+cIW4D5tPwZ4AL3HA72gD1o+FTBkAX
         Jl7C0BdM53i0Ql+nJM8NAl/RR/gvqOQuXDcLTLZ1/faEJv3GQ/ZI/Ao0E+7NxLkCimQk
         t3xolBZR317x2nxSZqi6P5UEneDBZlv0eVMCQVdzeG8Zx54CtaDYQoMxjRtWK2H4EZEp
         L9HBKWRU0mVLh22sisMJ1MqUwPRy5rq5/fzsyUhc454qrSTxiFX49esTUJq5pgdKDsPD
         2iQQ==
X-Forwarded-Encrypted: i=1; AL+hErEtYDVstLT7OhQQufTq2JVXym6cb6G8ILSd2O2//wUr2WxlSqDcyGEKCB6gIZZx0uIfEM2aF60=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Boi3zvl1gwkg71/8QFCWcQ4DiZDsQzmJ3F3rE31yF+t8wF+Mf
	xRWiuZOl/ChZTvVu6ES9EZLDFkgHB/i6gbVIQxnVoPqx4gWbN3+a1+dd
X-Gm-Gg: AZFdTZcYrkEC0/ceNLWtpmwD7mcTtiXAf/vyaCc8GEiKT3AAHgPRYJN7pLbYSy4utZ8
	WEWwSa2lOx/S7eriqGL0kDBpTvdb/XpSla0oL5Auj8RNtJMKzDW74+ODypcFNos87uce8/kPWkA
	xoV0nu6bNOdiOG1I4cuVEYlkI8vhe85evvyWbVyrWF5QXeMWDJgNHG8xjUyIfuvHIENoPJssJSD
	KJuq/1QaPsgRixEakS30qnWPYDgugLd3vixRyqgKpJRmK4DTpFcfkL4NGtnSjOp9/wimgTDYEoN
	E7FVPIc1UGQYrYs9kE+zb1eIIXzF8KEATAz1+Af5efKxKuLwsOzJHreHLwEI01ClsiO4W3o5LWD
	B2wCqQ60vs2PFXwN1ZhGj+DyRnSLJi4ZAgM7H6mEwkfd9tEhTM3H00UgdpLhPezMbaw08KEGd9B
	hYZ8krBW1PNgCNRFWU6qXxXe7wd8lJo/eSNT2wYGHz/vNo4q2FV22Lmyi7JaUT60N43/Y5ySxrC
	/I4EO6ao8qQuXNU5WQpXJ5/vEGXmfIabPS2JCjLHasY+5L4yNu60CVLkZs7LzGZgDsaoeDomZzx
	gYdcgtbr0/szrMVHNJq46/vYs4HBceRMirs7HmkCa1LGIGGaDC74JtNyW7H4X1TyQHn/MOs/qNy
	ggq6VGgMP/marIWPoMAE8uM83pzgrYF94WR41gyClXIjSfOK75cATEhXdZQ==
X-Received: by 2002:a05:6a00:92a6:b0:8c6:71c1:e65e with SMTP id d2e1a72fcca58-8c87c3882f1mr30842211b3a.27.1795958736450;
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87343f571sm15470150b3a.34.2026.11.29.05.25.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:25:36 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/2] usb: gadget: configfs: free ext_prop data on property removal
Date: Sun, 29 Nov 2026 22:25:07 +0900
Message-Id: <20261129132508.387095-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ext_prop_data_store() allocates the property value with kmemdup() and
stores it in ext_prop->data (freeing the previous value), but
ext_prop_drop() only frees ext_prop->name:

	list_del(&ext_prop->entry);
	--desc->ext_prop_count;
	kfree(ext_prop->name);

and usb_os_desc_ext_prop_release() frees only the item itself. So every
rmdir of an OS descriptor extended property that has been given a value
leaks that value.

Reproduced by creating an ncm function and repeatedly doing mkdir
functions/ncm.usb0/os_desc/interface.ncm/p, writing type 3 and a value,
and rmdir. kmemleak:

unreferenced object 0xffff88804b79e000 (size 1024):
  comm "bash", pid 9567, jiffies 4294950045
  hex dump (first 32 bytes):
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
    41 41 41 41 41 41 41 41 41 41 41 41 41 41 41 41  AAAAAAAAAAAAAAAA
  backtrace (crc 2fcade99):
    __kmalloc_node_track_caller_noprof+0x4cd/0x880
    kmemdup_noprof+0x2b/0x60
    ext_prop_data_store+0xb4/0x300
    configfs_write_iter+0x307/0x500
    vfs_write+0xc11/0x1140
    ksys_write+0x121/0x240
    do_syscall_64+0x132/0x7c0
    entry_SYSCALL_64_after_hwframe+0x77/0x7f

Free ext_prop->data together with ext_prop->name.

Fixes: 7419485f197c ("usb: gadget: configfs: OS Extended Properties descriptors support")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/configfs.c |    1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/gadget/configfs.c b/drivers/usb/gadget/configfs.c
index 51df6d1d1487a..46a2f1c6308c1 100644
--- a/drivers/usb/gadget/configfs.c
+++ b/drivers/usb/gadget/configfs.c
@@ -1450,6 +1450,7 @@ static void ext_prop_drop(struct config_group *group, struct config_item *item)
 	list_del(&ext_prop->entry);
 	--desc->ext_prop_count;
 	kfree(ext_prop->name);
+	kfree(ext_prop->data);
 	desc->ext_prop_len -= (ext_prop->name_len + ext_prop->data_len + 14);
 	if (desc->opts_mutex)
 		mutex_unlock(desc->opts_mutex);
