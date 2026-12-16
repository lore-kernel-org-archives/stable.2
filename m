Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797388354;
	b=2JpHO/QjhzMz/xCHyvEtgOSiA+E+0tL9xLSfk+J1AbPr+WAIKoEpK5BDQl3LsIdYnYo4
	 XYRJ5Q6M1S8jqrlPTGGlwT1qCPPAmW432khTY/GNkAHMY1tdt2Fi0mPk5YrwvMYbrky/E
	 DDNl+1wWlrLUYTxaVBfKq0cFkeI4gSCpSfhICp0mo0/oopeV5/38zOIdccTQEoC9gP1tv
	 4yPvitKj8ZRuu0V/M0iiCS3dW0kiGWdD+b8kwDFQA+ViyioknlyRsZlphMeLN0NXWj9V/
	 MASfHJVSk1wLAAPc7LafQMrb+99eNGT6X91Edf0ICsQH6JpiSSw6kmDghV5u984cXvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797388354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=dJ9OZ87SAsidmUrltMlAgs8J6tpvhZUrr5XQsSAsCqg=;
	b=XEpxli5rDR1+Drl0hLynyGi+mlI4YNssjn4ON3V8p8muavbrRseCv3gn0A8FjHY5HDDS
	 orrKDr1MSg7cQgpxEW+PiAkuc2gCNVXQF/HTXwrYQlQHORnSUsI0BfAQwqbWejw+Vr+3a
	 1gD2De+UkHWF4gD4tbkMJEefX7nWAXxYiUQtsqUUYroVdyg3ukhY81MjKxv4/xQqbtmWJ
	 V85kQT9UMxB5M0vYgrDc2ehc0EJod5a1bs6si7oX2cjt5jt6XboxXJJADRZYjZbbYD4td
	 KNTFNSkgKFNizZyIXvvqkdpi/zA3bh7JBHNtp7XqcNk9X/vyeBdPO5gh0YI/s9PEYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHdPycQO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE26606A6A0
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:32:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHdPycQO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3448D1F00936;
	Wed, 16 Dec 2026 02:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797388354;
	bh=dJ9OZ87SAsidmUrltMlAgs8J6tpvhZUrr5XQsSAsCqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eHdPycQOnz6HY4JOEfrCr38N2fO7yez4/LlNehtKOVAaFoXKer26M5nkzFVr0+MMc
	 156Ny5ZEEpR1u2jegUlxg/AgeRMLbMp7Mvh+WUEvrfSV5B0huxevf2LdLJm1wrI8Or
	 V1Usq5vV1hjIYgrtbL/yBYQg49g2eJuU9VE+z+6mxuVTx+z/s2VlCwfm1vIcNgFqij
	 PaA4hZ+8Hn6IHegq1dnYFkvih1SmAgTWoQGro1c6FUlY9Sc8ZupwZI02rbPXQMrwPL
	 5/1FCvArOTB8QeiIEszjQv13IiSpTfVLjBiOrIu65yqqtGjV2tdmoRZ62C14hiH74z
	 pLYaYif+YioJA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Joanne Koong <joannelkoong@gmail.com>,
	"Darrick J. Wong" <djwong@kernel.org>,
	Horst Birthelmer <hbirthelmer@ddn.com>,
	Jingbo Xu <jefflexu@linux.alibaba.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/3] fuse: use offset_in_page() for page offset calculations
Date: Tue, 15 Dec 2026 21:32:30 -0500
Message-ID: <20261216023219.1563453-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121546-nutshell-bagginess-f09f@gregkh>
References: <2026121546-nutshell-bagginess-f09f@gregkh>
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
index 8981bbcf2500a..3629f288a1f42 100644
--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -57,7 +57,7 @@ static void fuse_add_dirent_to_cache(struct file *file,
 	}
 	version = fi->rdc.version;
 	size = fi->rdc.size;
-	offset = size & ~PAGE_MASK;
+	offset = offset_in_page(size);
 	index = size >> PAGE_SHIFT;
 	/* Dirent doesn't fit in current page?  Jump to next page. */
 	if (offset + reclen > PAGE_SIZE) {
@@ -454,7 +454,7 @@ static enum fuse_parse_result fuse_parse_cache(struct fuse_file *ff,
 					       void *addr, unsigned int size,
 					       struct dir_context *ctx)
 {
-	unsigned int offset = ff->readdir.cache_off & ~PAGE_MASK;
+	unsigned int offset = offset_in_page(ff->readdir.cache_off);
 	enum fuse_parse_result res = FOUND_NONE;
 
 	WARN_ON(offset >= size);
@@ -580,13 +580,13 @@ static int fuse_readdir_cached(struct file *file, struct dir_context *ctx)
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

