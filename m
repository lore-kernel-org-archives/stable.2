Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253538;
	b=le7aFjiIXpxGzbY56pD2IszHUVa8gPKAEMPjlHkqShVIguEdZUD8H7O7tXBW22WCMdke
	 cXXnM6hJIpSSXkypJylfeUu+EOQaYfjkHUxvFM2Cr3AiH5dx12wDePT7LmFi05kdO3SGK
	 +8exMt7HYUYlgo7tZfwgp3XrjI21qvSEOF4cDG+QY5Dl8SVnaXXj0sdoD5CYM8J/9ULQC
	 t9D6pUsmnoJCIbCc4ZnDaKLe8SuMEYs9kFRQ8XMepC4x31m4fWDW6VEjykZ9FDV8mR/Nc
	 4T1E3VK++pFa1+ZOWixH3YjP22YprtWZIiTJEMH/OschRv4tqv9mIuKtt8gKD5I6AXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253538;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
	b=4XTh3ejz46724OmEQo5iFAzSweDyZDcb6IhCkdYkqR86ZegyM0XIEPE6KIK5YIkTGPDs
	 gnS0pTlvgcSo2CjbchY841EJcMijegvZhIiKat1rHZRNzpUDvI2SneA+DB0l6FWa97Siw
	 gqE/Jsewi9IFWTo7ZB2PiLA+ssDOtUr5aObZhafXQL17UMwmzQ2KY62iUnanE3r8tICAW
	 HWyMxL6DXTjkIlMV+FS+lMyzsJ68F9DHLLEx2e5ydCQWH6B0XdGN8nBBOFKRpBzRQw6P9
	 hpZkD2NMsOEmdDL0ilKxAeBgn3I/6Xeo5K+05mvbdA4naNuMkoqH84ySG32JHrvfNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=MQdr0X6D;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0411606A32D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:05:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0411606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=MQdr0X6D
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd81927addso8558925e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:05:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253536; x=1797858336; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
        b=MQdr0X6DmuviOSaYPzd3Ut1/1s3mXy08pF4m8Kv1X5Qkv9Vzsv9KE3F7DKRhIWN4Vo
         0SCj4STDZuN1KHrAJ3DtuX2NGAEMG5Mwta+6ifGDsUQTV+D5EdSNEyAYLghqtBYULSj9
         nXKoLc5w6qXUyXKvGluMPf+U6FqVg8xknyDahRufZ7tS80UjuMdOyVffu89AlmUBalh5
         7YbEntwEcZk+ST8wwoIFnvo3GU+l1TFOcFnBHmWsnwVPQL/TvfEeE6OW5wfqAQpvSJSk
         IzyMU4UJD97quZmxa/8qqBHTSeoE045N9W9wnZHtXTC6HwgDYB5VyYSDyzKNP/oqWlrQ
         ieDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253536; x=1797858336;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=42/MWS3k8CYfHx2XY63JOzQC7YA7NDlblklzRXBC9LM=;
        b=L5JVLdAB385oMdVPoYOqXazLE8cWEDGX25mEx6ICpohP7wX+fMjzWQbt9b3PaVXnG7
         bxEskSoNFLzlEfagvxAE8wPE5QLtN1BhAcu7v2JIUseFhuMAG9bxQt3EW5q4X917LdOm
         p777Otg2BVpkj1kJeHveSNF49QhdpKZGy+LMt8WXTPAhax+j8dBFq5Ls72FGMwzVrLTF
         A6KlhHRvVN4FyL7bsVQoP5xhkiBSOqIlH/iwTJcHV+0TOV/Im1kYlm8631apffhiqsIT
         FEYoVa3sJrN6OZmzblQmw4mDhF0MWEVz/DTrcqp9J1V0YD/y4vpmLCkNhoIfRmlfdH5H
         2wrQ==
X-Forwarded-Encrypted: i=1; AL+hErF7wzTiTzfQflgW6aMZ1ujH1RvTZWbK5C4m/9ZKTO4O5DuOnozNrbpWwfI+dUCjezQ5GrTJqHI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u5KpOGPrgCaVL95XKBmTp+L7WfkUVzlqxenryu9uDnzk2LbpO
	qZO5OfMvxl7hbaYYwWVCWuxPlsYf9llC49uUuWtFHiZl0TNVnrgZ5jaIk88NIXZQNGY=
X-Gm-Gg: AZFdTZfZgwblRqRRD26p0QM9mcx2A3BR18xuNdrwiu1NAqlNmPJpMK9dHiO+AfKr//+
	+Flt0ulmwvZOvbjcRKZy9Y+bOtLb4vEm+4ET9o8sLFg6ZJHhAvH7IBEWfB3pzOqvT8r2okCL10a
	RySSAvp8mTSXo/jXSgHd6TYURc5JxFJNVLTUuJFqedghcMdeEfoOgKLkDEhFHzCm2r1nvDmrRTw
	1U2/fo7IP3TyVOw7u7SG61s1Lb/JOLnZhk00XwHS8zZO6mMlRlR+XF0Mr+YrJoD+27qZMCQVmmx
	rvpJpSQPUjQa5kZSdh+D8iocdGk3lxPs1USUM2OvSC+WlP5EiQoEpgaMdZooTTdfkqSbjpc41Kj
	ENXw5Bd9Hg9XuxA9tVR5rsI9b1sFpPkdR9FO8/AAoPYQYO0reJIbHiKikcsD2sNEoxksxbY6Dx2
	dGRjAQ/h+YUC3lXeBatL7qcsJ9K+rhXiW9S63EV8mOg0O1wgRpilgw1hjUvO3hersAQdT4rK7Pu
	jVcmlEk28fonCfGYc01VpfxUQdDZUh3kJ9BdXM9RSOuxe4JsDNnbhXY/MIre0Fgoe/vdIyup/iO
	nn9XuItMt4xIWct0i/Ro7Yul
X-Received: by 2002:a05:600c:638f:b0:4bc:3399:c9a6 with SMTP id 5b1f17b1804b1-4bc34d5c851mr120517445e9.16.1797253536035;
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:35 -0800 (PST)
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
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 3/8] ext4: restore inline data when converting it to an extent fails
Date: Mon, 14 Dec 2026 14:05:21 +0100
Message-ID: <20261214130526.1892040-4-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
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

ext4_convert_inline_data_to_extent() drops the inline data before it
maps block 0.  If mapping fails, it truncates the file, but by then the
old bytes are only in the clean folio 0.  A write that starts past
block 0 never maps or dirties block 0, so once the folio is reclaimed
the file's old data is gone.

On a nodelalloc mount this happens whenever such a write fails with
-ENOSPC on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount -o nodelalloc /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
  xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
  umount /mnt; mount -o nodelalloc /dev/vdb /mnt
  od -c /mnt/small                                 # 42 zero bytes, not 'a'

Keep a copy of the inline data and restore it when mapping block 0
fails, as ext4_convert_inline_data_nolock() does.  The -ENOSPC retry
then finds the inline data again and converts it properly, and the
truncate that follows has no block to remove.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 360c06441c8f..c94bfebdb877 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -24,6 +24,9 @@
 
 static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
 						 struct inode *inode);
+static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
+				     struct ext4_iloc *iloc,
+				     void *buf, int inline_size);
 
 static int ext4_get_inline_size(struct inode *inode)
 {
@@ -594,6 +597,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	struct folio *folio = NULL;
 	unsigned from, to;
 	struct ext4_iloc iloc;
+	void *buf = NULL;
 
 	if (!ext4_has_inline_data(inode)) {
 		/*
@@ -643,6 +647,15 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			goto out;
 	}
 
+	buf = kmalloc(to, GFP_NOFS);
+	if (!buf) {
+		ret = -ENOMEM;
+		goto out;
+	}
+	ret = ext4_read_inline_data(inode, buf, to, &iloc);
+	if (ret < 0)
+		goto out;
+
 	ext4_fc_track_inode(handle, inode);
 	ret = ext4_destroy_inline_data_nolock(handle, inode);
 	if (ret)
@@ -654,6 +667,13 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	} else
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block);
+	/*
+	 * Block 0 is not mapped, so put the inline data back: a retry would
+	 * find nothing to convert, and the data would survive only in the
+	 * clean folio.
+	 */
+	if (ret)
+		ext4_restore_inline_data(handle, inode, &iloc, buf, to);
 	clear_buffer_new(folio_buffers(folio));
 
 	if (!ret && ext4_should_journal_data(inode)) {
@@ -680,6 +700,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		 */
 		if (inode->i_nlink)
 			ext4_orphan_del(NULL, inode);
+		kfree(buf);
+		buf = NULL;
 	}
 
 	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
@@ -697,6 +719,7 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		ext4_write_unlock_xattr(inode, &no_expand);
 	if (handle)
 		ext4_journal_stop(handle);
+	kfree(buf);
 	brelse(iloc.bh);
 	return ret;
 }
-- 
2.56.1

