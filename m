Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617410;
	b=tDYgplPq/VAa+5GjrN8U0x32yQj6mWkQvVqVCm2Sfgy85KQN+ADMYZKtLR6g9aisMgs4
	 v3VllLdesLZFOLgopdRa3OLN67/iXxe2tElxw6QeUbegK0qPDN7NxH2h4aG9Az3Hm/j9g
	 //7C70LLjYUKyozpTbr0WiMqAkTtOIVGfhrq/YHqcr8uTtcSgEhIeJpoPwrF6VSaVdY07
	 I2pdEFD0SmAQZ+ksb/gzTctf3fhDHAQCOmPw92Y4m1nVAWW8/Ms5K9U71OnnrXk6UG1C+
	 RAN/96R8QH0vSVy95xtnThn4+a9l3MX0jSZ4rQfQRlu+lnSP8g+K99F8Id+O1KcTcbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
	b=2uSc8BSYyH0vRup3Q/Www0RMO4cbs7ksX1zu19c+oln0+mH1F/8CGsQFtj4Ev/ZERpgY
	 y2cIeRnfsRP3bffMQLvbYKO53idj2vcN7tLd+fSFgcy7iMxHG5s3h2NaW4hIdLlYdOFWu
	 t96snttvBHJ7lUrubtCsDSCqcjLhT9dRWEqbO7zDD8uIt8pLY0fQC5zXJfRhv7EGOrfcT
	 N5ydULexappz5m/r+Q3cfv/EVup5jkhcFRtOounI8uPyX6tVup5NmAAAr5SwKEfv4oOse
	 awJScpDKjluq99WPoztrNmbYL+GCP6oGSvMgnslMt4ZwnG2Lg+ytKVT2+BA+5VzOXSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D08606A32F
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D08606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H1y3LrQn
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-93f2f2edb19so195212985a.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617409; x=1798222209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=H1y3LrQnB1CAFATIkiqhohgSRFH7aQTx0W9AO78uRZVQ3NUNRmPd0rYAX+aG3hVe7R
         Ke+9CHiqtT0CF2sq8wrSWWO3MyVokr9w43KQ5ukjWn1BkRBQ+d58/g2pFqzKLppjQV11
         i0G8EVsZ3asyyc35vvVbubHWnaTmOnh9JM0d0DkDf2Hq7xpkZ7WfJgfgFYpmEzc1LEnP
         CThNyczhbey839xS6070YiTGD1oB/gleo4rctI/wzuM8Z77bdmay/w3ARov9GEDq65+7
         ADyCVw7Zklxo1mu5kGibD/sqBqqDV6rSUNU0Y+DqVUo6VFZZ/U/7GoAmIA3Zq8NSMoTq
         eDrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617409; x=1798222209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gjHliXluKHeu9/fKtjTJ3j6ywKneC0gjfYjkDPIfCxE=;
        b=mJ2jpvW3hGMaCq6JJTLexYfVuIjw6KwSiAql7w+L1+sOvf5QYUw0Hr7v3/9kYEsbSH
         LNrvoS+tVIo8gnf5kZQa444zrc6Y90IPY8c4WtlPBf5edATlfE8Kx5ZE0UwQjfftrGX1
         OOVkVD0YhDK5go4L52JXIsDDVPbrCHX8gf3xwpwZizKi2kxnqBAdgQIS8WrJYGhbiAHn
         cXiLvPzaXFJZSn6QpBvD8YpYX4RsrAtPtcySvbGnt69lzjxgTxw8IzG4xIm9+NWW+E0B
         oJKdsNorPBbdQocD/xvH39H4mx/2l03BOGtZq2AArgfYVscUL0qMQXMRhMi+auCjsi/n
         kGWw==
X-Forwarded-Encrypted: i=1; AL+hErEv6ecEOxVh0UdsEisqFgQoa7jLb7AEtnA3uYYRq1yngqu5SsCb0RmmveqrfkfeVDmhoREqBw8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQd8nBfExnnjORts1cfLnh6qPBp8zqI/+hAsJ0YwsSomDWmYLp
	Ub+iG/tYT08DMPHjMTtYnFXXREBblN5rnqfUJ3psw7gBDnw1r1Reqn6i
X-Gm-Gg: AZFdTZcayj4oCZJ/Y/+HOBFGjanHH5N6DWBD+KuJdbV9wZxbJ5qdHeL/Z0coKx0dwmt
	Qy33ZpQKTXDGA2ZZmAKUItsT5GM7660Uo/VTNaR044/S9a9Gyg90sZHywKo5G0WNNuUgeypshVp
	4jzKSrzcb0t+TPugppgP8z+eNibfvHL89mmJ0eJTJwAA3Ov4ENZMJyL1nlyfcTNr8cd4bdEV/Qq
	kaLp5u6uV/tWhtAXnrS9Xm52v2bMTVs5uVwSjwegDo3F6CYlNJjBC5sRzd9PVqW3LRB7KmwZrK9
	cMAHQKwjh7C458rJcCqcNEPU5dSNh8NitFnGEd+4sQ7pfC58rYe2jz5fsJmsvjZlkhmf3BVAkor
	X1NwTahoDYuqvy9JpRlgHJdnS4F+67eaoxdm59os3TUykpE8TLe5Rze73UEZZGib+O4dv+bMakE
	V917pFyomVcc82Y7EjBu20Vt9DzS379+togCJFudWjMzmgCWuekqvFrT3p/10Wo9kuut0xZ0Uhm
	SZ94EjfenH/PWaPHjFS/Ct2kmwFZMaVFy4ACWI/i41v1yilSziYlb1+HgIo00/xY1aDDi0AR0vf
	Tnz2gltWo7uXQdF4rgQcJhxvevfDpfK2/tvr9Au7aXTAOzaPmrHoVv+E+FDDuCHyuVAQuOWl3eA
	A7PP2k+bM44/OEVctAZvaDpOLuQ==
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id af79cd13be357-94f12e8bb3emr847511785a.51.1797617408730;
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fa986sm76541246d6.18.2026.12.18.10.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:08 -0800 (PST)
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
Subject: [PATCH 6/6] fs: fix 32-bit truncation of directory page count
Date: Fri, 18 Dec 2026 21:09:46 +0300
Message-ID: <20261218180946.77-7-ndokutovich@gmail.com>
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

dir_pages() computes the number of pages in a directory as:

    return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
                           PAGE_SHIFT;

The cast to unsigned long is applied before the shift.  On 32-bit
kernels this truncates inode->i_size + PAGE_SIZE - 1 to 32 bits, so a
directory whose size exceeds 4 GiB - PAGE_SIZE reports a small wrong page
count.  On filesystems supporting large directories this can cause readdir
and lookup loops to terminate prematurely (UFS2 and nilfs2 support 64-bit
directory sizes and s_maxbytes above 4 GiB).  The preceding patches fix
the 32-bit page-index-to-byte arithmetic in ufs_last_byte(),
ufs_readdir(), nilfs_last_byte(), ext2_last_byte(), ext2_readdir() and
qnx6 last_entry()/qnx6_readdir(), and prevent ext2 directory growth past
its 32-bit on-disk size, so that those paths are correct end to end when
dir_pages() starts returning the real page count.  Keep the patches
together for stable backports so that this patch never exposes those
shifts.

At the 32-bit MAX_LFS_FILESIZE limit, the rounded page count still fits
in unsigned long.

Perform the arithmetic and shift in 64 bits before converting the result
to unsigned long.

Fixes: b57c2cb9ea1a ("pagemap.h: move dir_pages() over there")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pagemap.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/pagemap.h b/include/linux/pagemap.h
index 73af18a37367..76e826cfcbe4 100644
--- a/include/linux/pagemap.h
+++ b/include/linux/pagemap.h
@@ -1632,8 +1632,8 @@ static inline size_t readahead_batch_length(const struct readahead_control *rac)
 
 static inline unsigned long dir_pages(const struct inode *inode)
 {
-	return (unsigned long)(inode->i_size + PAGE_SIZE - 1) >>
-			       PAGE_SHIFT;
+	return (unsigned long)(((u64)inode->i_size + PAGE_SIZE - 1) >>
+			       PAGE_SHIFT);
 }
 
 /**
-- 
2.43.0

