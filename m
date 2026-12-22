Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928155;
	b=dNGQ+xVXRemeJxU8+4QvvkpcVR5I9zoJ+v5ftvUrmNBBv+R4Xp5+XPQrMfcOJVAYV5p7
	 UMWSa2ySBJg41BXIYhk48GsdOcMjOdjLiqV0oGg+zLiPNuKuR8dhQqk8rcXwsDLCIX4rh
	 nb0NW9BRN4U1irfla/5LKbhNG3yoHxHsQQi/AsBf2ynVZuVp+qBCFwJ5oPCs6v6iy0x1T
	 4244OLzzrRDKCFdBcr6c+NUpgRCHUQgEcGZqR7aIIdKhWUsVmDWVFfkOVpWPbYC7GWFOv
	 QiAEKYxhxlJE6OIsAjS7PDeji3vi4SCmbjUlmzlutDD79rRC7gN00xWh/RuV1jYkXVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
	b=5hhQsw6lJBHEP0qcJcCzDK0FXG5bfbIowBiPioKHvU/xDDVt8JirYeGhiWDjnBNHYNnk
	 Iq13DvZnRxy/fmyQuV2YUoyIq/e7vDU1NLVmyvBtD/bCuPXaALK4M2/cfbG2oKGeGo1bN
	 gbVVz6YOwSS8D0FRPd6yst4WGmwErYactDO6AGDQFoFviWUNKwKMkeNUUSSsBLcBBJ5KR
	 pB7o/dFlzhO31T91E/3dKVrh66FKAKCagqbasw/SzW9cAZh8pcdNrTsIFk9P+owIx4Jpq
	 qjqGTvx1Thv44nP++vypuImTeWx7OCt77AN09kA1QxPnEq3Nxm0MF61HfYKiAL5PLEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jWBNWck5;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB67F606A33C
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 08:29:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB67F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=jWBNWck5
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso4022545e9.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 00:29:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928153; x=1798532953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
        b=jWBNWck5lDxWkazZLAwQPkMMBb4bYOPBZjHRstik/Aqyp2GQadRWL5ayWPC0mTVOV6
         qRigY8JXPgO6veFXoetnqbvkN5xfiCoG+d5x4niCoKuXnQPnX20nu7kYEG0F4g9mw0g9
         d6KDmraJou5/apxMK5/gW7yKFTMKjQuGJSU8XWCzdemS3+dQxsQ1m16wIr7Wi/Gn2M33
         Mp4vmdkkmlJ79c1dvnlKTiW7wfTEz9eFkJHsjMSySTF7REpYCIXCdb0hE3MnxJ4KuXK9
         3vuvSZVnhgMAsFT/1B0rE+L+j6s1dtDDWhzB7SggWG2CCcgjRZVdNi/Q7EIa3I8CApK/
         i0FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928153; x=1798532953;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yFKwupqD+uhC10FyQOcYT2Zewuw9FNL8a6JMC6KwHtE=;
        b=wn2mTNdNPqm9kgXjbSw/iDDEhYgUEOuiRGWPJ1SzngJeQ3R3KpkOFxAOtjhkU4Cuzt
         bW6xTR7sHbx/66NGSt2QuZyfqgLDH+PNQvgU/z4BNgASn5QLrOICvLY5cSL0mg8xs3nO
         Lu/ClZ3Zxcg0H3wi0dTs+OYvHkdYdnODu8QZDITs26eVTuQuKQj//tywOKRH2MyzoG2M
         Ve8NjTbfbPXNthFsyogbt4Yrm5Y/n/9M4ahmLIDEqHbkiuYEfJh7mErlWaE9hpFen8I+
         cpU0Fr2wda0MnQ/F6VQxS/jOgxqiqeubKNtTsqFSPH0VxUhvwyRKCwuCldt3zweKTyEU
         aOoA==
X-Forwarded-Encrypted: i=1; AL+hErF70Jvwjb4oaLWp9vKLS6JusKmKvwZUJHSZ3UKr31uCtPB9uoYLlzB8GxhYQ6P+UyPr/zjGjHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMRfJpIlYPSlA046us9rDFuASeExHFf+OJCPLpqWJuZDkvS3JK
	yxbiEwG9y1maAHG3/jMdSWwoVQdLfE1+YUotbLnsYcR1gKCOh5HW7yt6mIe1CQQUMgQ=
X-Gm-Gg: AZFdTZe16avn9nbYxbAcCou8Gg6KpHyH85L00iuzKck+FfSYOhTdkDVuNORCEEl6+SC
	qS4u3iL43CvcawqUQ3nEK4XKM5K1LUlJ08obSmBkh9jMy9HDKpa0jNaFM8YDSr/hBDmxo353Wq5
	t4fqCfchC/w6jAQq+bB3RH1aYne1NOlwB4gN3K89GGTdlP8Q6nLqa8u817emMcO/Rgs0YS+1mZx
	BwPSvBpARFc4gyZzH+dRkoXGDMClp4G0UwEoAe+cH/vvOKkVI74s2Ghg2wCoxwj5s9U8Ss5dN5W
	kUaWdUXKQj9+WHe031YNBGOI4iCtykZA4AsPPTjhngYe7Vj7Uq13JFoWShNPx6r+NZ/RfvB9dGq
	6qK9zOsIJR0t15GU9EmWWFtQBf3/ugno34zMNPc7Jfem/wYEpJ/peLefl/V22xv2fBJsALgUxU8
	pClFa40QpPxptgfqigGwaWF6gBMLhQa39OpieK9S0rFUpCHy+Q3uVn8p2hgP9LsW9/RTEdmlUsD
	GLD3bJww9J1RdWmuiI1EmOugevjHz+NZ1HzYa3lluWt1SwUb9Y4I8/c418SN/BoyBeFDN/RAzVU
	14+DfH9fKuqY9mr2KFd6somRJVG79+jKYMwbQ0C9EqmxNm7gllXtaLuiMNYf1mJYomlTYw==
X-Received: by 2002:a05:600c:4f12:b0:4bd:ce3f:c53 with SMTP id 5b1f17b1804b1-4bdcf8ebae5mr20317155e9.30.1797928153138;
        Tue, 22 Dec 2026 00:29:13 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:12 -0800 (PST)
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
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 4/8] ext4: retry inline data conversion on -EAGAIN
Date: Tue, 22 Dec 2026 09:28:53 +0100
Message-ID: <20261222082857.734341-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222082857.734341-1-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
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
 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 29ddd1654d07..e722a8add029 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -696,7 +696,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

