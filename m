Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066299;
	b=N9KUtHNlU5uX02CltoWkbGHwF2wkDOoi9QarsR5nQss+yowDtgzTvOQKaWvwOgWRVSP8
	 xpS5XJGsVA/pDdqvYak3LNre98SpPHNCio4GzTwyLdqIoDqXBU9euFMiA+dYPCnvje2ms
	 dvcBCUSZeqlb3bkN1RCEYFJdG+SVHHngY/poDigAaoEenT+H1SLC7Td4m8NtwOQVyktvz
	 US/Q5xZhd9mXVAiMC4xRJyXjRiSSYbpdhhyRc+JjmiQUgakgH4Vkl+ntGQr1Ux5AbhY0N
	 fuSJgWp+p0FJuWZ6M0mTTnFiNAUPp07slZ5uX8BRVYrgEpcOSlF6FIvm4Qki1tX1SLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
	b=T24Xg8H4XtcitWeEJL2CSieg7zakjSYtyXoiceaDGGm6friRa6B9n4tLlngZOW897qEs
	 9ofVOsewrKWja9n/fEtV4xcSh1ZBxL9P2ZDvkuKbJR5wisjw5HAE9cUt6Kkg4mL7f25uk
	 gi8ksdIPgLeJE1ukzNDp/zed5Rfmv80oUvq+AMAMaTf1PeCwTrLt9WZdWaDYONyPHnpGi
	 7zMKp5EpV6gyDK0NSSLu+PO8AuHlX4pmu0epkgJNlCIBhz1wdUfxkrfvAKwSh6T6gtmCP
	 vJzCY6Faoj1X/oxRQDr7+UH2hArlpR0up2FrdjJK9rUm1jzC9G4oLshjSzxBjKBxEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5vGi+D9;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70C51606A68C
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:51:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70C51606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a5vGi+D9
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-92651848f35so7513046d6.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:51:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066297; x=1798671097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=a5vGi+D91nORmW6O1wH6mOyNMhgjIMAt4BxMA8VewMWrNw5XuX062OcDHEju3Txjvt
         5DQlRvHNva1r/uZ3u8xTBDO4LSEscktIaoMBYkCp9O8Wkc7s52oqV5l45v4a6+fl/T8k
         BaXCKlHyzN9Flmev7QL6fCEsfA6qxrMRLb5THMPu/8BFcNQgdKg96x6ShFkAEFqx3RWs
         cLKdFyKoLAu3cwgwE27wTIRjiZsw9CArqJsyKC0L3yXSAWlcyBNmXyJW0ahIlqE//Jei
         bDjMSn22hHRGlC2HQNi8gMzVOI5RgNK6R/rWeStaJRoZmC8wHHVt4EDdTPjAUFl1v6xX
         zUIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066297; x=1798671097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cyS9Ip7f+A2vLu8ySy9W3FI60cHxowqkqSp+U41tMe4=;
        b=tlr+POLmGHtCqDFiBZxJEjz6LHRkKRJg25yANyu4ovF4vksJ3Qep+F9NGCHA2L74fX
         XEy6h7uTiJx6Y5E/hkmIvRK/s2fJ5lZvhBMjPHpO6HfGyEQeR1QrYOvsI3H8fzBcSi46
         PHjqt/45q+wgQ43HSZwc+N0UtCs97GeZWIiQ7mv2035kIrvgqnT5lbJByU3vUvxi/Gxy
         Nhc0Wmlk6d+HRHHKG2YFwMOUnA6EehpVPZdJNjpTqbtMN2pdkHcqflPiiSz+qUwF8gYl
         m4wwxkE3Gq/84919cSFSh1z+hyql6P0W2MAUsj85iGsdIYnf9eD0rgo/CS6xBa4YIt2L
         bjIA==
X-Forwarded-Encrypted: i=1; AL+hErF/DRshniRdgoQLr5exta63yYMZRYcy0Urshfm457ep1NV9T/87BXqKzQK512WUsITe8Z1WDlA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSLDumM1WVhjaFu8OtS//uXL98COGxYz9VVk3bDMnMIxWjiyFt
	GbP49zlDywexDxxvumpjkjgv6rke3Fo/m2CP3pVrdIGW0mlqGwvECtoc
X-Gm-Gg: AZFdTZcfS1vjuE2gWqzLICqQ79b71IaDjjhZN2lWxERxNPKzeEmN4G/P4IsoFRLaV7N
	mU3nJoWOgCPU0VOtKsiJYinpaNGkFg4EZ6Bz3SBiKQ3NR6FRgt8Zj2W4S6L+RhLEfdLBxxQQYTa
	xpCTO8oYRRhnz78yR1kvkH+qUzun1YsU45fNvDxSe5M+KKbA7jvETAGaG+2m7gsrOh5BgsrGmP7
	GZ8GzgMl/Kk5dt7xRtgQZi9J3wwCp7S8liQMKSWBYsDG3pF0zOkUYjSW35NUtamx1N1wmZBHHNc
	kiqJAnjsvp/6gWJxaUQJ1StuBfx3axkHyu8jxn4kMWPS7EPqDuAAWxFRlSD8LAEfGz4Y23uDkhY
	wSbXcukqdiQwHcttUGW3yTFLS8UvfdBFXBocfeCIYHDsVkQWu0z6l+9kbYFWdReOxMt95ajRNnv
	GisVgo6jsH/X+dGT4SIjoGGf+h3ve3YBgClrwxLf1M9EgvaBTnFhz1n6Y9UlLXZBz8bW5bw99qQ
	hhae+m+D05tPVxKTOgEppRdYrPUL5jxEypsQ49X6cv4c4q9EBqXI57C9I/qGfplQxT3geUNtvSw
	x7BHBIgm8mOS6JiDoA+fzAqILcIZpr/CGjt37aRBoTywWUWBA0RtAdQVe3RC8oh9wZ9D/Wmg17H
	rUHrYHYtUx3F4ogSBQjKKjYv+sA==
X-Received: by 2002:a05:6214:230b:b0:924:72d7:e0fa with SMTP id 6a1803df08f44-9249fe48149mr136020246d6.31.1798066297378;
        Wed, 23 Dec 2026 14:51:37 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm119159676d6.5.2026.12.23.14.51.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:36 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 05/10] ext2: fix 32-bit directory page offset arithmetic
Date: Thu, 24 Dec 2026 01:51:16 +0300
Message-ID: <20261223225121.304-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ext2_last_byte() stores inode->i_size in an unsigned int and subtracts
page_nr << PAGE_SHIFT in 32-bit arithmetic, so the byte count truncates
at the 4 GiB boundary.  ext2_readdir() computes ctx->pos as
(n << PAGE_SHIFT) + offset, which also truncates on 32-bit kernels for
page indices at or above 2^(32 - PAGE_SHIFT).

Use loff_t for the last-byte calculation with a 64-bit page offset.
Use i_size_read() in ext2_last_byte(), ext2_check_folio() and
ext2_readdir(), and i_size_write() in ext2_rmdir(), for the lockless
exportfs reconnect path that does not hold inode_lock.  A loff_t
last_byte can be non-positive if i_size is corrupt or shrinks
concurrently, so clamp it to zero and make ext2_readdir(),
ext2_find_entry() and ext2_empty_dir() skip the page scan when
ext2_last_byte() returns less than the minimum entry size.  Release the
kmap with the original mapped address kaddr in the readdir and
find_entry error paths.  Use ((loff_t)n << PAGE_SHIFT) + offset for the
readdir position.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c   | 69 +++++++++++++++++++++++++++++++++----------------
 fs/ext2/namei.c |  2 +-
 2 files changed, 48 insertions(+), 23 deletions(-)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index c2ab803c84a6..de6d95d8113e 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -74,9 +74,11 @@ static inline unsigned ext2_chunk_size(struct inode *inode)
 static unsigned
 ext2_last_byte(struct inode *inode, unsigned long page_nr)
 {
-	unsigned last_byte = inode->i_size;
+	loff_t last_byte = i_size_read(inode);
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -107,9 +109,13 @@ static bool ext2_check_folio(struct folio *folio, int quiet, char *kaddr)
 	unsigned limit = folio_size(folio);
 	ext2_dirent *p;
 	char *error;
+	loff_t i_size = i_size_read(dir);
 
-	if (dir->i_size < folio_pos(folio) + limit) {
-		limit = offset_in_folio(folio, dir->i_size);
+	if (i_size < folio_pos(folio) + limit) {
+		if (i_size <= folio_pos(folio))
+			limit = 0;
+		else
+			limit = offset_in_folio(folio, i_size);
 		if (limit & (chunk_size - 1))
 			goto Ebadsize;
 		if (!limit && folio_pos(folio))
@@ -293,7 +299,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 	bool need_revalidate = !inode_eq_iversion(inode, *(u64 *)file->private_data);
 	bool has_filetype;
 
-	if (pos > inode->i_size - EXT2_DIR_REC_LEN(1)) {
+	if (pos > i_size_read(inode) - EXT2_DIR_REC_LEN(1)) {
 		ctx->eof = true;
 		return 0;
 	}
@@ -306,6 +312,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		struct folio *folio;
 		char *kaddr = ext2_get_folio(inode, n, 0, &folio);
 		char *limit;
+		unsigned int last_byte;
 
 		if (IS_ERR(kaddr)) {
 			ext2_error(sb, __func__,
@@ -317,18 +324,23 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 		if (unlikely(need_revalidate)) {
 			if (offset) {
 				offset = ext2_validate_entry(kaddr, offset, chunk_mask);
-				ctx->pos = (n<<PAGE_SHIFT) + offset;
+				ctx->pos = ((loff_t)n << PAGE_SHIFT) + offset;
 			}
 			*(u64 *)file->private_data = inode_query_iversion(inode);
 			need_revalidate = false;
 		}
 		de = (ext2_dirent *)(kaddr+offset);
-		limit = kaddr + ext2_last_byte(inode, n) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, n);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 		for ( ;(char*)de <= limit; de = ext2_next_entry(de)) {
 			if (de->rec_len == 0) {
 				ext2_error(sb, __func__,
 					"zero-length directory entry");
-				folio_release_kmap(folio, de);
+				folio_release_kmap(folio, kaddr);
 				return -EIO;
 			}
 			if (de->inode) {
@@ -340,7 +352,7 @@ ext2_readdir(struct file *file, struct dir_context *ctx)
 				if (!dir_emit(ctx, de->name, de->name_len,
 						le32_to_cpu(de->inode),
 						d_type)) {
-					folio_release_kmap(folio, de);
+					folio_release_kmap(folio, kaddr);
 					return 0;
 				}
 			}
@@ -389,21 +401,27 @@ struct ext2_dir_entry_2 *ext2_find_entry (struct inode *dir,
 	n = start;
 	do {
 		char *kaddr = ext2_get_folio(dir, n, 0, foliop);
+		char *limit;
+		unsigned int last_byte;
+
 		if (IS_ERR(kaddr))
 			return ERR_CAST(kaddr);
 
 		de = (ext2_dirent *) kaddr;
-		kaddr += ext2_last_byte(dir, n) - reclen;
-		while ((char *) de <= kaddr) {
-			if (de->rec_len == 0) {
-				ext2_error(dir->i_sb, __func__,
-					"zero-length directory entry");
-				folio_release_kmap(*foliop, de);
-				goto out;
+		last_byte = ext2_last_byte(dir, n);
+		if (last_byte >= reclen) {
+			limit = kaddr + last_byte - reclen;
+			while ((char *)de <= limit) {
+				if (de->rec_len == 0) {
+					ext2_error(dir->i_sb, __func__,
+						   "zero-length directory entry");
+					folio_release_kmap(*foliop, kaddr);
+					goto out;
+				}
+				if (ext2_match(namelen, name, de))
+					goto found;
+				de = ext2_next_entry(de);
 			}
-			if (ext2_match(namelen, name, de))
-				goto found;
-			de = ext2_next_entry(de);
 		}
 		folio_release_kmap(*foliop, kaddr);
 
@@ -697,19 +715,26 @@ int ext2_empty_dir(struct inode *inode)
 
 	for (i = 0; i < npages; i++) {
 		ext2_dirent *de;
+		char *limit;
+		unsigned int last_byte;
 
 		kaddr = ext2_get_folio(inode, i, 0, &folio);
 		if (IS_ERR(kaddr))
 			return 0;
 
 		de = (ext2_dirent *)kaddr;
-		kaddr += ext2_last_byte(inode, i) - EXT2_DIR_REC_LEN(1);
+		last_byte = ext2_last_byte(inode, i);
+		if (last_byte < EXT2_DIR_REC_LEN(1)) {
+			folio_release_kmap(folio, kaddr);
+			continue;
+		}
+		limit = kaddr + last_byte - EXT2_DIR_REC_LEN(1);
 
-		while ((char *)de <= kaddr) {
+		while ((char *)de <= limit) {
 			if (de->rec_len == 0) {
 				ext2_error(inode->i_sb, __func__,
 					"zero-length directory entry");
-				printk("kaddr=%p, de=%p\n", kaddr, de);
+				pr_err("limit=%p, de=%p\n", limit, de);
 				goto not_empty;
 			}
 			if (de->inode != 0) {
diff --git a/fs/ext2/namei.c b/fs/ext2/namei.c
index a5b5aff1cfb4..2924171799a3 100644
--- a/fs/ext2/namei.c
+++ b/fs/ext2/namei.c
@@ -308,7 +308,7 @@ static int ext2_rmdir (struct inode * dir, struct dentry *dentry)
 	if (ext2_empty_dir(inode)) {
 		err = ext2_unlink(dir, dentry);
 		if (!err) {
-			inode->i_size = 0;
+			i_size_write(inode, 0);
 			inode_dec_link_count(inode);
 			inode_dec_link_count(dir);
 		}
-- 
2.43.0

