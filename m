Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798526769;
	b=sC2ld0GKHQ4rQ3cFs31aLH7CZDBlEbYUDpWbcyzwkO8QzM6eCBZUQ8Et8z99yJY3MybX
	 Av8N+w9KkwIJ64JlRRMdgCuXKyYG3CTexTbMVEy5rrsghW7i5NlHTZPPu+caoPOGu2LOo
	 2UaLDYbTNoE0dLV9RIFfumpBSeZDq0HGSS6zVafLIygWMNoqbq36onWDf5v84/JePH4ZV
	 nbcir1gjnxunwsYlC/EUj8mDXfky/2Z4kNLLqTF267vjEU4qMILnFNGTYv60ivBRnQg4N
	 yoQY3VJZVJas4znYj7oBiyKUQnCSoF567iW9V47rY7v7527NJ7lq5q+2xoWRc20V8cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798526769;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
	b=LafWOWJ2okBt7u9GfeCYWY9iUid4VtMX7OkRMH70YRv7I/bs+6ixw+brwPH8b9daxfFi
	 M3hf0ImtLNUgiYm7eoLqe4nogcgOYJjrbARVRvKBys85P0g3bpHF/IMjOwvDfmgfD18rU
	 pTCbPI0vOIFNdCedtjvkvuHrsntSeq3rJY6MmwhbaqEI59HEt2mvUwua2Z4vLYoxzC3A3
	 cFrunpASwYE0DQlIrWRYzXYXYTiVi9rIpM2mpy4daM6TuMZC+Mz36eyJKzDsVBUQqshNS
	 v6YQ+tMHR1PiOAJ7YLc3XhDOeCoHNiAGb/YDs4T9jRNt0IQJs9YMshEyVrT7E+eeyFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhLXD8an;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFD0606A31F
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 06:46:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFD0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KhLXD8an
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so3974363b3a.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 22:46:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798526769; x=1799131569; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=KhLXD8anddHFT/G+sAubTruOrw5WH2ZRUvkzbFSQE6aqhbhf9a2iq38cQ0rvbvTBqq
         jWBsZqJ29H38dyvIhr85Gu7dnD28rtP4bxuVpx8Bx7OcZ7VUMfWEuA3OLpbX8vKQw877
         3DbsaKZuCs5i/Ff0hlw+eie16M01kuEqUy0iZvjGX09yv8Y6l5e/nVCfuRYPL9NVAsIJ
         dLif3S2mBBCUP3zEtJj+Nav3PHBMIzg1mN7FjlsWEYpRe0+uvJJK17P9+AG51K5yVnxQ
         T8TKW7M0M+mtIsJ4skMnYSeEtDMuo73Mr7KFJKqDMHh2I7/VOjLjuV7KgbLf9uvtMknK
         IPMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798526769; x=1799131569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hE8ECq9lZ+2cHM7959ylanwDQe36C5U6dowRTCuAv28=;
        b=IxhoRhYe1sD7XUFqZncqIIiWqPko3G1qeMGPF8qV3KOG6pjqAEJNsmSS5NY492mqma
         ORh6JcE4gcRAmJCX2ZZQdB8cGpCCs6IhNyD08Dk4GPtM1ZJXHFryr/yI+vpuZC6uG7ko
         6UDezPCPoK/Z4uUC5zjYpGIDJw0Zxq0J+TiB0llPROLdO0JAa6BpA3o9mFbskKjxKQLf
         K4/9fakz/+n+rOoHuTQ/2APgCIq4TaJRWk5enOftf8eKiFM63DvAOqA8T0z99BJw2fw5
         3NDvlJIedcDbTuOakH92yR2hEdp+8d9nBcl7FF119aVSXnztM8nwOlDHFFn7oEjnJfLR
         vF9w==
X-Forwarded-Encrypted: i=1; AL+hErFa5osZLsVcp7qlVnvHXzCLWzDS9gl+hNfeVVg94mZby5jC22wi9rCJMTwLt/fFNjWQnErgKos=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM1R7Ki4QC8DZvmFVyIq/jt74v8VWBEp+LZoTrSbOpgNvPniLI
	Y3bjNTH+h0B8kYWuMx7AaljXddIG2DBa6eR+7+19J5zUQyHNZNmg+yQG
X-Gm-Gg: AZFdTZf5mS9HVh8n3uzKO+Q+CgOSl/SctZ0Fh03ytY9+3uOsaux9jvNTqPWBmepc/5y
	On4CZgy6Go29r/BoQN0kI13ibf15cKXtrEmtal+gbQZzU+yF5uthNA6+wmqlLEgqujEyeKEhDQx
	QtNUYmIS/3lx3R5cLnszq5UiClAo3memAS/NrHhE36mtiOaI6I4d7zeHjoXaHGUZgajTOL04F7t
	12ZexlDzdP6SyHhJyFc2LMW2DX8V4tn0cLchqBn95ARvuHwgSbF3igGiHguY7r4YyPWvx5i4WB1
	sZvdspNV1UH62DjmXnkpWu5m9WxowN0zcIgU/HboqC0iUAWbE7QpnIOQTyLvvtrJnU6czEuvzkO
	g4T9DRdZalStLBLnTX20aNxa33GqCqGrjLKle4cpSoh0J7IybpGsw7yxbnjg98HEd4y4ar4s1Rs
	ak/EFthmA2rKjDNJzneXDAS6Fgfeg8BPce0TA7k8SlWlehWnSRCKQ2YPpU9ObjKz16LF9G1PZ9i
	6+CAiI2aPC0hlpcorS6aeLzZLMY5Gli535VlBpog9WamgGe3IMu3WyK7JO+x6yXgxVPBQEXTQSl
	p4kzq0TctQLwBjPxwM14DuBnPEwQ+23U047NqofrLCUm0iZyAiPicLsB2ghftFHunln1C3SOPCo
	t31ZuY4VkHB6R
X-Received: by 2002:a05:6a00:f0e:b0:8f2:44e3:c23 with SMTP id d2e1a72fcca58-8f274c0eb86mr17287917b3a.3.1798526768619;
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm21622283b3a.7.2026.12.28.22.46.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 22:46:08 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: linkinjeon@kernel.org
Cc: hyc.lee@gmail.com,
	liubaolin12138@163.com,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: free an inode's name only after it is unhashed
Date: Tue, 29 Dec 2026 12:16:01 +0530
Message-ID: <20261229064602.2823059-1-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__ntfs_clear_inode() frees ni->name from ->evict_inode, while the inode
is still hashed. A concurrent lookup of an attribute of the same base
inode runs ntfs_test_inode() on it before it looks at I_FREEING, and
compares the freed name:

  BUG: KASAN: slab-use-after-free in ntfs_ucsncasecmp+0x188/0x1c0
  Read of size 2 at addr ffff888005485c00 by task init/85
  Call Trace:
   ntfs_ucsncasecmp+0x188/0x1c0
   ntfs_names_are_equal+0x68/0x140
   ntfs_test_inode+0x410/0x530
   find_inode+0x1b1/0x900
   ilookup5_nowait+0x84/0xc0
   ilookup5+0xa9/0x160
   iget5_locked+0x33/0xa0
   ntfs_attr_iget+0x12e/0x2e00
   ntfs_ioctl_stream+0xeca/0x1870

  Freed by task 1:
   kfree+0x1b7/0x550
   __ntfs_clear_inode+0x1a5/0x210
   ntfs_evict_big_inode+0x201/0x10b0
   evict+0x362/0xa00
   prune_icache_sb+0x185/0x2b0

An unprivileged user with write access to one file can hit this with the
default mount options by creating and removing named streams with the
stream ioctls while inodes are reclaimed.

Free the name in ->free_inode instead, which runs after the inode is
unhashed and an RCU grace period has passed. Set name and name_len at
allocation, as ->free_inode also sees inodes that were never set up.

On ntfs-next with KASAN a reproducer reported this 663 times in one run
without the patch, and not at all in two runs with it (the
ntfs_writepages() fix was also applied in those).

Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 fs/ntfs/inode.c | 22 ++++++++++++++--------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index d9020302481..33b23d66a99 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -373,6 +373,8 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 		ni->state = 0;
 		ni->type = 0;
 		ni->mft_no = 0;
+		ni->name = NULL;
+		ni->name_len = 0;
 		return VFS_I(ni);
 	}
 	ntfs_error(sb, "Allocation of NTFS big inode structure failed.");
@@ -381,7 +383,18 @@ struct inode *ntfs_alloc_big_inode(struct super_block *sb)
 
 void ntfs_free_big_inode(struct inode *inode)
 {
-	kmem_cache_free(ntfs_big_inode_cache, NTFS_I(inode));
+	struct ntfs_inode *ni = NTFS_I(inode);
+
+	/*
+	 * ntfs_test_inode() compares the name of an inode that is being
+	 * evicted until it is unhashed, so free it only here, after that and
+	 * an RCU grace period.
+	 */
+	if (ni->name_len && ni->name != I30 &&
+	    ni->name != reparse_index_name &&
+	    ni->name != objid_index_name)
+		kfree(ni->name);
+	kmem_cache_free(ntfs_big_inode_cache, ni);
 }
 
 static int ntfs_non_resident_dealloc_clusters(struct ntfs_inode *ni)
@@ -2451,13 +2464,6 @@ static void __ntfs_clear_inode(struct ntfs_inode *ni)
 		kvfree(ni->attr_list);
 		ni->attr_list = NULL;
 	}
-
-	if (ni->name_len && ni->name != I30 &&
-	    ni->name != reparse_index_name &&
-	    ni->name != objid_index_name) {
-		WARN_ON(!ni->name);
-		kfree(ni->name);
-	}
 }
 
 void ntfs_clear_extent_inode(struct ntfs_inode *ni)
-- 
2.53.0

