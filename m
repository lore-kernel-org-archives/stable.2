Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796267006;
	b=1IJBCDaEWgyWp3k6RbRx/HPkdffeO0Hxpmu+skDfpLqu5pQ5uUv55jF+kCjV8im0PUpT
	 vQ0gpheCWhMNgVwao6QT4gBi3Wh6kJ7LYtrM7sWwYUu94S2iDfl8Y573kbSpHQz/w1Bsr
	 b3o/wRUAB9yKoYiglArQl6/mM2MFNNKyza0KA8z5c6lasX+mu1UUnXhCau18Z66jIPCAm
	 gYPyP4tBSmiO/IVc4zBdDuPSj2DHSWlkg1c31MCH9XRa5tOR6CpNCM95oMG9Rt3Q/8exQ
	 z1JUnRhQ8UeYpajNE2/yjC9bwx4VRZtKhRY6PyKmw73fpQnxLAJ9w4WleCVzOjatmBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796267006;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
	b=coJtgPeXAMGnUA/APOTxFzoPtVUb5HcFcLJFJjShyrwOQ56dpBoRqCBBW88MDyXMZI2T
	 y/ugaLb7FAT9q3KjF6lAvZ6P7hMoTAGsYAZdl5EPb6VtwheAYsIkga6P7fOeL3CHnhab+
	 GLKS95Z8j95VpNBq+WIDwYD1rki4PdjDNV6y9JxtUF0tXzNU5P3pA5OLfm1g5im+BCcCi
	 uubPiQyUm4WI/z6UevxK6gw8s7ZPuDOKmhnJamrzip2P629AgMes9tFCI9WxohcDidhoL
	 9DhzMYoPahxhwx7dw1LV2peCVqY3gv1Ix7dn4zhZnBsbT9icG0cmOnZ75dMOLQOUUTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgAOfnhh;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61031606A322
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 03:03:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61031606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PgAOfnhh
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-385d8a00598so23915990eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 19:03:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796267006; x=1796871806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=PgAOfnhhIfWZnAR5UZhtBEeBHfgoX5L6xVUAstaYzG4RQPgXzBe5q9GcZw9aaruDeZ
         twGI94UYv/bw7PojzXDsQhGFtMSXC7yURoyItFJUtmMt8EJGFz2tGko4aAVM1nh0y5Pl
         RISgn6Us6lDTwINGjawTlfSBmUwzR6ijJoM3HywK8UHCLd7cGupJ4ngt+uexLPDxcmmG
         qR+JBcczC828nkjy6G0maN94X7zDcwQ8z+1Yn6lPXY5Vg074iqeum2n0NFJ66huI7UmE
         CcErecccdANvlL1s3iUg025gao+UqXIi+mTk1WkLHTi3D+DG0BhZH9M32XkpL0S0cnnx
         kiHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796267006; x=1796871806;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=leYxK4E8tPXV2kWjhzKTeJvyiuKIvRXgc4oUPIulwaI=;
        b=akzy0tWHv1VwyYNtTNuPJSyY8EfTGr2VXguFdUnqHtLXTyfbGcGBK91SiaP03dIBGi
         nxUKQXvErEyOlSvDJlEbdN16ywDhXKquEVOliZSVSxPcZXL0hqV9BmGz4m585emZ29Jl
         OGKTkdeHe1U45VUGm2FZoFX3gSJN3FcoCWWJzJKZDiNra5LVj1Y3Jw4Oxn6i7lIa7RYU
         c2w3e40hBIoHR95S46OONap9yRb7L9B3IGiswkhFB6TuyVB2RVlgDeLQLDpGjilGhGDC
         etjbocdDo5fCbd2wu39F1AkKIsxvStsFm6PPt6MPXmML2RroWtV9nU2GDGHFGRWY6X/7
         eVpQ==
X-Forwarded-Encrypted: i=1; AL+hErEp/TaupaOrPBorAXuy6JRHGMkDFPHzvd88u7okiX8PMotcDIZSi5vvPTCR0VE6tPB6/aqk59s=@vger.kernel.org
X-Gm-Message-State: APuU4Z+BrfEs+cQegBZ2nPOBhYtsnps+VqBOQLbDouIYM6lud+BsAA2f
	XWtOF2zCrETd7uNhHLnM7bxNtijMoKKxQ/FtL4ipykHu9O0PeAsvjnNV
X-Gm-Gg: AZFdTZfQKKeyh0vNHUzIMYXC4DH7OvT0KrCf4/esQCLk24YH9PBjSJgp13vqzwIH/br
	wtLbMivb7SgR4LRHaaNf30ZsbnVmVsKvnX6cZVvjV4bs5Sa3VmrVeOoEMEayhyZzRQ+4TPagW9W
	sdeUVcPXxqKuNcj4eiH9l/tzg3yxxyjeVdRgqlA4GuOpZt0REKVTOeGFIZ0BIWU91/l16SPcOg+
	aypQ93UXoQeH5upZKxm/F7ngeTomzSONpRy/VjfqOCrrCQCaIKvc6kHOaTHjFsm+xqCW+h4lha3
	nFYdkxFZq16ulwLICBekZwswNq+R6X9P68eHTIFAU4NFqxqokEQR4rPjozBNvUWcXo0QWvLXVC0
	xWst9kNd90T1Kha7xthAvpkgXd9P8S+6GgqKem8xHsw68dYqyeV4VzEeztbt9TGKZWvRbl3j0bR
	qIDCOBmPyPgTB1prMz/X8AIMrZoXJWg5bs9n/GYP4BhoamEXnZtH+Wox96TOGpNd8kdXk+tsecW
	cPIm4te201tXL/PXGZbVHJJL77Gl8KPLnSQHcOAuX6rv4uFs282GxnM1aNR8FSapMww+Z64brsV
	uDqH0HAfSgtliNbiqAGViSCIhQHTW8jVILeS6Bp4hYKdXmUHgoMHhX++cV7VddYUZ8M8G0mnWwl
	O5Y162SjQ3opC6BMf3sxrTKnplf1hoDLm/mhps8VXc/hboodLDX5silUvuU7sP/ZGGOjOj+Qetq
	E=
X-Received: by 2002:a05:693c:42d1:b0:386:b0ea:327d with SMTP id 5a478bee46e88-386b0ea3549mr29284027eec.5.1796267005361;
        Wed, 02 Dec 2026 19:03:25 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm46555084eec.12.2026.12.02.19.03.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 19:03:24 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Haris Iqbal <haris.iqbal@linux.dev>,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/2] jffs2: return -EIO when a decompressor reports failure
Date: Thu,  3 Dec 2026 03:03:09 +0000
Message-ID: <20261203030310.261227-2-karthiproffesional@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203030310.261227-1-karthiproffesional@gmail.com>
References: <20261203030310.261227-1-karthiproffesional@gmail.com>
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

jffs2_decompress() passes the decompressor's return value straight up.
The rtime and zlib decompressors report failure by returning a positive
1, and lzo by returning -1, which userspace sees as EPERM. A positive
value breaks the kernel's error convention: a function that can fail
returns 0 or a negative errno, and generic code (the page cache, the
write path, IS_ERR()) relies on that, so a positive value is read as
success. JFFS2's own callers only check for non-zero, which hides the
violation: the value travels unchanged through jffs2_read_dnode(),
jffs2_read_inode_range() and jffs2_do_readpage_nolock() to that generic
code.

That causes a crash in read(), a BUG in jffs2_write_end() on a partial
write, a fault in garbage collection, or a read() that returns 1 on
every retry.

Return -EIO from the failure paths of the rtime, zlib and lzo
decompressors. jffs2_decompress() is their only caller.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: c799aca31bfe ("[JFFS2] Add LZO compression support.")
Fixes: fe051552f507 ("jffs2: Prevent rtime decompress memory corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---
Changes in v2:
- Return -EIO from the rtime, zlib and lzo decompressors instead of
  converting a positive value in jffs2_decompress(). The Sashiko review
  pointed out that lzo's -1 reaches userspace as EPERM and suggested
  converting every non-zero value in jffs2_decompress(); returning -EIO
  from the decompressors fixes that as well.
- Add a Fixes: tag for the lzo return value.
- Describe the read() that returns 1 forever.

v1: https://lore.kernel.org/20261025173152.147123-1-karthiproffesional@gmail.com
resend: https://lore.kernel.org/20261202142144.6358-1-karthiproffesional@gmail.com

Failures seen on qemu without this patch (crafted flash images):

On a read, filemap_get_pages() returns 1 without filling its folio
batch, filemap_read() carries on and dereferences the empty batch:

  jffs2: Decompressor "rtime" returned 1
  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000000
  PC is at filemap_read+0x1d8/0x5b4
  Call trace:
   filemap_read from vfs_read+0x23c/0x318
   vfs_read from ksys_read+0x74/0xf0
   ksys_read from ret_fast_syscall+0x0/0x54
  Kernel panic - not syncing: Fatal exception

If the folio is already in the page cache but not uptodate, for example
after a failed mmap fault, the failed read goes through
filemap_update_page() instead. filemap_get_pages() then returns the 1 as
success, filemap_read() copies no data and returns 1, and read() returns
1 without an error. It returns 1 again on every retry, so a caller that
retries short reads never finishes.

On a partial write, jffs2_write_begin() has to read the old page in.
When that fails it returns 1, generic_perform_write() carries on, and
jffs2_write_end() is called for a folio that is not uptodate:

  jffs2: Error: jffs2_decompress returned 1
  kernel BUG at fs/jffs2/file.c:270!
  PC is at jffs2_write_end+0x50/0x3b4
  Call trace:
   jffs2_write_end from generic_perform_write+0x144/0x280
   generic_perform_write from generic_file_write_iter+0x64/0x10c
   generic_file_write_iter from vfs_write+0x230/0x3e8
   vfs_write from sys_pwrite64+0xa0/0xc8

Garbage collection has the same problem. read_cache_folio() returns
ERR_PTR(1), which IS_ERR() does not treat as an error, and the "folio"
at address 0x1 gets mapped:

  jffs2: Error: jffs2_decompress returned 1
  Unhandled fault: page domain fault (0x01b) at 0x00000001
  PC is at __kmap_local_page_prot+0x8/0x5c
  LR is at jffs2_garbage_collect_dnode+0x1dc/0x518
  Call trace:
   __kmap_local_page_prot from jffs2_garbage_collect_dnode+0x1dc/0x518
   jffs2_garbage_collect_dnode from jffs2_garbage_collect_pass+0xa54/0xec4
   jffs2_garbage_collect_pass from jffs2_reserve_space+0x12c/0x344

 fs/jffs2/compr_lzo.c   | 2 +-
 fs/jffs2/compr_rtime.c | 2 +-
 fs/jffs2/compr_zlib.c  | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/fs/jffs2/compr_lzo.c b/fs/jffs2/compr_lzo.c
index c553bd650..21c625423 100644
--- a/fs/jffs2/compr_lzo.c
+++ b/fs/jffs2/compr_lzo.c
@@ -74,7 +74,7 @@ static int jffs2_lzo_decompress(unsigned char *data_in, unsigned char *cpage_out
 	ret = lzo1x_decompress_safe(data_in, srclen, cpage_out, &dl);
 
 	if (ret != LZO_E_OK || dl != destlen)
-		return -1;
+		return -EIO;
 
 	return 0;
 }
diff --git a/fs/jffs2/compr_rtime.c b/fs/jffs2/compr_rtime.c
index 3bd9d2f3b..b3b5bc5a0 100644
--- a/fs/jffs2/compr_rtime.c
+++ b/fs/jffs2/compr_rtime.c
@@ -96,7 +96,7 @@ static int jffs2_rtime_decompress(unsigned char *data_in,
 		positions[value]=outpos;
 		if (repeat) {
 			if ((outpos + repeat) > destlen) {
-				return 1;
+				return -EIO;
 			}
 			if (backoffs + repeat >= outpos) {
 				while(repeat) {
diff --git a/fs/jffs2/compr_zlib.c b/fs/jffs2/compr_zlib.c
index 5698dae5d..856728ed3 100644
--- a/fs/jffs2/compr_zlib.c
+++ b/fs/jffs2/compr_zlib.c
@@ -174,7 +174,7 @@ static int jffs2_zlib_decompress(unsigned char *data_in,
 	if (Z_OK != zlib_inflateInit2(&inf_strm, wbits)) {
 		pr_warn("inflateInit failed\n");
 		mutex_unlock(&inflate_mutex);
-		return 1;
+		return -EIO;
 	}
 
 	while((ret = zlib_inflate(&inf_strm, Z_FINISH)) == Z_OK)
-- 
2.43.0

