Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798419587;
	b=K4u7r36fTrU5xBIRETCxXdALeSs5NviQT46IBVxmb0zgUzcL5VZ1FOuMGmxKV7Q/iEQM
	 +Hke+PS3/wE1uqxq3nybouyIItiKFIlDMOgKZl5wfZrxjVam8zskT8fCiQYo7DBKBQ6/R
	 glTfIuLjVQJH0Ou6lI2tOOWAySnKO8yiv4SzpdskgEHgmxc5YjIVz+JwgJKDVaBwJtRdL
	 qT1Puwq+SQeqS67wyODz080xuoxXQkHm29LUiZk9T5UF+sBtOyU5Mtyzt1F2h9upImcwS
	 cNpqoBsQKsAEjH0AC0E8oZ3SP9VN7nUlW2BAs7IZI2y3R4cQaRlxnz4dn0DilzvjUjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798419587;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
	b=lnkB5V1ahJ/8mUYcVwLaWnedhAViO/ygQY1vij9jMWL/XCOl4qHUzPyRJ4wHV2+H4ni3
	 NWCcYiW3dhhpMr9sSRgydIidGAwCbFd301JabQZhSEWhEaRy9kl66VAEEe+EWTV3AMxtb
	 4pIJAoDmTxY28uHf+36bBf9SHGx9Pyhd/f9jLstP5pB/vUZEXe2QCsGQPF0cNTnJ9CmlY
	 Xzg1eg185y74/mwT/vyHglBfx3tJJXKNXnZd9Ocq6cr1PyR6ZKOLugANMaZl2w9LI+GJo
	 X0qp1gC7Et3ZU3RDNgayqNUmWzvIfmOtcGClm+NnXfdJu9ssE/o/ksvwGJXy4fvhVOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dcgk2XRI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4A1606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:59:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4A1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Dcgk2XRI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so7481398eec.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 16:59:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798419586; x=1799024386; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=Dcgk2XRIRICZCG4+IsHMPaujy+ekHinRGsdiEFFpdGZGLBDOqHRgi6BkZSjVfvIyP3
         7+RjoO2wl9Tlly7xw/Rh9cJP5stYCd0jHob4XFu4Y2QFraIx/yPXjuR9hWUqflEBBn0Z
         68Z5Sca2a+jtLIfaP25khsIjXvmHfBCZGxtZD02fV6hUFDZtewhd585oadOo/Xd1OQ1P
         kasjZRUVMFvnl4OBC8ZdD0qPXXnZpcFu0cZ8ZjBfmLWA3QMx8neTn9wY02D8ASm0PqIo
         1LQM2W9XgoZkQUXBWpw2Ze1BKke2SRcK3k5GDKFnrXItPmCqCVtaUXIqwmXX47p1d/Ah
         2jPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798419586; x=1799024386;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3E5mWGTuVg1mhFKlZvlIEe0Zpm+pLMhvctIl0VCF/T0=;
        b=fhXYOCYQlOP9dq1UtNa8AUBewuGs4N987e3mlDboSQVxgqVZ5r2F0tVrrfHB7rTNd4
         7HS1X/NJsPxd+GPXVn2kc6URLV7ZEU6WYJeT1WdHa5/vYoe5/JyP+t75fUqkUzImLMC/
         E+tlFi2UfBpAb6pHnUMQCwCrM14eCOiNPyTdmv8BfxiQonbuTFo0UMNJ+Qb5LWQmRFKD
         0muMFI1zpYOsOs9412OKiYzUnbMgKtz2sVmLik6M1VeMSEmNj234+2NNuVdSMUyppfPS
         r1IgM/9lggT9yW3sxWhhIL7Wdul6DJuS6A2C8hFT9dzQP4wty6y3kXwb6ojDMXpa1Dfl
         zCcA==
X-Forwarded-Encrypted: i=1; AL+hErHTqdwOd36h0zPyXYS9kcNJk+gp9jOx3yJ2ne3535LjInRl1tCuefhk2IZGmfPG9Qzf4tzAb0s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzaJ1osgwWFmgTqRs/brp0lkVMvuckfJ2TKNtKGjY4a2KT0SKN
	NGNvn+TAtODO7bcCUyhi5I3ft9dU6CkVL89K9ElVkjXLv3vUCv6Ku5xI
X-Gm-Gg: AZFdTZcq1rMPyyYYAJTsfsx2tJtmNMECgtGigPV03OPll77gSGXys7fwTopHPEZv5hB
	0MzN1GiCUmCbowI9wj1KCGLbU7e1on3PtRd8AXvwp6o4I7ZiW322/fMDqbWWBrfzIr0AfVpa7Qd
	x/9ciG4BTKUiG/yfotTOBM4UMFntAAMn1ReRnif/d+SHzHjTO3S82/ILmYep45plSq+O3BJaggy
	yWhKDG3ZLAU1lT3jMCDhlu43JU/8txSBHGsGprXksjajwrmsgn7AVejhUWC0BOuBCbMxbp0U7B3
	VCern02CLq5TP4QNoO88Vo3rWllFIidXbETYdXcxQENhOMD+8HTOCXF90Qx2osDFlndTG8hEDJs
	3GBG9gy00cmqo3o24XW6K17ju8ZoyebTalHnIkmqskKBTkOpWGi36ey1HCRJnVvdc58lrd5cQXV
	6yxAH6sgo6aKk+IAX9P9GevQzC7GMKW4nk7yxlK+UMaQ3rluB4E8hS3h2zdkn2ARyfJyfpZsvrs
	Trh9VKjWEWGbxjeX4MKCcyTkj+AjrR0xb2BoXDOmPzYVuQhR77VTMTGWsxgsYO58W210AC6ceHC
	1Y+ijU8P1XxNX2/7/DqeL0oqv/avmdGGLBpSMsclaZA3R3j+29/4W05zx333ooRrOeUUQl2gFJ3
	ZnVSawm54xwpi
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr28681826eec.32.1798419585882;
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
Received: from anon-laptop ([2401:4900:8903:521b:2e71:6672:3c24:e06a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm37276962eec.2.2026.12.27.16.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:59:45 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: don't pin $DATA attribute inodes in ntfs_writepages()
Date: Mon, 28 Dec 2026 06:29:39 +0530
Message-ID: <20261228005939.1991017-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ntfs_writepages() holds an extra inode reference while it submits bios,
so that the final iput() of an unlinked inode cannot wait for writeback
from inside that writeback.

A named stream inode is unhashed when the stream is removed. If that
happens while the flusher writes the stream back, the iput() in
ntfs_writepages() can be the last one. ntfs_drop_big_inode() does not
keep an unhashed inode under I_SYNC, so it is evicted, and evict() waits
for the writeback that this worker is running:

  INFO: task kworker/u16:1:48 blocked for more than 20 seconds.
  Workqueue: writeback wb_workfn (flush-7:0)
  Call Trace:
   inode_wait_for_writeback+0x219/0x320
   evict+0x2e1/0xa00
   iput+0x680/0xb20
   ntfs_writepages+0x2bf/0x350
   do_writepages+0x234/0x560
   __writeback_single_inode+0x128/0x1760
   writeback_sb_inodes+0x6ce/0x18d0
   wb_writeback+0x224/0x9c0
   wb_workfn+0x126/0xc80

The flusher never returns and later sync() calls block behind it. An
unprivileged user with write access to one file can trigger this with the
default mount options by writing a stream with NTFS_IOC_STREAM_WRITE,
calling sync() and removing it with NTFS_IOC_STREAM_REMOVE, in a loop.

Don't take the extra reference for $DATA attribute inodes. If the remover
drops the last reference, evict() now waits in the remover's context and
the flusher finishes the writeback. Base inodes and index allocation
inodes keep the reference. A stream inode holds a reference on its base
inode, so the base inode cannot lose its last one during stream writeback.

Tested on ntfs-next with KASAN and lockdep: the reproducer hangs within a
minute without the patch and ran three times for 120 seconds with it, and
once more with a 500 ms delay added after iomap_writepages(). A stress run
mixing stream removal with create, write and unlink of plain files was
clean. The hang also reproduces on v7.4.

Fixes: 77dc384207d5 ("ntfs: avoid self-deadlock during inode eviction")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/aops.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/aops.c b/fs/ntfs/aops.c
index 9705cf18215..b03d5f647e1 100644
--- a/fs/ntfs/aops.c
+++ b/fs/ntfs/aops.c
@@ -283,8 +283,13 @@ static int ntfs_writepages(struct address_space *mapping,
 	/*
 	 * Prevent eviction in writeback to avoid deadlock in
 	 * ntfs_drop_big_inode().
+	 *
+	 * Not for a $DATA attribute inode: it can be unhashed while under
+	 * writeback, and then our iput() would evict it and wait for the
+	 * writeback we are running.
 	 */
-	if ((ni->type == AT_DATA || ni->type == AT_INDEX_ALLOCATION) &&
+	if (((ni->type == AT_DATA && !NInoAttr(ni)) ||
+	     ni->type == AT_INDEX_ALLOCATION) &&
 	    igrab(inode))
 		need_iput = true;
 
-- 
2.53.0

