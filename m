Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253539;
	b=STuRggrIWoMSzr0eBHacBbN2ZWK8qqksT/E5NJC+mqRBpyLMjocpZqqy1MDWyzqI/ZI6
	 z927bkUJFf2eKMMldUi/DKLoby1PxZ/FqCNc1M08HgyAJ/GlFORLZDMeDOcj4Ub9LgnCB
	 HjBU80L0yJHGdVzUKQC7s0Z7huxkic+pdr98Bk426ikYuB3GGkLYqyffcgYwUIIr82xu0
	 e+7f73il9ulOy0Ke/6fQkRrkU/P8WW+xL7n1oj1FwztCjaeAiGuWA6+9GX0WuVePnvTbS
	 ++2JDRA/Ee1E3norHF8V/WTNkE6CAEK+Z5NFoU6b+EpDqaEPX9rg5MSUtZRRo8ekmQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253539;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
	b=1hLBbuB6D0hSJ7LUTtvGZIEUL7NCfO6nCRgx83nJFtuywWwZEKLX9aBHhA3u33y0PF7P
	 Sxe9q/KxIkKt7hqw2dQdQmDk5YtuGGu/UvRX/MIGHZLdOm/6fxFA+2cyBe+ZC70iYewOG
	 CXGxWYk/XCoe8MsX9StFzhm7zcs8MnFEwmOP/Ifs5WGtReIXwDNPgpd4b+kFutOO6NYwx
	 v/qzmGVXYDyNprBCcK2c8uGXjBEhxdKb8mB2zNGSi7xzTruwfPCVhcV4bzHHTUXJ3rizN
	 ascgwYiJZrgdxXvuZnJAka0EZ6JVvkD9J01AkcjkCAW+03R8mkT3m+vbUkaUdQthITQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=R+4cNRfR;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC102606A329
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 13:05:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC102606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=R+4cNRfR
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so21006785e9.2
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 05:05:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797253537; x=1797858337; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
        b=R+4cNRfRi5HbZgtzyL43408pDu9okIxPEKZ18HGrl2hkUSzEdCIP/JRBjsNacV+fr9
         tBG/dp1WTUqocx2ZyXZIrYf1UJECNJtl/0KQHjW/UVxudHI04DOZpwdmyi0Tvn02qdk6
         lpECos6U5tVBRSvMCT+8opQGBY3A90bWBERwDafjQsKDasrPXgrBPtyOs0xthPJVH+XP
         aPQwgHBQHErOsNp0trYlMZCPoGZ9vxNTD+eY3ruufBxrto7u5yIQ4LCP+ChzVYUVjXbp
         s4cOo6fH3y0jjQ/r29t1Bwb1cuV+4O43LLkpgxsSN4IEFAhMc4g7MI5I8Gz0KPsGnnYo
         LWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253537; x=1797858337;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oFbOCM4uV4BLdXXnSdQJ6Fj+R51IPTd66wuah6w+jww=;
        b=UawQqnidperKLnXNnkcJ4I1zQ5a6TlYBHeZXn0KoNSYnlTce2VbG7/s79GAJI63xAs
         RYiT1Rw2/Oys/Gm8tASjhxySLtEIIs7mPV7lLr0tdpbW/exIGXvFrYkuMkJ/KrFpRctf
         RG929y+yNclRaLtSWbsGrgsbQa2r1emnLCBKxNL6nufQELaN8TDyxLRgpcq+4rH4IwXi
         +nyOWxlYJ3htsZoXmnpJHY0AoylECFW9WriKKQCw2nNn4lt/FwRIXFNnCTehOJ1adZG6
         BomU8NDTPEQsoi0YXMTYJ9iPlfMsq6nv6D0YN894dXfMcn9bR6tMVVLKrrpK3m8yTCL2
         ztCQ==
X-Forwarded-Encrypted: i=1; AL+hErH1GHTTWWpoe7K7J90FbRDc7/Br2a11eEoAjEpUk7OmzlqRnLQy/RsL9bRyukxGD5HPJl5ivaE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rkc9lrHOC2hdm9zjYD7n49zylFovk46tL1XQIBK7bIDJeAmDq
	hyR6AWkbU70YnpiGPaFpAOYakOJA4EAH2JFqbcysXBL3So2z9TNPDu/yKJMi4NDf/JY=
X-Gm-Gg: AZFdTZfD7eJJ8RJUcSpW9cMi/EOILrNOY4JIRlIU//Bj4XLWXXjUkYOyppDGYFco+Dq
	cCBpG8ytMnYPI8gxrrCkeqX/5nJbs5xbRPH2eRJX0w3IkSR0uixrq3bcd7lqTmpmNroqKhFRw+B
	h4QOyZ4AjbeS/AaLGi9b5lVNX6xldnsd5hr/cIWtvbc4WUBM6zOgowhRflK9yRU3WXGb2A1jFse
	OGsTHJqlaKOnK9VOg4roJq9obTPfI/k6TmVc9S9wBaLQgC7ei0BzRYzR9H3OdjDeph4Rhm2uL7J
	cIhvuc5PgLAy7KJbIDLrEyssNnJeIxdLcAt2wePO8bCtsVBmgFO/3CqvCJyd91vss7x7z5o9y5o
	O+3ovFrQ4GXAxziqAt8r5Gqxth2qBWerKGxNctR9ow+zJ7Uu4b2FTbXQ9Hd9ULZyoewOH8+5oLh
	D1y/PVCDAzgwY/I+RWbggWMLKwcanrmdH/pXIBp6eJjYXOsbkJzfQDDNLPV6ILsagLHIcwWkERF
	9XbKyhTpdllcQK2NuryLDBEl+OtbAE234NdvDxIBxcjadbaTlHyVCubgdhIpO4Z1aEc2tPVecO+
	5DyAU30MTH8UMBBlsq8D0i7N
X-Received: by 2002:a05:600d:82f1:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc36876038mr112048455e9.5.1797253536968;
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
Received: from fedora ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd819962f1sm74423195e9.4.2026.12.14.05.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:05:36 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 4/8] ext4: retry inline data conversion on -EAGAIN
Date: Mon, 14 Dec 2026 14:05:22 +0100
Message-ID: <20261214130526.1892040-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214130526.1892040-1-petr.vanek@e2b.dev>
References: <20261214130526.1892040-1-petr.vanek@e2b.dev>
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

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.  The previous patch restores
the inline data when mapping block 0 fails, so the retry converts it
again.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
The diff is unchanged from the standalone posting that Jan reviewed;
the changelog gains the sentence about the previous patch.
https://lore.kernel.org/linux-ext4/20261130094048.1869586-1-petr.vanek@e2b.dev/

 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index c94bfebdb877..7a0a18efb753 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -704,7 +704,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 		buf = NULL;
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

