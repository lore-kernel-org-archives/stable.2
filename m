Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813724;
	b=HwsvWiENaJIu87d7y7bT4GMQjijtxmWFCelI0ZB9rN7jhE6l9p7xr2Mow6RHbwwjDwYM
	 El5zLt5qVZcHvMEoONUSWyqR1b41RHcd7kifMAgmc990SEHHabmCqkcJBK9UH+aAC6B7F
	 khT6xMmWCezQS3BLRy63bF2onlP3zIpGuGo9pr0l+hNlga/c0DYYZhKd1K+WV/juyNUWb
	 XygNb68CgT52Hv2wQuISBIi8MAdcx02ipeQEHoY12bb9PIuJaPp9xpqc2v7jF8YQp1Zi3
	 9n6U1P+0AlBnV7XL/IR9NEWE7IUspqaLFDL2C/kel3MaEOsJfnXamtwLlsgHtWafaYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
	b=HQXm7otDDV5dF+osaZfrKLbPdeWotzPCo+saRufuzcvyXtnLyb9DSpgR4rx0Z16yTkWe
	 GPe7mow3O6hmlHbk157pdo06MeDxSMzKBH7YMJGNu3Bq+wYlk+iT0im21+azNPC2xJRpp
	 ZcouHGFVtXl+083VEjcKKN1r19Dk4weywE4FPocJEIf3dQ5k15I7awGrv5s5m1ot5jX+u
	 weezq8x/Pk/V/y576hqwUDTnLp3ohFQKBVh3LwOntVDx++1JK9WFT7iRfgn01IvdMfrqs
	 A55A0kn7sRvoEIeSWIYQ/4gD78/4pMiTqXU1EhkqS2UctgHp8V+EJG0AtpwxMhGQH9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COH93uc3;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72436606A686
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 14:28:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72436606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COH93uc3
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f721f49a7eso47376605ad.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 06:28:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813724; x=1799418524; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=COH93uc3W6NXlynn2gs0bmb2htgfCUxkWMlQZC4wieys+qVsYNkA/UyE7CpXGyOsNF
         J0xnOrhNc6tavPdTB4tBptIma0VRgWsVHZ+RpF0lSAERID/E7loN7qzSvgYqbpW1ikHD
         tbgMK9xU/BR2L6O1fTpYLeLOvmCwEz52o6bYXDrtap7XmTh+L5NN34btv/k/1BEpUtQm
         Lt6O/xw8mEoAgDYmao11StSbM/6V6yUJa5BFdglpNtqjNtguG/nZhDLL6jG1YYe69rNo
         OFb8ES0wCvPfNPKCQRK4mrKnZKYKHAIUxU85lWNt0qLAwyV9UmAJzMNHbzBrFAD0sQis
         1g6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813724; x=1799418524;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eZrwnTgXN7bOJ9Ws7+txkF3364NfypymtR4U6slvk7I=;
        b=c439KfnhD/xtTv4wXEDPrLcPv0cxp1snnOBJ9fz6yyjcvGlnfMHmp7nJB3bHcTpkEA
         lxJkdxUTbiEkS7/K5qMnSnwT7OwkJ7k57YwMHkR42PSt2oESwECV1zt23ui9Jj7hJRWG
         RbwRJaNIYt67d2vQqNte3U3v45nWDG6zENDflz3ZcCwKtR7STt9clL4kXneygH4pE4R5
         mBr/Pv8ekRHWrAPVGfbdqTs8jc9SYEBQkQzAyP5/GT78JjQn85qYuWau0zEkt8Qa0hVZ
         paSn14wim/AR+LaC+uxeOxBr9cld3ddXyYQkrkJubw5RmbeGR6lzy4aLan5hdhUy43e6
         7RQQ==
X-Forwarded-Encrypted: i=1; AL+hErEMPisvDgwP660iqbZy+D0gzVxxxXwGytVbVEl7dQz7Ui5q+pKWA32b5G5USTwGBlMW0HJXNAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhmBD/cGnDpXdwQ2L3Xt3x/PNlxhU1yA/lTX4z61uYV9UJmrpU
	hjCcNLGYsHeqtcL20RA7X92OLQnJMEQ5Cn75Ig0t+9YYb88ciVwv4R90
X-Gm-Gg: AZFdTZdnJEuZcU3z4+UlJP7Mv1V+c8KXL1fYmeEe7P1Lpt3o1KdMDJrBmcTtDiM+t+X
	iOiOq7yE/VKAyf7iiy/VVivZ8VriRg6B9DIGKaDSdxEcVe0qvXRg2ffduzApmWxjf1R0pscDW7Q
	FlCAiYopLTckmoDecA8xjNi9QSOgbcjFSO9vwH8GB+EUxTgQx4oK0ahkNS13xydPMGkNpKDNufz
	NJ07sERrBLf8aaBWAcycoN2DwogzHqGplQRw0ZMIivKZbrxf9Ajfd5wqLTObN3T4bkclViv/mFR
	2XTqzz1SqjYR2BAgE5FuAg6ucnFVfU4KLaViLTE4YW8X8eHSNR9n8Kz6DcdXPmFGCnIm2EwTHt6
	iSII4tNqZgV36vtn8Q3X547p4NdCpFZ7o4vNWjIzHAtPqhQ0MSGg2XGNaYuq/bMr0T88EJF2aKC
	lRXk+V5K7ZS+PaV1e8QtcRE77dYNgPL8RykqeLCuxjJiwm7/kY1Mid8cS5qgLHihCnb5tpWYHuI
	vdpwhRCM5TV95rAPsEY6uzsp/Yfg8i4QSdwJFp7DRfmPdiAqoBt30sO6y/q7UUfo48hhl068XZD
	7KrPJm7Htg2pj1NhoWWKgTw0e8ppJdMxkLQKZApvttml46BeAsSK6f+yrCpQjl3l2tU=
X-Received: by 2002:a17:903:37ce:b0:2f8:8b37:5191 with SMTP id d9443c01a7336-2f88b375212mr52646515ad.42.1798813723571;
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm191307705ad.47.2027.01.01.06.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:28:43 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	zhanxusheng@xiaomi.com
Subject: [PATCH] fs/ntfs3: refuse to read compression frames smaller than a page
Date: Fri,  1 Jan 2027 22:28:38 +0800
Message-ID: <20270101142838.3534143-1-zhanxusheng1024@gmail.com>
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

ni_read_folio_cmpr() and ni_decompress_file() allocate frame_size >>
PAGE_SHIFT page pointers, which is none when a compression frame is
smaller than a page, e.g. LZNT1 with 512-byte clusters on 16K pages.
kzalloc() then returns ZERO_SIZE_PTR, and reading such a file oopses
when the folio is stored in the array:

  Unable to handle kernel NULL pointer dereference at virtual address
  0000000000000010

ntfs_compress_write() already refuses these files with -EOPNOTSUPP; do
the same for reads and for decompressing a WOF file.

Fixes: 4342306f0f0d ("fs/ntfs3: Add file operations and implementation")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested in QEMU on arm64 with 16K pages, on the Paragon tree at
6ad211033e3e.  Compressed files written by ntfs3 on 4K pages:

  clusters  before           after
  512       oops on read     -EOPNOTSUPP, warning
  2K, 4K    contents match   contents match

The WOF path (ni_decompress_file(), and XPRESS/LZX frames smaller than
a page in ni_read_folio_cmpr()) follows from the same computation but
is not tested.

 fs/ntfs3/frecord.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ntfs3/frecord.c b/fs/ntfs3/frecord.c
index e0a1aa6b6d20..07c85b365ab0 100644
--- a/fs/ntfs3/frecord.c
+++ b/fs/ntfs3/frecord.c
@@ -1957,6 +1957,13 @@ int ni_read_folio_cmpr(struct ntfs_inode *ni, struct folio *folio)
 		frame_bits = NTFS_LZNT_CUNIT + sbi->cluster_bits;
 	}
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* As in ntfs_compress_write(): a frame must cover whole pages. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		err = -EOPNOTSUPP;
+		goto out;
+	}
 	frame = vbo >> frame_bits;
 	frame_vbo = (u64)frame << frame_bits;
 	idx = (vbo - frame_vbo) >> PAGE_SHIFT;
@@ -2045,6 +2052,12 @@ int ni_decompress_file(struct ntfs_inode *ni)
 
 	frame_bits = ni_ext_compress_bits(ni);
 	frame_size = 1u << frame_bits;
+	if (frame_size < PAGE_SIZE) {
+		/* Not via out: that would mark the inode bad. */
+		ntfs_inode_warn(&ni->vfs_inode,
+				"page size is bigger than frame size");
+		return -EOPNOTSUPP;
+	}
 	pages_per_frame = frame_size >> PAGE_SHIFT;
 	pages = kzalloc_objs(struct page *, pages_per_frame, GFP_NOFS);
 	if (!pages) {

base-commit: 1d02cfd3728388f8a2faf25e251e4bb7ac664898
-- 
2.43.0

