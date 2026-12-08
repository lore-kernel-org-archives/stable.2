Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796748125;
	b=AgtnNzz/k+PIcAq9C44883L0LewakSi9xjNS7GVuFl3XPYCw4USIC6Kr6+H83SzYopy8
	 hWf8Zy5taArv5v738qJWEjNtlffLg1KFdpI84GFTLPRcGKaZGB2qeicfLNNB5MbQ8zPxS
	 Kdpj4PaSB3C/ObaORQMcKvNnYgkkKXpnXWdR/W28CNscmt9xfqGzbsZQ0bCTNTFOsK/FU
	 X0+KkhZYhTiDsc47VwXp2OLaoLCxt5f7eNnD+kn5FF8wWx7ohw5KW/WWfBSJHCR3U+gob
	 VQfldNJ778urkdj5pNC1lhFNQeGKDhkfFIWG+qbJgW5R9Od/pTWTUOMaGTRu0v3zAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796748125;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K3XsWOkl63dhdQt9ID+WTn2kMamQIbyOyEK02AZEdfI=;
	b=3HMXKAyFZcL8PO/neOjV/Dlx5aOb7w2g0udGdu74FwI9pXy7yVvQhJ3vGDMUqncOHPpJ
	 mGap5QUIiDYjB7tiOaqGZwKHIUypZ8j71wtsMDICIl0Z0hKQPQSsWeU8DZa+lbLD3gHKn
	 eVUDFg35DLKUc4/f9Myb9+zYj2fUpA0++1Q+XNqh4OMFcUmIUAJQuWGi35DP7Ttg5/U1L
	 MjfD2aysnuGlRo/M0pR4JPFZWIKCIRcbxFR5OSyl2qMbAEvdopvyD76qqWs8aH9sj+1Cc
	 bPwRPUPTL0e3UdzOqVsfeik7T+Kk4lod203v6EBeHpxGZKKG3VLVpdVdhpzYpCTeS7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=P+p86b1+;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F7AD606A31D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F7AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=P+p86b1+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796748115; bh=K3XsWOkl63dhdQt9ID+WTn2kMamQIbyOyEK02AZEdfI=;
	h=From:To:Cc:Subject:Date;
	b=P+p86b1+PifpB6t9fBL7UQW6xfChi9WwmpOLsPAFaYvXTLHoJJmaSumU9Cm5s4EeP
	 pRygTTU1qKIoXkxA38Wb2xU1wUBP9nWJbRMoQ+vffDbmf1s8KsRGxJ/Howo7n7xjvR
	 CyP2/o7IZP3hBcpWkhk6Z0sx3kbhLICyFE4L6Ohk=
Received: from doubao.local ([182.90.221.181])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id A75B5ABB; Wed, 09 Dec 2026 00:41:53 +0800
X-QQ-mid: xmsmtpt1796748113tm147x48g
Message-ID: <tencent_18C4483D3E00896F081ECA6E3CAC76F19F06@qq.com>
X-QQ-XMAILINFO: NPa98HB0c72N+F4oQ6BWJ1ETNGttjM1BPpfoevtW2y1AZpBMCF1AOPMUGOMJmF
	 AJeS6VFckJyBJIX1UKPpCHB5p7tY3PFG5iJIFqeSWEgoJ/ggxONXSOOjWyjlSm/7x9hDbWMiS2mc
	 Yh2U6x0R4UdRaxKIJn89ZDUlWGXoegfq6T3O0c3KTWNRccUHwxMeNYV8VhsFqhug8WRRFGlX2tP3
	 +mD6XvYOOrag3+bdXy2YbHn6JjeMf4SeEC2TvuXRbJ1mOTJrO/T98L512fCXA9sP3qNSl7nBhSQU
	 Y5z3hEblYbSIN717pBnhiVBW46zdtRvQoqtKwHxBakScZK7C6OhpsqIlwmuVU+bYfEp612XYS7TD
	 CpVeEE3rnOG29eAPDkXI544TIF4P5NHTHI3UPJ1Vc+mO0S8bNjI4i2NOKeWi1CJJ2T01969iM5j2
	 ddfDIuz8f5Y8s2tvzaC47gjYZxK6FLK9Ff1n4EsAqKWQoy54IOo2Xa13uMkTvmv7vt+0idckrupy
	 bseQJH2WQmFdHNiNW63oWwWtS0PHO4cFb0CrVdZrjJBLdgs4WbGkIpYYspyXFL9vJas/567QDsQr
	 VWc9NL0VgKWcDYpBl2s3crxYRMwd8hpHXuZD6zWq2KhWy0AgNj0iO7nwqhNniIVK40nL8HLmpldC
	 qfMbbSDi+Nlxn362XuNdIoOqqDbTt4ea9FXjesbjbLSCVcPLgs2Gjftmaj+EInZGAXtA11/dt9Ce
	 KMuvSKbwsn1hsWn57IwQ/0dh8/SmH0QAh4oYyoY/nwj4/2ab3TmAKWp24/I9a51sZh/1HAcVlTzt
	 VUBLetilU07Md7VXr1ydqmBWqgriokiVAKRvulbKkyf/Cuuqpgqqcqy7bUJjn+9u21LC8avePvqv
	 w+hTY9wd4mlbs6bcLevfRITsZt9SNfiom9bNQnOGFYi65znAkW53f1Cft7eHPqHunew2mZjkRpef
	 3nayj2HQ6/jzEjQIYL/YfIvPCVoBMxgyAAsvRFK25J88wD3muWjUH22qiyQFiq
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: kkU1444 <1691565877@qq.com>
To: gregkh@linuxfoundation.org
Cc: stable@vger.kernel.org
Subject: Re: [PATCH] ntfs3: backport 859d777646b5 to 6.18.y and 6.12.y
Date: Wed, 09 Dec 2026 00:41:53 +08:00
X-OQ-MSGID: <84e36bbcd98d4802919593684c46d74f@qq.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi Greg,

v2 of both backports: same code as the first version, now with the
upstream changelog and the original authorship instead of a placeholder.
The commit is 859d777646b56dd878b136392f3d03fb8153b559, by 0xkato.


-------- 6.18.y --------

From: 0xkato <0xkkato@gmail.com>
Date: Wed, 9 Dec 2026 23:10:00 +0800
Subject: [PATCH 6.18.y] ntfs3: fix OOB write in attr_wof_frame_info()

commit 859d777646b56dd878b136392f3d03fb8153b559 upstream.

In attr_wof_frame_info(), the offset-table read range for a nonresident
WofCompressedData stream is:

    u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
    u64 to   = min(from + PAGE_SIZE, wof_size);
    ...
    ntfs_read_run(sbi, run, addr, from, to - from);

A crafted image sets WofCompressedData.nres.data_size to 0xfff while the
file is large enough to request frame 1024 (offset 0x400000). This gives
from=0x1000, to=0xfff. The unsigned (to - from) wraps to 0xffffffffffffffff
and ntfs_read_write_run() overflows the single-page offs_folio via memcpy.

Triggered by pread() on a mounted NTFS image. Depending on adjacent
memory layout at the time of the overflow, KASAN reports this as
slab-out-of-bounds, use-after-free, or slab-use-after-free all at
ntfs_read_write_run(). Secondary corruption/panic paths were also observed.

Reject the read when the offset-table page is outside the stream.

Signed-off-by: 0xkato <0xkkato@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
[ backport of 859d777646b5 to 6.18.y ]
Signed-off-by: kkU1444 <1691565877@qq.com>
---
 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1482,8 +1482,14 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 		pgoff_t index = vbo[i] >> PAGE_SHIFT;
 
 		if (index != folio->index) {
 			u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
 			u64 to = min(from + PAGE_SIZE, wof_size);
+
+			if (from >= wof_size) {
+				_ntfs_bad_inode(&ni->vfs_inode);
+				err = -EINVAL;
+				goto out1;
+			}
 
 			err = attr_load_runs_range(ni, ATTR_DATA, WOF_NAME,
 						   ARRAY_SIZE(WOF_NAME), run,

-------- 6.12.y --------

From: 0xkato <0xkkato@gmail.com>
Date: Wed, 9 Dec 2026 23:10:00 +0800
Subject: [PATCH 6.12.y] ntfs3: fix OOB write in attr_wof_frame_info()

commit 859d777646b56dd878b136392f3d03fb8153b559 upstream.

In attr_wof_frame_info(), the offset-table read range for a nonresident
WofCompressedData stream is:

    u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
    u64 to   = min(from + PAGE_SIZE, wof_size);
    ...
    ntfs_read_run(sbi, run, addr, from, to - from);

A crafted image sets WofCompressedData.nres.data_size to 0xfff while the
file is large enough to request frame 1024 (offset 0x400000). This gives
from=0x1000, to=0xfff. The unsigned (to - from) wraps to 0xffffffffffffffff
and ntfs_read_write_run() overflows the single-page offs_folio via memcpy.

Triggered by pread() on a mounted NTFS image. Depending on adjacent
memory layout at the time of the overflow, KASAN reports this as
slab-out-of-bounds, use-after-free, or slab-use-after-free all at
ntfs_read_write_run(). Secondary corruption/panic paths were also observed.

Reject the read when the offset-table page is outside the stream.

Signed-off-by: 0xkato <0xkkato@gmail.com>
Signed-off-by: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>
[ backport of 859d777646b5 to 6.12.y ]
Signed-off-by: kkU1444 <1691565877@qq.com>
---
 fs/ntfs3/attrib.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/fs/ntfs3/attrib.c b/fs/ntfs3/attrib.c
--- a/fs/ntfs3/attrib.c
+++ b/fs/ntfs3/attrib.c
@@ -1482,8 +1482,14 @@ int attr_wof_frame_info(struct ntfs_inode *ni, struct ATTRIB *attr,
 		pgoff_t index = vbo[i] >> PAGE_SHIFT;
 
 		if (index != folio->index) {
 			u64 from = vbo[i] & ~(u64)(PAGE_SIZE - 1);
 			u64 to = min(from + PAGE_SIZE, wof_size);
+
+			if (from >= wof_size) {
+				_ntfs_bad_inode(&ni->vfs_inode);
+				err = -EINVAL;
+				goto out1;
+			}
 
 			err = attr_load_runs_range(ni, ATTR_DATA, WOF_NAME,
 						   ARRAY_SIZE(WOF_NAME), run,


Both apply clean here against the current linux-6.18.y and linux-6.12.y
trees (git apply --check).  The hunk context deliberately stops before the
I/O call, since 6.18.y has ntfs_read_write_run() there and 6.12.y has
ntfs_read_run().

Thanks,
kkU1444

