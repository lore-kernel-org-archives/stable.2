Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796901603;
	b=u14A9tzMyXT7RTFc4hrw2zi3eLermfM9VxvhvQgqv13mMuwAHdVYc2Uz314xbM/YtUmz
	 kluxX3XJkRAIFsOA5j9cs2AKSgyIAGYzeDEtxo4xwq5SNjEsjP6RtKxJclOBInb1D65Or
	 Uy/M7Ive989eQfdTKZG3eMchH+l/NRJK1hKb8iPAX+IVfZ9utqP0XQDzO9Pu68RGjfzgc
	 wl4KIBMgdY4OGUdThZkOBjo6ZRu5SpuKUTaAJtPZImWsmsVGa2bSPpiLiBTLLbn6WLTLY
	 8fZZaFgyYrBor3GRIFN+aEa5lQnjC2N7pSEJP2eWWzORjwRbrNSF8Jhj/InL5dmDdXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901603;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
	b=ibar2vwOtxTqbL+/t792FrlGsMxu6OAlB1NsaZiiJ73heAkJ84/0TQpuQ38tF76gON3t
	 Rlf1AlcFCzMKTGBLDpUV08AG6U5JlWYhyJa2f8Uqc/yF7Xc4SpOIPfgDYb7vnKtTx2bt9
	 MB0E0+AynkEE1NAU8kSB+pRwHdqMLMfOxutm615F/VGbjAWrO0ETgTP9mLUpxLOeLEQnR
	 yvSkTyrNC63dPWScLKDeLRux9c+V9QivQsNtIX2V7bfqrIrmITbyuXUTwJPipnELx9bmE
	 pB9APrx2Xatkb+DxyXzdILI4/zxXuy1UeINdO8G2LBsCi2H3K2VLo0Psk9KUL/TSvhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="U5KD1/zy";
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68896606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68896606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U5KD1/zy
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso1183197a12.2
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 03:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901603; x=1797506403; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
        b=U5KD1/zywZ3QAoATbIt3Ghsa6vGcdsHQg3529quj5fQjVbAi3OgpZDfJiuKv5ujoF+
         HpByeK2KAX39HNdAaWlMfkcg+aTgAUZglXRaqsA01E+pW32So+HLjTPM2XYRD+SOxQyr
         NG/08Ec2GLsy2Llpq/CvaOxHD7QryNopLNu4Zgg2zz2pAMRoM2RbeBIEH/NIRVb9StWn
         dULY397ughLn1xOFOCd6733RmFKtPSWyOPOMj7DOjSrP/2I/IdOH2ilPcwP1FnRwvbn+
         Z23ZIbiBFG4r+mpvXFhpv+WFKYE08vbAAGTAX2ZkHnAqGz6Kbl2EMieSulDWxeUpA8M3
         c/VQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901603; x=1797506403;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwdINQATbAc0jxUcr4fFI1IU2EyP0ohIgfMDyvM9kho=;
        b=gmr2nC7tE9FPASjuE+T0Mi+sCMKT+GHVWME3TQ3tA58Q0s8hQDB90OlaDBFMvudM/i
         YUiOS4OJyIIgj5oFx3hTbdKYA2ec0ZQkpNik67fGxMmRPm2kjDMtSbAU1YaTcHHOmqoO
         0AGvbniy0Hzttu4k7BUbQ5feXL6QgxW+Q8ami1wfX96tcMvJ8gOxUgfPwXpONZkAeaSk
         7yU9b4vT0HnRFRQHvrfUpkoWkecqNw3zGrSka6h2SBtYXKJZ/CnNSV3valy8E8ifpz3e
         HYgs9rAQFBZW0anRITOkojWUGtrWeNuk9nvrQZbB3AoVayOmzHDt3xK1XrSqbgKmFq1g
         R/2g==
X-Forwarded-Encrypted: i=1; AL+hErFRJnegj0gG5e7JUApVoVlqSQWZAUNbWxLS60E8kPPRwgdCHWSk94Rk0PvKRsahiqef5CCWowY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE6Anev2x2ewKOkmQpEW3ZyZmBNGQ0iehsk+qUcu0+fji1OlZsu
	EQGzXhz5kpvqfh7oBznwivp3adSXBbBZo1L6cjtPAyfDc5a+9ko2xzfI
X-Gm-Gg: AZFdTZeHUcHbt4jY7c2581+SC9k1flD2BHHMtPPYlH8QepuwCaGbv7mHvqqaeHrinAF
	V0FTbJMjyvaZhDgeshNxonnR+NptYEm7CajInKUy0yi8nryvmabSb4NifrD9wrXP4YoTP8DMQSr
	SqEcouUVce6I7ct2+fw9WthUuwMHFf7+3vKJ7UhOzZgDLWjCwAq5L/b5g/IMGVoCbhXjv12KSpM
	ScMencdQHdssQs4Utrzi4/N/DNdG3VDLphRPLqbk7dxRl/j9Cw3exYs45/bgGfTGH2fwx10w731
	Ob+PSUlkec+/yCbryDjqQBgIvGPn8Lm5fltO5W2Ot9cCWRduXY3j3KWweeJWT7Sb04e4xNVWXS1
	37J9wQCLUIRQCDWTNLFQ1gdT/4wpYPr9ZAsLJqCtYEHkiMmGODSux6tuVeHxp6kkOQw0WGXwA2k
	EzQzvpPscNUavyqZCoQB++PzwqW5ZbBpfFT4vhwblhoss8hDz4lYjRKMDTLm2nXnJSeds/QG7uj
	8dUFi2l+r6DhfqeDM39Ah9uoAVWTP6W0dJOBaXUqbo0RV4ib7DTNxNlh1fcGcaph9LfVNdohRi0
	I/KVg4ydMQCGGZxdMCOakgFML0pnbtFNRxY+ShaUFIhQ
X-Received: by 2002:a17:903:324d:b0:2ed:146c:cbbb with SMTP id d9443c01a7336-2f42c3ebb96mr58493695ad.17.1796901602622;
        Thu, 10 Dec 2026 03:20:02 -0800 (PST)
Received: from jin-INTEL.cs.utah.edu ([155.98.68.8])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c40effbsm38319525ad.72.2026.12.10.03.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:20:02 -0800 (PST)
From: Jin Huang <studyjinhuang@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@kernel.org>
Cc: David Hildenbrand <david@kernel.org>,
	Hongbo Li <lihongbo22@huawei.com>,
	Christian Brauner <brauner@kernel.org>,
	linux-mm@kvack.org,
	Jin Huang <studyjinhuang@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH] hugetlbfs: fix stale i_mode in hugetlbfs_destroy_inode tracepoint
Date: Thu, 10 Dec 2026 04:19:50 -0700
Message-ID: <20261210111950.852198-1-studyjinhuang@gmail.com>
X-Mailer: git-send-email 2.43.0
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

If security_inode_alloc() fails in inode_init_always(), e.g. because
the LSM inode blob cannot be allocated, alloc_inode() passes the inode
straight to ->destroy_inode().  hugetlbfs_destroy_inode() then emits
the hugetlbfs_destroy_inode event, which records i_mode, but nothing
has set i_mode yet: hugetlbfs_get_inode() sets it only after
new_inode() returns, and inode_init_always() does not reset it.  The
event thus reports the mode of the hugetlbfs inode that last used the
slab object, next to ino 0:

  hugetlbfs_destroy_inode: dev 0,62 ino 0 mode 0100751 size 0 nlink 1 ...

Zero i_mode in hugetlbfs_alloc_inode(), as xfs_inode_alloc() does.

Fixes: 014ad7c42a69 ("hugetlbfs: use tracepoints in hugetlbfs functions.")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-e475efcf-eddb-4811-8c0f-aa346aae02fc
Cc: stable@vger.kernel.org
Signed-off-by: Jin Huang <studyjinhuang@gmail.com>
---

Reproduced on 07aa4b02beee without kernel changes (x86_64 virtme-ng
guest, Landlock enabled, slab_nomerge): after hugetlbfs inodes of mode
0751 are freed, failslab fails the next lsm_inode_cache allocation of
the test task (cache-filter, task-filter, ignore-gfp-wait=N), so the
following file creation fails with ENOSPC.  The event reported
"ino 0 mode 0100751" without this patch and "ino 0 mode 00" with it.
The normal create/remove path still records the right modes, and the
hugetlb mm selftests and the memfd hugetlbfs tests pass.

On this path the event also records stale seals.  "hugetlbfs: zero all
hugetlbfs-specific fields of new inodes" [1], now in mm-unstable, fixes
those but leaves i_mode stale.  Both patches add a line at the same spot
in hugetlbfs_alloc_inode(); with both lines kept, the same test on
mm-unstable reports "ino 0 mode 00 ... seals 0".

[1] https://lore.kernel.org/20261208-hugetlb_fixes_2-v3-22-c58829b0625c@kernel.org

Tool use: the analysis of the report, the fix, this changelog and the
tests above were done with an AI coding assistant (Claude Opus 5.5 in
Claude Code).

 fs/hugetlbfs/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hugetlbfs/inode.c b/fs/hugetlbfs/inode.c
index f83c85caf874..7425aa662390 100644
--- a/fs/hugetlbfs/inode.c
+++ b/fs/hugetlbfs/inode.c
@@ -1194,6 +1194,7 @@ static struct inode *hugetlbfs_alloc_inode(struct super_block *sb)
 		hugetlbfs_inc_free_inodes(sbinfo);
 		return NULL;
 	}
+	p->vfs_inode.i_mode = 0;
 	return &p->vfs_inode;
 }
 
-- 
2.43.0

