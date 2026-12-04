Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384278;
	b=ab8w7N0q4+EJ9mPnjceVLCgQ2hvncP7ubiu0/peuPw7EfTLCeLXQr0pM6E0avl9AOeT0
	 20SQJmy4kIssw62b25ke3Cdj/s0cefI1OQEtlsDnNi0rQZB113979x8oicQdkw/KUWGPu
	 Tiix0T7Q5cqrE/Hdusqq8KOROtz0JT6OpKomyR/4ludQvdmx+NYjZ4BcNKLwEmjFvzorP
	 6/98jx9b1fVwUBolV3tVxkV8ucdenBIGE3zg9LnjoAu8BegwfgF2tFhtR9d3F8qshA21o
	 zcBoQ18KuepU0mtfInRtiaUBXIBHVhf86hLNEEUlE6319CI+kEsSMJC3RPbB0y4jkWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mAG7S27OPetLIxNnINd/cEQ6B4cN5hSLJa0uRD9mg2k=;
	b=W/DIU4xsz6aBsW1qQw2UsbSib+8S7ssNBNfzxqm0UWzIl/D9+tRzmPztUAzvfkopWezZ
	 ZMQ3fN+KnfPI8GrUXXJUlCS+ggEJiLoaZ5XemANuhR1H4gzhj7t2OShlVi7gGog5qpv9u
	 +GBFkVd4AAal9eigSF5j/byM1DYE0yoQSESN5gzjto9PnSW8kY9uIr2hVgZ8Ni2L2hiOw
	 JnviSqNLyXDIqOf49XbvAv1W9b8NlbtE3A8Z2ZCwd3uTjcsocHFb3Y5sKdcGtytFT88Kl
	 BaI4Hx6PmU/ZirN+roRAg3+wh1zb/tSto6j0Z5ozhxcYZHr0eJb7e5SUaWQZBn9cX5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjANc+zo;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1C09606A332
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1C09606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BjANc+zo
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso341035b3a.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796384277; x=1796989077; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mAG7S27OPetLIxNnINd/cEQ6B4cN5hSLJa0uRD9mg2k=;
        b=BjANc+zofyt8HylCQSXa9f7+FT+padZnLmRZYz5yfkLFLzRt4XMDCkb0pVfQPYfrTg
         cn0ibRdlFKAIGacPDhQhxufDkU5s1+1nIdsdhCKjrFkabjger3y+aU6f6oudjEshDndi
         uE4v25YQHeve+JbISYTw/akxn81rUO8WaIgDFyIT2yOzAAg/wn1HAuD+4XutG2leEQB9
         ++smgV/82pQqm+Yg1yvVeTwD6MoN8nt9P6iYP0E4KDUE4nrgNBiz8L3e3cllMFSl+tBg
         z8Fsmq6MFWe98z0nsSlAZLojObffz86wTXlhZV1vUZ1eTee42k5IijouCw1Y/TfX0OTf
         /Flg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796384277; x=1796989077;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mAG7S27OPetLIxNnINd/cEQ6B4cN5hSLJa0uRD9mg2k=;
        b=ZZrwHA+ItTd+LVWMu4k+mhYAD+ked7c13RJiMCT1OE1tp0efr7PE8TrusnjIJLvPV5
         JrOE3ItsiKHxaCVC86Gb1OiAd/p1jN2X4nD4OJCvK12yrD/WOVMCX8FVSpWTzH5FbVo5
         v8+Dc3x9YeIXTFVIvZKTa+fXE8f0cngWMEijP958qEGNoR7izwXFBgbjbXol1bvI8lBE
         yQmpbfcvCTwBZ4v5TxypAjb4cX0/qS42FkdBUnRe4w8j9To0+ZnvGSdLrWVqTO918Ghl
         gQAMwUzZIP4wneaSOzb2b6A5CLmMoppmSY8o8G8qDLXZcIABeGUNMeZ2Ype1h4UmwkCb
         vTTA==
X-Forwarded-Encrypted: i=1; AL+hErHMDyw810MLK0s211cgQOAE4E8JqQxWj+oAjodT7u4JgFi6HIcFFhSX1qwZYDS3y2FdhgmpKzo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEBnMOXEYCDfjNQ8rqD0Mb4hY4J8hDXI+/xGEQz/O5oLy5PuxG
	n3FOUuhJGZEbQh4Xpx/+i9lFSy7ZFIU325vd1EddCgP7KFbYqY2g8pwE
X-Gm-Gg: AZFdTZdfYtQwnB81uf0SoHkbb4erKTLjrZkWaA82pE4UQyu2lLsq0wlK2+PuRnDGA1p
	P4BinpOfwUEXH/Lm9D/ZDup91G8Wou/Yt5p7vdz5NgWi3QgsvGAvvw9u1wGeBOax5rU75OM6h83
	0VXzvwQatmYGSyCaVCYia8zNiqVoFFCp7r55lcQyCahWRNn/BzikxddHDs68Szh9zy9iWL7ffvn
	VvBr8CRHDbVdsjyPx0d84cscMHMr8sUOhCIYnGPJNoUvq3h3np+pZzZjM8B7QdtujmbwcqS9BEm
	O0WEpdAjuSZ7OIYIO6OG1pg4O+GSU5tBxK6CZuZ6ytYWxatQqr/wQUNAsfpnCsxQvwahzOKvPAa
	zyCgDRP6OkW7iLoSwHLx0aI3Lupw6hEARh3ODjhS3pfWFaR+Y4vncSgN0EY13cqd6zAI5nI/ihN
	qmccwe5S7s7FIxkhaJgk1i9bkRvpL+8qVXlMWHScGY3XD6nsg+kiOielHxBljw7ZFHldVf88iPF
	D8LSg8JeAf9MTroJGStO7OoJinKzyi/jQSDpzhf3Qg2FWfBWIouOKP6AaVCnlM3pAql5t7lSwsq
	7VXtJmObaRGDFxeZSffiirpa7DfBisBeIcTP/KfgXuFrIwc6AkMsI2jbs2c2liy8VjTTzLI6iTq
	zZ4WK8B7IHxJI27HTyEQsbSaqBRPrep84FrTKWsnMuxIQJ0BTp5hRz9vXPw==
X-Received: by 2002:a17:90b:5306:b0:3b0:d070:3c46 with SMTP id 98e67ed59e1d1-3b5e060052dmr1417798a91.12.1796384276779;
        Fri, 04 Dec 2026 03:37:56 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de121f3f95sm1347146b3a.11.2026.12.04.03.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:37:56 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	nkapron@google.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4] usb: gadget: f_fs: fix UAF read in INTERFACE_REVMAP ioctl
Date: Fri,  4 Dec 2026 20:37:50 +0900
Message-Id: <179638424483.1056529.4365760725322283852@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-249675@kernel.org>
References: <sashiko-outbox-249675@kernel.org>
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

ffs_ep0_ioctl() snapshots ffs->func without any lock or reference:

	struct ffs_function *func = ffs->func;
	ret = func ? ffs_func_revmap_intf(func, value) : -ENODEV;

ffs_func_revmap_intf() then walks func->interfaces_nums for
interfaces_count iterations. ffs_func_unbind() first sets
ffs->func = NULL, then after drain_workqueue() kfrees func->eps --
the allocation chunk that also holds interfaces_nums -- and later
still writes func->interfaces_nums = NULL.

An ioctl that read ffs->func before the NULL write can therefore be
inside the revmap walk while the chunk is freed.
John Keeping noted this in 2021:
https://lkml.rescloud.iu.edu/2112.0/00724.html

The following is the KASAN log:

  BUG: KASAN: slab-use-after-free in ffs_ep0_ioctl+0x29b/0x300
  Read of size 2 at addr ffff888051b4925a by task park/9666
  CPU: 1 UID: 0 PID: 9666 Comm: park Not tainted 7.4.0-rc3-g666539eecdf4 #1 PREEMPT(full)
  Call Trace:
   ffs_ep0_ioctl+0x29b/0x300
   __x64_sys_ioctl+0x18f/0x210
   do_syscall_64+0x132/0x7c0
  Allocated by task 9675:
   __kmalloc_noprof+0x357/0x810
   ffs_func_bind+0xbd1/0x1b00
   usb_add_function+0x219/0x8a0
   configfs_composite_bind+0xcd5/0x17f0
   gadget_bind_driver+0x288/0xc80
  Freed by task 9675:
   kfree+0x2ca/0x6e0
   ffs_func_unbind+0x2f2/0x570
   purge_configs_funcs+0x283/0x520
   configfs_composite_unbind+0xae/0x210
   gadget_unbind_driver+0x211/0x520
   ...
   gadget_dev_desc_UDC_store+0x18a/0x2f0
  The buggy address is located 602 bytes inside of
   freed 2048-byte region (kmalloc-2k)

Take ffs->eps_lock around the REVMAP snapshot and walk, and do the
ffs->func = NULL store in ffs_func_unbind() under the same lock. A walk
that started before the store finishes before it, and every later
ioctl sees NULL, so the walk can no longer overlap the free of the eps
chunk.

Reproduced and tested in QEMU (dummy_hcd) only, not on real UDC
hardware.

Fixes: ddf8abd25994 ("USB: f_fs: the FunctionFS driver")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
Changes in v4:
- Read ffs->func once into a local under the lock. v3 read it twice, and the unlocked NULL store of ffs_func_disable() or ffs_func_set_alt() could land between the two reads (sashiko-bot).
- Link to v3: https://patch.msgid.link/179638268904.917654.4905537541576241323@gmail.com

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -688,8 +688,12 @@
 	long ret;
 
 	if (code == FUNCTIONFS_INTERFACE_REVMAP) {
-		struct ffs_function *func = ffs->func;
-		ret = func ? ffs_func_revmap_intf(func, value) : -ENODEV;
+		struct ffs_function *func;
+
+		scoped_guard(spinlock_irqsave, &ffs->eps_lock) {
+			func = ffs->func;
+			ret = func ? ffs_func_revmap_intf(func, value) : -ENODEV;
+		}
 	} else if (gadget && gadget->ops->ioctl) {
 		ret = gadget->ops->ioctl(gadget, code, value);
 	} else {
@@ -4221,7 +4225,8 @@
 
 	if (ffs->func == func) {
 		ffs_func_eps_disable(func);
-		ffs->func = NULL;
+		scoped_guard(spinlock_irqsave, &ffs->eps_lock)
+			ffs->func = NULL;
 	}
 
 	/* Drain any pending AIO completions */
