Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821241;
	b=SvdSHEdzun2TbhZa29NriHkpztrHoHujWI0BBxzbG/xPSa0UeVg1zn5qYioM0JnR01bZ
	 mf3NONAuYhwHOb8sFWx/vIxRveGNlm230qeQkUXnCet4GMMY5j6kOZDlNaAYDIr/UE7u9
	 64+k56I8zhGod3udYbZZ8Pm50avqe/5AXcgzdtz5L5kFKwl5Yz9RFm/qP+mPpNWXMWdLk
	 DsQ3wL7kWizDjrN2BBhDdcbBZQTnZh0EgYrVQ7DhmLtth3FHqVtl9u05vzuZhnTtMPm4C
	 hsuoHJ94lq8Rwhc8xHDg8QC1haShTVY1Q17cf7YXvvfqo8ANpuZZYeFlP1fGIPAkcIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821241;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
	b=yTaI0Q1nEJVc8Wa5a0FSmGiWzFD6xT4/YyQsKJreN/yNP290XbT1brDe5o3AzvsSuh5z
	 gF+jvPtiDdSVLMEWjxwTCqzAzSssBsg5qQTS0WbDpHQjtPDIFG1Y80R5shUrgfHmhzDLS
	 l5a5sNt8he+8nDFBILIisEblQ4LZC1SywjPT+/Iuy9uVE79h8PHTIuihU2emI+oQYwZ7c
	 d5WVd8R114KGHgmq4A8tZCQPeoRCd8VRDYZzOzPkEQVHvlmq/YF235FVYrcOvf/pxypF7
	 ORbiKwXP40kxfYEJtQBvZGUq4I1AKokIeBEwp3R4d9d7LEB0TbB1FhEeOazC4j6kIrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T6qD5/fg";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E750B606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 16:34:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E750B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T6qD5/fg
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso5685644f8f.3
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 08:34:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821239; x=1799426039; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=T6qD5/fgbNgxl66wKqFmlJU7ozxy0RVvtLFNXaffVO1sFZXBauwX6OfcQAWon/qM/M
         /f390dASq+NBSRcmQQqo6bKUKpvDsN1jY0yKoodHT8OkJ3VrLj8TBtsg602pw0QgmCtA
         6OC9EE+SqRLG2RKU5pvfn9QCF8NHD9S2mVJ/xOgisylxyZk2tq/g8EIOUqJHz1wCuVEk
         +gw89yU+v2rD11lyuI0es1XC53D41KvZFuvFEpixYYF/DCKuWdUexcnotJkuDoPCNaVq
         NymmbtJB3vcSA4ZKT7fLFeiiVvA2C9nrUqD8kklEvo2jdfJcVV0sHqkrcKn4WLqpCoK+
         OxXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821239; x=1799426039;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rMYy9fWSQa39KK1EH1viPRVR5zvRV00lf5D8TgojOkQ=;
        b=0HUQErtJv9eiG0qNsdQsTCQvU3PXpUxN9KjSNVuDw/L0TWluhe3kXoxWlFy9QL/EZx
         HDjRqGgrAEsgh0AuQHeZYHZlxupOEhnnkJ1aDBtso/wk/UJzSoKwFa03RgPfNLyXrKSB
         pNd8W/hqdU/cHxjunzYE80yAVTKfqn1duMjVm72LtOtJYzlz3tF6UMAx+dIBT6lSTekV
         JF8OIYj333FTaJwQojIYFXDFUV/APC1KhE7JVb97SpkM3S9dGaYbodVRQzwoYDV0lSe3
         JpREDUse6QFLTL2/tsQcKKVwccpkgGBy4mZV5oF67CkJ+ctSXny5G1t6MGfNw5tIUkzG
         siaA==
X-Forwarded-Encrypted: i=1; AL+hErEqM3g7YE1spDCmgH22k87P8193bz8T/BPzXcM9aOM+6qvRS8/3eRr+qN7A/VX4I7o+VgQqZcw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB+9sn5MAPmrGpfCmQl6lmMIEAQMhMHmdTGJYll/ddqkq0OY3b
	T1zZlvdNfq5ViWdA1QibVXze2uY2P4NKcc38FBCuICmHVnyNo+HHCPVzWzyr1o7TmCw=
X-Gm-Gg: AZFdTZe+YYLfh6unZjn0+UFMRl8OKG0W35YzVrpE40Ml0YqFaIGu7AmI3q7lKi1Btel
	XdOIDgpwCerBRyfY39KAwVMYcMgBUy7bswomn65fkedfRl36Ppfv08iT9MMNs5bC/goIS84yHc/
	OcUr43pIMd6QTHDp7eQFEWJ7zWKr8e7ixf/mXbkH16sJQN4vfqFEfx9JsSPx06hYINOvzoc4zUg
	E8GMI3tJ5y+J+jNYpV7tsk82sX72I6nshaOBduIvmcTpnNHAPV6nmXwemC2gi/POX53D8jXT0WW
	LsOp6KzywX+Ghm+PLozMGbD66im9/1o/3JOeuvGQJAmZskgABV51vJfyi1lBQ1m9yPdJWZQEW5m
	ZQOwjfcKWNoGtKFjWLLQ3WRrs9GDkPaoRqLof4NhLytIu6sPfdn/Bj7VU2BumHC8ywxIfQFsfXh
	/PpkV3GAXNU+DiCSLRWOOnr3Cg8j58F+R9mj7b52gV1suuGggYAEETLxP/7vifZ//KT1izZvA+r
	5tL0/frx+PDRmnBTJlsoAoowk1dQNBBHvRcHHbVZBQj6A1wwP+3Q+0+kK7BtShxtD+qPe2J99W+
	5zAAJoTOcXbYbXz/9+QSGo1wB/Z9yZ3W7kU=
X-Received: by 2002:a05:6000:2085:b0:4f1:5c06:7671 with SMTP id ffacd0b85a97d-4f15c067a15mr31582409f8f.26.1798821239185;
        Fri, 01 Jan 2027 08:33:59 -0800 (PST)
Received: from LENOVO.zte.com.cn ([178.135.16.214])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm82670923f8f.9.2027.01.01.08.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:33:58 -0800 (PST)
From: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
To: Carlos Maiolino <cem@kernel.org>
Cc: Brian Foster <bfoster@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Jan Kara <jack@suse.cz>,
	linux-xfs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH 1/2] xfs: write back the EOF folio before zeroing for a write beyond EOF
Date: Fri,  1 Jan 2027 18:32:50 +0200
Message-ID: <20270101163252.471705-2-karimjobeily@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20270101163252.471705-1-karimjobeily@gmail.com>
References: <20270101163252.471705-1-karimjobeily@gmail.com>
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

With blocksize < PAGE_SIZE, the folio that straddles EOF can hold data
in blocks beyond EOF that are holes: a store through a shared mapping
can go anywhere up to the end of the page, while ->page_mkwrite only
reserves blocks up to EOF.

For a write that starts beyond EOF, xfs_file_write_zero_eof() zeroes
from EOF to the start of the write. Until commit c770f997a422 ("xfs:
only flush when COW fork blocks overlap data fork holes") that zero
range wrote such a folio back, as it flushed dirty page cache over a
hole. Writeback zeroes the folio beyond EOF and write-protects it.
Since that commit, a hole without COW blocks over it is skipped without
a look at the page cache, and the folio stays as it is.

A buffered write still gets pagecache_isize_extended() from iomap once
i_size is updated. A direct write does not, and it writes back and
invalidates the page cache over its own range only. So after a direct
write that starts beyond EOF, in a later page:

	pwrite(fd, buf, 1000, 0);		/* 1k blocksize */
	p = mmap(NULL, 4096, PROT_READ | PROT_WRITE, MAP_SHARED, fd, 0);
	p[0] = 1;
	memset(p + 3600, 0xee, 400);
	pwrite(dfd, abuf, 4096, 8192);		/* O_DIRECT */
	pread(fd, buf, 4096, 0);		/* 1) */
	memset(p + 1500, 0x44, 2000);
	msync(p, 4096, MS_SYNC);		/* 2) */

1) Bytes 3600..3999 read back as 0xee instead of zeroes. They are
   written to disk if a later write allocates that block.

2) The stores to 1500..3499 do not fault, as the folio is still mapped
   writable, so no blocks are reserved for them. Writeback skips them,
   msync() returns 0, and they read back as zeroes once the folio is
   evicted.

fsx from fstests shows it as well. With 1k and 2k blocks, 9 of 10 runs
of

	fsx -q -S 0 -e 1 -Z -r 4096 -w 4096 -t 4096 -N 20000 <file>

fail, after 494 to 11636 operations.

Write the folio with EOF back before the zero range again if the block
size is smaller than the page size. For a buffered write this also
means that what was stored beyond EOF is zeroed before i_size moves,
as it was before that commit, and not only afterwards and only if the
folio is still dirty by then.

Found with a randomized file operation tester that compares every read
with an in-memory model and stores data beyond EOF through mmap, run
on User Mode Linux; the sequence above was reduced from its failures.
An AI coding assistant (Claude) was used to write the tester, to
analyse the failures and to prepare this patch.

Fixes: c770f997a422 ("xfs: only flush when COW fork blocks overlap data fork holes")
Cc: stable@vger.kernel.org # v7.1+
Signed-off-by: Karim Al Houssam al Jobeily <karimjobeily@gmail.com>
---
I built c770f997a422 and its parent a8eb41376df9: the parent passes the
sequence above and 20000 operations of the fsx line, the commit fails
both (400 stale and 2000 lost bytes; fsx after 3638 operations). That
is one fsx run each, with a random seed.

The writeback is done here and not in the zero range itself, where the
flush was before, because a write beyond EOF is the only case I found
that needs it: ftruncate(), fallocate(), FALLOC_FL_ZERO_RANGE, clone
and copy_file_range() that extend the file in the same way give the
right result without it. Brian, if you would rather have the folio
batch pick up a dirty folio over a hole beyond EOF, note that zeroing
it there does not write-protect it, so 2) is then left to patch 2.

The zoned iomap_begin still flushes a dirty hole (2f46c239fce6), so I
expect zoned inodes not to be affected; I could not test them.

 fs/xfs/xfs_file.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
index f55a2de84..6a493d368 100644
--- a/fs/xfs/xfs_file.c
+++ b/fs/xfs/xfs_file.c
@@ -429,7 +429,21 @@ xfs_file_write_zero_eof(
 	trace_xfs_zero_eof(ip, isize, iocb->ki_pos - isize);
 
 	xfs_ilock(ip, XFS_MMAPLOCK_EXCL);
-	error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac, NULL);
+
+	/*
+	 * If the block size is smaller than the page size, the folio that
+	 * straddles EOF can hold data that was stored through a mapping in
+	 * blocks beyond EOF.  Those blocks are holes, which xfs_zero_range()
+	 * skips.  Write the folio back first: that zeroes it beyond EOF and
+	 * write-protects it.
+	 */
+	error = 0;
+	if (i_blocksize(VFS_I(ip)) < PAGE_SIZE)
+		error = filemap_write_and_wait_range(VFS_I(ip)->i_mapping,
+				isize, isize);
+	if (!error)
+		error = xfs_zero_range(ip, isize, iocb->ki_pos - isize, ac,
+				NULL);
 	xfs_iunlock(ip, XFS_MMAPLOCK_EXCL);
 
 	return error;
-- 
2.43.0

