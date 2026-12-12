Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797114202;
	b=f/M17QGvRGzk5w51tc36ThulnGjmX+PlVh31pFw2egYSR4kS5Nz8uqEhxe79vVCf8noJ
	 scjo9F5FdxjZWc/2/6iGSCbHDw7+I5hdAZVC1mc8iRVRW5R1BwY9E9ogYvan65+NK/Omq
	 jGfP4/i3AmG1WS89A4TqK6252OtHHWYTNoIENftA6g1njkX6bpBl2zr56vtBqqT1VHFgY
	 9I5HZql9t4XD/v8tE1fJhBrl/tVUnHBSJkIgaka3EMrLgeH1/2u22ISMUa5+TES/fIBjK
	 3u7xHfgi4CSbIdwelklDbe1nDl2jTgb/pzwK8LAd8NVLCaYzQeZNm1SS84k+0lpaz/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797114202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
	b=PzPjGJ8bwNGYwb4rhh6CQ7QhyA40vHSsY/snv0nxYjiK5QS/tWDehxqA+AYt3Tje3CEo
	 Q8CzyCK1QlQgiXdUxmnSf+5buw/QUNxylIi4Dn+gbMWZ92+2+7OXOZfKQgc9/Tl+mBPRx
	 XlajymOSnBv4uwE+ucTikVzLTkqefkJMpeP3BzQXgHtotG8mVAT5anHPZpFu2rdVXkayq
	 0orPtSfGd+idNN6gOUIOqBVBkcoxUo4ofmW3yIae2cH9euDEfSyVlGLB1M6FojE9IwETy
	 SJSrSE+vi3uwN1/NMGGgnl8KUZ2yhHQe86U9Wb0rfsBNYbBzuHGWVaUXA40iFpwY8Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWl0hra;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 012E3606A327
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 22:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 012E3606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TdWl0hra
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f2049ea7aso162184285a.2
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 14:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797114201; x=1797719001; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=TdWl0hraQ9yz3zx3wXFY5+I0FEMNs54+Dqy0rfSYMJ9KqxL9xCLO1zImacca3iP1K2
         xjT96EWNmd7hVorxa4l1evMFVZB6ZrrVYsmd6/Cxx1GHIa5Oef14inPfun8zegKQykkL
         gwgJboJvxiJebKr1kneCNRLEwuIqtDsBjVsRSMeUSPyfSOiKQXcnCFkYShnCObJkQt7K
         vziOVjJ6VuGO2AV350LqzSzUewOf2GtBeDhm4X1SqO9nohL8p6faHZq/JtHm14Hf/aED
         30V4YyuLNfKenWpRP26cqjxhjeFaEdCUUotm7BbSjX37Oj3D0dTOkcN450uwbbeutzKm
         lE+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797114201; x=1797719001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1sgPEeTx+yjDKn8QGZYK0jCHwPTLSVDw7P26bu+480U=;
        b=uqHNM6NPmur7kBniS1Ed3EiPQQ9yJu3y7iLgdTqntBnJGp3QEVh4MHd/9A8L3G+8/j
         phTsy7mtN1ryLDOVVwctwjHHfRDu0NLKDVDFczfcJFUtxFbbmSpoDwsa0LuUaC3Cc+/A
         dY0OgmVelrIIrS3+r7Z28tcxdk6N+5tWUVYMotD+9xC3lNRNRlvm/Zib8ruJBkUnqW0R
         FtOfqd7DLANKgafl4X096JpRHXs69eL1mjLWDOVs30lAV/5/QDU/a3ciL+6JnY7qYYL8
         U3OZ5LP7k2syyHZNhfvq3NgsR6J56oJTqscjuVyYxr5J5ly06VW74SDsoDpWQFonew6M
         WLfA==
X-Forwarded-Encrypted: i=1; AL+hErH23kKOfXewuAdnb8pUzbiPk3fuPjSkKm3fQoTihsGdcV7bTkymQZ+Be+/Fey6HFrutGRAi4UY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8oOC1dTkKQRuTdii9j71T/DJRSnU/p5HGuRKtUb/96qVRtzxgZ
	nXDfvG6LkGhviXnmdxxd1zVaoqibo8gaPuYfnIN41xmX6a8AQTkzsxj+
X-Gm-Gg: AZFdTZeRrpPHHROlmL03WM9udEsNncmQI7Mrd9ouDIbV5f505kfxl4lGc5u46bKOUfH
	9msXUl2JF05Z6ebJKi4C68jiVTTLJYWYUuSFvrgc0YosaUFuFeIoyoCEL0pseivNFA/zwlb0oIo
	RW9mQoGrfbbf3enmD+crDVlD1CVPETWkee4sMNlf7C0U33jOQAF2bw0v4dTi7H+JlIm/CO1Wu0i
	Ohf4/WgPJawRmv9WEY7ihNbwl0UdaSzBy2yPUt398J70khFAMkDOK/dnTftsovOLa28S8tBg6O/
	ByN+BlZsbB5wcS2y2IWeKIVIVyngtNjZ5j/wEI5M/i+GaWxNEnZ39UFksJNU/sccJDRn2HmLGRY
	OSyh5mYHBXKUxSc3BQ91W2diHwL1PbTiAeng8wa2QgO/QCEgPgK3VQA/ToWdWlzC5ejGoIJ4fnh
	K3RCsf5YndY6ScuPxEFGLIjjgq6uwkMLCK8fZwPJfK1QHGfVxtJHJsciXeqP+bKIcFgF+iKOLtG
	6PmRfIqvmjRnL+xEzfSDIEEs8dH4x4nblkRVRDGL/g3tTKJEhYdpsMT89edYEOocJXYkFbYfbhq
	yH99Jv9vwbmHaYI4AQ/DPC36VKiOaF66DYCTT1n5GRvKr1eQrXoAFtkQ
X-Received: by 2002:a05:620a:1a21:b0:949:8bd1:15d with SMTP id af79cd13be357-94b0037ecbcmr397534385a.26.1797114201010;
        Sat, 12 Dec 2026 14:23:21 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94c2e4c00b6sm3672185a.28.2026.12.12.14.23.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 14:23:20 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Konstantin Komarov" <almaz.alexandrovich@paragon-software.com>,
 <ntfs3@lists.linux.dev>
Cc: <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: [PATCH 2/2] fs/ntfs3: reject shared write faults on compressed files in page_mkwrite
Date: Sat, 12 Dec 2026 17:02:33 -0500
Message-ID: <20261212220233.775546726d9332b0@gmail.com>
In-Reply-To: <20261212220135.fadc1909921cf95e@gmail.com>
References: <20261212220135.fadc1909921cf95e@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ntfs_file_mmap_prepare() rejects direct PROT_WRITE mappings of compressed
files with -EOPNOTSUPP, but a MAP_SHARED PROT_READ mapping on an O_RDWR
descriptor (or one mapped before setting FILE_ATTRIBUTE_COMPRESSED on an
empty file) keeps VMA_MAYWRITE_BIT, allowing mprotect(PROT_WRITE) to dirty
compressed folios and corrupt the file on writeback.  Reject compressed
files in ntfs_page_mkwrite() (re-checked under mapping->invalidate_lock)
with VM_FAULT_SIGBUS and -EOPNOTSUPP in ntfs_mkwrite_prepare(), leaving
VMA_MAYWRITE_BIT intact for mmap_validate().

Fixes: 099ef9ab9203 ("fs/ntfs3: implement iomap-based file operations")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Alternative to Abdifatah Suruur's patch flagged by syzbot CI:
<20261118132710.29751-1-suruurism@gmail.com>
Tested on compressed 512 B/4 KiB volumes with KASAN+lockdep (W=1 clean).
A minimal reproducer is available privately to maintainers on request.
 fs/ntfs3/file.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index 1eea63c77..55f2c9ca4 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -393,6 +393,9 @@ static int ntfs_mkwrite_prepare(struct file *file, struct ntfs_inode *ni,
 {
 	int err;
 
+	if (unlikely(is_compressed(ni)))
+		return -EOPNOTSUPP;
+
 	if (!is_resident(ni) && is_sparsed(ni)) {
 		struct ntfs_sb_info *sbi = ni->mi.sbi;
 		CLST vcn = pos >> sbi->cluster_bits;
@@ -426,13 +429,18 @@ static vm_fault_t ntfs_page_mkwrite(struct vm_fault *vmf)
 	bool excl = false;
 	int err;
 
-	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb)))
+	if (unlikely(is_bad_ni(ni) || ntfs3_forced_shutdown(inode->i_sb) ||
+		     is_compressed(ni)))
 		return VM_FAULT_SIGBUS;
 
 	sb_start_pagefault(inode->i_sb);
 	file_update_time(file);
 
 	filemap_invalidate_lock_shared(mapping);
+	if (unlikely(is_compressed(ni))) {
+		ret = VM_FAULT_SIGBUS;
+		goto out;
+	}
 	isize = i_size_read(inode);
 	pos = round_down((loff_t)vmf->pgoff << PAGE_SHIFT, folio_size(folio));
 	if (pos < isize) {
-- 
2.53.0
