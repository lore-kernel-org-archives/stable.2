Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221315;
	b=r4LcC42Nx/xKYu006yX83L7qXt1ZSNR8ulOdcb4RIkKJ+YoiQjgF2bDju94fJI3hsHBp
	 msmAlwmzlQ2RGguW3hqObZoo5PA5w07tAgkP0lc0UdH/uBPpqW+PfbERkChoW/WW6bl1I
	 lZoSxYNf36t/b7qzlabuk7geG01k5kd0Bjs7knGi4ozVBO7QxTFrQ3reXcWCdCKUwYqsx
	 GeQK1P1eNkId1U5z0ouaCQmwXytdAnTev4l0dS8vtCUXu+aQKOdY1IxoyhC2LHVb0/bc+
	 NIc438xYRifR2vQtFrH5ySdT8n+hm0YVZw3rGokWfrPKSOi+sS16F1Y26HCIRXoFvmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Yv3Yr0rQM0l8ZplRUdspU9Bm4d2hNfGKgDqqaScli9I=;
	b=cGKNjvHLLkw0sGPpHNzWn5NzFU3EUybqyEItw9MYXLbZbKRQp/5Y3i+9mCB6adYxwSXn
	 ZxogExy4IW5ydt+nmVIhR+mHawTLeMBEs2H9JS8qw32SfYVMjUS7C2KTBmaU0NAppBuOL
	 VUQo8tu2UQxr6swdNHQMyGSAOBAXR6vnqE8HFjpb86jO+ZCno6oEkisiplE0YPp75JlFh
	 Ky6KqGmIwQlpc0K9XedWSa2vXqQvEXlgbmiL/lDp16jFgd4gU8wl9MzPKUw9ldzCfGuYL
	 QdK1w1Qxy7gOe3/M0U5+R4nzVUQ/NOLCK9Kb3RmUimUJG1jhZRtjKohT8z5YidHQKIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWnXhN9O;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD647606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD647606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VWnXhN9O
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so8057691eec.1
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 06:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796221314; x=1796826114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Yv3Yr0rQM0l8ZplRUdspU9Bm4d2hNfGKgDqqaScli9I=;
        b=VWnXhN9ODmElCAHz78TSpwX7mZtsWNSu3ozqexTEXlXt7qaz0IIGqX5HL1nsTXIZZr
         ov9RFo/wLAzIxoZFK9W7VBPZdt8Ix21aCSoX07cz06WgCBzuYGr754oGr/4nXunB+phc
         FCMNeXaMvhY5F5aeN4+xypUyzuoFRgCIust7N+TdK9cAC2AhWdeyNrnmpl8LQIunRZPf
         OCpsE6BwosY3N5XyHd5ZqGe08551It8euaxilTEVN897yAc8X7O/z3pNNJ7a7jkB73sa
         Ut845KxVMWxaFBIFhPesfAh8GZxcZ2/qBxi4MbOjKV+wkAkXPHECeXJtBIbkh3LTLoVs
         TL1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221314; x=1796826114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yv3Yr0rQM0l8ZplRUdspU9Bm4d2hNfGKgDqqaScli9I=;
        b=D2vc0sXyAy+1ay1kMO1moN3lQSXOq7C9OAVS1Jh2zu71D84mWkx5CuMUOf2I35LFu0
         KxeEP6S1iyRaQO7eBvr4+glqhEPgh5XajrQBZtO1kq0ZH/Ymk0BMzBshNEGwxceE/yEz
         v/tocIvC57EkmD18KmCjuZC/PssrvgE8sVKvhLQfeIu+TciOOn4pECbvVe6cBjFJ2Czz
         wtRnZ/VYydP7O0NkGye1c/dnGl18AGMEtt/NKpzmsYTW9nSImnQ4hYNBID6LaNVYYygs
         NoAZuvX7Jz/OuX0zP058aO2M1IY30ikPIDX0qXxNoFSvlK6SWCbfVN0ygLxWIgrR9a5L
         YceQ==
X-Forwarded-Encrypted: i=1; AL+hErF9t1qEukyKB+vBCqLAQsQ40Pff31OQZzNrG5iFtK1X30zCKSIxAxeOCuE6/IXDyH77SzV0dg0=@vger.kernel.org
X-Gm-Message-State: APuU4Z959yOIVMbbipLSQoE04C5+2eVhccO6j2pgWuJsXbZAnUzbFoA4
	NQBIdT7RcAf4zKA2hWaqllv0bOzp34m5cN7uzkFtFl3C+FgRaW0QqzqkJS/YdA87
X-Gm-Gg: AZFdTZe1Xw3qux2/2GFBfNCh1/HZOCfUT1sfEf6TO4Vdc3uzPJ1M3THowgh00ZxJZUp
	+wSDVT0rulUgD1Ostp/id70AeJa7XT8FZga4JHfTEXHDusS7yU6oLYjs2TxIlgjewMt22qBjMyM
	nkQUTFwkPipF3QegSBGQH/Gd3+4iwL8EXZAFtQsK3hmIaEt5atzEtUU0fbDIZ41X3mEFsm6npEV
	1b4gsh+Rnzn6yQpHuc2JhkFbrWCtTjN5nRhGzYspJK4ghhzIa1S6uGgBYzgW7s5U8zjkj7zTxpl
	UNN4/cqyVkcU9RUPMgxxEFADzUspCWTBjfcciSwg9jQJXoVADGGjWklFfizz4Ftkzf9zOCDFWat
	24kyOcuXHjIuavMtWj+zwVyHzoFUEPmSlD+rO9joB/vuDPEHq6OGx838eSb9l5J+VCpFTE/y3zP
	cRIP8r2KpG6qfScBqohQWEdutpezWMocRsssp7mS/lBsWi0jmgmxsNGO0HwiPITjXyySugZfacF
	480SNtGVWhfYwaNUTQl0zaJvTNt6T6cZsn96yo58CHtZhnK8OvKz6wdtuTtoOsBcfsQrPlFZ24S
	qdazqKWxGluy56EZxe0pqDUuabDVoXIOIg2rBe8t32GdpWz94QPe2mwBWJuc4iWURN8UjSXTnAf
	Wso6yIiNrF0OR1a0doDA1s6/Vegv1CbyxKj7yqzBA+8bYFtGT/LO/F9N+5JNKXx24gG0rA4b+Mc
	Q=
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr38842878eec.33.1796221313730;
        Wed, 02 Dec 2026 06:21:53 -0800 (PST)
Received: from LAPTOP-97G9G880.domain.name ([106.222.201.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm42506756eec.12.2026.12.02.06.21.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:21:53 -0800 (PST)
From: Karthikeyan KS <karthiproffesional@gmail.com>
To: Richard Weinberger <richard@nod.at>,
	David Woodhouse <dwmw2@infradead.org>
Cc: linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Karthikeyan KS <karthiproffesional@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH RESEND] jffs2: return -EIO when a decompressor reports failure
Date: Wed,  2 Dec 2026 14:21:44 +0000
Message-ID: <20261202142144.6358-1-karthiproffesional@gmail.com>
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

jffs2_decompress() passes the decompressor's return value straight up.
The rtime and zlib decompressors report failure by returning a positive
1. That breaks the kernel's error convention: a function that can fail
returns 0 or a negative errno, and generic code (the page cache, the
write path, IS_ERR()) relies on that, so a positive value is read as
success. JFFS2's own callers only check for non-zero, which hides the
violation: the value travels unchanged through jffs2_read_dnode(),
jffs2_read_inode_range() and jffs2_do_readpage_nolock() to that generic
code.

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

Restore the convention at the one place every decompressor result
passes through: convert any positive return value into -EIO in
jffs2_decompress(), the only caller of the decompressors, so that its
callers get a negative errno. The warning still shows the value the
decompressor returned. Negative return values (lzo returns -1) are not
changed.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Fixes: fe051552f507 ("jffs2: Prevent rtime decompress memory corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Karthikeyan KS <karthiproffesional@gmail.com>
---

Hi Richard,

Resending the patch I sent on 25 Oct, unchanged, as I have not seen a
reply. It still applies to mainline and to mtd/next and mtd/fixes.

How this was found: we backported fe051552f507 ("jffs2: Prevent rtime
decompress memory corruption") to our kernel without b29bf7119d6b
("jffs2: Fix rtime decompressor"). On an AST2500 SoC, the off-by-one in
the rtime bounds check then rejected a valid node. We reproduced the
resulting failure paths on qemu, using crafted flash images that make an
rtime or zlib node fail to decompress.

Tested on: qemu ast2500-evb (aspeed_g5_defconfig, v7.3-rc7, 32-bit ARM)
with images holding an rtime or zlib node that fails to decompress. With
the patch, read() fails with EIO, a mmap fault raises SIGBUS, pwrite()
fails with EIO, GC logs "read_cache_folio() returned error: -5", and
nothing oopses. Valid rtime, zlib, lzo and uncompressed files read and
write the same as before. We did not test GC with zlib or lzo nodes, or
on real hardware.

 fs/jffs2/compr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/jffs2/compr.c b/fs/jffs2/compr.c
index 764f19dec3f0..da317ed3ccdb 100644
--- a/fs/jffs2/compr.c
+++ b/fs/jffs2/compr.c
@@ -288,6 +288,8 @@ int jffs2_decompress(struct jffs2_sb_info *c, struct jffs2_inode_info *f,
 				}
 				this->usecount--;
 				spin_unlock(&jffs2_compressor_list_lock);
+				if (ret > 0)
+					ret = -EIO;
 				return ret;
 			}
 		}
--
2.43.0

