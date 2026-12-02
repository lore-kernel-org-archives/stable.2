Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796196292;
	b=uescFdSj2n/wX/j2z4gfXXdmb7584BDWNsg7MXzFCWt6bVZN4yL//v+q7LtJSvn+f54Z
	 iNrz1i3nnecyqGOOJ4JTmuLH1LstBYt+XJQrA5KThvL83WQV3fIKeaRQk4pXC6TTALgIl
	 6fUUImCEH6SX/NhgFzT36K+fwB0s6DnMavC8CvvdEsPfSfxHJPkBUlmCjFGu8cmIGqH52
	 n2+xY6EJRlJFXfLg8d3XW9ZdGBvRnlMyYh/x61QNTN2q6/E5th0puYaJLomansVg32cQL
	 mF5YIsHP9eaN5xgEGc8DvK7uBLzwAEGYB5Stm4rdH7u8jcRwxY6qIOjfpH0SXIS7V/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796196292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
	b=fYhwkoXDQcTMIpdKR6qEypKLvHOCTNnYNHBbVpOF87WqBV/dR4a4yVavbJ+TabiWi6Ih
	 o6nsjbcNWzFEyqdkl4bD8rJjjd8XtKHWaDe7Klpg9PdzKwwAmOXT/4kC9xZtBGJEGbaAG
	 r9tpOhUPXObPOv+JV3nBl4ee55mIhuEcTLV99i2HnryDlETMa6/UuJJeAZNPhV8TVHM3k
	 QPjY6JCsubD4fkGdlSIWabgziGdiHyGb7n49dECPRudT6mVixIRXaWsEGEzIHZwaIq0zL
	 5+T/wjKX9ssVr0tbLRVBjArj0zkBHvmCy1YOD7fQD/Y20GAwzd0sARgF2Zxfl/YIZjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZmwwtN5;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86B0606A325
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 07:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86B0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QZmwwtN5
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a594d313a3so8236514b3a.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 23:24:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796196291; x=1796801091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
        b=QZmwwtN5oYMEb7gLjoY57UAyF0eL7jXuMvG2zUURhTgPWtdU6fprDrrZrj4pRv04EE
         Mm/OrKxNsNNWlpjIykqPshQ/mOHP0mXmndM6QQp6N5W1znw7deoX8gAkXnNZVNcVtKMQ
         ER0CtUmaIZA6A3iC7UYwZ3Eb010jUFHQ3vVA8c3L2D9bPdT7vCn1WQhXZpCMPdICtLs9
         3VtvAoCQxcW4kTAe5hU6sGkhNN6b7EUFtGzyNWsNuhlNemWpi//YSMbtEkG6GvJIfxex
         JmuRDTh5c2eCWhppKChrWKcWcY5chUT9ewtRD4bAwH1NpIM+TM7ZuJnERki8cyo4K96m
         FqsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796196291; x=1796801091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XlM3yYUEGkgzIdcvRCkjsu8EAe1ks6nIspB62+s7HL0=;
        b=g25SmhbaVW/uE6AochbI3Fe4X3WoVu7doTkoOcAOpvgB4bopUUg1O+zU5mpQbKmM5C
         hvvJpaR3JxkEsaHG2CmgnSeylVbOYkxIEEKNWf0bw+iihhX2/xEJahQ/OtbPAFGkDCF6
         5wFV9PRytAprcG5E13sA03Eyji3wThNrSVLYW8Rz2ARozbcM3x85vH3z+rS6CHZS4myv
         XRkdITQI3rtFWRhQABHSIpNXnv/+aeK0VXN8FXhpt/Fs0hmIYXdx/HWSUk2N4E29GwXv
         OWOvUJME9oFtBWEYJfNFiKgg2RcAr9bC2qhf3ht/CoVskTAojCcVyQsh38Meto0UDi/8
         KA7A==
X-Forwarded-Encrypted: i=1; AL+hErFMUoDGpKQ7YB71X8Bj6phZZa5N/StWijTxmZXyfzc1NVlHOdApu7TSPzGckW3MzF5LjgvRYK0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/EOKOO08wN8QD8j/OJDk5ga5CVXpJJYZ62MQL0LDNBj0Pub3wh
	xN1yizOUyBqIBXQiAmevZGOHtK9tSMFYTs/4LU1NBgsdq50xfgfhqjaK
X-Gm-Gg: AZFdTZdgvChPtQGzz5XomCEFRxV9GhX3NpVBCbD6dEZZ/q2JNbJq+EkPziVFgLLv7ke
	J4ymGaegWg+QdXWXULug9gVEWKHjMaMCcNjCOcni8nm42kauFXHBRnfuOCsqPxD/XlRKHQtCVCA
	1DQQv8+8gZohb+lhsT1WXj/nHkzcsq4iRNnQzFjZqZ3m78R08STsJaeO1puRCzKIhxownQk7mmh
	532POMzOvi0edG9gRdTxbrslext42JnmdUXU0tK7Za1jQG7Kb0R3QeotE6nEkRB3YcvZo1Xezfa
	Zw9YBJk2EXixJOS1SfwdyDjlF/wi14ofmazTVOFEeJpXSZbjjWjCIM8kkE1fFQe0v4ULNSWZ8SB
	N1BWH+hSHnTrmQFigXNfXLtm5rM3A+zvdniIQgrtIWuzFUdH+VjbhGvV+JC/Au6JWiOjuTe4A80
	ylQnzjDFSDeo02XIdFLLnI6j2A8gqvJsU8mSpRYdon/MzVc2L/+cAuKn3l+Hl1c0iWKICqeQ+38
	WnrUIs4c5fjuc++C8m6LLCc5ZvtZrEYXI+IwPBLds4FdeZ+NxXkOT6TrdaU3I2rrQTsi7t9waMW
	O150nqmDwH3iTpjJGhtg62ezT4yiTCOy+71VID91XZbvfCi/zdqFmCeNigvVbcs8nFY=
X-Received: by 2002:a05:6a00:a01:b0:886:ac28:3bd0 with SMTP id d2e1a72fcca58-8c87ce3298bmr38220244b3a.40.1796196290873;
        Tue, 01 Dec 2026 23:24:50 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c8707792e8sm21706602b3a.7.2026.12.01.23.24.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 23:24:50 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com
Cc: liubaolin12138@163.com,
	ernest.borowski.git@proton.me,
	ntfs@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	syzbot@syzkaller.appspotmail.com,
	stable@vger.kernel.org
Subject: [PATCH] ntfs: map a read past the end of the runlist as a hole
Date: Wed,  2 Dec 2026 15:24:45 +0800
Message-ID: <20261202072445.1975205-1-zhanxusheng1024@gmail.com>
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

ntfs_read_iomap_begin_non_resident() maps at most the rest of the run
holding the offset.  At or past the allocated size,
ntfs_attr_vcn_to_rl() returns the end of the runlist, whose length is 0,
so the rest of the run comes out negative and is returned as the length
of the mapping:

  WARNING: fs/iomap/iter.c:39 at iomap_iter
   iomap_readahead
   ntfs_readahead
   read_pages
   page_cache_ra_unbounded
   do_page_cache_ra
   page_cache_ra_order
   filemap_fault

Readahead gets there when the file shrinks after the readahead window
was sized from i_size.  "ntfs: trim the sizes after a short write"
makes that easy to hit: a write that runs out of space is rolled back
to what it wrote while a MAP_POPULATE mmap() of the file faults it in.

Map the range past the end of the runlist as a hole.

Fixes: b041ca562526 ("ntfs: update iomap and address space operations")
Tested-by: syzbot@syzkaller.appspotmail.com
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Found by syzbot ci on "ntfs: trim the sizes after a short write":
https://ci.syzbot.org/series/9c5fb049-3646-4d3b-8f57-43553c5c1bb0

Tested in a VM on ntfs-next 329758f9d73b with the reproducer's image,
the reproducer's mmap() and write() in a loop of 30 runs: the WARNING
fires within 12 runs without the patch, in 5 of 5 boots, and not in 4
boots of 30 runs with it.  The read mapping of 19cc08c1a6a6, the base
syzbot ci tested, has the same code.  fsx (buffered and O_DIRECT), mmap,
partial O_DIRECT, insert/collapse range and the short write cases give
the same results with and without the patch.  No lockdep or KASAN
reports.

 fs/ntfs/iomap.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/ntfs/iomap.c b/fs/ntfs/iomap.c
index ce916707f69b..8124c5f62700 100644
--- a/fs/ntfs/iomap.c
+++ b/fs/ntfs/iomap.c
@@ -248,7 +248,12 @@ static int ntfs_read_iomap_begin_non_resident(struct inode *inode, loff_t offset
 		return -EIO;
 	}
 
-	if (rl_length && length > rl_length - vcn_ofs)
+	/*
+	 * At or past the allocated size, ntfs_attr_vcn_to_rl() returns the
+	 * end of the runlist and rl_length is not positive: map the rest as a
+	 * hole.
+	 */
+	if (rl_length > 0 && length > rl_length - vcn_ofs)
 		iomap->length = rl_length - vcn_ofs;
 	else
 		iomap->length = length;
-- 
2.43.0

