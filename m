Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446304;
	b=gURmFSyojXM0aEMGbqOKtkrYki5ILTJgac+58aPitlL3vPdcQJWD86dGT0uTAVG+nnos
	 7jqeztUVRDwVwX+DADfcIaQrznpqwpzbpnRj535hxjKXzkdaCIRswEncMJb+XJLwkMR6N
	 1TDmYxxDoklzic94Hoq+i4FiRiXqqA/FJcXHipLLZ87zsaXGYEiW1ZCmq7ZCiL35C8dN9
	 wFRLtNlzwmHe/AoYo1DFlJ1aPiTaH2uA+pQQ4Xz+c2qg2p1eme2KD9k+Sq4/xB/V5UUrK
	 6e5afCJFT2rb+yhCd9Vt+P53b+wMJMTdKjGiJvVVZIU1g6WpicNUGnRxvbem6j1EHAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Q8/ZnTyxnPHom7A1swrxFotj3xZoqLGgYd7lHlaEYzQ=;
	b=Y8OBKl6Ala9kGPiYzwO6Ts5nuOrPtVMb8fRWd1CYC8WWRUJTh+h4unXDWzDvWoLkwWkJ
	 QpXqLBctaKiqbnXKpQslEdsRlW11VMQPuJ6R5TfS5mYIhK4klrefYPlH8qafUpUiF8ED+
	 R8nFxff5TznGth4dCvsVPzky5HCJ/YFbHcTnG0fCuc+Alter1YogbAABLs+rfKwbBwO6g
	 /oOZfg/9S30K/VtUrDl0H6oOpu39i7yCbIR0Qbh3L0A7C6LGMNZ39/wAW0cCKftstMAjC
	 AKDJt6hPQEKJ3WW8LMby8ng9irWz8ddbeMInmAbaMQ0nkgOiyaniXz/S49FPMFX9FCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZ+08D4S;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EAB5606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 18:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EAB5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZ+08D4S
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94c9138f7edso238827885a.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 10:38:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797446303; x=1798051103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Q8/ZnTyxnPHom7A1swrxFotj3xZoqLGgYd7lHlaEYzQ=;
        b=yZ+08D4S8Cib4U7WKTtPfBYJcKDpkj0/xvkczMyjcZ9An0gxolzBRo3aCIAnZGVF1G
         wqRhevKcbw6O8RlF+Ef91WSIGTHs8EcTMcqtS+n5LRyFk9xIwwzoJapggMcOwAbvkQ45
         Q4ajOYfd41tehERRnNokhiJqJJ0orpY6KF0bdypLWIWAh8+hvziwwmcAJEvMPr86gmQ4
         E7+usijk++dK2Nt9jBnLF5Z6RCWkvpbAxJLF5Y8xgrLFeOGNzPDtDQDljQE+kIjc3N6I
         IdvCLf+0c/ea1jKRD943lz/7emI8mMA4TO4kNOJaA6TP1BFy9lx9cd5SLgRCAIjVpX6d
         n/Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446303; x=1798051103;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Q8/ZnTyxnPHom7A1swrxFotj3xZoqLGgYd7lHlaEYzQ=;
        b=q1w0oBTWRSNOJkaUOlgVpJBPBHL505tRdcqqVIKHhhtVxR2u+LqGmystfsdP7doWDf
         fC/NS7z/ST+ACm48RAaxem3bkbON1OuwdMxM1SUEAUBTvuRI4dalmioGOpB7BYmle3MI
         46BCBSmFyMdH0OZA+t3DjSfY632nDfDHySGND14mGysLYAIf/3nVGDsFSDLrCc2h84PM
         2P9ZQxtGzzmMqS286/NN9GQFqhFC3lNIF9cXBiRLFLwFcAdGSi9DiQSpeYFl+Lzo6sk6
         JZn208slwSHlqCH8D1fsictTq11232+ItHcPKasy9O9Wn/8sRp/bpqcJVS1FeYeN89nF
         eMPg==
X-Forwarded-Encrypted: i=1; AL+hErH22ty4fMA45fTX+hATDaVgy6nib7yFEngMOfgx+ZBdKKb7iGfDJUryPx2FAJhL409hONlfdKU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmx6zOqXXGU300xATq729Uwz43kelVMpTfCSoY3HV9bDqpgw1Y
	MOpPa24aycasgxWOsLOfwj47EFLG3EyvZ2Q0R6pWaSpKEeyrVQyO3VnU
X-Gm-Gg: AZFdTZdhV9ubYDhoE7gLBnP+p3IQekTpTtqM4bR6/uw7B+VHGmyK5WCaeLyWhqavu76
	c3kpmnHpgdL5H9Y+GDFg/BHjmyywK6qdKbHlfhbQ35fkGcnqivWmZT2HhecmBh+Oz809KGfDQQi
	FHHp3Jl+5Yhj/iaY+AKKccqgV+7iKc6CgkdNRhb5D5yq0EN3O8KFG3uJmaowISo/GnZBxmWqnZL
	VNYQqLjiN2Q6HmSxKVRkTwQO5ZNe/XyEmt1sLVDO9jxIm0I2L7PbPHt2SvCKxDLHKPK9CIMSeHB
	Zg3BpXX9zlMnnYpXnqvpEOr+sctXVY1uKkrSsRYSwzmJegccEaahRfYzxSfEG+XK8JNbCyIXy0y
	OEeOCJDwILvBmLgvtBwvcAXO1yShF4NtB1mxFAii5DCNR6QVAl5lG4Fj1CwDt1JzAulgNNWdNTC
	+MCR3sfzvXUbsFpV/fZhNEqTzkNGJbKLDQbVxA6zHLNlg8uiMWq6OnqetiSdbeUvJkIvtipgwVz
	0G6C5EJ0IA4UEA0h4Vz2RwyXYc/hk5y9BrUrO4KLx3/UsJEGY5SeLD9MldEgpWf2GerGvO8IDyr
	g+rsyifezU3t88ZTe8nor8NtUAuyZVlaJe7RpCsCcsfCeSN4QhAwjrhm
X-Received: by 2002:a05:620a:a411:20b0:947:9410:f076 with SMTP id af79cd13be357-94d80b0557dmr389317185a.55.1797446302779;
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d3aa7f98csm237411985a.3.2026.12.16.10.38.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 10:38:22 -0800 (PST)
From: <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v5 2/2] smb: client: check read caching and mandatory locks in strict splice_read
Date: Wed, 16 Dec 2026 12:46:01 -0500
Message-ID: <20261216174601.c74cfa365e0d82c5@gmail.com>
In-Reply-To: <20261216174601.c6c1e20446e2757b@gmail.com>
References: <20261216174601.c6c1e20446e2757b@gmail.com>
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
mandatory lock check done by cifs_strict_readv().  So splice(2) on a
strict-cache mount without a read lease or oplock returns stale cached
data or stops at a stale file size, and under forcemandatorylock it
ignores byte-range locks held by other owners.

Add cifs_strict_splice_read(), which falls back to copy_splice_read()
when reads are not cached (trading zero-copy for strict cache semantics
by going to the server through cifs_strict_readv()) and otherwise,
matching cifs_strict_readv(), takes netfs_start_io_read() and under
CIFS_MOUNT_NOPOSIXBRL checks cifs_find_lock_conflict() under
cinode->lock_sem, re-checking CIFS_CACHE_READ() after acquiring each
lock to narrow the blocking-wait window before filemap_splice_read().

Fixes: 4e260a8fd740 ("cifs: Implement splice_read to pass down ITER_BVEC not ITER_PIPE")
Cc: stable@vger.kernel.org # 6.10.x
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Backport note:
- Uses netfs_start_io_read() (added in 6.8) with cifs's netfs I/O path
  (6.10+); 6.6 and 6.1 LTS predate cifs's netfs conversion and are out
  of scope.  Older 6.x branches without cifs_sb_flags() use
  cifs_sb->mnt_cifs_flags.
 fs/smb/client/cifsfs.c |  4 ++--
 fs/smb/client/cifsfs.h |  3 +++
 fs/smb/client/file.c   | 46 ++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 51 insertions(+), 2 deletions(-)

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
index 2cc54cc15..cae5b68d8 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3780,6 +3780,52 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 	return rc;
 }
 
+ssize_t
+cifs_strict_splice_read(struct file *in, loff_t *ppos,
+			struct pipe_inode_info *pipe, size_t len,
+			unsigned int flags)
+{
+	struct inode *inode = file_inode(in);
+	struct cifsInodeInfo *cinode = CIFS_I(inode);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
+	ssize_t rc;
+
+	if (!CIFS_CACHE_READ(cinode))
+		return copy_splice_read(in, ppos, pipe, len, flags);
+
+	rc = netfs_start_io_read(inode);
+	if (rc < 0)
+		return rc;
+
+	if (!CIFS_CACHE_READ(cinode)) {
+		netfs_end_io_read(inode);
+		return copy_splice_read(in, ppos, pipe, len, flags);
+	}
+
+	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
+		struct cifsFileInfo *cfile = in->private_data;
+		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+
+		down_read(&cinode->lock_sem);
+		if (!CIFS_CACHE_READ(cinode)) {
+			up_read(&cinode->lock_sem);
+			netfs_end_io_read(inode);
+			return copy_splice_read(in, ppos, pipe, len, flags);
+		}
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
