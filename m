Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798700276;
	b=0MuccfnSrT8dW8lEq2gCalVk6cCqrpKSvq87x3JPxFKusUW6K2Y2Rd59eRLx6ZiJaMew
	 ngMCqFLoQ9e/hlpaJ+QC1pLG2J0DjCqedFF8dZkX1BFX60Zi52DMBlo0sh2L5m62eWlIl
	 v2UFSSk4afFaCdYXl+Xm/Y+Xt0g2OdGK7xuCkWNN6U/rq+muoC97Tsw34CjtdBKK0P4Fa
	 cTSQ+kgx8H9vMS/mlbR59eteG+3zjq7gMb3yfGa/TaIJfF4Q3fPg/pFc3bfPNP7QF1AD2
	 p2uLb+PwQkBZBp5ilcuLItokL3y5tTIzVPsJzZ9RuYM8VwQNG5ogfUDDxeYdY3zGpzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798700276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7WvXQueQ1Xob+vPNCGprd1QLjxWm9keMce54LqwTKsc=;
	b=Tp8w2sWYtsjb2+0RotfV3kcc7LdjECD6AIT77uLeauFnZ1OC+ezX31dfaWx9oFOL9ZAJ
	 anETTU03jTNmbAzVcZ1a7Gm/sW1WwDC3SNvQHrZdfqfLW9BA4rJhn2Uk688Rl+1DrD9mj
	 mualmpsBOY2HQLxVnE9R5cVA5WZbBpLe5pHShHUQTyIRjjxdffAxHv3iFQJT/NpMRnLWr
	 9e4W0c+qyjJyMercnQPtZXF9OehFC/bPgJvFgC+0ZfKajdeEnJZDDoN+I4rJIj7s+2mhx
	 74DSNM+27VBRhn7K4Xcs0k2vMMQcFil0/RapQNkDWwlvyGZb/a0hqDQ29qrX/1uruQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB3WRwzo;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97E29606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 06:57:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97E29606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lB3WRwzo
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1507310a7so3397232f8f.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 22:57:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798700274; x=1799305074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7WvXQueQ1Xob+vPNCGprd1QLjxWm9keMce54LqwTKsc=;
        b=lB3WRwzolB9MnnkCssSmaVv8v8IXz2YH4ZEVXwqNiPB47bMFH+DDh41Nb5XNwOM3bs
         6n1vIKkgKKBfs23rA0SnWPZTYwCScgduysTH/Slhngf5lh0MMO1SWT6KPZCNdVeSTZli
         FqRjCPrWgAJ8aQ3fHaVtO0XGk+iDyI7J2aE7aQlzic/GogzI4iBAxr973O9QT/4IfyKQ
         kV3/AeunGZVUWv38fBJYoDHsaWMtlif6AVyvFDzu4pzjAfLMRhkvVXHsjKmi9QxcXYe2
         vuNwryitLbyRPeYNFXtAkZYggLwDL/yeL5YBoPSXHtI3xN63SQHbT6v2X7MtyXNnS8kA
         UTqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798700274; x=1799305074;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WvXQueQ1Xob+vPNCGprd1QLjxWm9keMce54LqwTKsc=;
        b=kwTuKhavDn1tN9CJi/U1kdIMS6U/y1RDCObKoxgh61cZV1Te7aCcRuJFex0b7su4sl
         vPx5VZONHGMogjYl9pXPSHhIJH9qB6An9WE2bgW5dHuuv516CAErwI9qfRGGtufRqzb5
         cUp16JIcbwSnKs7tNQsxtHAKbpll/3THdB4f7r4F0ClFbPqIDeBJqK1KOGMJI1LgZwkn
         R3miPSAosFe09cdfGqIv3tRu3QheJLq//xxSQru84upCkYcC313Pc8ysxnizebZr3aXP
         21MHO4y6Sqp1OXlTe8jQwZEHSXTvgtPmjFdXyNtA8Yberpguz145M7mhXKzDOYohNgdB
         lNhA==
X-Forwarded-Encrypted: i=1; AL+hErFcPIPCGIA1AyRusf2ksBu/MAOx+xSigJyVa/fxk5yjhCjaF9w7I4M2rpQPg1AH9TKUsoZVOoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYmDEuAuOIiJwr0K0TtxifIipamkeroz8vCDgBVgiovS0rlDUi
	dxQarwQVc1SZgymxZT8kSDdanXIuzwPqD+Z5IxTy5IfTdk5jBJCkWWNt
X-Gm-Gg: AZFdTZfHwO3zoxzCy1hRkztGnTzUJszyKg5d8Zs82rX5x7p6gvwsnf9JbaFxqtUGTGe
	A4FFcDlI71l8dRkG5xBMNVyfraghxF3BIvY3Ii4UeQzMwl5xKJkUNxAaAN7V5H4scHzvV7Nm+qi
	txSKeAiGuWmxDeqLdpsdJ0vzpTXFXmcRK4uPLhSDnnRBArg5gpzBQecgd8lefcEl+3I01LqryLJ
	j9V9GxeAEQ1bFq46CZBMOthPCNtyJO1rFfZ7FMpDPgalWTfFAYTCeFYc6qXs46U23yQUMr7/VS0
	v5ICynRm87PPQNuzkGqUn1L0Kf4at9oSl1CfUHgkQRhgykp0vF8zKvtJoYUNOnRbBl1nlpe9nkX
	hTvmDPoirB/ao5Cx3sbaypTL4VqrHbbl6n9p3Bkh1D7bdOIynl3z73cNNIqILzeIoEkCzbJfFen
	t5Lh7mO61W7+IzxgHPNyzjMZgfqWFD21l56xyUmA4fXtzUyjhseifS943k9XpdjlhAaKHVaq4zA
	vACcIHeSmKBgkHvpDlmqPZa00vaLj0gizGt/HUrp6p0b5yfUZKFqZlm0NARaAKW2tGCLort8UYD
	Gcn+O2sTO6Jl9R8W9QZgaRMbntphPIpHJRYuhGky1x6fJh/P5ue2Wx7yAqwQnnQuiYilFexv2tE
	LWRsnYN/yzG6TpYJrkCMfhYal1idt
X-Received: by 2002:a05:6000:22c2:b0:4eb:bbd5:4f22 with SMTP id ffacd0b85a97d-4f00dfeaa88mr43585238f8f.23.1798700273831;
        Wed, 30 Dec 2026 22:57:53 -0800 (PST)
Received: from pop-os.. ([51.39.17.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm43339467f8f.5.2026.12.30.22.57.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 22:57:53 -0800 (PST)
From: Ahmad AG <ahmadag1001@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Amir Goldstein <amir73il@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	stable@vger.kernel.org,
	Ahmad AG <ahmadag1001@gmail.com>
Subject: [PATCH] ext4: make fdatasync commit the first link of a tmpfile
Date: Thu, 31 Dec 2026 09:57:41 +0300
Message-ID: <20261231065741.1100641-1-ahmadag1001@gmail.com>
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

A program opens an existing file on overlayfs, overwrites a block in
place and calls fdatasync(), which returns success. If power is lost
before the next journal commit, up to about 5 seconds later, the file
has its old content again. O_DSYNC writes and msync(MS_SYNC) lose the
data in the same way.

On the first open for writing, overlayfs copies the lower file into an
O_TMPFILE inode on the upper filesystem, calls fsync on it and then
links it into place. The link runs in a new transaction, but
__ext4_link() records that transaction only in i_sync_tid. An overwrite
in place does not move i_datasync_tid either, so fdatasync() finds its
transaction already committed and returns without a commit. After a
crash the inode is still on the orphan list and is deleted, and
overlayfs shows the lower file.

An fsync of the directory would help, but this program made no name and
cannot know that overlayfs did. A file made with O_CREAT has no such
gap: __ext4_new_inode() sets i_datasync_tid in the transaction that also
adds the name. A program that uses O_TMPFILE, fsync and linkat() on ext4
itself loses the whole file.

The first link is what makes the data of a tmpfile reachable after a
crash, so record it in i_datasync_tid as well. Further links and renames
do not need this, because the inode already has a name.

Found by code inspection with the help of an LLM and confirmed on an
unmodified kernel in a VM, without error injection.

Tested with a reset right after the sync call returned, on ext4 with
default options, data lost / tries:

                                        before     after
  overlayfs, fdatasync                  10 / 10    0 / 20
  overlayfs, O_DSYNC                    10 / 10    0 / 20
  overlayfs, msync(MS_SYNC)             10 / 10    0 / 20
  overlayfs, LMDB commit                10 / 10    0 / 20
  ext4, O_TMPFILE + linkat + fdatasync   5 / 5     0 / 5

500 copy ups, each with fdatasync(), take 1000 journal commits, not 500.

Fixes: af51a2ac36d1 ("ext4: ->tmpfile() support")
Cc: stable@vger.kernel.org
Signed-off-by: Ahmad AG <ahmadag1001@gmail.com>
---
One related case is left. With metacopy=on, a chmod before the first
write still loses the data (5 of 5 before and after this patch). There
copy up removes the metacopy xattr after its fsync, and fdatasync does
not wait for that. I will send a separate overlayfs patch for it.

 fs/ext4/namei.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index f4f73fa24281..d22b106e6ee5 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -3316,8 +3316,14 @@ int __ext4_link(struct inode *dir, struct inode *inode,
 		/* this can happen only for tmpfile being
 		 * linked the first time
 		 */
-		if (inode->i_nlink == 1)
+		if (inode->i_nlink == 1) {
 			ext4_orphan_del(handle, inode);
+			/*
+			 * Until this transaction commits, a crash deletes the
+			 * inode and its data, so fdatasync() must wait for it.
+			 */
+			ext4_update_inode_fsync_trans(handle, inode, 1);
+		}
 		if (dentry)
 			ext4_fc_track_link(handle, inode, dentry);
 	} else {
-- 
2.43.0

