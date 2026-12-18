Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582764;
	b=vM3xV8ipbwtfhfBg4W78uUfObPz3pfHophewzMM3sTPwjGq+k4m3Y9WT7PvngBLWsXEo
	 WIYNdL3Wwfwj9gY7sILMIurZzOeNJ3S+ikYmHJJLF2JVCZcWLaPp24pdtiqynMKFy/UzK
	 sXz511nF3WYkH+adNwWzi5qwfEGa4kd9sE8ZHWC0laiozoiJ/Xnq4sEc4GF9PAeJYNtnr
	 fXNQQR3VLSwHrEncbt85YJkmO26eYjHjP5mvajEWKgtTEdIJhYKNobNfK1K+Dr2sTwwrg
	 9tNw1VVaI4kmXMlAYjoSRimTBNmQMOXbt3QtJaEotP5vnjT09K6LS+4wy86nnVdR56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582764;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
	b=dBUkMmBoz+msPqwGPFFUkSBv7i/BmbMV023nFwk7G0E9BuPthjflZJe6NdsJre3zDCcD
	 Dr45+8oxX/42YXGe6pzfGQOJLyY2DP5wV/sGmE/lDKRZyxceS0v2sNmFWYbmzvulQztVK
	 TMoRNI7/2ZWgSiceGTrywwB4MvqcIknwcCXLMDBA2ObkHHz8iF1FFXdHWpxtoKWc2AIkO
	 Y/6Af8rYfBRddyhF6DP4+OclbwJK3WEzhVAGBppWmlLSvvfYjA+MWIdiqlb3dWWWA/h/S
	 VPVkvDmdVpoMXeQkkLidZMBo/0eliIIyVlS0YvGaJ1/C/CEXbsRDNKFbwhxqtH7PMHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGh1dSE8;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B971D606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:32:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B971D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGh1dSE8
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so830630b3a.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 00:32:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582763; x=1798187563; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=CGh1dSE8U3YjpnFQWteWwKxKlTKeU36ehCTypq1LkSNYz3yOjAn7mlmJhuA+BqFR2e
         tsckxiEEUu+yLr+afHhtNj2V1mCtmI4S/hKxoY3jUNgvJPyblSqNe2qSIcBcDzdARaTB
         PxlWehfWHdQJk7jIxXfZu0/I46c/jUgP6ws5apWVrgiv8QVPpYlixxK1nApNqWagBJSD
         8560mAZhbK0xsqP8eAKzJCiSz5Jn8pEQauY+bX/PxI3uzAP+4p2D9lYb1r5o1sqcTfAD
         5yFWIfxvZNILorP8JrVIZ3bfyC9nAw5F+DI80ArtcLF1UPVERC9tbctc0+Di3o5XgCKt
         ipgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582763; x=1798187563;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fuD2sd8I/UlQINzu5zaNoBfhn+odadwBFBWhIIvicIc=;
        b=SyXBC22YxvospsIxKqJyoA7eQZtXGbaD4pMkGuXeMBYE9ZcN2S7oj5HMdJqKcxWxX+
         +d2rBSude5IDiiNySRPG5aVxIqNX9iBnnXypoLzPCFL85Syz9eyEqKa/7jh3FlnQjMEo
         zUl9Iw2LqbnaZF94AgjJoBM0eqkTOyBcAZPCFy8AjzK14sl/akZ3tEEKY0KTmwgqi/EF
         JimZlyA5zVshLbO3AABJi26UyQGzDxWSJMs6wKAHdtZICbiXcOuwxyMvSSzURe/vafug
         hjXJhB0vit8ow13oTIn/ScDdT8/QBSgD3Vz0oxZiPuX+4uDNhRO0eFL/B8Q3JcOCBVfv
         iMow==
X-Forwarded-Encrypted: i=1; AL+hErEbsLvrWACZGxDQlQvyFkAqEF2vKzq5ObD52rTHfZeAi1FmEGqkVM9Ti10yOmhurAPc4YcNJig=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+GFeaF1Jue69hWXNYbXsk5j0Pt/Ta+I3Zzi79QOAcStMNcAmK
	rrAyHtQOK/hJPrOUR8YS+5GGGn1bvp2bMUmBNs32tzHHkYQma/HfHbnNrZMR4oJUlGM=
X-Gm-Gg: AZFdTZer6Pwaa+8Vf0W1Zk9k60PptAvs3oARgSbwYOceGemLNGyrfkmStVsrTNjZ/jv
	C9ZWn5Qu196A3vMrc1GlLnkU96NUs4Ml8z4KhQb6atpOEp5Lh0oeQQQep8MaEl8z83ujW28G390
	28mi2kdnsr79yOkVkdXc9Yla5lrM0RfCtCK8+A7tDdwRfZ/a8UAte4cgrzpgdZPWX/SIks/vUp2
	CPRykPPNTeEm8y/NJEDoJj9MhSCr9YFG7tm0VH+uHJVge7miHBBKM5fFuE/uVrWLV7FyA87vDGI
	5JE9hOo6Xp8uoRm2Irt1leWqvYLyAH+TvwUMX+KPWyePZ/SQATwzWgXhsKbIcQhZtvAkUoUrzVP
	7XYrebPSOrjaTJILz+J1B+VRDVq+zveh8aoW57b0XioCVGHCQuqUcgYrX0F7nMXcpQ+PXrvMHtq
	5rJtP3NHFM1uKXpoie/I+nQElT0smPs4IRwy8zByYVWhD0XJEVv3HIxQ1jlOGlQp8NyDQlTvsIP
	lAnGfELAGfxt/0EWd/IHVGAtNZdJdNZ5EuxdrEnJjEq+9yjHGEMi/yAgzQqd79Q8kSWMj6fuouc
	OcGrK3hv+iqpnXIeNB7B/o9Bw4C3tWvGcWUyWWcIxpoATS131T4o6HIVYOuu1U1mNK+Aytu2xOm
	mTFcxN0GkJw==
X-Received: by 2002:a05:6a00:847:b0:8f2:3ad8:43dc with SMTP id d2e1a72fcca58-8f23ad8446fmr252827b3a.24.1797582762846;
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5a0b12sm10718065b3a.50.2026.12.18.00.32.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:32:42 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 16:32:31 +0800
Message-ID: <20261218083232.251194-2-r772577952@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218083232.251194-1-r772577952@gmail.com>
References: <20261218083232.251194-1-r772577952@gmail.com>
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

When creating a new file or directory, gfs2_create_inode() allocates a
dinode block via alloc_dinode() and inserts the new inode into the
inode hash table keyed by its block address, retrying unconditionally
on -EBUSY:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

If a corrupt resource group bitmap marks a live dinode block (such as
statfs, rindex, quota, root, or an open-unlinked file) as
GFS2_BLKST_FREE, gfs2_alloc_blocks() hands out that live block address
and marks it allocated.  insert_inode_locked4() then finds the live
inode still hashed, drops its temporary reference, and returns -EBUSY.

Given a corrupted image, gfs2_create_inode() then spins forever while
holding inode_lock(dir) and the exclusive directory glock.  Concurrent
lookups block forever in gfs2_permission().

Check the inode hash table locklessly with find_inode_rcu() under
rcu_read_lock() in gfs2_alloc_blocks() when allocating a dinode, before
gfs2_alloc_extent() modifies the bitmap.  While the exclusive resource
group glock is held and the block is still GFS2_BLKST_FREE, a live
cached inode proves bitmap corruption.

Under inode->i_lock, skip unhashed inodes (to stay safe against
iget_failed()) and inodes with I_NEW, I_CREATING, I_FREEING, or
I_WILL_FREE so concurrent lookups, failing creates, and evictions are
unaffected; on a live collision, jump to rgrp_error to mark the
resource group read-only and return -EIO without touching the bitmap.

Also defer gfs2_cancel_delete_work(io_gl) and io_gl->gl_no_formal_ino
assignment in gfs2_create_inode() until after insert_inode_locked4()
succeeds, and yield with cond_resched() on transient -EBUSY retries.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/gfs2/inode.c | 10 +++++++---
 fs/gfs2/rgrp.c  | 36 +++++++++++++++++++++++++++++++++++-
 2 files changed, 42 insertions(+), 4 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..b8a06007e62e 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -845,16 +846,19 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE, &io_gl);
 	if (error)
 		goto fail_dealloc_inode;
-	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 retry:
 	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
+	if (error == -EBUSY) {
+		cond_resched();
 		goto retry;
+	}
 	if (error)
 		goto fail_gunlock2;
 
+	gfs2_cancel_delete_work(io_gl);
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
+
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);
 	if (error)
diff --git a/fs/gfs2/rgrp.c b/fs/gfs2/rgrp.c
index 3ac751eea055..0aed7f614d0b 100644
--- a/fs/gfs2/rgrp.c
+++ b/fs/gfs2/rgrp.c
@@ -15,6 +15,7 @@
 #include <linux/prefetch.h>
 #include <linux/blkdev.h>
 #include <linux/rbtree.h>
+#include <linux/rcupdate.h>
 #include <linux/random.h>
 
 #include "gfs2.h"
@@ -2410,6 +2411,33 @@ static void gfs2_set_alloc_start(struct gfs2_rbm *rbm,
 	}
 }
 
+static int gfs2_inode_in_cache_test(struct inode *inode, void *data)
+{
+	u64 no_addr = *(u64 *)data;
+	bool live;
+
+	if (GFS2_I(inode)->i_no_addr != no_addr)
+		return 0;
+
+	spin_lock(&inode->i_lock);
+	live = !inode_unhashed(inode) &&
+	       !(inode_state_read(inode) &
+		 (I_NEW | I_CREATING | I_FREEING | I_WILL_FREE));
+	spin_unlock(&inode->i_lock);
+	return live;
+}
+
+static bool gfs2_inode_in_cache(struct super_block *sb, u64 no_addr)
+{
+	bool found;
+
+	rcu_read_lock();
+	found = find_inode_rcu(sb, no_addr, gfs2_inode_in_cache_test,
+			       &no_addr) != NULL;
+	rcu_read_unlock();
+	return found;
+}
+
 /**
  * gfs2_alloc_blocks - Allocate one or more blocks of data and/or a dinode
  * @ip: the inode to allocate the block for
@@ -2451,8 +2479,14 @@ int gfs2_alloc_blocks(struct gfs2_inode *ip, u64 *bn, unsigned int *nblocks,
 		goto rgrp_error;
 	}
 
-	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	block = gfs2_rbm_to_block(&rbm);
+	if (dinode && gfs2_inode_in_cache(sdp->sd_vfs, block)) {
+		fs_warn(sdp, "dinode block %llu already in inode cache\n",
+			(unsigned long long)block);
+		goto rgrp_error;
+	}
+
+	gfs2_alloc_extent(&rbm, dinode, nblocks);
 	rbm.rgd->rd_last_alloc = block - rbm.rgd->rd_data0;
 	if (!dinode) {
 		ip->i_goal = block + *nblocks - 1;
-- 
2.43.0

