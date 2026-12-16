Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401555;
	b=ZhphMh8UHtFSZmy1j2cNoJnr694g5qnQkVU8w57WbpK7rL0E4LAp6PDjAy5C7FrTq/kX
	 TVEG85fzlueLHBJ5ts03KB3o3M1sG31bLj+dkfMtDjfYuPYMmDQ21NZBersi0Ruj9KmT7
	 1F2QQQh6Hw0RWDPyCJqsFUPmnegjumeJsNKcewj7GQxGtf/y/pVjbeWt6CR0iqO2S6JG8
	 U7Gf0qRLUJE8lkYlaS1Du9vQJ3TvtHbr5CQQLap1CWxO5+sZZLhDxe1HHsBZSca66nMmH
	 KN+WPJMJqxnOWMlO/ijr961GbYS4yjzkaUrUqn/W9PLB6Y6UZv8IV8+54zHQKnzJ7RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401555;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ItRNqkxp4Upl55Ag1LT2oHSCK1R0BarAlDRRhT9AO4c=;
	b=Z1Ioc2x1H41g1wMJJETYGnholeQ/Bfxzgspj8dA9VvfsKOJpi2nEIif7j+lNwY4t9X1i
	 avbpB1KGqyzSq3rbKB7tP1XrNGYyWoRT5terGQP/3flfrMQuZ6NwW8onl6GJ086Dq4i1K
	 RhZyc6+vGeDbIxnm3k5nGJBN4LJpc2OWZZJ6MTrmuNFCFKlYg517k5FRLbkPJeqYHgV8O
	 AAog9ah3Glj2zcfIXOmqSiAJbvjIPLoLvShBZYy8gNmQj5ZJfkrIQk9dmyOZYVMICwub/
	 JAfiRhUdOHf5j/jGtH1nLY5+bbuAACSKJdK0nFhWlTQVGDvJlDTtDeKE02eiS92jqkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRbdNnB+;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D18606A334
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:12:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D18606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRbdNnB+
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f20b304c0so117324785a.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 22:12:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401554; x=1798006354; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ItRNqkxp4Upl55Ag1LT2oHSCK1R0BarAlDRRhT9AO4c=;
        b=uRbdNnB+2L3B32oM+g/DLrWrWYn32E54GqiOpyc/BjceEZS8iGZbQ5aiDQH3zMdfBr
         UzHbMYY7PQZkI4KBrmq4gDZ8eCpgfxelVMxXBJUZc1u0SyooaouXuOsaw/GoWQNJJCXT
         ikA4GQVAci8AGRv1Y8Q9Mf3fqvQBxzcXdba5yWtAFRjiLgx56Sq9wAY/sHv/TkWgCXSl
         CA5lWe4KhGVpHGn/xSccGdLU+55UdOhgjEcUYWYFJ9MPzBoAqhcFz5ucHD9YDDo+JZlm
         pbDsfeE0P7NeeLduFImJ87uuDHDbshWyUEU6tdwrUAK8Z1ur6AazCUYlyu53g2WkJ8gh
         aeVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401554; x=1798006354;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ItRNqkxp4Upl55Ag1LT2oHSCK1R0BarAlDRRhT9AO4c=;
        b=PYjE0mZup5dPV5CqtqceB5DHUVcwh1g7B2oUr/ByMp0dlE80QAuEZ1IQcQD/JtInKr
         y6DVqIS2TdvF34iyZ1y7J4YWlgHtKOjojgF10D6prfSJjd1tTcioAf9Z0CiExTam9HXy
         OBjKgwqlXKV4M223JhZ0mNHQwdgqBjzhLS/b454E3n2FNJLNGpwrQXFy0sD/VMavPzM0
         g1QpWev1owqsFTEKDI/+krbSGCDZcAPGb6FCTu+WRysERPzIVQrwefgHQEEUSZeGof3X
         F0uvNpI7Y9RjVE7kKO2ubNiwEhTPoo19HA+Kr70GyYF/7s80fY0dhyWx10RVDyeSmpFd
         Dcag==
X-Forwarded-Encrypted: i=1; AL+hErHg/SKZNWJEclojR/bCbD6Oql1SxB1FsqBpjkFc07cKGtzsFZzBxfi5xHDowFxDtPlaUrm3Kmk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7yIRzbiz61udQ9shy8rEfwPxXrG/S0zZt1E7CfqbB4zoQNZrc
	9DNlzNzcT+g9XGMZp4z4u18h8vOQkuiQVJZV9rSPeqVfg04hv9haWTlQ
X-Gm-Gg: AZFdTZdOjgjnDJr1WPeDefe/SKJaaa/UvvzWGm535cv2AdWNVMjjdGxA4oPBJAnqq3O
	0TzGUXIPFmuCopZ5VXsIAw1mAiKa4/022pG4C9bxphKTmV3LmAbOs8RdGVMNEh9GGM17DVE6SPv
	7E3zzngOswLr/o7oSckU8IyggIVdZh9HUOVyqCZMlaRtfXBD1VIGR2YOFTUUuZutDIK0Zyie8xL
	nQyY49JVT3n5Y8Nr6TWnxllAiv6L8RJU8NWM+OVJR8L1v/MCvpXAzU8lzkxzM5PLNn+l3OtIx1w
	+HrLMk/qPmDXtGL6NLTemisIdhPeLCb/0eeNzVH5y9eLR423cJvD1dQD7yDmrbjzG2vD6gjLkC8
	W2Ie76uNx4Ete9vjqDXf6VnXgfYBrdWZhnBOyrVfBONnNFNdx1I7FhNbz1oCpvy1RCwyBXRlGRB
	/c3Q187mSqf+kLIfiDprdjhtVczsjclBJGrnzk9dFT3QD9RQ8rUtu3lkrzxL1Nsw1B6jkL2pQ12
	D9esMstrI4K/h3UH5znxjbnhg3nTaACD/P7bsFG0vN5JPNjivtQINgeaosg5D+GojD6RWoFRswt
	KVmrl/sUcuEtnKKGgbImYqeEYwXlXHswWuI2Io4tfUmEyEyinA/zX+KU
X-Received: by 2002:a05:620a:7088:b0:94c:c657:1a65 with SMTP id af79cd13be357-94d49342b9emr328425085a.57.1797401554288;
        Tue, 15 Dec 2026 22:12:34 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d3aa8017esm115478985a.6.2026.12.15.22.12.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:34 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 3/3] smb: client: check read caching and mandatory locks in strict splice_read
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.c97bfc46b831c5e3@gmail.com>
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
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

cifs_file_strict_ops and cifs_file_strict_nobrl_ops set .splice_read to
filemap_splice_read(), which skips the uncached fallback and the
mandatory lock check done by cifs_strict_readv(). So splice(2) on a
strict-cache mount without a read lease or oplock returns stale cached
data or stops at a stale file size, and under forcemandatorylock it
ignores byte-range locks held by other owners. Add
cifs_strict_splice_read(), which uses copy_splice_read() when reads are
not cached and otherwise, like cifs_strict_readv(), takes
netfs_start_io_read() and checks cifs_find_lock_conflict() under
CIFS_MOUNT_NOPOSIXBRL before calling filemap_splice_read().

Fixes: 4e260a8fd740 ("cifs: Implement splice_read to pass down ITER_BVEC not ITER_PIPE")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v4: fix build error reported by the kernel test robot; no other change.

 fs/smb/client/cifsfs.c |  4 ++--
 fs/smb/client/cifsfs.h |  3 +++
 fs/smb/client/file.c   | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 9faba158f..4ac0080a0 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1830,7 +1830,7 @@ const struct file_operations cifs_file_strict_ops = {
 	.fsync = cifs_strict_fsync,
 	.flush = cifs_flush,
 	.mmap_prepare = cifs_file_strict_mmap_prepare,
-	.splice_read = filemap_splice_read,
+	.splice_read = cifs_strict_splice_read,
 	.splice_write = iter_file_splice_write,
 	.llseek = cifs_llseek,
 	.unlocked_ioctl	= cifs_ioctl,
@@ -1886,7 +1886,7 @@ const struct file_operations cifs_file_strict_nobrl_ops = {
 	.fsync = cifs_strict_fsync,
 	.flush = cifs_flush,
 	.mmap_prepare = cifs_file_strict_mmap_prepare,
-	.splice_read = filemap_splice_read,
+	.splice_read = cifs_strict_splice_read,
 	.splice_write = iter_file_splice_write,
 	.llseek = cifs_llseek,
 	.unlocked_ioctl	= cifs_ioctl,
diff --git a/fs/smb/client/cifsfs.h b/fs/smb/client/cifsfs.h
index e54d3798e..27d65e9d6 100644
--- a/fs/smb/client/cifsfs.h
+++ b/fs/smb/client/cifsfs.h
@@ -108,6 +108,9 @@ int cifs_close(struct inode *inode, struct file *file);
 int cifs_closedir(struct inode *inode, struct file *file);
 ssize_t cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to);
 ssize_t cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from);
+ssize_t cifs_strict_splice_read(struct file *in, loff_t *ppos,
+				struct pipe_inode_info *pipe, size_t len,
+				unsigned int flags);
 ssize_t cifs_file_write_iter(struct kiocb *iocb, struct iov_iter *from);
 ssize_t cifs_direct_write_iter(struct kiocb *iocb, struct iov_iter *from);
 ssize_t cifs_loose_read_iter(struct kiocb *iocb, struct iov_iter *iter);
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 3c35f2f97..ec2f64091 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3788,6 +3788,42 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 	return rc;
 }
 
+ssize_t
+cifs_strict_splice_read(struct file *in, loff_t *ppos,
+			struct pipe_inode_info *pipe, size_t len,
+			unsigned int flags)
+{
+	struct inode *inode = file_inode(in);
+	struct cifsInodeInfo *cinode = CIFS_I(inode);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode);
+	ssize_t rc;
+
+	if (!CIFS_CACHE_READ(cinode))
+		return copy_splice_read(in, ppos, pipe, len, flags);
+
+	rc = netfs_start_io_read(inode);
+	if (rc < 0)
+		return rc;
+
+	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
+		struct cifsFileInfo *cfile = in->private_data;
+		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+
+		down_read(&cinode->lock_sem);
+		if (cifs_find_lock_conflict(cfile, *ppos, len,
+					    tcon->ses->server->vals->shared_lock_type,
+					    0, NULL, CIFS_READ_OP))
+			rc = -EACCES;
+		else
+			rc = filemap_splice_read(in, ppos, pipe, len, flags);
+		up_read(&cinode->lock_sem);
+	} else {
+		rc = filemap_splice_read(in, ppos, pipe, len, flags);
+	}
+	netfs_end_io_read(inode);
+	return rc;
+}
+
 static vm_fault_t cifs_page_mkwrite(struct vm_fault *vmf)
 {
 	return netfs_page_mkwrite(vmf, NULL);
-- 
2.53.0
