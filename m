Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797604016;
	b=RT+YOA8QkCfgwqB6MnrpUo/1+apkDPZPpRm2r0tJzzCfUvTNKVnK/7bXOIXdIuxhol2W
	 G1h01P2TrQHHivbCLWdUUcGZGBn6zf2mMtln+OapD6YtycTokQ7GnjrP5zmvNpN5Lsw1H
	 c/tKHffwRb8SvZuZs30SYsNyJ0DREtfjFitjd4qEnE8adzFRNB6p8IXB3KEwYW3wNWau1
	 gBW+DRuvRGrPJT1IcLw8mme4PjKNajTRrFW5whtTFNkpH9mM1GllHYv5seEwW96Ojx7Sc
	 uMZfAQi3MSd5vQqKqWQSHY2gh+M0jn/imINXfnKBtnX0iMreNJNAeAdkBZgtizpQXyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
	b=BPIVgUdPR2RGLLb3/V5FxGXNvsZFVbZ35qw+nEkc29iTTjd1OnDlpBu+TUKMdNndA1QQ
	 1zgVqzCy8GzurzmJln2bPTH3Z2rhYomvYVKYCmryp/nlpT3E9ULg30OjvwM1ShIEYcx+4
	 vy5Qp3Beg/+yvCvGRlNQmF2NlX1q4mb5vdfNLbJqatRfy74gzz2PX3vsYq3g6rHnjvdCB
	 +kQ0DEY2enj7kdmoyU/GdkBWMYdzEDxoORftyetH7fjV5LDsYkkJnH6OwPpKxnC39Zd/i
	 XpiUQJwqS+1tEbIDqsZqBOPhZmx5WjAv78U1QYfFwZZY9ciagkA3wR49WuMXlaX1MLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BbQ1rQG/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8958A606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 14:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8958A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbQ1rQG/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b58cdb9088so857747a91.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797604016; x=1798208816; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
        b=BbQ1rQG/IZUFdT1eSiF0xIovI8QFZa082gmO66nDbU8L2ijrePW9wqhnoGj/OG+J/M
         9p1nK2Ro9N09ahA9iOTrGeXs4A5kGVC5pMyhqz0eC6bRKMDppmoQd4eR5Yg5k8JpQVd+
         BagV372Znzw0HsrUuwpjkVQ3ckSegg1eRYYlWgojJ4Fx9Q+z066FuSBg5qMMjiNwQmFW
         mbRiNI42YezXBJ3LriVTtrcfP169CbUCp1fTMT0cvcADBFcGMnYK/xLR7sqcO7xG1TBB
         AQWn+FksaWxbElP9MH+lLjyBRN2SpNzbi1k30A+uVTyocb9iT/0wtTbV+KyAcUc3JT/W
         jNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797604016; x=1798208816;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xj/I8TCLph/OFo/LFz3gHmZ29XmpG3bBWonPOFHHeOk=;
        b=jhLAZ02ACHj74LmzIuk5EWbqREr46dqvn90Ti4s1oz3i9P5w+0ca8DzVK2uKbBw6T5
         k3ngGkGGLbuzQbXlcdMWB1V4/2WsEQYAlNpiayub3MRAeytf8GyDVwkwCNds6CoMeYHp
         A8P4AXHzNX22Bd3VswElV+nfE64BoNWRAB6x+U4iBEPuKIl+DgRNX7W2JcIgVlK0FrSC
         X4MubjM2k9EulNAxuFNhCoYZPgwl9AKnid+hT8KrSvE1F+IvWjNKEUvv5oYVWfMqKnqk
         qO8eeWIAlIRm0x6YM3qTkXGBumWb1SSkXUfyb6M0EnZTPwqbY8qdC55lntEr+LDV4Qt+
         JcSw==
X-Forwarded-Encrypted: i=1; AL+hErG+z5Hg6VjrReA90Ue5FJa06DD6btn21OCL4IR/p1dls1tCaR/Ph4UDbnHFOYUCN6/GKNTxFB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjzCa+7SKuP/BP8bEnmuguX0YDvVyeIfTw8v4ltcRZzf9eUMky
	gHoAlx60Tn5xTlqTPQqXcNhEG6aHpSMcyOXDTJvudRb/hFGF+j+B9EdP
X-Gm-Gg: AZFdTZfS9oOMb3c6R0GDLY6s11D3gkIod6URoEMzR1xJvU6qRXkgW77BjUub1/Cf+MV
	0bt/pXCCSevt79FIiOAWReFC8CsCupY++c/vpwUzBkhm13fvFs0dpqY8veXZ0VrDGjlxP/OvfCf
	P9cTpZGSasOftXezdYiqHSVgvduJWvKZ7J5g87HSH3eE7NfRN8EQp1lRzD+4BUo1z3qdGhp5Bu6
	EDZpSM/u1m+GvD/ynAIKRJUYIOckL115oo52Qsac6YTF0psK7E9arEe9FCvyfms5ft9iCGrSlWk
	LcwNgR+EIW/8TK15MQ3qThsED0vcChPNMjpdvXalbzQYMx1OwvWzd58PW43MPd4Xx/zmr65INDF
	yFfWsQQeDUhuuv5/3QoZXTGvzK5dvd7881ENUIrBk2h24CMZROpYBJccQvU0Y/3KPhkdPsVkwu9
	B8kBCgjkWuoJqWj0tBnwdOiiQ3nBceWhNjQm4wOdu2c4Jc7S6SiG01AACsVdPC9H0tMU6icet3b
	VpPggP+EEFe4rVLdnZrTbZBH45e5UcsfNcm9OnCAvKNrEeRreLjrHUPcF8u6LpyIU+msXeS1jsZ
	OLKiL/RdvflHJ/DoHntMbESGowbGQbdVzRERNm/vGICBzetY2DM+TqyYyeulJd4=
X-Received: by 2002:a17:90b:3910:b0:3b3:c00e:56a7 with SMTP id 98e67ed59e1d1-3b98f6b4bfamr1809692a91.42.1797604015799;
        Fri, 18 Dec 2026 06:26:55 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b95c7c6955sm12659911a91.6.2026.12.18.06.26.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 06:26:55 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v5] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 22:26:48 +0800
Message-ID: <20261218142648.396382-1-r772577952@gmail.com>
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
Changes in v5:
- Drop the second patch.
- v4: https://lore.kernel.org/lkml/20261218083232.251194-1-r772577952@gmail.com/

Changes in v4:
- Switch gfs2_inode_in_cache() from find_inode_nowait() to lockless
  find_inode_rcu() under rcu_read_lock(), checking !inode_unhashed()
  with i_state under inode->i_lock against concurrent iget_failed().
- v3: https://lore.kernel.org/lkml/20261218054520.84792-1-r772577952@gmail.com/

Changes in v3:
- Detect live cached dinodes in gfs2_alloc_blocks() before
  gfs2_alloc_extent() modifies the bitmap, failing via rgrp_error (-EIO).
- Drop ilookup5(), the 5-second timeout, -EBUSY create failures, and
  deferred ip->i_gl assignment in gfs2_create_inode().
- Defer gfs2_cancel_delete_work(io_gl) until after
  insert_inode_locked4() succeeds and add cond_resched() on retry.
- v2: https://lore.kernel.org/lkml/20261217181651.3636178-1-r772577952@gmail.com/

Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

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

base-commit: 14f0bcf3021bd53d58a5a0edaa37c64521f9c6f0
-- 
2.43.0

