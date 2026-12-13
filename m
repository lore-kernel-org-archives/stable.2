Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797193188;
	b=wOkpCsM0+92F0l4O+Lt+LTZlTcoO+/sL+dnjYpOrb7RSYa3gJkM1Z2mbGvIBIV5R+P7m
	 +wFkVQv43rWX7naeDvoFvJd1hIKOyjcA5RbFVTwZExCueEXoO/zwat1NXTufiE7OxVdrg
	 2S98rRvqWHqeUzlbDvlG6jI+YdRF6E4UO5cY7YCFYoz5199auLImxDLsGmZ1RDMJSXWU1
	 ojpkzqaeezk57Y7GRPBs/0HtWQoF/TZNCfQSgiZU88/Rgs5P07ASXHmXPPirNQO7NEu8b
	 SEkvWFplzpwquJfVh4KNRp6QscQpGeD6d0kUtANrjnu9CdPmzHrmc5UogbYdJqfGy8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797193188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
	b=X2I4iwIn2ndrJoomOFo9A89FrJpYe/dqkbL4Pkxxc8GLgUBvd3JNcq1hJC53NAQ6Jini
	 MSr2Z5mGID75mN33UlPvJAYwwIl1HsQi64bWBogm2V5Skw6iHOiCwtZa6BrISUYRumt9t
	 TYNO1viYbuDUADSzkTobA4dIA/KFNtOH+O8ljlIqHoojaEZuQ4X08bGJ+ocidm8TlTfTv
	 +W1IJN8SosH0VdPjVBDFhEaSTL2euYDAKfz8PnWwgGcPVV1XPl3wbo+LP7Y5vJN0fOQDd
	 fUAGo4r8Wa9dOv/K12V8MU2sgPZzkIcDpj+P2tDf5yJlZWXNm2UCJey9JswsBQBKp0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 667D9606A32D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 20:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 667D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XshmSSCo
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-930c0f9c1b1so253912585a.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797193186; x=1797797986; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=XshmSSCokmy2//4U+pTyrKypwEQwBqiAbRJebvnodnN+XKm2sDM7Yajr4Ge56lnaZf
         zHgGx7Wb/kOFHNczllcWYGj7+sQtSuDgIJ1BmYESmRdHDlyXuv5TBNuJSQZ66m4ronIi
         V324Wdo5fWRLe0drOxdvhwa9DVoX4c7munqOw7D7aAFBR34n7dUwrF6BcJIdQg6voZnJ
         fPy+eN2NjkEv67rEExNVuVi7gUxKaPCi1y7v5B1yjQXXPD3ezMObxBXOhrXvcIIFJesG
         HRS1EPSg823Yvj+7bhUKUEBZhOSPLOwDl6NWQqk4/Yxs9HwgHhhZ27hFHlTDh+QA8VTk
         RSVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797193186; x=1797797986;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8YZxWm/G9xd7KIUg/zxwCGYlY0XEm5MRo8Zpm8ynoE8=;
        b=ycZzffRIOTUjbm0rB6n1rIgxbsmZVLMP9TAYoBGZVXpBznj1bFRuNY4sFRcnGk7yjK
         IXUTjzCDjxPjvIzGqtSZf/Ey6Vv7fVpXi7emxOmB+V31BBe6rkZZt98sisS+pHgH5eUL
         qzzg9YqXH7fC3MGiT48l29naNo4D1+/EKSXsSOq58Z4Bq5+BKeagHoZD4HtIYDmSdo39
         2uG4twSOf6pAUm9PiRqne17o0PJzP+EynMVUMdSP76BKFTUi840vKXP4ThdTNubbWRqz
         pkXRsCpWj3lbRHaRdtyTLZgBEwdz8i2Aeivx0Yt8A6hkAtTj9lPMqaMcJU7QL2ekyyr/
         xY/Q==
X-Forwarded-Encrypted: i=1; AL+hErGdN6hmZCCTX82IC9fbLE6KMaYSDuUB59lPFbkk6+XmIWuTB+l9wQq/ysiuaeSpJTiF/fYdlrc=@vger.kernel.org
X-Gm-Message-State: APuU4Z80c615yposjov/Cyehcy4QBHuqR3oje45oIFWp9MRZ4MTFYJhU
	T67eOFnTNlxxjYy5oC6S2dNqvF3sdL/w/aQYjxe/v4jop/gAiR2A+m4Y
X-Gm-Gg: AZFdTZegIvDXM+7+Y4KvV/hGTJm1latyEW2b5QCsgKcs2bgNSrdZDwypjR8PDqHzgRq
	vKz2zis5LTPplFM0JYrtVgMmdo2ouECRmTS+Od404KtT/sNd5RsvNRwJa7Pjc2YJ5PfMBRuCuKZ
	+u0txZX/F1icnI+f8ppyk5kw3Nh7x04bo1dsKbVdxw5oPuJT1fZ+CLH0uCMecq73uargYVr1OwH
	+cYCfkHKSSXl3JYTSBnR22XlB1XO+SgVHSbDw/4aMXTVeUTYPmNIr9PB5q21/2+GXEEHlmBjeKY
	PtE9ao76FnJ+vOJaK4tZUOfnfNvkIIjjSDoHrqOrAe4qlFWm9CkulhhkVHdD/lf4BaNwGuSW4Rl
	2yEV1imlX+RMNX/X2/0KSb6DMVZh3sG3dw7x0CHt5qxS4caBsEHBw/1sgfXuIWbIw9Ok4JfXwML
	493hHfY8yMj6H+ndXebgYYQnc9uXs528Tx8ZnyAz0zGwBnhq5dWRY0KY2u7KkUcnVZauvVZaedF
	Fww7JnQ5gPqfu8z9d7U6FuhOGfP1K7r0E43RwPZk1tJGgmio1PCnWeAc5CZvGbiUufNZhShrMPM
	bar8aicwfvG+96rgKZm8tPcCTAtwvXGzx33YFpx99p/JRUNm+loC82PR+nXVakr+bPAGihLnKln
	DmN2jmwvauw1toU9CtnGy1eoiLuT88SttG517IijZ1ff7qmPN9fw0p8uthbkLi23p3fewWR4L
X-Received: by 2002:a05:620a:701b:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94afdefb038mr857463585a.51.1797193186295;
        Sun, 13 Dec 2026 12:19:46 -0800 (PST)
Received: from localhost.localdomain (c-107-3-155-154.hsd1.ca.comcast.net. [107.3.155.154])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27325ebbsm224996685a.16.2026.12.13.12.19.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 12:19:45 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin12138@163.com>,
	Ernest Borowski <ernest.borowski.git@proton.me>,
	ntfs@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: discard freed clusters before releasing lcnbmp_lock
Date: Sun, 13 Dec 2026 12:19:40 -0800
Message-Id: <20261213201940.32534-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

On a volume mounted with the discard option, __ntfs_cluster_free()
clears the bits of the freed clusters in the cluster bitmap, releases
lcnbmp_lock and only then discards the clusters.  In between,
ntfs_cluster_alloc() can give the same clusters to another file.  When
the data of that file reaches the disk before the discard does, the
discard destroys it.

Discard the clusters before releasing lcnbmp_lock, so that they cannot
be allocated again until the discard is done.

Fixes: 11ccc9107dc4 ("ntfs: update runlist handling and cluster allocator")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On ntfs-next (b327e561ac1e). Tested in QEMU (arm64, virtio-blk with
discard). One process truncates a file of 1500 one-cluster runs on a
full volume while another one writes and fsyncs 1200 one-cluster files.
Without the patch 64 to 70 of them read back as zeros after an unmount
and a mount (three rounds); with it, none. The same 1500 discard
requests are sent. Four writers and fstrim for 40 seconds, and both
tests on a kernel with KASAN and lockdep: no report, no hang.
The first hunk is next to a line that "[PATCH v9 18/18] ntfs: check and
reserve free clusters in one step" changes; the two patches do not
depend on each other.
Found and written with the help of an AI coding assistant.

 fs/ntfs/lcnalloc.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/ntfs/lcnalloc.c b/fs/ntfs/lcnalloc.c
index 7e00016f42ad..149faf08ab0e 100644
--- a/fs/ntfs/lcnalloc.c
+++ b/fs/ntfs/lcnalloc.c
@@ -1007,10 +1007,6 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		total_freed += to_free;
 	}
 	ntfs_inc_free_clusters(vol, real_freed);
-	if (likely(!is_rollback)) {
-		up_write(&vol->lcnbmp_lock);
-		memalloc_nofs_restore(memalloc_flags);
-	}
 
 	WARN_ON(count > 0);
 
@@ -1019,8 +1015,11 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 		u32 gran = bdev_discard_granularity(vol->sb->s_bdev);
 
 		rl = ntfs_attr_find_vcn_nolock(ni, start_vcn, ctx);
-		if (IS_ERR(rl))
+		if (IS_ERR(rl)) {
+			up_write(&vol->lcnbmp_lock);
+			memalloc_nofs_restore(memalloc_flags);
 			return real_freed;
+		}
 		rl_off = start_vcn - rl->vcn;
 		while (rl->length && total_discarded < total_freed) {
 			s64 to_discard = rl->length - rl_off;
@@ -1050,6 +1049,10 @@ s64 __ntfs_cluster_free(struct ntfs_inode *ni, const s64 start_vcn, s64 count,
 			rl_off = 0;
 		}
 	}
+	if (likely(!is_rollback)) {
+		up_write(&vol->lcnbmp_lock);
+		memalloc_nofs_restore(memalloc_flags);
+	}
 
 	/* We are done.  Return the number of actually freed clusters. */
 	ntfs_debug("Done.");

base-commit: b327e561ac1e6a63d6a718ea05534089d68a1534
-- 
2.39.3 (Apple Git-146)

