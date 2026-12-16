Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388590;
	b=26TMdIjtchaetsrwCCUabNhTrByugaVAFD2VWaFyThw/bEsuHH8gz7RhMg0k/iCPZBUp
	 x2UJf8O/0oV4hGmCkvQp6biRGHyGwtgEXIJfZzDgKBr3QCwXnNednBpK4aKFg3sS3BoCp
	 E41JYPmk+MmCCdk89G7/73G98q1nZcZAlaaKf7ULRYPs0+un67yPTfT6zkwS+4vqu6s+E
	 NU9wDc6+uEioL3eMVAO5JX7RIeGD6yp1TTfN0kqNEadksp8z33Z/KWwRD5IQE8qTkpLIt
	 u14lH5PGu7BcuukE9zdCxi+qXkUSUp7mwkP20TPB9lxeMkq30k3Edu5ELZxtUOh4VDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tbw3+olPv0NLGHbt9kOitCRNOk3sorMf+QnVXSUpPyM=;
	b=m12vo238MkaYnCXqKO4eC1T/rqP1MTC9wOvHKDdz6VwM/GzpbyIEFq65uyHQMyjo7xZ9
	 eFujUSAfwV8MH+Dpz/13C+/tWfD1QupODXeYfawkfP8NXBce4fCi4ALSWTaScGQCxt2zE
	 YDc9wQ8zLK1ANqS1iuuOY7bFKVyuTNMO9fDMSqGkM7qrC40kcymfp0clxIaEjW5GuYJBx
	 vOHv9e3Bb/mYsi8pGTWgPX5YlHFSSVU/bPP6ovrVWTVYAksSOTeKVPNQV92xr5ij5ohjp
	 JI+HOsIgtHpkBmU2WS5Alc6gc+dOEB5V0Kim6oJE2fWPdNUx1YcY3gxmGbDy+rMVThg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuGnewKY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E773606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:36:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BuGnewKY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED7081F00936;
	Wed, 16 Dec 2026 02:36:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388589;
	bh=tbw3+olPv0NLGHbt9kOitCRNOk3sorMf+QnVXSUpPyM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BuGnewKY+ydg84W8vP/Aty3u07uFtjGB0RFGOVtr8Ecjd3/jxOwBLa501USaMKugq
	 6saFKNU//wG+N6xJQG3XpEVz89aFi5r6IMrHl4sqfv7fljbghICPBWPpQXEIrSw2RD
	 hEX97nq8wXkrV6vx/SwAc2WhlVZZ/eUcHr0VpaSeai8LoH9aabkTrvfQnl2zDT42LR
	 nDZRjPJRX0VswcfDyg4/54LpwNtZprgDnEoGgmuIF413dnHq5J765L0rQndmjHFRXd
	 Mg2bJGtc95J4R8sq8VrwG5kFkiE3nabrG/TbwxETb9bSTygOZ1oVSRhhgOSmJnQT3a
	 KqHXPod5VAJRg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Joanne Koong <joannelkoong@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Horst Birthelmer <hbirthelmer@ddn.com>,
	Jingbo Xu <jefflexu@linux.alibaba.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/3] fuse: use offset_in_page() for page offset calculations
Date: Tue, 15 Dec 2026 21:36:25 -0500
Message-ID: <20261216023620.1599904-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121546-submerge-astound-52b4@gregkh>
References: <2026121546-submerge-astound-52b4@gregkh>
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

From: Joanne Koong <joannelkoong@gmail.com>

[ Upstream commit 8d306cbffc2ee0f3251c81d574aa3451ef21cd5a ]

Replace open-coded (x & ~PAGE_MASK) with offset_in_page().

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Horst Birthelmer <hbirthelmer@ddn.com>
Signed-off-by: Joanne Koong <joannelkoong@gmail.com>
Reviewed-by: Jingbo Xu <jefflexu@linux.alibaba.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Stable-dep-of: 0c3202996b79 ("fuse: fix readdir cache size overflow on 32-bit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fuse/readdir.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/fuse/readdir.c b/fs/fuse/readdir.c
index c936aff4d8eab..902f8fd97e8f3 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -56,7 +56,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	}
 	version = fi->rdc.version;
 	size = fi->rdc.size;
-	offset = size & ~PAGE_MASK;
+	offset = offset_in_page(size);
 	index = size >> PAGE_SHIFT;
 	/* Dirent doesn't fit in current page?  Jump to next page. */
 	if (offset + reclen > PAGE_SIZE) {
@@ -405,7 +405,7 @@ static enum fuse_parse_result fuse_parse_cache(struct fuse_file *ff,
 					       void *addr, unsigned int size,
 					       struct dir_context *ctx)
 {
-	unsigned int offset = ff->readdir.cache_off & ~PAGE_MASK;
+	unsigned int offset = offset_in_page(ff->readdir.cache_off);
 	enum fuse_parse_result res = FOUND_NONE;
 
 	WARN_ON(offset >= size);
@@ -531,13 +531,13 @@ static int fuse_readdir_cached(struct file *file, struct dir_context *ctx)
 	index = ff->readdir.cache_off >> PAGE_SHIFT;
 
 	if (index == (fi->rdc.size >> PAGE_SHIFT))
-		size = fi->rdc.size & ~PAGE_MASK;
+		size = offset_in_page(fi->rdc.size);
 	else
 		size = PAGE_SIZE;
 	spin_unlock(&fi->rdc.lock);
 
 	/* EOF? */
-	if ((ff->readdir.cache_off & ~PAGE_MASK) == size)
+	if (offset_in_page(ff->readdir.cache_off) == size)
 		return 0;
 
 	page = find_get_page_flags(file->f_mapping, index,
-- 
2.53.0

