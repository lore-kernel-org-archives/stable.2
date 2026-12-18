Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617397;
	b=kMm2Ct/f9vJtI5RlgT2kYL71n4GqvQ7zBgLqegFOVCZ6IxxEwi3tF99c7VtroWcbEUBV
	 G1fB2fltNO83piS4sQz3yEp9NKuVs+5YYZLSYKdpEUyXT/eBLr4MSV0OgIGkeAYbcnQeJ
	 o7GKUB0Pdt4Fc9i43jAaPXFWyLxegGKND5DGjzcMTtXA+viODMzSM9vuf5c0J35VJr4B3
	 UwCeRI3JBd97W8NUDBfyoB5IZW3BP1k9Q9SdwB/l7X1yGriUbHxrFYJfYZ8zR+zadAwnb
	 SqFHrhbNr1rksNDtgVVPUPMdljm6qPqOujpzTh1373DiIVl+9FL7gE8K1g/U87y9nPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617397;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
	b=fv5v0WCzvc3AcBctkBrzWNXYVGzaZXuodTljVjQ/KHK+YA2SxoMEzYHx4FW5deDL+Lqq
	 Tcqmba+iiJj9ZW+B3/xszVGmQhrjEugdZzZvj46MXlomNVdAD6YAbe+sLC28WIqqN70uo
	 yKfbtaEDShCpUhkrutAbrDTx/VXhzLanbku3PUcNvvFKX30e1EJD2rCwFYwXLqtjf8+wI
	 NIoGekq3KdVOvCTMyubmheBjtfl9z9W6lOMO+witAS4DJgzjKJsKjfM04wuAf6fhzmiON
	 kvm8/wM48NdymaIqAqUj5qdNzFFrm/prx5J4klsyhRvBvL6POZ44hfu6N/6Mw1d7gcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A1D606A334
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18A1D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aqs52JUX
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-930c0f9c1b1so294140885a.1
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617396; x=1798222196; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=aqs52JUX8anhyHo9c1GZuvSBZtr0kC8xFopESrQDBPA5HjMVWamz1SJbqUymimbqZx
         FlkU2hLiFhN0rGGYoQtNfE6g+72m4WP5VURTe5iW1p938D9bpJrjqgo2VASmJSWyI1Qh
         +EQDJIumc/Jev/TRl41Lkb7kuLfJKPEoASrumRF1tJeDzLb9SiO/LEP0FPLvW8Fnah3i
         swzM8xGbmAlxLWEm0JCfI4kgISzclBzKtQpX+UoB0G8kYCUActlC/jJdxY2gBtOHLj5e
         BKsGZxACl7rVqmBH+qPK+1vFRUZXa58CzgidhBfBEluibjrm3bCfA/rcAiqbFulYXIvH
         FXlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617396; x=1798222196;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zGKD5Zi+yUZht7HpTKrNqO+llOdKgx17BH35PqGWraY=;
        b=wmAZ4GmDApSvccLXmr0cmqMkGVPZaifJqxOQPjm/CJLQs5bsP8Wj60XJVowLwi98KJ
         WfDdnQ/6sh2Xa6cRIgmq2R/VWM5HhRfsCx8MZAAKJw4tQlzXHNnWtsoHN/VkP7v2hogQ
         ibKUHrBrPLD+EcvAITqoUse2ZGdAYa/Ilev1jmgtVgcGweB89WBmkCdO3LKGHjN0XWfI
         5sd3ztYJ+R5wVfL+dOkxP7tYuHNFAQVzD8RFCLpW11bkk8uJ44BSfQ1QJIS3S53lGt/s
         PwrOZLyRubb1w2oId9jdwDuiQ8JS5AFLhYbblsrR6n9Db2wE3/SkIBGgTr8Y7VIOZ1pq
         pZng==
X-Forwarded-Encrypted: i=1; AL+hErFjb4MABcNyKE3AtY1K9EsJ6tivYPdF5rau0Tu0OjpQBaTyt5ziF6jw8Br3ihoLiWmVE2/D8iY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHueQUPvh4Z7lRIcjF5VZRSCPyHUTpOU3sYqbfhYHT29mFoFUPx
	C4fEe3ywOanalDLRJEWIs57ZOqVtSUdaAexd9Ph9tylwf1PXZLMGjTKq
X-Gm-Gg: AZFdTZdv1oV6oB+zWwYWaAk9svJgj/hqiNV2UAfg/NPf2rwWBigcj/O4EedSYK+xjeo
	ejD7J8dHDEW2wN3bdoseHXVZruvMCC4SnbkWoaERS1An3TaLEEZw+gEj6dt22N/QkYYOi2W3kgt
	l8xDAmMRKeC5WT4TmwoxUVhQzo9aYrWqKsX/RyNXGTz2JXDHDptoNbOZHnAxHkjN/m8bVrWnDKn
	szmJ9kwTnSbEpsS7AjxwmQ7ZVMbfLv2zvP0oXF+at5HyofrPlZxJGhFQLvb24UNy8bBGXsjZuFQ
	XSdp5b/IcUq+KuddnzgatqLQHevPgvmKpvuBGU8k+Q6WGB8SWFdnLDVN5ENnYv6PyHOLa026U/l
	cgcdKrgYBtpHNBcrFWJ/Ywti5A67d0XtrlRzSlNa4/POLcZBnMyNpJiQrJhQJAF1Rg/N+y/BtKs
	b872lFiy/GwNfSyZ3jA283pZpWhSYDHx+Mx9EsRSinmqfdPVh0vieZhR5MaaCB8i/7wkGQREDb2
	CeQEHOWThtDL/ouYciB3IzJCP7HHiF6ie7TRpJoAy7xCsUQHFKSrYD4m/ab97zPZ0YLqMa5i0/H
	YCY6rLzNTlAdFJg4/Pf/PTrOZjdbpc4+w90+s6u2dvPZNZGPz8h24TVgqGJcbCDu3nMufp9JAbo
	01UvLTcu806hgjApMgvzl1cft9A==
X-Received: by 2002:a05:620a:4447:b0:950:fc70:1b76 with SMTP id af79cd13be357-950fc701d01mr312818885a.49.1797617395845;
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94e49f3b6b3sm553261685a.6.2026.12.18.10.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:09:55 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 2/6] nilfs2: fix 32-bit truncation of directory page offset
Date: Fri, 18 Dec 2026 21:09:42 +0300
Message-ID: <20261218180946.77-3-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

nilfs_last_byte() computes the valid byte count in a directory page as:

    u64 last_byte = inode->i_size;

    last_byte -= page_nr << PAGE_SHIFT;

On 32-bit kernels the shift is evaluated in 32-bit unsigned long and
truncates modulo 4 GiB before subtracting from 64-bit last_byte.  This
becomes reachable for directories of 4 GiB or larger when dir_pages() is
fixed; fix the helper first so bisection never exposes the truncation.

Cast page_nr to u64 before shifting.

nilfs_check_folio() also formats (folio->index << PAGE_SHIFT) + offs in
its error messages, which wraps for pages at or above 4 GiB on 32-bit
kernels.  Print folio_pos(folio) + offs instead.

Fixes: 985ebec4ab0a ("nilfs2: fix potential out-of-bounds memory access in nilfs_find_entry()")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 7686ca9228fc..ccbea092be23 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -73,7 +73,7 @@ static unsigned int nilfs_last_byte(struct inode *inode, unsigned long page_nr)
 {
 	u64 last_byte = inode->i_size;
 
-	last_byte -= page_nr << PAGE_SHIFT;
+	last_byte -= (u64)page_nr << PAGE_SHIFT;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte;
@@ -169,15 +169,15 @@ static bool nilfs_check_folio(struct folio *folio, char *kaddr)
 	error = "disallowed inode number";
 bad_entry:
 	nilfs_error(sb,
-		    "bad entry in directory #%llu: %s - offset=%lu, inode=%llu, rec_len=%zd, name_len=%d",
-		    dir->i_ino, error, (folio->index << PAGE_SHIFT) + offs,
+		    "bad entry in directory #%llu: %s - offset=%llu, inode=%llu, rec_len=%zd, name_len=%d",
+		    dir->i_ino, error, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode), rec_len, p->name_len);
 	goto fail;
 Eend:
 	p = (struct nilfs_dir_entry *)(kaddr + offs);
 	nilfs_error(sb,
-		    "entry in directory #%llu spans the page boundary offset=%lu, inode=%llu",
-		    dir->i_ino, (folio->index << PAGE_SHIFT) + offs,
+		    "entry in directory #%llu spans the page boundary offset=%llu, inode=%llu",
+		    dir->i_ino, folio_pos(folio) + offs,
 		    le64_to_cpu(p->inode));
 fail:
 	return false;
-- 
2.43.0

