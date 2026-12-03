Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342213;
	b=QF9/z3EPZ8AqdkgSrZyDdYi/UsffYihhPQL3EPTo7HQudR7Hh5LIvK3gtUgBaGprahQK
	 Fzsbj+w2+Zz/YCysMgyLIUzNxqp7nXfk0B48PM/iTcFnVOhZcT7ROcqXi461C19mEMEdI
	 6EUYczSq+R2xiZke2cTknORLpBTbvfzg4JRVfqnEeyRU+wrlJgoEvwagA3R08o6sxdKNB
	 ZqFjSqIWF1I8cJD/xNoLKwqQzT5YkWAlRjiEtFG3j+rgdG9meDUVhCn1WG932QSIkOvmp
	 zssnplZ6lM3C1aWdv1m2pnNunrWsbgjqGcrpNKl2byIx+0QAiqEItvORAaQPSA8lY5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
	b=W2/2WJQt4xehbcUT7Udwe1kAPFIh/TMZehs63Nlwhf4CDwSXSvApmT4YQn3rUSwi+YBW
	 aonc38XcGvXldOs6nMZ63hC+WaZZ+G8bXGs7u0zOfaw2DLzm5eC+BUwgtJKeQEFst4K+t
	 Q4Kv0smqiRDihWp7h8uaMe0TkQ50XVUr5+nequ4I2+9R1OE+ViozJLDjueaXurZxHqzdD
	 SuVFqnfrdQk1ePlj7ad6uQhOnsNh6f7Gzr4FZMnaZ1IT0xUvFyfiJHe7Sid6UnV6F4Jrp
	 8SIunRAoYVA70zJBA/FMZFqCc8OvtRZymdJ+NVNCJ84LFn9799/q7T5zN+f92dgxFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIww9PdL;
	arc=none smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA506606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 23:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA506606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qIww9PdL
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-67a5448ee75so53060d50.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 15:56:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796342212; x=1796947012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
        b=qIww9PdLQmiulm/gbcSdnsfIWynBotl81xOcJlPqBfjV7567V1ZyIdxdNpTeZpo8ke
         oFawyjCg6UoMNCUVslIUaDrCv0mU7dyFrXQFyFH/7qFzJui7shUgnYBC38aLE1LSeEHB
         O71MRAurPzbgchSiAQVccSXNyrMmkgIB4ye1nAIxtgRmFAF2Ue+FZjeS8KUU7QfUesAs
         WmtlYIWdCKm58l50zWAcddORzXC/1kY3nZyCOkgVia5R9/+kORlst+hpazURCiJlmBeS
         sM0A66rXDGViAN1KY/rCybPQSkvVLR5bsKGuJKi21qWbuB5oJYSuvuPZpBTzFExhk+yJ
         OCsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796342212; x=1796947012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TFGfRmeoX1/N6wJ3ZW8LxJOo1ISoZ5kJjVjp352VLz0=;
        b=cmCXEo6Wy2kmAJsRwUoeVCAs5Yf5Cggza18l8gSChiIryXqGQN5FSyeXaInusbZ87/
         Bhu7P0C5be/6U6YD7VIrGT8B0Vd4XKuXLFR0e8Zv3btIrgIoSKhxMeHaA6jVTcpCzn7G
         sz5FgXPDpicV8qznxSEIkwood1nlKEP7XFWo4sX7j19k5XmFnOSni7O3ws9no6mMOqkv
         ZezZNAKPfGYY/ejWjQXiq8G6FNIvuL1Pbo02tLSXg3KN36Z1e5r4cEuZUClt/ArH8WVi
         lnwPQsFXvr8A74Id27JDq5l3MRU6pM0orRkqM2IES4MkNIGvgRXdzF8hD2Dz9H+WjTDN
         NZNg==
X-Forwarded-Encrypted: i=1; AL+hErG4e21+lJUokd/dAsukTzomqAjX1RZfDU+hlb9t2Gsjj3qU+rrpvSvxGdqiwi4l+DCXW+ciHCo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9evVjo21lMSFkLJ5LX9a8WLQG+p1gSdWz8ofytZwL+xUb3mbHz
	syVfFVAe1teHgAbr74hmg+tQkrL/BK3mH5VmdZfN745d/rh1jyx+Tukw
X-Gm-Gg: AZFdTZcHNj2hqNt2WBmtuJU6d8C46GXzpq0f4QctnWrIqcUb+2t8aAjtN4iJguMi0PL
	qFTnspgSMcrRhsQ63EIJxf8cXhl9L+8xENXVP8Z/VP0kpt9IZbEWRnOLEAlt9iPDIcwWlGN9qjt
	5JCSBqx4cWNEH6L4xJs0kFM/V4S80tiXCgKHEKqhCGPNs73U0t9kmAC2oJnP+RIQnDO6KcGbe04
	ZoS1Zug8Pqb4IiYH+/ADnvsZWoPhxUqyrhjPGw0vkRo62B6Z4LarWO7r8vGz4OhCwyERwIyG2oG
	qv6KDyIrr17mMPeOCHI3RSKDA41ZOFySTVvLUmKLMM8wpUSN+Y2D4fzSHk5XJXyvmzmVBA1rURj
	hObOeD3ctHbe/PV6rjVGFLzk1hgiJRxKb+gNNNfbh14xmBjoIpqloimonOsNly0Jku88XAzjrMx
	mdwTwaPQimaBNo9TvHZIM2R6i5KrmD6Clb7gC0OIstKqDUYe85JEnz7eowOHfryfPJUlcAOZrYV
	Wt84x/+GlbyV+EdcfwPMeyZGPSugqfeOgjgLqxt5aIjXvtacVBebESdQTsswX4gzAcCkCd0Psab
	n/e/lZrwCw5OOHViTb5ri4Uj
X-Received: by 2002:a05:690e:1343:b0:67c:28fa:29b5 with SMTP id 956f58d0204a3-67f6ec67ffamr183195d50.37.1796342211966;
        Thu, 03 Dec 2026 15:56:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:42::])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67efe960420sm361174d50.0.2026.12.03.15.56.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 15:56:51 -0800 (PST)
From: Leo Martins <loemra.dev@gmail.com>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Cc: David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Filipe Manana <fdmanana@suse.com>,
	Josef Bacik <josef@toxicpanda.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] btrfs: refuse NOCOW writes after a filesystem error
Date: Thu,  3 Dec 2026 15:56:46 -0800
Message-ID: <78b8e7a21ebc02fb5f39c944617e9f33b7a3160e.1796341585.git.loemra.dev@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796341585.git.loemra.dev@gmail.com>
References: <cover.1796341585.git.loemra.dev@gmail.com>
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

The first write into a preallocated extent writes its blocks in place,
with an ordered extent of type BTRFS_ORDERED_PREALLOC. When its data I/O
finishes, btrfs_finish_one_ordered() still has to mark the range written
in the subvolume tree and insert the checksums. A fast fsync can log the
range as written, with the checksums attached to the ordered extent,
before that.

If the transaction aborts at that point, the ordered extent fails and
the subvolume tree still has the range as a prealloc extent, with no
checksums in the csum tree. The blocks still belong to the file, so
keeping them out of the free space cache, which protects a logged COW
write, doesn't help. A later write to the same range waits for the
failed ordered extent to complete. Then its writeback, or the write
itself for direct IO, finds the prealloc extent without checksums,
passes the NOCOW checks and overwrites the logged data in place:

  fast fsync            ordered extent completion   later write

  wait for I/O to X
  log X as written,
  with its checksums
  sync log, return 0

  ------------------- transaction aborts -------------------

                        join fails,
                        X stays prealloc
                                                    NOCOW write
                                                    into X

At the next mount, log replay marks X as written with the logged
checksums, which no longer match its data, and reads of the fsynced
range fail checksum verification.

Make can_nocow_file_extent() return -EROFS once the filesystem has an
error. Writeback then fails the range, as all writeback does after a
shutdown, and direct IO falls back to COW, so the logged blocks stay
intact for replay. The later write waits for the failed ordered extent
to complete, and by then the filesystem has an error: either the
transaction aborted, or the ordered extent set the error itself because
a fast fsync logged it.

Refuse NOCOW for every extent type, not only prealloc extents. After an
abort, the cleanup destroys the aborted transaction's delayed refs, so
btrfs_cross_ref_exist() can miss a reference that only existed as a
delayed ref. If a range of a NODATACOW file was cloned in that
transaction and the clone was fsynced, the log references the shared
extent, and a NOCOW write to the source would change the data that log
replay gives the clone, with no checksums to catch it. The cleanup runs
in another task, and it destroys the delayed refs only after the error
is set, under locks that btrfs_cross_ref_exist() also takes. So test the
error after the lookup: if the lookup missed a delayed ref that the
cleanup destroyed, the test sees the error. A test before the lookup
could pass just before the cleanup runs.

After an error, ordered extents can't join a transaction and fsync
fails, so data written back then can't become durable. Writeback fails
the range rather than falling back to COW, which would only allocate
and write new extents for data that is dropped anyway. No write that
was reported as durable is affected.

This depends on "btrfs: fix loss of fsynced data when ordered extent
completion fails".

Fixes: 487781796d30 ("btrfs: make fast fsyncs wait only for writeback")
CC: stable@vger.kernel.org # 6.10+
Signed-off-by: Leo Martins <loemra.dev@gmail.com>
---
 fs/btrfs/inode.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
index c31b96082686..e6e76e3e4171 100644
--- a/fs/btrfs/inode.c
+++ b/fs/btrfs/inode.c
@@ -1841,6 +1841,31 @@ static int can_nocow_file_extent(struct btrfs_path *path,
 	if (ret != 0)
 		goto out;
 
+	/*
+	 * After a filesystem error, a synced log can reference this extent in
+	 * a way the trees in memory don't show, and a NOCOW write would change
+	 * the data that log replay restores. A failed PREALLOC ordered extent
+	 * that a fast fsync logged leaves the range PREALLOC in memory. If a
+	 * clone (reflink) shared this extent with another file that was then
+	 * fsynced, the cleanup of the aborted transaction drops that file's
+	 * delayed ref.
+	 *
+	 * The failed ordered extent makes sure the error is set before it
+	 * completes, and later writes to its range wait for it to complete.
+	 * The cleanup runs in another task and sets the error, or has seen it
+	 * set, before it drops the delayed refs under locks that
+	 * btrfs_cross_ref_exist() also takes. So test the error after that
+	 * lookup, not before: if the lookup missed a dropped ref, the error is
+	 * visible here.
+	 *
+	 * Return an error rather than 0: nothing written now can be committed,
+	 * so writeback fails the range instead of allocating new extents.
+	 */
+	if (unlikely(BTRFS_FS_ERROR(root->fs_info))) {
+		ret = -EROFS;
+		goto out;
+	}
+
 	if (args->free_path) {
 		/*
 		 * We don't need the path anymore, plus through the
-- 
2.53.1-Meta

