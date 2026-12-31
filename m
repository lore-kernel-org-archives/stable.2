Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707999;
	b=fQLYv74NjUggMFelThHSEJKTIKqCDv36+SH7fzGTkBDHhL8+cnB3vOyKRgkGBKeRB7Vv
	 OkeoBIe5WW7M2OFtpvkjswJX+F5dYkflIV/SJEfd8+yJTBFmh41FK8UlOAnWG42qCJtQZ
	 NHTE6I5FkpRJp0n7s1hoacjSrGCI8iEphCJ6wQs7vNW4uU2W3NRWV+Tac73hrLvA8EZ/e
	 YD74ReD+BZRKfR0Ejo6CvJrsPkWOMrHKycJjppjSORNdI433E4UXRIWZzdQHLFXK0GTXg
	 ieFbgqRp18ODOaxZDISCFXIHCASSpv8zxDqzwRxrsbF7QdtNYSUeNBOiXOkmW8LNOOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
	b=NoxR5BSJRiHuFng+H6pPcEug5hdU4+yFCKcOzr/tkApXRakiG5H6S80wo7xTp7m/ghy/
	 pWyUfRYPi/hCWLx2HpCVbXv7GUlvf8zLTTKFuZfdvDUZCmAFs0/3+IFi8ZspoNq5MMQth
	 t6Yv0Rt5lP3Unv6iKi1OcW+98t1wutnRrRs7HZFRpAwQLjgapucsm6l/LBDjo0GdTs4Cy
	 SGrHKlBQUopEZqAc/9rKGhcAUrW4YUVnIwSvbEi5dPdmslOOD7HwX6/NQhaD81bu7Gwg3
	 Gkm7c0V38CHN1EqtUv0z6Yb58WjYhbfS7joFMoIgWWbdKLHjqXka/eIN5dISc1YuX5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AytOQ/nG";
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 370C3606A684
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 09:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 370C3606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AytOQ/nG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8156d20cso9360675e9.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 01:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798707997; x=1799312797; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
        b=AytOQ/nGGTZpJQkRn70BtfTHhJs9UFaAxCCxkvD33V/eaT1lVqhDPnP5bhhL+sXsC5
         tGU2xZmiA7mOGSth+g2qIGZAj0gp4u2/NJh/tPQN8pBoKDL2gxrm8pUicHK9ocYwxHta
         fea1GsH5jqmj1LL3v6t5xM/JwMqKcvTknWO8SjDBCAG374gNkaP9HnYsI9dvZuC4ZwHZ
         4+GslZYk+2eWeirtk90O15XeXK+af3SaeHEnlQYauUH+/gAxy276x29VCsTSxkW50Lz7
         0KJMxI32QZILS+A5NwbQ/Opkja54Ei4A6DUG16FvXjc6VH1GUBoqS6bdnUTO9IS2QrsB
         oCLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707997; x=1799312797;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=imIHZFxQGz+Xzp/DEF0/uCi8LsdxY5zTe4dGhvKkjU8=;
        b=IKs6PTp0aZu/H2DgO6/TKTof6r02tLq/LNHpiBkSNaWdRgSA3GsS6vGuTSH6RHMvUi
         G1J3b5s4sGsuHb6PyrMpqpoHnk55OXEFOzCWTkGhWtPZ1k1sHlw8mSA1zbPgLFM1I024
         17kx1yV/vaQAtUfrsckFFh7lUm+Uwr/r7cMXVSsv7Zcri0GzboEj93yGVrweGGMmvYSR
         irsjNyomr9o4TVyy7ReDDCF6A486OyyQ61CaZGA6BX0h4E4F4+R0mN5Bd2BEMvOeWxRJ
         fCotsXgGsLHMLmzZAU84ZV5ldV4Jsg92IDarsDIlZlROHrc+6jBqoHCMgw1gqg/iwFdR
         biLQ==
X-Forwarded-Encrypted: i=1; AL+hErFJyJkpFFIjaMRVIU1SBbDmF51pYkd3+xzBUZW/YB0oIpOiDKJJp/fmH+LxIMVtJS5V5nsVpFs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJODyls6393WmjCp8//p0SvMagHtCjrErGjZp+ch551yxWUUQ0
	O0THICEOfmNr9RDb1BdTHknCBNyzWBh5VAhSd/Eyk6lm7AdokEPi355aDBMqxDBs1g5Vgg==
X-Gm-Gg: AZFdTZcKp4ipRdxE0tiKMWntKO18BEfK5+l+8N6sZuacKOExLvaad4co9o3FqPPhjmF
	fF+z+ISoJ/jfIv0uPH8J9fDYsIiXkRIo+OLQFr/jgJ0jee/bFZdsKqk1zc6pFIxhYy9k5QHrNU5
	yYBGQ9w2CyMRdsQLkfe2jTcZ8qGCnh2hb0/HQDxiWONHIDyemgqrdEbJKXFVcZllc4tAj5I/URa
	igeoKFZlOZxqHs68fycdiLVp05LZ2sxnIYxPCdzqsF47uNLnZgpKa2c01ZSn8hNFBzhk0bVhRlT
	PpGY/6WrC1qJ1UllXYHyQ46It+E/y7fc99QUpUsXn3ViRTlP5okmrPDHazcyO/afYqMPcYdxZRU
	b4XYWJquwf5OFuurvnaA98EPj3c160AIhvYfx1f1i3/3QRzMed+mzd7E79X4k65RULbf+K8oZPp
	5T1nyUXO7y7RzpaZWz3es0IxhOJot+5mn9YSQOTCvX3jicwJn5Mkr5Bl486B7Kbodq+wUb1ooYI
	woWU3yRX6d3SQShs9ZSWvSkbV0K1o3P4AWGn+L3nWdJmpBWRqAg5wTZIaOUvqOmlgcZgaNtsq+F
	mPithh4Nvd2Ghst2xcyDV5L9sDb9dCNjMs+RaFh7Q6Cw3Ktlr6qKmARKvv2F78TQ/zcxTBsGsg6
	gX+g+RtWbo7bMXRqfOMDg9PcDHZkWY/KdOTJPRfe6ho+GXNDyqFSr
X-Received: by 2002:a05:600c:8b74:b0:4bc:3a46:f6f2 with SMTP id 5b1f17b1804b1-4bdcf88f4ccmr450069745e9.1.1798707997327;
        Thu, 31 Dec 2026 01:06:37 -0800 (PST)
Received: from aether.tail04ad90.ts.net ([5.176.99.166])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm744832295e9.1.2026.12.31.01.06.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:06:37 -0800 (PST)
From: =?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>
To: Neill Kapron <nkapron@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?q?Micha=C5=82=20Nazarewicz?= <mina86@mina86.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-usb@vger.kernel.org,
	=?UTF-8?q?Yi=C4=9Fit=20Turan?= <yigitturan29@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_fs: fix use-after-free of the gadget in ffs_closed()
Date: Thu, 31 Dec 2026 12:05:51 +0300
Message-ID: <20261231090551.1196677-1-yigitturan29@gmail.com>
X-Mailer: git-send-email 2.98.0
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

ffs_closed() looks up the configfs gadget that owns the function, drops
ffs_lock and passes the gadget to unregister_gadget_item(). It takes no
reference, so the gadget can be removed through configfs in between:

  close(ep0)                         configfs
  ----------                         --------
  ffs_closed()
    ci = <gadget item>
    ffs_dev_unlock()
    FFS_FL_BOUND is set
                                     unlink configs/c.1/ffs.x
                                     rmdir configs/c.1
                                     rmdir functions/ffs.x
                                     rmdir <gadget>
                                       gadget_info_attr_release()
                                         kfree(gi)
    unregister_gadget_item(ci)
      mutex_lock(&gi->lock)

  BUG: KASAN: slab-use-after-free in _raw_spin_lock_irqsave+0x35/0x50
  Read of size 1 at addr ffff888005d6a350 by task init/80
   __mutex_lock+0x36b/0x2ab0
   unregister_gadget_item+0x25/0xf0
   ffs_data_clear+0x45f/0x580
   ffs_data_closed+0x226/0x880
   ffs_ep0_release+0x2c/0x50
   __fput+0x361/0xaa0

The call used to be made under ffs_lock. That kept the gadget in place,
because removing the function instance ends in ffs_free_inst(), which
takes the same lock, and the gadget directory cannot be removed before
that. Commit b3ce3ce02d14 ("usb: gadget: f_fs: Fix possibe deadlock")
moved the call out of the lock and lost this protection.

Take a reference on the gadget item before dropping ffs_lock, and put it
after the call. If this turns out to be the last reference, the release
only frees memory and takes no locks.

The window is short, and removing a gadget through configfs normally
requires root. To hit it, a test on dummy_hcd closed ep0 while another
thread removed the gadget, with a real-time task delaying the close. This
gave 26 use-after-frees in 14724 rounds. With this patch there were none
in 20400 rounds, and no lockdep or kmemleak reports.

Fixes: b3ce3ce02d14 ("usb: gadget: f_fs: Fix possibe deadlock")
Cc: stable@vger.kernel.org
Signed-off-by: Yiğit Turan <yigitturan29@gmail.com>
---
Note: AI tools assisted with the static analysis, with drafting the fix
and changelog, and with the QEMU stress test. The code change, locking
invariants and test results were reviewed and verified manually.

 drivers/usb/gadget/function/f_fs.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/gadget/function/f_fs.c b/drivers/usb/gadget/function/f_fs.c
index d003f85156b0..b73cffe13f35 100644
--- a/drivers/usb/gadget/function/f_fs.c
+++ b/drivers/usb/gadget/function/f_fs.c
@@ -4459,11 +4459,14 @@ static void ffs_closed(struct ffs_data *ffs)
 	    || !kref_read(&opts->func_inst.group.cg_item.ci_kref))
 		goto done;
 
+	/* The gadget can be removed as soon as ffs_lock is dropped. */
 	ci = opts->func_inst.group.cg_item.ci_parent->ci_parent;
+	config_item_get(ci);
 	ffs_dev_unlock();
 
 	if (test_bit(FFS_FL_BOUND, &ffs->flags))
 		unregister_gadget_item(ci);
+	config_item_put(ci);
 	return;
 done:
 	ffs_dev_unlock();
-- 
2.98.0

