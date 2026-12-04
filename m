Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382808;
	b=kSQZg+8RmS7x78oYeS6Dzvb5hpFEzCiDCqC1QYp84MnzDM6FyqU/P5lykgDbaSPIl77z
	 smg9i2QFNQfJ37c1GMGeLbt/G7NQPzkuEu8jliEJ/WTxYNyr/wTN/RSHqrDtDI46EgRGW
	 GoZt9gdqDjHs+/Dck4ToN98+mHQc7onTzUG+B8h5iB7OdcDeKC6I3kuwwirW0lrI05aYs
	 W2C85+xVs1hU5XzeJTJdhAjFWe27mHOBvn/f0wf4XeDHDm1LZgdLDFENd54Mxtr9IF4IL
	 P2xyD3AcTECAASqDDF5TNum1vAvECvRL9hM/Xs0Gb+rgbK1oA19OCPYFMkbouoSqqQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jtoqN13KI0MYxUS/b22rVQPUveSg4JUxIVwf762ffn0=;
	b=HXFhRLPhoEVXlXgTIMYI1htAwAFfaEM0vNK2ldOQrnAyq3mBEhIou6xudTBwRh8Exlv0
	 N+mKWOlkU7AF8mm7oYWZJCEEJSKs4+uTPmFAzFb4Al1q0UVkQ6DpEVv2vRm88Z1fPwS8d
	 7zgwZNXunfQD9sCtI2bp0mjjg39YlESzn3+McTBmfpsDjNvBuywczsp7Slnu48cBlmync
	 qH7M1/U7d0eOtJ6uN81mRP2QO+kcAP8pObXqcTeYlGa4MoKkPnpsnbgOO+jnTQzVJG1Jx
	 2SeYcp/Xqew0bS5gwt7FApOfDtRVIB+pFKsyBoaahk6n+93uqL/IUalFL2iYt9322DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSJ57Kcp;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09380606A685
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09380606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GSJ57Kcp
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so416522b3a.3
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382807; x=1796987607; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jtoqN13KI0MYxUS/b22rVQPUveSg4JUxIVwf762ffn0=;
        b=GSJ57Kcpb/ZRI+pkstQxwfcJvIkL/7MDJamxcMsVnaz/hTeyZVpM/ZRfh1DiXqcIGX
         xGDVieWTEEPLjlQNf1x5Fv1IAb5GaOJ3OtWU3BjYr9l+U3VE1trUjzd60iQHRVqXGZ8L
         6WoPou5m0b2YrgfH3XC6wTUX+QymaLuKe282irPrQ8TRJMSG8jdXWiwh2cspAdY9d4DI
         foZWrTA8Bk29EX7d3Vlu76CGQQpFjVnLVWF9KetpZiiFBI5UgUZXSRqbmfpK91yRz1fE
         GQNI3JsJkrv0kswOERUHfKILobLaIErK4fLuci0tvg0NEzH4Z0NF1uMMYM9EW22wQHhQ
         qlxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382807; x=1796987607;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jtoqN13KI0MYxUS/b22rVQPUveSg4JUxIVwf762ffn0=;
        b=wo6/8GHV4FStHQLr4toqu7sKTjOK+LpQIdZDPXp3e0XD0Gq3zrQoXjwIm3D8b2Uq+N
         V78v2kzWmaB4CKkFOVposLbjqcUauaXz4RDkjd79Y0q7Av03WVcZGPgLUaHdOik5GMuQ
         hpzVrRAa1bQMn4wk1YyP/MGL1Dx+c4OG3SfjtmfiLMiOzix/Fbdmxj6cqiOH18fx4QxG
         22Jl+CncTB6eP2lhFLdeCILUGsOiTubrSfuUlVY2R3akJ60tDFiMMd9O6r9VhqjdHx92
         Oc2cf0PJNbGn/Wqr8ydmmlAxWNVFocESoXePLf+tPesv9kUvjwVJzIk1kDKCNpXzdmJj
         iXwA==
X-Forwarded-Encrypted: i=1; AL+hErHuH1Z20xW2du5m3Acf1wJgPNxR7TZ37AEh6FPEQRi1C+shQWNkCJAoGKn3UWrj6JtXidUVgKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/blT5jcmHA57YWyPoALDEm7m4npBarMm2r4745Zko1XPhHOvHp
	Ud56146bmzmaNf7rmk6izWdzAYS0aA1y+a2mgTXthb0yfl9WcyGhkDMV
X-Gm-Gg: AZFdTZds2UxdEuSFimCqrm5jkODLTLF0BVYBMKTnbGewDA4kUVYXqSTJJ4QzvO057M7
	lC8Sommg0Youfp3143ULWiy1A+LVSEtgUKC3CXs3xPY9ysRRATY2BaLGUGvwS/ep8zrmV/gsdKW
	luicpi5sIF74yjt6ZFNQUxMcb3N3A1gW+0096vzAbqGAyvOCKjnSjXP6XyR+vYlxhnwLxzDLmGL
	A/q2Zw5SlKWt+7PCrC+1AENd2XYSufqkLzu75OyeAunlXMoyp+HF6X9OHRdAxcWaWYYWKRkAErj
	iSjDlmblZ4ql7gA7VTviPCJ/y5+cl+zXCzmP/k9cLsoT3Il6kKOggUMVtkLM1WI5sfgPaxJIXkB
	cmJ41Q8SSDk0TKFCQAihyfD7V7HEGbPyP9wesr7Sf3V7HsFsAUEoNmL8WGTr75TSpuFchQ68Yds
	FR6H69LZwv6er1qUCFJdteq2WG+FETIafAUb8XdUgNU32lJQuZThE1ivGblD6VdmyBou/2FFiYN
	6t6oHzBPY4thiBBTVrjZd21bqumE/Yp2pFjbZ3aEtqUSBHx+mhnh7y9t2lEVtKjHki5IpQnRc3L
	Es/MSe4gq3EKjqrOpM5Fxy3ic6/mKRwnNaw8IAfln6l4ZcHiLWH3vSnJRsy5suQZxOEdDDDuLae
	EzZJy/46SjblQsiQOgE7Un7eiX+EcSe2/Qp4vYzZvmBuVzGHB7WXHqQr51Q==
X-Received: by 2002:a05:6a00:21d3:b0:899:27b5:214e with SMTP id d2e1a72fcca58-8de2da15e73mr1494010b3a.30.1796382807091;
        Fri, 04 Dec 2026 03:13:27 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fee00sm1329614b3a.18.2026.12.04.03.13.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:13:26 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: gregkh@linuxfoundation.org
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	nkapron@google.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] usb: gadget: f_fs: fix UAF read in INTERFACE_REVMAP ioctl
Date: Fri,  4 Dec 2026 20:13:21 +0900
Message-Id: <179638268904.917654.4905537541576241323@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <2026120308-corset-mushroom-abb1@gregkh>
References: <2026120308-corset-mushroom-abb1@gregkh>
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
inside the revmap wa₩lk while the chunk is freed.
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

Sending from a different address than the earlier versions.

Fixes: ddf8abd25994 ("USB: f_fs: the FunctionFS driver")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
Changes in v3:
- Use guard() and scoped_guard().
- Link to v2: https://patch.msgid.link/20261126-ffs-revmap-v2-1-445e86b561dc@g.skku.edu

diff --git a/drivers/usb/gadget/function/f_fs.c
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -688,8 +688,8 @@
 	long ret;
 
 	if (code == FUNCTIONFS_INTERFACE_REVMAP) {
-		struct ffs_function *func = ffs->func;
-		ret = func ? ffs_func_revmap_intf(func, value) : -ENODEV;
+		guard(spinlock_irqsave)(&ffs->eps_lock);
+		ret = ffs->func ? ffs_func_revmap_intf(ffs->func, value) : -ENODEV;
 	} else if (gadget && gadget->ops->ioctl) {
 		ret = gadget->ops->ioctl(gadget, code, value);
 	} else {
@@ -4221,7 +4221,8 @@
 
 	if (ffs->func == func) {
 		ffs_func_eps_disable(func);
-		ffs->func = NULL;
+		scoped_guard(spinlock_irqsave, &ffs->eps_lock)
+			ffs->func = NULL;
 	}
 
 	/* Drain any pending AIO completions */
