Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392508;
	b=KQsqWpwC8X1nTVZo/T6Dz76RwxGUQsexntidteOihsPELP/53NcojJs4xNBeebAO6k/o
	 R4D0m05gKpjLDKuW78TqqV84z5iXrU0DvMkaLstex0AcapwZ3xrw+AT0UXJGq6PoTWPFp
	 OT8qPky8UHPnSDwLuolCZplTMhD5jy+bCHLPU0L3D6k5LZU2mxO55VD811xj1uClO1TtQ
	 4ZsdDdGNxP/4ZBot7MSk9zdlE/rxhSAAiqH1C0OczL0L47SzOgL6L6vMEtlEL/Qcij9ax
	 lyIuLO4TZMgI8iHN78azVpw9mmV+Wvd2mwvfMucslCldVXDjt/i+OMmLfqDIZFDJIsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392508;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rMXnfD4pOHadOfcIKHzGhcxPHpqNKOYY8YvVytq+ero=;
	b=fB9WypXytaFCqDfclQIZpbMuOujddjHxEpLF1wXEJsYINFfvh2PXot/MciMqsOJ87gzj
	 p1rQKzIwWwwEvq8EnCPRdxUHXhi5NBEcTD/c4iuj/MEXlFMkMQFi+UJ+li8ptEXmkc8mh
	 2Yvr/d+5rzupp/oEBNhuZGKIPlTSi7pU3MUSfc19INubLLhgHAp/sVjDM63ioekw+4bdw
	 e7n8LsmfXZIUtIgsR7YVTIvHwHPaqGfzho+0mXhPBSnIGPCMPksrhB9SXLr3P//WEViGC
	 73oc0DETbGmsUnKB179wVioRKpVJbYH9rc6yjkygVcsd9gFfVG+Xd6XfnI1I0v9Unfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThuK5g1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68EBF606A324
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 03:41:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThuK5g1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B0D1F00936;
	Wed, 16 Dec 2026 03:41:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797392508;
	bh=rMXnfD4pOHadOfcIKHzGhcxPHpqNKOYY8YvVytq+ero=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ThuK5g1zO4SznBEDItEck6A2CUCY092xwBMofjAQugFIpJty0p8FGvPWttoQqMrvQ
	 17DQJ8xJONDcLfQz93HhvhW//nYInUPbCxm2I6+c+OSqrXWmZB118gmEvtm87Q80is
	 zyq8W0F/bEdqDHo3Y17dqFX3EynXIa5rCUIqHFI5bJAzLToe9wubMNrJK9w/zClWhE
	 8nXSE7F4o3xkN//AfS7yUrjRPc1vwhpdZK/2AkwsenbJazbJuJkvnku9yDSSw/CH1T
	 4Ao0p7IT+PDS/uX5ahEKxfQ5cPyZE9B9fQqgfzm3a9vjT1LA1vCi8gQc8M9yIweONa
	 mJSu6qUPIXvXQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>,
	syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com,
	Paul Moore <paul@paul-moore.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] lsm: don't call d_path() when current->fs is NULL
Date: Tue, 15 Dec 2026 22:41:46 -0500
Message-ID: <20261216034102.1857297-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121541-overdrive-modify-2322@gregkh>
References: <2026121541-overdrive-modify-2322@gregkh>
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

From: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>

[ Upstream commit cd045136b894113ca6e2a828738ba7c9a018723e ]

When the last reference to a file is put from exit_task_work(), the task
has already run exit_fs(), so current->fs is NULL.

syzbot reported:

Call trace:
 get_fs_root_rcu fs/d_path.c:244 [inline]
 d_path+0x224/0x4dc fs/d_path.c:287
 audit_log_d_path+0xdc/0x19c kernel/audit.c:2221
 audit_log_lsm_data+0xe0/0x12d0 security/lsm_audit.c:199
 dump_common_audit_data security/lsm_audit.c:421 [inline]
...
 security_file_open+0xec/0x258 security/security.c:2739
 do_dentry_open+0x2a8/0xfbc fs/open.c:973
 vfs_open+0x44/0x2dc fs/open.c:1101
 dentry_open+0x74/0xc0 fs/open.c:1124
...
 security_file_release+0x84/0x148 security/security.c:2424
 __fput+0x2c4/0x74c fs/file_table.c:506
 ____fput+0x20/0x30 fs/file_table.c:541
 task_work_run+0x1cc/0x25c kernel/task_work.c:233
 exit_task_work include/linux/task_work.h:40 [inline]
 do_exit+0x58c/0x1a74 kernel/exit.c:986

d_path() renders a path relative to current->fs->root.  After exit_fs()
there is no such root, and no substitute root is meaningful: the
record's pid/comm describe a task that can no longer name the file, and
the file may have been opened by a different task entirely.  Falling
back to another root would produce a well-formed but misleading path,
so report the field as path=?

Handle this in audit_log_lsm_data(), where the meaning of the field is
known, for LSM_AUDIT_DATA_PATH (Smack file_open), LSM_AUDIT_DATA_FILE
(SELinux file_open), LSM_AUDIT_DATA_IOCTL_OP and the AF_UNIX path in
LSM_AUDIT_DATA_NET.

Cc: stable@vger.kernel.org
Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Reported-by: syzbot+975ace299d6ba2eb1cea@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=975ace299d6ba2eb1cea
Signed-off-by: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
[ sashal: Inlined the current->fs check from audit_log_lsm_path() at all four call sites in dump_common_audit_data(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 security/lsm_audit.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/security/lsm_audit.c b/security/lsm_audit.c
index 75cc3f8d2a424..76510310ddb48 100644
--- a/security/lsm_audit.c
+++ b/security/lsm_audit.c
@@ -220,7 +220,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_PATH: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = d_backing_inode(a->u.path.dentry);
 		if (inode) {
@@ -233,7 +236,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_FILE: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.file->f_path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = file_inode(a->u.file);
 		if (inode) {
@@ -246,7 +252,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 	case LSM_AUDIT_DATA_IOCTL_OP: {
 		struct inode *inode;
 
-		audit_log_d_path(ab, " path=", &a->u.op->path);
+		if (current->fs)
+			audit_log_d_path(ab, " path=", &a->u.op->path);
+		else
+			audit_log_format(ab, " path=?");
 
 		inode = a->u.op->path.dentry->d_inode;
 		if (inode) {
@@ -345,7 +354,10 @@ static void dump_common_audit_data(struct audit_buffer *ab,
 				if (!addr)
 					break;
 				if (u->path.dentry) {
-					audit_log_d_path(ab, " path=", &u->path);
+					if (current->fs)
+						audit_log_d_path(ab, " path=", &u->path);
+					else
+						audit_log_format(ab, " path=?");
 					break;
 				}
 				len = addr->len-sizeof(short);
-- 
2.53.0

