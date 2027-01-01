Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816249;
	b=S2GotiXQjnkfWBRAEmCg2Nl/ZbQv0Zcp0Gu2pZwpENCnjeAer4c0a0wXo8RveLhCSz9u
	 RhXlMW3MmnkuMEVoW3R4bgssmhDKijN3vu38OpA6Sa5WadXKZTs/EdOLEGxPz7nQfpnjE
	 HFbayOvh+Krm9YtXi5YIOl37mTdsC+xwDz5UL+yhs6kKa3KUdtj8VKQt5Qly03OeLjiwu
	 Uf5viyM0d5fkqm08XNGDNCu1WXP4GF2pcCXpOkzblBMdVH0aIwmTohJOgje1I0mkStWvj
	 LVISEZNdTsEV3LFMU+Hi8SFAIiSA0SLZXdMyW70m27gJNQ4w76Bo6/92+Z0IFwj/ydQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MTLhdhaNWvl2W6vJMqnhfShI+mOQPx7Cfrst+8GqJK0=;
	b=ASpQtZORPT4HHfnaHyyACP5uo4aV5YqGNTtqBsmS2baQVYaAoICWadidL2vMsAKwNzEC
	 9EVHloMiRjSubHjS0Kjqe0At1da9/ITNqRVl6Gj/6Bq67zRKkBwZiaxQtJ2faVbX4hQfT
	 4+ig5cMz1q1ZeXiyOI/ogVatzpI+GuuOduCB3RMOpF+iBvFr0yvR6eUFmyzw1KOrKzaif
	 flh0nKvGcd9tdBEvs6OezGMvHRW+IgoZSX3GQDKY8+qlWX6PDZfCmewPFRN3FrY14gt46
	 hMoxlKOA0m803EHqIFDU9VYBN/dQwivVW/udQReVcqIMjWsm8AA/LNWHmIGkj1Uqdjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=BaXKP+mV;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1273606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1273606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=BaXKP+mV
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c5c2755cafso6212317e87.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816247; x=1799421047; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MTLhdhaNWvl2W6vJMqnhfShI+mOQPx7Cfrst+8GqJK0=;
        b=BaXKP+mV0qcunkhishqypblPnI8V5w/mGnoEiY9X+h7Bc8gGJJDnqFabBaROwUz0Gz
         TjEGIso+WGT06SUTUY+Kpn5Ju38bn3k9leepRQ3dQbiFFDbXPI2Z1lHRFKm5zpKizAit
         L3ClUL4lZUfq6tZ9XeCCvs2o5VUOXIiUaVdntrZL2YjQCQxMCo+Ugc/yp0C68JIHPWbS
         8AtV7j1/F0MWsBHczH7FpOKSOIotQ2MWP65z6zu4gyOGLLsp1xN6apslCjPsiZXuwoHn
         ufXK8lu0Mw9LvxXCsllCBPsrw92A37AlVPT+iCor5iH3E4OkBESLibeZZVqcayo0yXbi
         AVzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816247; x=1799421047;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTLhdhaNWvl2W6vJMqnhfShI+mOQPx7Cfrst+8GqJK0=;
        b=dQOLoR2MKV76rUxqQhzmytUh1afGbnYrei8A9kwotttmq/ILXL04HmuZ4Ic9OAo5Ol
         hNWD4TYwmnE+VGJFIBE6w0j5+gXMFV1ETPn1lgomkQHs+kj4/4sKeyrTrrX2m+mOO58f
         Qy+k316tBdsJbW0S59K87nmeMk7KMfTGFBvSqQ2nVc4aMT2MMT19TUofAfHgj8lM/FUa
         xkE0I9pUGNNy7N+84De9vRSQvu22gd1aMRasLt3LvRHdVuivM52B8BekM7VXATf1rXxt
         Fuu8L4/MftLiHVc1kI8QOqQP/1TYFAbUbSNKp8SWUr1KDy98hKSiz5sM6o2D2ApEK9AA
         Kp5A==
X-Forwarded-Encrypted: i=1; AL+hErFfwsXr0jYHUMmnG6jdn4YHWAHNhMTlYLCuZNcduN+rX9Kc8F5T8FPOAs7oKQjKSYve0woh3EM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGI4+5xAgWRSqFTSz8gJoJBBH/IrllhETxTBTgwASXojMZ5+iX1
	+DjCl+JwBEjxcgq6vCB3RML147Pnpg7iuFBFX18JofaiGj5+Tp5oM3mCQaC185Cstlo=
X-Gm-Gg: AZFdTZf5rXqmOdOWhqBH+/qQEqahqw6lVz5QPYsYS/Fg1V5CTpVifv0hT69GpJB6E2f
	kUlpwimaX7nEVdhuE5iE+GoDzFrXO1YNd+DFb+pe2oAELLE0AD0mcDMhPZu8/91sYbp7uKWEuXv
	BKfr34A7yW3MAXHvLKXWHedHy5DPS2vzxoNg1re/NfoJXp+56qpYjEBi3GfHlamgT0XSLJT0XiJ
	iC4hNp48U6qMpdNtzdWY/q4D7Xw/gCrQv682ZsQZ+YLkySCMT3jhk6Fkl34rgR70QNpSXiU3VI7
	n5rr6y5W5pOKoAlMwwvYS4Q7AJNvJpjw20j2M3KPbszSkXrzUmtlHRqr3WwRBZNyk6S3ggNXwAt
	/L2ARGwATKx48p79Coo3eiWo0MlGeCajolWoGhJaMZhUBFqXoBD8hSvekhCH5iyuLdwDDadK6Uo
	qvLDDwqx+VtzpPC/sxr1juQIW7QYuDZ8zOITfyMsMCFksFXAVT08ZEm8RLHLs3AutWKjKYwmUdO
	uoqWiIXpgSEpULthP9pE4VMwslB9P0zdSmBgLacUlrGTygh02+x6VgngNRqjN6GtPBJUjvhRJEL
	WJWZFuP4ZkPGwNKI7YOeRJHEcAVED3CQ206BNjHJSBLLmXtjdnn3EWG9uUxj0Fx1VftxsEQ/NYh
	dDqnM+g==
X-Received: by 2002:a05:6512:6d4:b0:5c5:ac4c:81bc with SMTP id 2adb3069b0e04-5c5ac4c83a5mr5489570e87.11.1798816246981;
        Fri, 01 Jan 2027 07:10:46 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:45 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	stable@vger.kernel.org
Subject: [PATCH v4 3/9] ext4: wait for a running conversion in ext4_convert_inline_data()
Date: Fri,  1 Jan 2027 16:10:26 +0100
Message-ID: <20270101151032.1913906-4-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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

ext4_page_mkwrite() calls ext4_convert_inline_data() without i_rwsem, so
it can run while another task converts the same inode.  A conversion
drops the inline data, maps block 0, and restores the inline data if the
mapping fails.  Between the drop and the restore,
ext4_convert_inline_data() sees no inline data and returns 0, and
page_mkwrite then dirties a page of an inode that is inline again.

Add EXT4_STATE_INLINE_CONVERTING, set while the inline data may still
come back.  If it is set, take xattr_sem, which the conversion holds,
before trusting that the inline data is gone.  Other calls only test one
more bit.

A failed conversion leaves the state set, so that a reader that saw the
inline data gone before the restore cannot miss it.  The next successful
conversion clears it.

ext4_convert_inline_data_to_extent() does not restore the inline data
yet, but the next patch makes it do so, so set the state there too.

Fixes: 7b4cc9787fe3 ("ext4: evict inline data when writing to memory map")
Cc: stable@vger.kernel.org
Suggested-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/ext4.h   |  1 +
 fs/ext4/inline.c | 40 +++++++++++++++++++++++++++++++++++++---
 2 files changed, 38 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a16..2430ba4169d9b 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2072,6 +2072,7 @@ enum {
 	EXT4_STATE_DISKSIZE_GROW_PENDING,
 					/* Has zeroed EOF block straddles
 					 * i_disksize awaiting writeback */
+	EXT4_STATE_INLINE_CONVERTING,	/* inline data may be restored */
 };
 
 #define EXT4_INODE_BIT_FNS(name, field, offset)				\
diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 360c06441c8f1..9ea12485d52b1 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -585,6 +585,28 @@ int ext4_readpage_inline(struct inode *inode, struct folio *folio)
 	return ret >= 0 ? 0 : ret;
 }
 
+/*
+ * Like ext4_has_inline_data(), but if a conversion has dropped the inline data
+ * and may still restore it, wait for the outcome.
+ */
+static bool ext4_has_inline_data_wait(struct inode *inode)
+{
+	bool ret;
+
+	if (ext4_has_inline_data(inode))
+		return true;
+
+	/* Pairs with the barrier after setting EXT4_STATE_INLINE_CONVERTING. */
+	smp_rmb();
+	if (!ext4_test_inode_state(inode, EXT4_STATE_INLINE_CONVERTING))
+		return false;
+
+	down_read(&EXT4_I(inode)->xattr_sem);
+	ret = ext4_has_inline_data(inode);
+	up_read(&EXT4_I(inode)->xattr_sem);
+	return ret;
+}
+
 static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 					      struct inode *inode)
 {
@@ -595,7 +617,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	unsigned from, to;
 	struct ext4_iloc iloc;
 
-	if (!ext4_has_inline_data(inode)) {
+	if (!ext4_has_inline_data_wait(inode)) {
 		/*
 		 * clear the flag so that no new write
 		 * will trap here again.
@@ -644,6 +666,10 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	}
 
 	ext4_fc_track_inode(handle, inode);
+	/* The inline data may be restored until the conversion succeeds. */
+	ext4_set_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
+	/* Pairs with the barrier in ext4_has_inline_data_wait(). */
+	smp_mb__after_atomic();
 	ret = ext4_destroy_inline_data_nolock(handle, inode);
 	if (ret)
 		goto out;
@@ -688,6 +714,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	if (folio)
 		block_commit_write(folio, from, to);
 out:
+	if (!ret)
+		ext4_clear_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
 	if (folio) {
 		folio_unlock(folio);
 		folio_put(folio);
@@ -1155,6 +1183,10 @@ static int ext4_convert_inline_data_nolock(handle_t *handle,
 			goto out;
 	}
 
+	/* The inline data may be restored until the conversion succeeds. */
+	ext4_set_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
+	/* Pairs with the barrier in ext4_has_inline_data_wait(). */
+	smp_mb__after_atomic();
 	error = ext4_destroy_inline_data_nolock(handle, inode);
 	if (error)
 		goto out;
@@ -1209,6 +1241,8 @@ static int ext4_convert_inline_data_nolock(handle_t *handle,
 out_restore:
 	if (error)
 		ext4_restore_inline_data(handle, inode, iloc, buf, inline_size);
+	else
+		ext4_clear_inode_state(inode, EXT4_STATE_INLINE_CONVERTING);
 
 out:
 	brelse(data_bh);
@@ -2007,7 +2041,7 @@ int ext4_convert_inline_data(struct inode *inode)
 	handle_t *handle;
 	struct ext4_iloc iloc;
 
-	if (!ext4_has_inline_data(inode)) {
+	if (!ext4_has_inline_data_wait(inode)) {
 		ext4_clear_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA);
 		return 0;
 	} else if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) {
@@ -2020,7 +2054,7 @@ int ext4_convert_inline_data(struct inode *inode)
 		error = filemap_flush(inode->i_mapping);
 		if (error)
 			return error;
-		if (!ext4_has_inline_data(inode))
+		if (!ext4_has_inline_data_wait(inode))
 			return 0;
 	}
 
-- 
2.56.1

