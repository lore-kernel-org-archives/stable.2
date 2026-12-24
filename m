Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798125934;
	b=Iy+TWo00C1w9NW1FoXqSDioKU9xUDgu3kmInnJViP9q6DYCEtWkqaNt8sD5DphGeVhVL
	 2Vs9Bo+rmrUwnq4HZA0utdnei7eF85IagCaNYWKptgY6iFaf7y13V8tadOXakKS3kcP84
	 4I/vFYsIzKw+UznSR78VFrgHH9nDxoDNYH1UKy6fSV4oJfjV6mvxSgMEVzcn93WY89ljS
	 MNu1+6OVEzSBQuRvR4Csl5eAHPlw5SLwseczA+rq7Pjk5bmYjVpRB82TYH7cbzUf1GVWG
	 eJPT4vqoWp0oQEYqIWv4q5ER5Xpc6ReQ2JpoHX0FcYyIugQSi8OGtRJaXOPeg4x2skQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798125934;
	h=DMARC-Filter:DKIM-Signature:X-Change-Id:X-Mailer:Date:Mime-Version:
	 X-B4-Tracking:To:Subject:Content-Type:Content-Transfer-Encoding:
	 Received:X-Lms-Return-Path:X-Original-From:From:Message-Id:Cc;
	bh=oKAKu/6cnEYNv5pmzHmYiWu6pG4MxdiQTwX2On+5ifA=;
	b=orm5jPnx8hoYIQLx7+DTXkVpOatvk4jnQJPOamgPvcNFTlN38Mx2rZzCT4E8mzaZdZrk
	 dtgbacxHp+eyLo3U+NJbcNjMytdxoqGA7CbkAms3uegzOBnvNtFSQzvA+wQK/Y8FIFcHF
	 hROl3vsIW62V1VpW8PQBQte0xTPqemMya4FvPlQK5SlDXE/Vm7bIcYZf85iAvdeLjxfVh
	 K1Yx9MlgoV9TGH91WnANbXBqeUIABT9jzn/5JpZ+UC80n+zws1hXTrpvEaXxLDd0YhNVn
	 nJkp1xlOJXgUXmj8Jq3jzvzT9Q9SZXHvdbhJDKj0Ry72E1ALZ/xmq0DDqSDjVeU35ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cherr.cc;
	spf=pass smtp.mailfrom=cherr.cc;
	dkim=pass header.d=cherr.cc header.i=@cherr.cc header.a=rsa-sha256 header.s=feishu2604220257 header.b=frP3dsMc;
	arc=none smtp.remote-ip=71.18.227.2
Received: from sg-2-2.ptr.blmpb.com (sg-2-2.ptr.blmpb.com [71.18.227.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE457606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 15:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE457606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=cherr.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cherr.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cherr.cc header.i=@cherr.cc header.a=rsa-sha256 header.s=feishu2604220257 header.b=frP3dsMc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=feishu2604220257; d=cherr.cc; t=1798125921; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=oKAKu/6cnEYNv5pmzHmYiWu6pG4MxdiQTwX2On+5ifA=;
 b=frP3dsMcByc63BmLApYoZnZLr8XOMLTiyf4hugu1C+S8MXd2Inxh0vdRSU4jLY29gXfxLk
 bgONzwfL27zO6TwDUkMtKVX/Jr7Xtc9jR2XUJPXJUlDJJ8rVvTz5061zYSUCWkaL/bsbag
 Fpc8Y+UCRB24ICpwsSqSn/yf//wMe9bMFagcBqFY1lxg7yc2OQtj/ehWyGDOHC+YuebfwA
 xZ6IXB9TUOljGfRzqY8FaaEkJoE5r1lt8yNrrSHMSNYm60JI/LtjG65pGCBHhUssZXBB95
 MmbIVvSypi4TnwAtBYR1V55LwlkyerodVRLukJpNeEL7LvuhAkTXjzV+R4/Orw==
X-Change-Id: 20261224-afs-dir-bad-size-47ce49dc1f30
X-Mailer: b4 0.16.0
Date: Thu, 24 Dec 2026 23:25:14 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAFk5LWsC/yXMTQ7CIBBA4auQWTsJUKKxV2lc8DPouKCGqcZIu HtRl9/ivQZClUlgVg0qvVh4LQPmoCDefLkSchoGq+3RWOvQZ8HEFYNPKPwhdKdI7pyiyZOGkT0 qZX7/lsvlb3mGO8Xt+4Hed5UD1ph0AAAA
To: "David Howells" <dhowells@redhat.com>, 
	"Marc Dionne" <marc.dionne@auristor.com>, 
	"Christian Brauner" <brauner@kernel.org>
Subject: [PATCH] afs: Fix misaligned directory size handling
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Received: from [127.0.1.1] ([111.40.58.132]) by smtp.feishu.cn with ESMTPS; Thu, 24 Dec 2026 23:25:18 +0800
X-Lms-Return-Path: <lba+26b2d395f+8791aa+vger.kernel.org+me@cherr.cc>
X-Original-From: Shengzhuo Wei <me@cherr.cc>
From: "Shengzhuo Wei" <me@cherr.cc>
Message-Id: <20261224-afs-dir-bad-size-v1-1-74ca37d99acb@cherr.cc>
Cc: <linux-afs@lists.infradead.org>, <linux-fsdevel@vger.kernel.org>, 
	<stable@vger.kernel.org>, "Shengzhuo Wei" <me@cherr.cc>

afs_do_read_single() accepts directory sizes not aligned to
AFS_DIR_BLOCK_SIZE; a malformed server status can then reach
afs_dir_dump().  With an unaligned len, afs_dir_dump_step() keeps
subtracting AFS_DIR_BLOCK_SIZE, underflowing size_t and looping forever;
iter_base also advances past the current kmapped page boundary and is
dereferenced in pr_warn(), causing an out-of-bounds read (oops).

Reject unaligned sizes in afs_do_read_single(), afs_dir_check() and
afs_dir_iterate_contents(), and only process complete blocks in
afs_dir_dump_step().

Fixes: 6dd80936618c ("afs: Use netfslib for directories")
Cc: stable@vger.kernel.org
Signed-off-by: Shengzhuo Wei <me@cherr.cc>
---
 fs/afs/dir.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/afs/dir.c b/fs/afs/dir.c
index 2010e176a83d..6b59dbc497b5 100644
--- a/fs/afs/dir.c
+++ b/fs/afs/dir.c
@@ -117,14 +117,14 @@ static void afs_dir_unuse_cookie(struct afs_vnode *dvnode, int ret)
 static size_t afs_dir_dump_step(void *iter_base, size_t progress, size_t len,
 				void *priv, void *priv2)
 {
-	do {
+	while (len >= AFS_DIR_BLOCK_SIZE) {
 		union afs_xdr_dir_block *block = iter_base;
 
 		pr_warn("[%05zx] %32phN\n", progress, block);
 		iter_base += AFS_DIR_BLOCK_SIZE;
 		progress += AFS_DIR_BLOCK_SIZE;
 		len -= AFS_DIR_BLOCK_SIZE;
-	} while (len > 0);
+	}
 
 	return len;
 }
@@ -202,6 +202,8 @@ static int afs_dir_check(struct afs_vnode *dvnode)
 
 	if (unlikely(!i_size))
 		return 0;
+	if (i_size & (AFS_DIR_BLOCK_SIZE - 1))
+		return -EIO;
 
 	iov_iter_bvec_queue(&iter, ITER_SOURCE, dvnode->directory, 0, 0, i_size);
 	checked = iterate_bvecq(&iter, iov_iter_count(&iter), dvnode, NULL,
@@ -245,6 +247,8 @@ static ssize_t afs_do_read_single(struct afs_vnode *dvnode, struct file *file)
 		trace_afs_file_error(dvnode, -EFBIG, afs_file_error_dir_big);
 		return -EFBIG;
 	}
+	if (i_size & (AFS_DIR_BLOCK_SIZE - 1))
+		return -EIO;
 
 	/* Expand the storage.  TODO: Shrink the storage too. */
 	if (dvnode->directory_size < i_size) {
@@ -500,6 +504,9 @@ static int afs_dir_iterate_contents(struct inode *dir, struct dir_context *dir_c
 	struct iov_iter iter;
 	unsigned long long i_size = i_size_read(dir);
 
+	if (i_size & (AFS_DIR_BLOCK_SIZE - 1))
+		return -EIO;
+
 	/* Round the file position up to the next entry boundary */
 	dir_ctx->pos = round_up(dir_ctx->pos, sizeof(union afs_xdr_dirent));
 

---
base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
change-id: 20261224-afs-dir-bad-size-47ce49dc1f30

Best regards,
--  
Shengzhuo Wei <me@cherr.cc>
