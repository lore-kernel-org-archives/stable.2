Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531422;
	b=zWLujyy4ql04VAQo3cX8EGTUrWUaWRpIDLMJL3mKxVFmR2IF/nUpoqGyJEZzMq38C9g7
	 xNvJvz6/xeD7woSprtHkRaQw30Lhvh1u72Bp6GU4igRQFTwDpDKa0tA8jz3TfAmB2xTuk
	 4p8FR7kHOClNXDJ564l/yVVDS7yOdmzUHPn6Hxjdue57rwcVCQHm02AWU2/f/ZiChYuNK
	 taK/WAe4CWZ33vaKSPZndw/HX+tBKnK1y2IvSEGre/0Jao9aKTxhwvdq6poY/hQQh9KGj
	 /E2JAN/PrSOOF6A+CEDUQHuy/glKv3XQpfcVyUx9pibM9NzHJNQsRLsnaPBqDJcvOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
	b=nPyV0yUwdioGDGzJwUhkAntilc/HTGTwmtbc65AvzSot0tY7PNwTYFTfFQS/+IGfuM4r
	 zLZclKoxGG3pBtxxgjMjMO7LrQGvLPxUeHJUKPXfC8bkvXfntvOauwIEciTESW47BZKM2
	 Pred44MfSVw82vt4QmvYdmMyqu1tTpTTd8SPH09DwWLd31Ey8OOvRQ24NbgeFa1aK32ed
	 YREARMmg1n/JqRECMAxFnKq022kzW2GmQfcoY8IkawYqbWVWyZFCczUm4h5TR3B/nKv7y
	 T9au106rfFDRcG+RH2z8v7V/oN0CVqO0rhoKice7PYXxKl2OjkYlKn2yLckkz+WAr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D78S7CAx;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19EE606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19EE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D78S7CAx
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cd6028ff33fso605017a12.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531421; x=1798136221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
        b=D78S7CAxNjUr3zKSYfFzVncYlCQSNK3p9CsdEzIlZO6+TxgrehMrV+HM+oagI1WfYH
         fpMo5kktYZyrCRbz9E5LEeT34YvJAoXr8WVaQRGFmZ7iQ52MmazEN7fuYqVOVra+m0Rk
         9LM/ZYCsS8U7F28nUkWIOnPT7MTNwjKS7zji7Eoa1R+7UqoNCYSZvlBFXK7YUV++6pcz
         4mW6gnF3ZLs6F7hCwP7NRW9pK0Wj2Rhzxp1UfuLWMCrMrROQ4xoxzm3cVkQwjDFVT8uP
         ycdOyy7+UIKih4YdYs5/HbPtze1mBGxoG+wARwsBemY3TjufujEAv3aKbipUeDe9r1FS
         xqaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531421; x=1798136221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wrAljq8liP7XRhl9/Kb3QNJE531HVTFf5I9BeHF+0T4=;
        b=oL0zprrRWjjOh6/2x3I8xfhFGUxqA2ts9ldc1BB3yVez9r3XylgNdVAok5+zNhoOr0
         o0ZR5mq43qC5rT2VA1I4cqyUDy/YhRIvVOVWEbyM7Fe1ipgf1yjBPytUWbCuH9moWgxr
         HWD2M+r8Mfa9Elcp5jiFpACeHweGwl2SeW/HM+ST+xYojO3iV0kaOKusbgrPdOpbHsmT
         8N8GCJUookyqGvJXQLGmk90GySS+MMdLteirgjHbYITy1AhYM866VHNaJE/mZqqWKoKg
         gflkmkm3GZB6xOFwjnl5/RCwPchXHgvAIXcmYHiLfxtXV8KtdGBypa900CeP18as5W3Z
         QJkg==
X-Forwarded-Encrypted: i=1; AL+hErEO++sK+K+2ABo7beRAnOGUIlMazBanWFC00u71ALbLlSaez6Zw+XzrnMlQwmDWHwSS35Nq+4A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGOc0WDeYACijxWhq37fKvT/YU1190y1bFf18kVXZxf95opu8ky
	5ewSHbKTuuyMDw3L4DXGhV/m6BIvy9eam2Rw2JvjseLZf2aznOpV65LW
X-Gm-Gg: AZFdTZdXNASWj+XyAy8n/Cw27kiXZzp8A7dXldvBObyYtVTgHToQSL2NnOI/STB/pyj
	LkFfeeaXQAXHiiPHclw+kHgA5jSS1LFoPu+iQoj5a4H4GpFVrO0xDjV9tNJm9u+w196L1dXbIZg
	VBgv0m++UULdvaEWSiJiu0jqpPfahov+lmOFD3Ya8dRZ9XGR2NEPTyv2QpNyXHVucb5pTFkbGTD
	vBb8TSgtyZ6aPjO40DDC7PCI5+DDbzfuu7EsOWRZQ9sVn9JLFp1936FOdeI03FsGutiFpkZMyw7
	AGH4tQGDJ/L77tUwBgp22uLrUqtWnXvEW6F8YlBgnp7KHlaMYZCiGSt2+2DpWQSU3q5s0HG8dER
	7XjX4Ku3cIitT1kgDC+9OSUdlloZOy0atvij2sqFirB6F0UA/awjUCzizYcroFXhiqO1TZDksMo
	c1k7+OLCeRLci8Go7H3frTrY7RmTgAUEYxrb1eKBIiJ5H7+FD6Y1Yb9uqm7WHdsIeIhbEfzaEv8
	ZpVmemGOAY1Hrww1mpinNahlxHqZDps+xOpF8mwxhSUZaBCjhS7N8ikmcm58Drev2monS5oeJkp
	l2ni6UNbLawQ1NC6R++hEKqM/PWy/gVruBBp2UlIQIJDJCCOkPhzcnZjIorpSdw=
X-Received: by 2002:a17:90b:590f:b0:3b4:eb3:a34e with SMTP id 98e67ed59e1d1-3b9701fa1b7mr2111563a91.21.1797531420881;
        Thu, 17 Dec 2026 10:17:00 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([115.25.44.221])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d7715sm17296650a91.3.2026.12.17.10.16.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:17:00 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Andreas Gruenbacher <agruenba@redhat.com>,
	gfs2@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] gfs2: avoid infinite retry on inode hash collision in gfs2_create_inode
Date: Fri, 18 Dec 2026 02:16:51 +0800
Message-ID: <20261217181651.3636178-1-r772577952@gmail.com>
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
disk block and inserts the new inode into the inode hash table keyed by
its block address, retrying unconditionally on -EBUSY:

	if (error == -EBUSY)
		goto retry;
	if (error)
		goto fail_gunlock2;

If a corrupt resource group bitmap marks a live dinode block (such as
statfs, rindex, quota, or root) as GFS2_BLKST_FREE, alloc_dinode()
returns that live block address.  insert_inode_locked4() finds the live
inode still hashed, drops its temporary reference, and returns -EBUSY.

Given a corrupted image, gfs2_create_inode() then spins forever while
holding inode_lock(dir) and the exclusive directory glock.  Concurrent
lookups block forever in gfs2_permission().

On -EBUSY, inspect the colliding inode with ilookup5().  If it is live
(i_nlink != 0), report corruption on that inode via
gfs2_consist_inode(), skip deallocating its block, and fail with -EIO.

Otherwise retry for up to 5 seconds, and unwind via fail_gunlock2
without withdrawing on SIGKILL (-EINTR) or timeout. Defer writing
io_gl->gl_no_formal_ino and ip->i_gl until insertion and
gfs2_trans_begin() succeed so early aborts safely free the new blocks.

Fixes: 4ec3c19d058f ("gfs2: Handle -EBUSY result of insert_inode_locked4")
Closes: https://lore.kernel.org/lkml/CANypQFZ_xTpeMAMNh_yQBsyEMvGYEQ-NeHv=tGghj3LHpR=muA@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
Changes in v2:
- Keep insert_inode_locked4() and inspect collisions via ilookup5().
- Unwind transient SIGKILL (-EINTR) and 5-second timeout (-EBUSY) via
  fail_gunlock2 without withdrawing the filesystem.
- Defer ip->i_gl assignment until after gfs2_trans_begin().
- Use a boolean retry flag and sample the deadline before each attempt.
- Report corruption on GFS2_I(old) instead of dip.
- v1: https://lore.kernel.org/lkml/20261206115601.482515-1-r772577952@gmail.com/

 fs/gfs2/inode.c | 49 +++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/fs/gfs2/inode.c b/fs/gfs2/inode.c
index 75fb1a0c9142..f2cfca90d37d 100644
--- a/fs/gfs2/inode.c
+++ b/fs/gfs2/inode.c
@@ -18,6 +18,7 @@
 #include <linux/iomap.h>
 #include <linux/security.h>
 #include <linux/fiemap.h>
+#include <linux/sched/signal.h>
 #include <linux/uaccess.h>
 
 #include "gfs2.h"
@@ -716,8 +717,10 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	int error, dealloc_error;
 	u32 aflags = 0;
 	unsigned blocks = 1;
+	unsigned long deadline = 0;
 	struct gfs2_diradd da = { .bh = NULL, .save_loc = 1, };
 	bool xattr_initialized = false;
+	bool retried = false;
 
 	if (!name->len || name->len > GFS2_FNAMESIZE)
 		return -ENAMETOOLONG;
@@ -840,20 +843,53 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_inode_glops, CREATE, &gl);
 	if (error)
 		goto fail_dealloc_inode;
-	rcu_assign_pointer(ip->i_gl, gl);
 
 	error = gfs2_glock_get(sdp, ip->i_no_addr, &gfs2_iopen_glops, CREATE, &io_gl);
 	if (error)
 		goto fail_dealloc_inode;
 	gfs2_cancel_delete_work(io_gl);
-	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
-retry:
-	error = insert_inode_locked4(inode, ip->i_no_addr, iget_test, &ip->i_no_addr);
-	if (error == -EBUSY)
-		goto retry;
+	for (;;) {
+		bool timed_out = retried && time_after_eq(jiffies, deadline);
+		struct inode *old;
+
+		error = insert_inode_locked4(inode, ip->i_no_addr, iget_test,
+					     &ip->i_no_addr);
+		if (error != -EBUSY)
+			break;
+
+		old = ilookup5(sdp->sd_vfs, ip->i_no_addr, iget_test,
+			       &ip->i_no_addr);
+		if (old) {
+			bool live = old->i_nlink != 0;
+
+			if (live)
+				gfs2_consist_inode(GFS2_I(old));
+			iput(old);
+			if (live) {
+				error = -EIO;
+				gfs2_glock_put(io_gl);
+				ip->i_no_addr = 0;
+				goto fail_free_inode;
+			}
+		}
+		if (fatal_signal_pending(current)) {
+			error = -EINTR;
+			break;
+		}
+		if (timed_out)
+			break;
+		if (!retried) {
+			retried = true;
+			deadline = jiffies + 5 * HZ;
+			cond_resched();
+		} else {
+			schedule_timeout_killable(1);
+		}
+	}
 	if (error)
 		goto fail_gunlock2;
+	io_gl->gl_no_formal_ino = ip->i_no_formal_ino;
 
 	error = gfs2_glock_nq_init(io_gl, LM_ST_SHARED, GL_EXACT | GL_NOPID,
 				   &ip->i_iopen_gh);
@@ -869,6 +905,7 @@ static int gfs2_create_inode(struct inode *dir, struct dentry *dentry,
 	if (error)
 		goto fail_gunlock3;
 
+	rcu_assign_pointer(ip->i_gl, gl);
 	if (blocks > 1) {
 		gfs2_init_xattr(ip);
 		xattr_initialized = true;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

