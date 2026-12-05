Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796480639;
	b=3Bb1FoNJK66fhRfWhNLwDS8Lkbc2XqT6GCoJMxxLDAxcZ6G24lZ6CmrKqvkOZr+rkt17
	 27QrJPEdbLPDbKJW5SaS205YQdaTOCSdPbQ4oZVSE1x3lS2qkQJmKwYt0E8Ad/CuMeFaG
	 jkr8k2bNyBiOZJpBpT4x8IUJ9uk63QdGfPsGXyzQtGVtBdTNeN7art7u0bXHz6Q1mzVc9
	 LLtqRYAVTQ61NFKPF0wZT937fmI4+ytu4yOhppXUwR1jgnHQiLb7JfYXQOCaCUbXfW3o+
	 H0omqjfuLqhsBWSK9Zo0K7HWU7GA7hewtsWMnNjkraBRGQTjoAHg2DlJMXunnmtEOvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796480639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
	b=bN4njq1LqLlV8Z3pD5vkYhnG4aaF+3qqn0/qMCyXt51iISnzD0+a6PrvogiK24dby+N2
	 By9oOsuUjBQuyz3V9dWvejroUCSIjS4pIKWwgsN/bF0LHF629pTvFv5L99eOGP7/92zCb
	 HlPDJO6dlyWX3J2zR5BhSFA21etA8xtUJdjtNpuROvu+/H9pCKNnCq3iWHkXqQMRgaIej
	 T9F6lLb1KXN6SnkfhczpCP+L7PAFNwQaaXP7ihwVYfVV7x9V9SsKU51HGe/vAjZSlpXj0
	 Nd46cBfmqs4+k29N04BaoPkutCsVZV8RtCcoe+Tew+CgnQGv/7ngPEzuvV9JCEeTtgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqS8b3Am;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1612606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 14:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1612606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qqS8b3Am
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f037bc348dso14194805ad.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 06:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796480638; x=1797085438; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=qqS8b3Am3iq7VMSJjAmJRvHlTj+7N7v7pbcJtuU1GeSo2qCp1ITDkc6t1jz0jfAmGK
         OxfpdqQXoWf/HwOHfnWgxjUvWCpr7pfNGK1jrECnr6pFa6+921a8zYzmqBrbynlr7hcM
         zeCo4XMQCEZ9JRWSCKfBgKhqcyL1Nfp/2P3L3vIPNwt7pWxA81X+7RfUcoURIULbFEMI
         6EIxWhkntNRKYEuiddI5iSmUamaT7svqWtY6FNuW6AjKcmQ082Cb2HmEtB6LpxX59HlJ
         YPLPRymnuETQtlUIiocjKWUD7K8953tkGHtdWjk4D+yISjW9qzPikmOXcEW1NjaXvjKx
         5PgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796480638; x=1797085438;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k0x0S5kkKH1nEKqm/IGhS5vU/qSHz9EIKjh2J89Rnas=;
        b=i7mZt6bxjK4QJc32rM6OP3XiHljFSLx9D6TujDMCvfBdFh7BMqJ6bhhn6gyo6PYb4g
         LvM1ySM7FMBFf/Ioalz3y0s9qgoiPUgzmeDIyFO2i2lTG5+MC0UGruH7yE5Wp4hQZc/k
         PQ+Y3fjN3RnM4mS6RTIRv2qy/SVJrmDh5oCJJN177mz3olhcCSC1QcCc8EIuXmXp/hRF
         FtHJcff36dPDXoRnVx3rdAjooxUG1VFY5UutRnNasU/nXkoyIaW3YoNfYxZLKcxfnAJH
         au4IJiQi4cCVVVDDm1m4sHk+n5vLGdYk/vXoRVyMVrM2xManeFpO6dxS3+ZIzFT+UFgT
         J7iw==
X-Forwarded-Encrypted: i=1; AL+hErEJED+rX8aebK5ecD/OF4eQoX5n1Olcs0QLElsJNy12f6ZSW5KuY9oOLMj4EJYlZBMxFx9abaM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFsf3MsNC+7r5GmVTHizUdUvqdGm3z0DFC1Fuvu7AtbJBxNN2nd
	oNMfclBWsdy40+KICTc/AFGiSTcVrgt5wis/DuQwzEfHgVdA3Vb0Zbei
X-Gm-Gg: AZFdTZdQIxNqo9RVOBqmyCEege02pmZscMl7c2IR/+G4TUSci+8+b2C2ayI5HRbr+XV
	mhTK+724Htgiqy8AskYj05rVddD86IRwmeEhQZQzJAK5ALkogHvpM+3JehiEADo0y6EBoNPXHm8
	ZCk/hRjRZSOHhX0EoM/lfXDXEiSIblMc9pFuf2fP5Rfcv6t2R3dkAV9eLxXHk+3I9bDRpGFPoDn
	wS3oCG8bzg52K5g2w3HRXV2XaXqQ+xzAwJ8Q06knCorbRRhprcIXyrZ3mhYac12NFy58mRN0ap4
	ekRxWyAzM7Vjedg/ZpUKlUfae2Et9nfUPC3B8d1Wo2U7RcafRCBUAAPuDymWoAy29rccQBgmOhW
	K84BRgHXPJ6jKqpbYKv1kH0rlzXkg7dHvOUWeUS0tnWRjtJnLm7Xgrd/scx4DlgI8dvcOQjLfKx
	uC4/1EyIvT1W859LXSoNoZ4lVNTH9PqnhLUubhJsKu7ZK03WUXS93CXC+6ZkBJDiTpdxyCUrJgz
	20uXkBYtrtHtQbkQ4JT1qPx83tpz9mjFXz5efvoIT7lXR/WMWiWqMyF/anbU/5ZVrk+6u0eb4Zs
	Q05k6wQDKNQ4nljpdRq1Fa8E+Z+dKv14kThI3X0VZr8=
X-Received: by 2002:a17:90b:4c88:b0:3a6:e901:e79b with SMTP id 98e67ed59e1d1-3b5e0649952mr4943076a91.15.1796480638283;
        Sat, 05 Dec 2026 06:23:58 -0800 (PST)
Received: from ustb520lab-MS-7E07.. ([123.124.147.27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166ab02esm2069600a91.2.2026.12.05.06.23.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 06:23:57 -0800 (PST)
From: Jiaming Zhang <r772577952@gmail.com>
To: Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	ocfs2-devel@lists.linux.dev
Cc: Heming Zhao <heming.zhao@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-kernel@vger.kernel.org,
	Jiaming Zhang <r772577952@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ocfs2: release system inodes when loading system_dir fails
Date: Sat,  5 Dec 2026 22:23:47 +0800
Message-ID: <20261205142347.3563105-1-r772577952@gmail.com>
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

During mount, ocfs2_initialize_super() loads the root directory, system
directory, and global system inodes via ocfs2_init_global_system_inodes().
Since commit a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job
before return error"), it assumes none stay loaded if that helper fails,
jumping to out_dlm_out past ocfs2_release_system_inodes():

	status = ocfs2_init_global_system_inodes(osb);
	if (status < 0) {
		mlog_errno(status);
		goto out_dlm_out;
	}

In ocfs2_init_global_system_inodes(), ocfs2_iget() first loads the root
inode at s_root_blkno, hashes it in the VFS inode cache under (sb, i_ino),
and saves it in osb->root_inode.  If ocfs2_iget() then fails on a corrupt
or unreadable s_system_dir_blkno block, the function jumps to bail without
calling ocfs2_release_system_inodes(), never passing root_inode to iput().

Because the mount fails before sb->s_root is set, generic_shutdown_super()
skips its sb->s_root teardown and busy-inode poisoning, freeing sb while
osb->root_inode stays hashed.  When a later mount reuses that super_block
address, iget_locked() on the same inode number returns the stale OCFS2
inode attached to the new filesystem's superblock.

VFS operations on that file then run OCFS2 callbacks against the new
filesystem's s_fs_info, corrupting foreign superblock memory or crashing
the kernel (for example, openat() hits spinlock bad magic and an oops in
ocfs2_permission() when locking osb->osb_lock).  Triggering this requires
CAP_SYS_ADMIN to mount a corrupted OCFS2 volume and a second filesystem.

Call ocfs2_release_system_inodes() when loading s_system_dir_blkno fails
in ocfs2_init_global_system_inodes(), matching the cleanup in the global
system inode loop below so failed calls leave no system inodes behind.

Fixes: a8a986db6493 ("ocfs2: ocfs2_initialize_super does cleanup job before return error")
Closes: https://lore.kernel.org/lkml/CANypQFYAkHt6ARjeVAEb7pBeAroaHhqVm_1BL6gqQdKV4rAv1Q@mail.gmail.com/
Cc: stable@vger.kernel.org
Assisted-by: Antigravity:Gemini
Signed-off-by: Jiaming Zhang <r772577952@gmail.com>
---
 fs/ocfs2/super.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ocfs2/super.c b/fs/ocfs2/super.c
index d2021405d408..1a8ff5d0f560 100644
--- a/fs/ocfs2/super.c
+++ b/fs/ocfs2/super.c
@@ -449,6 +449,7 @@ static int ocfs2_init_global_system_inodes(struct ocfs2_super *osb)
 
 	new = ocfs2_iget(osb, osb->system_dir_blkno, OCFS2_FI_FLAG_SYSFILE, 0);
 	if (IS_ERR(new)) {
+		ocfs2_release_system_inodes(osb);
 		status = PTR_ERR(new);
 		mlog_errno(status);
 		goto bail;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.43.0

