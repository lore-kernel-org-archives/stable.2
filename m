Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348075;
	b=C6FO69+YTwPRKDQOXGA9sQXATk+WfYmiI7qx5cExFJgW+AaQ7wAi070SnDZAU36COQDW
	 MoZh7ukDNAsuGY/qFUqDEUntmoqC+LxQ4PTXPI9iYEzTTXx6CJ1QYfb+YPmYUJDEVeOjA
	 u/o/isL4XoZjANMxzCJhLMJHOvFpzyq+EKRDITPbToS8zZWmiPeF9mpzBSd6yWehW1oVz
	 qIaMQqVs5lATU6E67R9omu4XykGK7qrOhdO4Rfs9qNmiwc075HVRl05Qyj8BY0NQXI/Mo
	 YG6qM58BABvBI+6anrkCWAb9jl8RN7/1ihQi5Rb1HFPHkeC7z26A0r0+ng46MHtyNXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s2Hlqkb4m+j+0NoL8ZxrEipBm7gYWRTCwqpVWPGgZ7g=;
	b=vTIOVKUXtGakGIyYaz0HgsLYqCnmIUpDvP9oWyRjnhqTYr3f7kVz+MZ2gFPHvzOYAxef
	 NOFVT3OBRjnaM9+rQ/JC9VQEoNxIIMGXynWOuxmAUAnnf9aVARx/94oLIKb/TUBwwyF49
	 WOhEeg/SaI8Z7NNo1x0v9+qAFVjsxU/tREh9wD8h5oYcQLdq5hOcCN4hzMx1p2bzCt/bI
	 M4fhGkKUmnennaAlHDJMZzvunIN6sQ5th8FPNp+OwU9dqUJqqiG+F/bzc6jd6K3Mw4iOZ
	 eH6KPS3gIgc+DY/gJkDQrsNrhff6bEBeVAD3+DA+4jtHEWN10EDealFEaPJTmJ2Yt6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpIndAoJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CF12606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:21:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FpIndAoJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89B0A1F01564;
	Tue, 15 Dec 2026 15:21:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348075;
	bh=s2Hlqkb4m+j+0NoL8ZxrEipBm7gYWRTCwqpVWPGgZ7g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FpIndAoJPoFJqsotDzKVeOYyACK1GRqOrg9JIpD4yJjHFCcKbxvjVTxgfqZQKvCvS
	 B/Piuf9YatBj+z+ejibG59m4aeVXfNKlV/8pP+/LCt1feDcdwhAK5ueg+9uXDwBHLd
	 L/kSvbjoGPabNx12FFV6s1135PG6JPlN4W23zEBegyH6xfuvXFhV5kgqtBXscgBinW
	 cSZg8zp8IEwESYi5XXN4EUQuoyIcxAXohLf5vdTUEM9+v8LWKgJCXAJCFw74KUQmTq
	 SuGvbJ12GTF+fKuuQTthsry0P7Z4xrSf9kzf4tjQ9CNLmdK6akhS16PcYZ9PmyNi3u
	 f2dkbxCmuhasg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Shida Zhang <zhangshida@kylinos.cn>,
	Jan Kara <jack@suse.cz>,
	Eric Biggers <ebiggers@kernel.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/3] ext4: hoist ext4_block_write_begin and replace the __block_write_begin
Date: Tue, 15 Dec 2026 10:21:10 -0500
Message-ID: <20261215151831.3612578-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121545-falcon-pampered-8037@gregkh>
References: <2026121545-falcon-pampered-8037@gregkh>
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

From: Shida Zhang <zhangshida@kylinos.cn>

[ Upstream commit 6b730a405037501a260d6efd24782d2737e65d07 ]

Using __block_write_begin() make it inconvenient to journal the
user data dirty process. We can't tell the block layer maintainer,
‘Hey, we want to trace the dirty user data in ext4, can we add some
special code for ext4 in __block_write_begin?’:P

So use ext4_block_write_begin() instead.

The two functions are basically doing the same thing except for the
fscrypt related code. Remove the unnecessary #ifdef since
fscrypt_inode_uses_fs_layer_crypto() returns false (and it's known at
compile time) when !CONFIG_FS_ENCRYPTION.

And hoist the ext4_block_write_begin so that it can be used in other
files.

Suggested-by: Jan Kara <jack@suse.cz>
Suggested-by: Eric Biggers <ebiggers@kernel.org>
Signed-off-by: Shida Zhang <zhangshida@kylinos.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20240830053739.3588573-3-zhangshida@kylinos.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 263f338d312a ("ext4: fix WARNING in ext4_journalled_invalidate_folio")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/ext4.h   |  2 ++
 fs/ext4/inline.c | 10 +++++-----
 fs/ext4/inode.c  | 24 +++++-------------------
 3 files changed, 12 insertions(+), 24 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 2b79e5a012d45..9e19454d1d9d0 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -3868,6 +3868,8 @@ static inline int ext4_buffer_uptodate(struct buffer_head *bh)
 	return buffer_uptodate(bh);
 }
 
+extern int ext4_block_write_begin(struct folio *folio, loff_t pos, unsigned len,
+				  get_block_t *get_block);
 #endif	/* __KERNEL__ */
 
 #define EFSBADCRC	EBADMSG		/* Bad CRC detected */
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 98edd179e358a..004c3390f025a 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -644,10 +644,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		goto out;
 
 	if (ext4_should_dioread_nolock(inode)) {
-		ret = __block_write_begin(&folio->page, from, to,
-					  ext4_get_block_unwritten);
+		ret = ext4_block_write_begin(folio, from, to,
+					     ext4_get_block_unwritten);
 	} else
-		ret = __block_write_begin(&folio->page, from, to, ext4_get_block);
+		ret = ext4_block_write_begin(folio, from, to, ext4_get_block);
 
 	if (!ret && ext4_should_journal_data(inode)) {
 		ret = ext4_walk_page_buffers(handle, inode,
@@ -899,8 +899,8 @@ static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
 			goto out;
 	}
 
-	ret = __block_write_begin(&folio->page, 0, inline_size,
-				  ext4_da_get_block_prep);
+	ret = ext4_block_write_begin(folio, 0, inline_size,
+				     ext4_da_get_block_prep);
 	if (ret) {
 		up_read(&EXT4_I(inode)->xattr_sem);
 		folio_unlock(folio);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 01c6912a0f966..e363796fa8599 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -1032,10 +1032,10 @@ int do_journal_get_write_access(handle_t *handle, struct inode *inode,
 	if (!buffer_mapped(bh) || buffer_freed(bh))
 		return 0;
 	/*
-	 * __block_write_begin() could have dirtied some buffers. Clean
+	 * ext4_block_write_begin() could have dirtied some buffers. Clean
 	 * the dirty bit as jbd2_journal_get_write_access() could complain
 	 * otherwise about fs integrity issues. Setting of the dirty bit
-	 * by __block_write_begin() isn't a real problem here as we clear
+	 * by ext4_block_write_begin() isn't a real problem here as we clear
 	 * the bit before releasing a page lock and thus writeback cannot
 	 * ever write the buffer.
 	 */
@@ -1049,9 +1049,8 @@ int do_journal_get_write_access(handle_t *handle, struct inode *inode,
 	return ret;
 }
 
-#ifdef CONFIG_FS_ENCRYPTION
-static int ext4_block_write_begin(struct folio *folio, loff_t pos, unsigned len,
-				  get_block_t *get_block)
+int ext4_block_write_begin(struct folio *folio, loff_t pos, unsigned len,
+			   get_block_t *get_block)
 {
 	unsigned from = pos & (PAGE_SIZE - 1);
 	unsigned to = from + len;
@@ -1144,7 +1143,6 @@ static int ext4_block_write_begin(struct folio *folio, loff_t pos, unsigned len,
 
 	return err;
 }
-#endif
 
 /*
  * To preserve ordering, it is essential that the hole instantiation and
@@ -1226,19 +1224,11 @@ static int ext4_write_begin(struct file *file, struct address_space *mapping,
 	/* In case writeback began while the folio was unlocked */
 	folio_wait_stable(folio);
 
-#ifdef CONFIG_FS_ENCRYPTION
 	if (ext4_should_dioread_nolock(inode))
 		ret = ext4_block_write_begin(folio, pos, len,
 					     ext4_get_block_unwritten);
 	else
 		ret = ext4_block_write_begin(folio, pos, len, ext4_get_block);
-#else
-	if (ext4_should_dioread_nolock(inode))
-		ret = __block_write_begin(&folio->page, pos, len,
-					  ext4_get_block_unwritten);
-	else
-		ret = __block_write_begin(&folio->page, pos, len, ext4_get_block);
-#endif
 	if (!ret && ext4_should_journal_data(inode)) {
 		ret = ext4_walk_page_buffers(handle, inode,
 					     folio_buffers(folio), from, to,
@@ -1251,7 +1241,7 @@ static int ext4_write_begin(struct file *file, struct address_space *mapping,
 
 		folio_unlock(folio);
 		/*
-		 * __block_write_begin may have instantiated a few blocks
+		 * ext4_block_write_begin may have instantiated a few blocks
 		 * outside i_size.  Trim these off again. Don't need
 		 * i_size_read because we hold i_rwsem.
 		 *
@@ -2949,11 +2939,7 @@ static int ext4_da_write_begin(struct file *file, struct address_space *mapping,
 	if (IS_ERR(folio))
 		return PTR_ERR(folio);
 
-#ifdef CONFIG_FS_ENCRYPTION
 	ret = ext4_block_write_begin(folio, pos, len, ext4_da_get_block_prep);
-#else
-	ret = __block_write_begin(&folio->page, pos, len, ext4_da_get_block_prep);
-#endif
 	if (ret < 0) {
 		folio_unlock(folio);
 		folio_put(folio);
-- 
2.53.0

