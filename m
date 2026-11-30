Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796007748;
	b=LByLHtNSC3bjq4S0YYxicfvOwhgVxg90y6O8XJLqFeQ9vO6CHMOgztousO64YOIa3NXg
	 LGI5oK1g/T2y1qBUSdwINewiXEMeonElTCe8DNa+GlJXNwlTWU9RVtFgXM7UGNlGNIprA
	 xS550tR5onLzrKlT/HOTosDrTt/7I/zpCaTgm/AX9C+4FTlQmcZHnaHOr91s8lhigBxM7
	 K9gmcLGVKsMGkP8n/YfntVjwF+uMHvjsW6f+SZ17SddBj4vmTjwxPuInoraRxBRGDRd8p
	 p7u6B3/ryRTeXRZgdcIf3RlVyS4tfDgPkgMT+xYNF8nlULMrNUnDtgFVfGgYEYWYmAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796007748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
	b=GS1yId22JdX+5WAsfjVL/2TnBNs7hf1VRF7oFSO1vPS/K6EtGSEwZbm7R23MFZbGrBVF
	 1XzNkqnPdYYm/9Ot5wDMzTuoPiS2lweeRKTkIXNfRJkowk691AKsg5nAS+6sGSHCTaBlV
	 LN3qsGERJ4ftXZ5avq7/1M7kzj8xu11aesDHBGXRhp39WLQ+zKY+xnCrHPgXwl93CxNY3
	 5aC4Xz0SAnPvyJ2DXMXp7tMlTjfPlqHj72VadgC1Hw+eFhg2T3TIhkniM7MD5VZyIlIqn
	 BshvCMOHRGxWNzaTBeUd3lJ3R1qBqEONsYlbxtUcblFnLiI2w1L5hS5DxFDQoPElj5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GORxBI43;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98B2A606A31D
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 03:02:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98B2A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GORxBI43
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so6127529a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 19:02:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796007747; x=1796612547; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
        b=GORxBI43rp3qaWg4IMxje2lKrPLCfjFPi5GU/bF/c1fVmL2B2j+UpHPP1pzQuz67Xm
         VhLohvFvLi4SL1QSfOSGyv2jdhDgp55y3BzIYseo5wq876w2Rz2GaJXPJmcvhsXWiSSp
         exrjmwuC1GSj2Cjql6vDI/Q9Jm2Ckufq3gnjo4G+QbVdBK8MlRVd1DsKiWCFZTgy2uXm
         tTv0HX1s3s/Rru42dRsO8VszNSbaqE+DzQVg3bVMlaTGNWSZyi/T7KAZEKVwLeXmirCg
         djs4JyQ8UXG4c99BkSkXbVXWn+/SELxLSnTO8EvBeODOOmp44HUJYHPRF9W/rs2m66ZA
         wTdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796007747; x=1796612547;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+98l3m31AxWbFOI1i3QqwS1m/mTsUt5xjHBwRZpvPw=;
        b=SW8bppirdwa6XEfRE+3zaC2w/gQZCtuNI+GqG4faD6UOSx6eyVpurAhMrHNl89oIJc
         ogtdSqmeyDJ/Z2i9vrVxzMa3/ph5B464cBScLIf9KMR8ddQvSPJPWfY7wG5WFJm32sf+
         VKZr2xEvDgoecwgl/8EHsnUnQZ1+ufMcdfeyqJk2ZPgDXXyBHNU7ixw/2Qc7oj2bn9Ot
         n2CR+U2hAvzo9dRRwQjzl87rnE6tOPO+R/CLdL7IIHWVC84g9ECIKTFxYXdNl8fWEKP9
         5KNByCTBFnCnI7qMjBsI6MEgKnZIqH08fAPCbw4gaL2IoJ7t2x6tAK6B3cYKa11Tea4X
         0r/g==
X-Forwarded-Encrypted: i=1; AL+hErHb9+yCeqVULrlrwG+59dyrKWIE94LzCEjpaPNXvws/NnAnQOnDYRlUWwTdB17KMHWI89RWo4w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/80i/2aUvBen0IJDXEZWom2fjH1eVu8ZdRiwXrC0ykLPSw9FYh
	tV2qKMGGYon5ry0mOM6cXoF2eTMFzSOk+/VQggL5rVL+RRSVTCfkO6Zt
X-Gm-Gg: AZFdTZd7Y/LAO7eHVV5T/rTvst+DpBXx+GuIFz5kOZU8QYwXC2RGSUcqgosHf14wf6+
	d+nvqQ7svAZr2GqpNW5LmIf2gckd6Rr5TrQD1wSQk2qzY+kGkTK63JzrAo07xTuF0yudMyZ+ZZr
	JN8hV6SFvp6VSEf2xT0FYG3P0al/8AIj7Ks9q9TG+lSmucozjsuNDOq+N/cQXasHDLTs/Q3/hn6
	Pedf43YwinaoBVVt7dJb4VgHvhxwsueNi3TwZ7l64gUN424hEr9G/4dadOFXEKwiH0nqinmJo48
	Lm3xzRehZjVWxGaZTLCvSFdlogo9eU/BhLHdHTQdwC2S8AceUtEjAasluSyRe1GoxhI4xQ6ZAhr
	UmKZRm63YA+13gWJkmrx3MKGjmKdc/JdxvB0UT9DRl+dxchOZqStrx8uWtrT/YpMAHUF5aCpOm3
	oQXW99XRxw/Yqt0zs9d4YGLQzbIEo8U6PW6E30flBi7HWhkOZzdQvcMl3zCrm8PZ6KrVV9KBY+D
	tv/BPtxr43DOCDUN3XvWtEhfzYnirgwV1zbxQKa0SkaZS27WXSvVzg8559FErGUzTK2rJHNvfe8
	/cDawbg6dZ0Ujq70OVUrllaBnlw95zTsq4Y5w4ogw4ZmkA==
X-Received: by 2002:a17:90a:e7d0:b0:3ac:929e:691 with SMTP id 98e67ed59e1d1-3b41c8d5a52mr30070755a91.17.1796007746850;
        Sun, 29 Nov 2026 19:02:26 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b6fc28asm25012012a91.1.2026.11.29.19.02.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 19:02:26 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: zero up to a page that a shared mapping makes writable
Date: Mon, 30 Nov 2026 11:02:20 +0800
Message-ID: <20261130030220.1100209-1-zhanxusheng1024@gmail.com>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

A page fault that makes a page of a shared mapping writable moves the
initialized size to the end of that page.  If the page starts past the
initialized size, nothing zeroes the range in between, and the
allocated tail of the cluster holding the old initialized size becomes
readable with whatever the disk held before.  This needs clusters larger
than a page.

For example, with 64K clusters, write 4K to a new file, map it 4M
MAP_SHARED, grow it to 4M with ftruncate() and store 8 bytes at 2M
through the mapping.  After msync() and a remount, [4K, 64K) reads back
the old contents of the cluster.

Zero the gap with ntfs_extend_initialized_size() before the fault takes
the invalidate lock, as a write past the initialized size does.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
---
Tested in a VM on ntfs-next 8b42a85768e9, with all free space filled
with a known pattern first.  The example above, bytes of old data in
[0, 64K) after remount:

                   ntfs-next  patched
  4K clusters      0          0
  64K clusters     61440      0

The 4K written first and the bytes stored at 2M are kept in both.  A
pwrite() of one byte at 2M instead of the store gives 0 with and without
the patch.  Shared mappings made writable with mprotect(), the killed
and stalled writer cases, fsx (buffered and O_DIRECT), insert/collapse
range and the partial O_DIRECT cases give the same results with and
without the patch.  No lockdep or KASAN reports.

This only runs for a page past the initialized size.
ntfs_file_mmap_prepare() already moves it to the end of the mapping, so
that takes a file grown after mmap().

 fs/ntfs/file.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 612498b45fbb..d0da022d0860 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -993,6 +993,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1011,6 +1012,20 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 		file_update_time(vmf->vma->vm_file);
 	}
 
+	/*
+	 * Making the page writable moves the initialized size up to its end.
+	 * If the page starts past the initialized size, zero what lies between
+	 * first, as a write there would, or the tail of the last initialized
+	 * cluster becomes readable with whatever the disk held.
+	 */
+	pos = (loff_t)vmf->pgoff << PAGE_SHIFT;
+	if (NInoNonResident(NTFS_I(inode)) &&
+	    pos > NTFS_I(inode)->initialized_size) {
+		err = ntfs_extend_initialized_size(inode, pos, pos);
+		if (err)
+			goto out_error;
+	}
+
 	/*
 	 * Serialize against truncate/fallocate which hold the lock
 	 * exclusively while invalidating pagecache and changing extents.
-- 
2.43.0

