Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129493;
	b=o8TfauHYchwXTAvtKBErvlC8TZpZ5Q6olsjRoVQy0Pu0tcc8adL/OQB0AR8uBbRXUCT/
	 5C32ixm+q3OszpUmghHqb8YXmWJZTXX7x5RfBjjtvJsPX6eY1r1z3p9wSmjoMAHTuvHxm
	 AIC8A0HHomEfY2O+4ty9wof+KqiL9qtGFRzmMiALgRynwfstThUT1GgtCfeFUpoe4yc0j
	 rn/WDo8N5MaN0qBAmU+ute/YhtJuYn3TPJmyIaamtfJksW9++GI5XrDmDbVldvEh+VXim
	 6+KWd1fg6ZAoVMJuQRbllKvO1qDi3ks9GDipLESMs5VolTtkQO6jS9x5GI/Lgcwl2Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
	b=I3hlV9PVp4d/7YN9wkiM72vr5cHqkGSsH7FrCMzf01yQMsi/w/xmO1L2A4QK2XmL5DQq
	 IYxElmHLazc9yhzXrBY00N46x1+7T0Mwna9jzRUlsQsHR42Ey72Lrwk4t7zrrJb20URDV
	 7a8wHDOEEFKLWkifTl5GGF65/o2PpDC+/7vYfWeSO12TFKbF7Y3jjD3MFl/j6YddkPweE
	 LZFaVEY8XZOxTMr+Cbjb2sQLnyx+3Lv6bOx4kqYcPa5yGBYCQx6U0u0/45t4O4+4+jcPq
	 Iz0HEQtpnl0RT/I7REULgJngeZp/BXVSrdy9Pf5tWXoK0HXA9vr9rXm3qYqTfcxXsJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gnd+sBmN;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 043FC606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 12:51:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 043FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gnd+sBmN
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so6191736b3a.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 04:51:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796129492; x=1796734292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
        b=Gnd+sBmNebIOIRiaPuw89w+Pq9yYEtdGXUlwzRy4eOOjP+20AhwchYSeXZ20tesJYO
         qUVxcocpOsZShYZzJv3F0qgqbFqHvDdWU/wdPjrU/SfontGQJpd86kBEoG452jCqewZ+
         DhDqKfJ0/R75VY2He/UKL1+HivGPrGycZDpGpgR2p4CwUJMXaK1qhSHLJpAOTrB+Ta89
         yZJPkZuKwFY9vyIfMki64L6FurcsWIE5VPqEQMIWv218pxLVD4AIpEEYu5qDgKNQuNCB
         1j6UBmttpe1GP2oRI8Um9CZnlpGydG4ezdfUke3Y2ZNnKvKqtascKiy56uUdxubU+IKI
         Xq3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129492; x=1796734292;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uwg5MwPgOHBaoSES/43VLhxSGVlP67fjU9v2QI6wJuw=;
        b=YGvIeUEdOJhu9if3swH0beGh2R+/NSIxzDqrQCQlUgyMF6ss3x0ILSXfBMQJ3v0eBo
         rRzVJ1G3kCj3NOJG2DQWtJGa4sqwRdTuoY6LS6lkhxzc9yKij5bilqeyLjcqEOGN2YLR
         b4q4kVwNujxXwgEYp82H3/rcIZZLm+U9XeA/a3lxXDqNVg6sh12xk3FPGK860egFuV87
         tqFHGzkyr9QhzB42aOPm2YLEsyQv7ZLDyNkHL6I+3NKQjPsphbMwFj5gjo9HnNxthGWA
         r6nQC/Q0eNd4dAtml/HBmaIFup2P28kJN4q4Ju8mU0IvpTpIcyU5RwDuITivUXM0As4W
         QhWQ==
X-Forwarded-Encrypted: i=1; AL+hErGS0taNWmp3Bw5SZ3SDCKazUAv2JIpia1YLGM+I3AmQ5p8PcnHuklS8MWTMmWVo+JAF3gFvFm4=@vger.kernel.org
X-Gm-Message-State: APuU4Z93LHFLGx1vvIHcDMOXQIaMQYwj7UKJJeZ8zWYjL9YHnCG05Vxy
	3tUuQ+hhuYTf0DDzzjz1uXIaoYMoH5WpZ/2VgU2M9Lv44R0pD0Fx02MR
X-Gm-Gg: AZFdTZcqLVx+IWoC2H4T0un/p8AyvPndkp3bDkZI1A/DyGGynAV2inwjoZbeGv7wbVF
	C+nfWBEVPDYrWZnCDNVAVO4pi8M+JJPL67Mz1R7FY4RLXzWq8ME0bWe00GEXR479NgCnO+2WHVk
	1P+ssCaVbNEKNzDNF7AMr27ZgN4rr1P9x4ae/mfU4tvla7tkdvg5sXauA2CFIt78n7SCu4+GyQF
	JtgVRkST6CK7Wf0qf9mU0iLcjLfMkLoqpyZBaYja4yqD16q1JM52C1QGgRntB91vc/gUduEZCCJ
	EpMnS3sIGZ/XMs2A7BSon+Q6mRXUdUbOk9fF/Gse54FPnjSj8Z1cmmNhQP2n41Qiv41gsNGfQ0c
	MNNnOCrc57sAhUb7ajZvV4JnGB1Q0UezbsJ+1oulePecMQup7ePtVia2kWelCrWy1nWtuB27UkE
	cSChSDQsUa1tuHLRZ9gNoIma3nTcdDq+K8LO1RweR+uaX/kgRBl4LsQ0gHnBPydbZY4ayQYdWq6
	ouXpJxWZc3G8vG2v90GXMoUedYCSgUMnxogDCiPu2glmoNuYjmqWMYNu6MRuCzzvTm3ORa4nnqe
	Ts+/TBgzmiJTjg2sRyBlbCcOo7qnKXofEyGxe7Nom4D6gGwQ7Vo6ivZoRZM6A6cgMMs=
X-Received: by 2002:a05:6a20:db97:b0:3e2:b942:ef96 with SMTP id adf61e73a8af0-4014bc4e18bmr40660827637.35.1796129492096;
        Tue, 01 Dec 2026 04:51:32 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfcadffsm19859992a12.9.2026.12.01.04.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 04:51:31 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	stable@vger.kernel.org
Subject: [PATCH v2] ntfs: zero up to a page that a shared mapping makes writable
Date: Tue,  1 Dec 2026 20:51:26 +0800
Message-ID: <20261201125126.1651071-1-zhanxusheng1024@gmail.com>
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
the invalidate lock, as a write past the initialized size does.  A
truncate can shrink the file between the fault and the zeroing, so have
ntfs_extend_initialized_size() check the file size under that lock, or
the initialized size ends up past the end of the file.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Cc: stable@vger.kernel.org
---
v2: check the file size under the invalidate lock, as a truncate
between the fault and the zeroing left the initialized size past the
end of the file (Baolin).  The check is in
ntfs_extend_initialized_size(), so it also covers
ntfs_file_mmap_prepare(), which reads the file size without the lock as
well; that path is not tested.

v1: https://lore.kernel.org/all/20261130030220.1100209-1-zhanxusheng1024@gmail.com/

Tested in a VM on ntfs-next 329758f9d73b, with all free space filled
with a known pattern first.  The example above, bytes of old data in
[0, 64K) after remount:

                   ntfs-next  v2
  4K clusters      0          0
  64K clusters     61440      0

With a test-only msleep() before the zeroing, the store at 2M waiting
there and the file shrunk to 64K meanwhile, the store gets SIGBUS in
both versions.  After remount, v1 leaves "initialized size 2097152,
data size 65536" and the inode cannot be read; v2 leaves 65536 for
both.

Shared mappings made writable with mprotect(), the killed and stalled
writer cases, fsx (buffered and O_DIRECT), insert/collapse range and
the partial O_DIRECT cases give the same results with and without the
patch.  No lockdep or KASAN reports.

 fs/ntfs/file.c  | 15 +++++++++++++++
 fs/ntfs/inode.c |  9 +++++++--
 2 files changed, 22 insertions(+), 2 deletions(-)

diff --git a/fs/ntfs/file.c b/fs/ntfs/file.c
index 31ff35176e05..213a867dd2a4 100644
--- a/fs/ntfs/file.c
+++ b/fs/ntfs/file.c
@@ -1177,6 +1177,7 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
 	struct inode *inode = file_inode(vmf->vma->vm_file);
 	struct address_space *mapping = inode->i_mapping;
 	bool stream = ntfs_inode_is_named_stream(NTFS_I(inode));
+	loff_t pos;
 	int err;
 	vm_fault_t ret;
 
@@ -1195,6 +1196,20 @@ static vm_fault_t ntfs_filemap_page_mkwrite(struct vm_fault *vmf)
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
diff --git a/fs/ntfs/inode.c b/fs/ntfs/inode.c
index 3aac1d7d310f..84762691046e 100644
--- a/fs/ntfs/inode.c
+++ b/fs/ntfs/inode.c
@@ -2647,10 +2647,15 @@ static int __ntfs_extend_initialized_size(struct inode *vi,
 int ntfs_extend_initialized_size(struct inode *vi, const loff_t offset,
 				 const loff_t new_size)
 {
-	int err;
+	int err = 0;
 
 	filemap_invalidate_lock(vi->i_mapping);
-	err = __ntfs_extend_initialized_size(vi, offset, new_size);
+	/*
+	 * A page fault or mmap() looks at the file size without the lock, so
+	 * a truncate may have shrunk the file since: don't initialize past it.
+	 */
+	if (new_size <= i_size_read(vi))
+		err = __ntfs_extend_initialized_size(vi, offset, new_size);
 	filemap_invalidate_unlock(vi->i_mapping);
 	return err;
 }
-- 
2.43.0

