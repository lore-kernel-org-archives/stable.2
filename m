Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599685;
	b=ThNbCYXeu2SXmbz9Nkjjp8h1ipS4gHdfc+g0CJKm/GVnyx/0aJiiJ+/AQbhhAF+KrBpt
	 va+l6mGQHs+EU8fd+G8RbgCaZ63ljRpZccSK5/svqQIdq+JQkGJRX1Q6atwB+8k3JANLr
	 kPn/IZBEQp1NSWxW1hL9/dbxyOfxgS87KbWXawc1pgkDnK7u5vRNiwkQ+nIUC2Gg1IMzn
	 siidjnZWoWPsD+F1hh/7RzP2PcL0GFdUlRubrQStgIiRObm/VORt6KSqaLTBWhYSp5iYv
	 wO7gg0ZK3TiYGznUX5eLe+ICtYkpCb16Kf8b25FKDMMIjgKMD+/lbhz+/9V4ye+3RhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fW6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=;
	b=Yhn2cdBU100WRNtoh7DSeQGdxaiEYWQPJYNLs9hNG1XhDdrFeKn61l9l9cJOvHmvn+no
	 eoHYNvUtlLHpjk3Vocaf5oQ+G8DU0zH0sOUYqJWjXfjelzkFC/jLe6Z4d9WDGkZQNiwpl
	 H/jtkLib2EOnFeuOCQ7jt4KlRpN68Oh6TCc7mFjIuT9yA6fPo9se73gVKinKwBzkFKpo+
	 XqHY6V6/p5DV4/+ovR/LJoBMmvK4MXwlenVnYd9xYlbK20iew9A18Aw/pdHPww4dApwxI
	 kKnFys+aSDjdmzMtxDBGDuk4bHS8UgECD+4RlWQuStbM9oVKGcWeUmOh1USSMFC4sHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WYdSar07;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8DqzJqs;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44592606A321
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 23:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44592606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WYdSar07;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8DqzJqs
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id C57CC1D001AD
	for <stable@vger.kernel.org>; Sun,  6 Dec 2026 18:28:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 18:28:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796599683; x=
	1796686083; bh=fW6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=; b=W
	YdSar07Xag6PEDXI7+57noWU7vYM169GXmlssxw32ynH2h0tUN5KldZV+FzxAK8e
	OMSHS2Tphgf7Pr681in/srVxlfbHxAQvy/+kdoClXQ5hgq61Ak+AQuvpRIP7OF83
	jsqaRJ1RSF3MWfOKh/nDH8R+Yqr7evHXJroTvoEQfOO65AZJgBhLsV2VAtDXCG5v
	90lFdKxoY4qbAzRZii0ew3DKFgmDZtGUqFpTm4+0GwjoqYrIRMGLsdwaK9/t9vfU
	xNTrBYODIqzpbFIoy73xFXL/2gTJ3CIbqlDNXXcgBDGmMrjMs65IbarCDeedXWir
	Ji9kAj1apXr07JjbWfzaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796599683; x=1796686083; bh=f
	W6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=; b=l8DqzJqsnK4vzi4Uc
	RfXtM0Bq5U01RUqQGkFgadG/34hU3vUEVWFK4K432CY1EeGrcPwLHZrHHxPTtAdU
	oPOgXtcWcw4nm/3qsUepDx0r+5wTEKQFZNvnkh6MxnVgNZYfg9VMyJRztHbJj7hP
	lNFcj6FrB2LPi1wNN+rGCehoBOXsIT3rOZ+f0e3yeNQdpilA/p6H9ukh04UnDhBZ
	7b5x/+EvE/Hhg9TzrCADZoxuGDD+WcWIvzmD2y4G+JUtOEXa3KFKu+sJpwr1B+oh
	FOLtYq0gKIL7rzmuVHdalVgtkUzfGNGoM0TlyNuahnzjG4L7NIFDlPrH5iBehdaC
	9V8Ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599683; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:aYmCz/2NrXguoQrNTl/2hGxpU9mbqQWdxwBzpoT89Eh5wtH
	9GKyLOnUpqkWFReamc4zLS4z8p/fqFMJAitxLH8Ezex7/bwFNXDnViNX9EF5Y6Ti
	1Er+oZ2roC21XIzSiBVsAWKJgXwThecIoCFBGskdAhvgdoR6hpg0vhnMUPmxi+B0
	+z0AJ88hMmA+ABol62yJKU49IP79aEdefB6t8xOvMu5rEUl3LTW3kBvd8DAsJsSb
	7rheVM7Kq/o1H5hU15MR2COBMHjlA/IjBGFisXw32+fpk24Ur5L/p2hUsfd6CA5/
	UkcqKMpDZ5VlcADBoVE1BEn/lXKnzrgxWzhmXXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4UwF+YAE1nUkzjoSi4RWeJ7WB9IiuaXr1szutrCPYlU=:yhknaqgeJl4i30idkVKI9XrjjuQ4n+T3zQKgF9KK3G8=;
X-ME-Sender: <xms:g-8Va_t1EH6G7M8k4pqBCxJ6C8jH6uyPrQr-ibSJs_wRgMlu1FfhrA>
    <xme:g-8Va6fbTlnDXEMw6Uye33br1kv5CQyva3k1XtZZNH71u_1eaHDmJQaj6Cqopiu5O
    WRmzIr5F4NFmkL-EaXg8uynrXWI66mikiilJ6AjYGHlFYHPAJjOklr2>
X-ME-Received: <xmr:g-8Va5YeHlhkjlQKKH4OiRBeyLX2BzqmotAFxoDFAsutvng5y0Wu-1XS1MZoVVsx>
X-ME-Proxy-Cause: dmFkZTFtcM6iOF0PLrpNZrRRAGMqvlNWYY+5hyawAsOKhMRJK+WsIlgiJVRnk/FwoyjlC8
    fqgyyKknTXL5gehxp/YiiYUlGtjeQVrxE6xMyDW2pq0WZOpLZYhB/hsayxR7imD0s1MB+k
    ga0RDChTLEJtubxRYYPmVzAHBm55+mKNJBrVLcXAmLTILxR0lWK7LzUg/a6uEd0tUftkBQ
    t3Eglfvdkvqxc6J8MQB7EqW5KKFfToAowpObrvArD6e8ZUU7dkRoO1qVpUf3AaNxl6EwFF
    WI17iijOtesMJJrJLnEOE4u6B6KglKznXoZ4B9oy8NFo3ImleQGqrgC4NJq8MRqwwoMSf3
    5Sxfdz/ZCHlhz4lGVknOUnixSHNt8BGD4GQHshibKebgvqjNHFieiFS7BEIoHFSmfbH4bG
    tDOOi00PMGBZIURVfXpII3Gd9DHoGbRV3E22gpKB1uQTJUwuwXq8aAFWy1B69Gh7Gf5/DQ
    zB3P4HWLPNAWDQefuDTSI1IysBz4g1CyaLkExAr5t/rR8j+PXMmyKA84MQuHgFsspTysk2
    esfBrwUe0ylZ/69GGAjWiaQ3tVHAEfDQDRhA44c2Kcb4FprLLhebT18Y9q9QBpIvpwY89x
    juIlnp6JhkoN5FDqwyNPZ6wwzHFg06eN5fCinEF4PM2GrOtTTjlI7V551B8g
X-ME-Proxy: <xmx:g-8Va8bHTbt-TkU6BDqz_X6eYnGgeWYK6wgYxUHnGI4vaaXo3o5aZw>
    <xmx:g-8Va-JD5QKyUoOQAhRs3iVoWvAJiFyc1bkxiU3yhNz3q4a4gt8lGg>
    <xmx:g-8Va4vTpvnubbCa-E81X6cAlBHRYrsMDM-MOdXXrgp0G5loWhejmg>
    <xmx:g-8VayXJWEMevzWFn0z3xlErMfruPOa0MdelbkM0zTn4aq8xt3n8_w>
    <xmx:g-8Va0mG9CF94_wxSNjOqafAU9IhMA07_9W7ux5XZotB4G5ayB26xQ5f>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:28:02 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] ksmbd: do not count a stream deletion mark in NumberOfLinks
Date: Sun,  6 Dec 2026 17:27:48 -0600
Message-ID: <20261206232750.2157914-3-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206232750.2157914-1-icb@fastmail.org>
References: <20261206232750.2157914-1-icb@fastmail.org>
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

FileStandardInformation and FileAllInformation report NumberOfLinks as
the link count of the file, minus one when the handle is marked for
deletion. A stream handle counts as marked once it has marked its
stream with FileDispositionInformation. So that handle reports one link
less than every other handle of the file, although deleting a stream
removes no link.

Lower NumberOfLinks only when the file itself is marked for deletion.
DeletePending is reported as before.

Fixes: 445b2244b699 ("ksmbd: route stream FileDispositionInformation through stream delete flag")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v3: New patch.

 fs/smb/server/smb2pdu.c   | 12 ++++++++----
 fs/smb/server/vfs_cache.c | 26 ++++++++++++++++++++------
 fs/smb/server/vfs_cache.h |  2 ++
 3 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7363fe350e4c..73d65b98e389 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7467,6 +7467,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 {
 	struct smb2_file_standard_info *sinfo;
 	unsigned int delete_pending;
+	bool file_pending;
 	struct kstat stat;
 	int ret;
 
@@ -7475,7 +7476,8 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		return ret;
 
 	sinfo = (struct smb2_file_standard_info *)rsp->Buffer;
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	file_pending = ksmbd_inode_file_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
 
 	if (ksmbd_stream_fd(fp) == false) {
 		sinfo->AllocationSize = cpu_to_le64(fp->allocation_size);
@@ -7486,7 +7488,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		sinfo->AllocationSize = cpu_to_le64((u64)seof);
 		sinfo->EndOfFile = cpu_to_le64((u64)seof);
 	}
-	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) - delete_pending);
+	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) - file_pending);
 	sinfo->DeletePending = delete_pending;
 	sinfo->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	rsp->OutputBufferLength =
@@ -7514,6 +7516,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 	struct ksmbd_conn *conn = work->conn;
 	struct smb2_file_all_info *file_info;
 	unsigned int delete_pending;
+	bool file_pending;
 	struct kstat stat;
 	int conv_len;
 	char *filename;
@@ -7546,7 +7549,8 @@ static int get_file_all_info(struct ksmbd_work *work,
 	}
 
 	ksmbd_debug(SMB, "filename = %s\n", filename);
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	file_pending = ksmbd_inode_file_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
 	file_info = (struct smb2_file_all_info *)rsp->Buffer;
 
 	file_info->CreationTime = cpu_to_le64(fp->create_time);
@@ -7567,7 +7571,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 		file_info->EndOfFile = cpu_to_le64((u64)seof);
 	}
 	file_info->NumberOfLinks =
-			cpu_to_le32(get_nlink(&stat) - delete_pending);
+			cpu_to_le32(get_nlink(&stat) - file_pending);
 	file_info->DeletePending = delete_pending;
 	file_info->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	file_info->Pad2 = 0;
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 216a924a44f9..6d237a304195 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -397,24 +397,38 @@ int ksmbd_query_inode_status(struct dentry *dentry)
 	return ret;
 }
 
-bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
+/* Whether the file itself is marked for deletion, not only a stream of it */
+bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
-	int ret;
+	bool ret;
 
 	down_read(&ci->m_lock);
-	ret = (ci->m_flags & S_DEL_PENDING);
+	ret = ci->m_flags & S_DEL_PENDING;
 	up_read(&ci->m_lock);
-	if (ret || !ksmbd_stream_fd(fp))
-		return ret;
+	return ret;
+}
+
+/* Whether fp is a stream handle that marked its stream for deletion */
+bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp)
+{
+	bool ret;
+
+	if (!ksmbd_stream_fd(fp))
+		return false;
 
 	spin_lock(&fp->f_lock);
 	ret = fp->stream_del_pending;
 	spin_unlock(&fp->f_lock);
-
 	return ret;
 }
 
+bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
+{
+	return ksmbd_inode_file_pending_delete(fp) ||
+	       ksmbd_fd_stream_pending_delete(fp);
+}
+
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index bc5b4ff101f1..54b5b65ee9e5 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -268,6 +268,8 @@ enum KSMBD_INODE_STATUS {
 };
 
 int ksmbd_query_inode_status(struct dentry *dentry);
+bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp);
+bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp);
 bool ksmbd_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_clear_inode_pending_delete(struct ksmbd_file *fp);
-- 
2.47.3

