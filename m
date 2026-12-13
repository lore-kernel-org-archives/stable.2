Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196306;
	b=Gitmx1BpCZlLpjIlE8Z3ke5Tq07F9XdMrT3QZ2fqsGMlMUu3Gx/w4N3dt3Z+tc5EyZTu
	 AcG1E2jmTkReixP+EsXoIstzBzmaRBkKUajVVuOViRuKA5V3nx9LyX/0UjVMFv2xbeFOZ
	 pW2N/giS0mrwzECpZWz6LK4qOC6NI25bMRTt5toPn3QVL4yYenKZNZJQ9L8aBoxSLuc/t
	 fOA5tsw/XuyPJckag0g0xLxW9lKpOqwiyrc0wTdzb44cj8Hg3rhiIxiOyT1tLSsKVMaEk
	 NZN+bDTZm757DHqqlXZD8q3FpDEA9TxhsQzu+gEHoAlVWBncdWF0WQNQXq5qsnvxDJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
	b=iYfenL+/km+GaLtskcJSJzsSSyCwkBFdanEmlCdZPFcrQxHtC+2pGP7RMqLAyNX06pcH
	 wD1OBh2R8NjHH2vBvcUwNHwddzr3wEZJyqlhPWEr+bNft23gxSv1fMiP2ejipFZ//QMlx
	 uv62wigaKUNfXerULOr9qXdg8pnC1HUCPXRldhTUzviJBZSMzPZUkNxXuTlIlMCqJtquG
	 klZ6U9G4lUTq8gltMXZBhEjJTNE2K6l7jMSvAvG9rj65B0OBTgvlvHvJUq9e8HWUw1xOX
	 pApzySZmngttCsBHgchJoUrB9fLvAdpH30LRgF0XyOCcoxVLgrC7IDwbcuXgk76C8sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwPRD+xQ;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF3960A263C
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 21:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF3960A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwPRD+xQ
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55fc7e8596fso5927741cf.0
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 13:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196305; x=1797801105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
        b=bwPRD+xQyLlGd2BHdxyzbID+PNFvJgaf+D71/3Zjr42tHkEyB8z5LnMCJ3Alh427S4
         Un+CXj4Yzzla92Turl2SQUTM0TFywzk01HdoGgnYW0G5KQCkAJh6JySxj68qFZfk1mFF
         O2i5U9dURXbqOMGxH2a3UIohH58JcA8b9jtLJIphwcDXcjWVC/fVP9jWwxWX6uCpfqQk
         XOgKuKwrRoOLJAubw4LMq2tSR2+DhCACQmKUrGjCKYtII1P6qez1RFMnbUp1BXMWcUjo
         LwlyJ3hT0wfDSD62gA9E+V4Z/wzJpQdW7EYDPgzURO3A1QBL3gNFzAaU1MJQ9RJi020z
         3+iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196305; x=1797801105;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
        b=ldbtAXNx6tVmzNmwZboDyms2tJXSOak0LndHIPd0tRhWRCmr9QK2DJ9FP2FEsVpnUi
         4Vf3MI+k97wveF8wl6Uua8vOnbqe3TqH6x+AX2sdWmQvXqYHwP8G/GxuFvGjjusg3McN
         SnqMsggfRSQtTgt5o+OMd6OX3S5LHm+uRmvfAP8+KJcjjrL1z1WoYbKcrS0lfMciE+ng
         lDUDsOPn6JuRbexau0wLd3vrNSvbjPRLmyyMGyUCMU8cTlVA0ghogBifdQvVfWGjYul6
         EL7DVUuaVtLafqM2neP6zEiWqviEIOhP50mqClaRJA16mty3jYIyOpY0SmaYTFc+01TO
         gLMg==
X-Forwarded-Encrypted: i=1; AL+hErHFou8ebYsyeM+lqQTWknQ+upFcYOOqQScXjrZEje7r0a3/3XUvUzSh+vUyEEo+IoDOJtWTcvw=@vger.kernel.org
X-Gm-Message-State: APuU4Z//CxJUJls3syvYWgKLhkSIAarJ9yDqycjzqfov/SWULSOArBQS
	PCDenq0BJ8ZRz55WtRi8quIBYmO0ClwgZSpNReZ7OAyJLKjMTe6NzxPBDDWMZO0dpEg=
X-Gm-Gg: AZFdTZeSgSRUdGO7IBfwWQh7WEy8lFF5DqLbbe5DLM46EYZQm0fll6F4efGCIjfMyXh
	tBRbuWQARhtGTqWp2+/w9KjzzTIjUyaT+HFAsMmN6lT2LFXNW3vxlEOZ7lRRVKW4siNqyKhqgb8
	MxPGrrs9RBtaG8ysnqPumsVz59wjVknBQEJRxBpDly9vZ9opJIb+TtSgC19WWfe7kb3SO8p4uEs
	kQO5ECaR27aVPlimqQ4eorVG1oakeR8F3sdKJ3SYd/Gs6j2J0cR8Q449SVkagK+r3BOVgEo9pbv
	FiloIAVODkqwdG0PRPG1ZQaAeSAqqVV4J2nM82CgKHRheWp4vW2uD4Huu2fYEIpqMHOmjfHPDU+
	uXchAihyifjsp1lrwBl5UvrhvBBBD8vpDCLsXdRqA43osiBnkdZSn9nborOJV72n+NGs9UYP4mH
	ttTKQS8sEzW6LgFcNrKUY9v9VaObRFOle/syP7z005lmYGTZDLMByMN5mV/HoEo5xgP6KV4PUb3
	LTapn3WJ3rMGGrrhcsZQFzCD9q75CMfApgJOWLHe8NsA/OAbuTB7bcwccXEIjJG0L9lFWZPGjDM
	lbCNWwf+Il4P5ln+v3lZqf2lICfjG+bpj/1s
X-Received: by 2002:ac8:5a07:0:b0:55d:c0cc:28a6 with SMTP id d75a77b69052e-55eab5fbfe7mr81707801cf.76.1797196304798;
        Sun, 13 Dec 2026 13:11:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e198esm23966781cf.3.2026.12.13.13.11.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:44 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 3/3] smb: client: check read caching and mandatory locks in strict splice_read
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.393215f323a91427@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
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

Found, written, and tested with AI assistance.

Fixes: 4e260a8fd740 ("cifs: Implement splice_read to pass down ITER_BVEC not ITER_PIPE")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/cifsfs.c |  4 ++--
 fs/smb/client/cifsfs.h |  3 +++
 fs/smb/client/file.c   | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 9faba158f8..4ac0080a08 100644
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
index e54d3798eb..27d65e9d6b 100644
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
index ecec1a7a3b..68aa92a0f2 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3862,6 +3862,42 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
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
+					    0, NULL, NULL, CIFS_READ_OP))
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
