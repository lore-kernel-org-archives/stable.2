Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346468;
	b=A39QL8MZXGnetXHyAYK2TO/XE3hy2dcDO1Fbxv0C78Ca34Yw+gOUOi2xvqs0S36sjqI7
	 mGy8Lru2dvikfBqmCrDoAMUSXZIgVfjZIkd4qsTsvOj30xGMjS7sBD6VjPW+9KRsUgjKO
	 yFNXyCtBaRHTTv1osrGV9xcxHO5tUlAZa/jsw4TFRHIL6S7K3V1mjRmPYF/f68ZtIF0wF
	 zAADPVwaB+cyAz32SSsIrvNhlPXP446HtZ132QhVnjR3Tmfnx4sFmooITby6cJuXA4rKP
	 Suqd0nNY82+p00bUcZOD1KiZD6sXh/lTeNWkNCvHFpzgDdjr50wBVIwJ0FGbygBlqXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IlOVdgQM4LvR9y4Pkdz3AA+W8YzCTMsDjQETRBA9Nps=;
	b=oXI4tVgOsDL02Sh4fsIWY7KKa7EqviLKcnXngp3B1p+dYg/Fw4c1VQ4RLjaCoCwVhnwB
	 R8o8f7M0BMbccY5pCK5HC1lNVcpj00Dk6ClHcuXSZDFNnnooxMDchk8gACJVn6eCFNx1X
	 auihanC+dwbfJc+t35kjCqc0ki14B3QZoBZuWsELRo8hD+NjoVWtcegWX5OAcGZGEHVZ+
	 52dCOFIr/EeADDq8hwybtLTJ7QgpY9i/T9z+P4VxVbOYZDcux9ZboST86M8oo4u8lZtow
	 M4yncYnIoxlNtzPnfesNA4P18UUfnKu6fYNweB2nt7yLHnCs+AH7nyg7n8S6A+ssrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrPZZysd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5420D606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:54:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZrPZZysd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4443E1F00936;
	Tue, 15 Dec 2026 14:54:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346468;
	bh=IlOVdgQM4LvR9y4Pkdz3AA+W8YzCTMsDjQETRBA9Nps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZrPZZysdQbY2V+GzDzxXSFaBlLNu6o3aI2Ivy90IgnhUxlrbj7jjqMs9CIBsnqiyR
	 AQQw8/Y85af0I+pNyjY4OTaq8XMP1gYBvvz6LBl3IXrWCFm1apXxhBX7a1cGkTRq2r
	 89XJSweR6Mjl8XmbGCoGr4TiD0nF2M0SunHmYVmdBkuY6sBwkczv52ImlCjLIQvB1a
	 ssJ4ZnwmS120LT6Q7JIh4hj5HUWhIJBDH3FfV6LkhUvt0w1pcsGbCpVlZzuQzqOQ5P
	 LW0GiPDiEwmGiO5mHFQqjSfdBFeMwwzuQGWUgsKGM6qxWJYYsWeZVw/TK4rLYeAESk
	 f69YLN1FHBYHA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhang Yi <yi.zhang@huawei.com>,
	syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>,
	Jan Kara <jack@suse.cz>,
	syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 6/6] ext4: fix extent status cache clearing when truncating inline data
Date: Tue, 15 Dec 2026 09:54:21 -0500
Message-ID: <20261215145324.3238736-6-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215145324.3238736-1-sashal@kernel.org>
References: <2026121535-unstirred-putdown-7da8@gregkh>
 <20261215145324.3238736-1-sashal@kernel.org>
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

From: Zhang Yi <yi.zhang@huawei.com>

[ Upstream commit d5fd7d0564d800d42302c6750b74b78f655fe81d ]

ext4_inline_data_truncate() clears the whole extent status tree of the
inode when it truncates the inline data, with

	ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);

It does that when the inode still carries inline data while the
EXT4_STATE_MAY_INLINE_DATA state bit is already cleared.  This is the
case once an inline-to-extent conversion has been initiated, which is
triggered by a delalloc buffered write larger than the inline space in
ext4_da_convert_inline_data_to_extent().

The clear is meant to drop stale extent status entries of such an inode
to prevent stale extents and stale reserved space after the conversion,
but the range is too wide.  It also drops the entries of the blocks
below the new end of file, that is the blocks that stay in the file.

When writeback of these blocks starts later, the lookup of such a block
misses the extent status tree, falls back to the extent tree and caches
a hole entry for it.  Those blocks then have dirty, mapped and delayed
buffers together with a hole extent status entry.  This is an
unexpected inconsistency.

This problem has been hidden so far because we allocate blocks and new
extents for them during writeback.  But once '244392197bb9 ("ext4: skip
block allocation for holes in the data submission path")' is merged
during the iomap conversion, the writeback behavior will be normalized,
and it will no longer allocate blocks for holes, thus exposing this
problem.

Therefore, restrict the range to the blocks that are actually truncated
away, and pass EXT_MAX_BLOCKS minus lblk as the length.

Reported-by: syzbot ci <syzbot+ci46f64f7b6a2a188e@syzkaller.appspotmail.com>
Closes: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Fixes: 0add491df4e5 ("ext4: remove extent cache entries when truncating inline data")
Signed-off-by: Zhang Yi <yi.zhang@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reported-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Tested-by: syzbot+97fbc97fdd4e4fa2ed3a@syzkaller.appspotmail.com
Link: https://lore.kernel.org/linux-ext4/20261009103033.2920530-9-yi.zhang@huaweicloud.com/
Link: https://lore.kernel.org/linux-ext4/6ac92a4c.70ed5d86.2ac85.0072.GAE@google.com/
Link: https://patch.msgid.link/20261030021338.1768292-3-yi.zhang@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/inline.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 98edd179e358a..397d9e50aad43 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -2009,8 +2009,12 @@ int ext4_inline_data_truncate(struct inode *inode, int *has_inline)
 		 * the extent status cache must be cleared to avoid leaving
 		 * behind stale delayed allocated extent entries
 		 */
-		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA))
-			ext4_es_remove_extent(inode, 0, EXT_MAX_BLOCKS);
+		if (!ext4_test_inode_state(inode, EXT4_STATE_MAY_INLINE_DATA)) {
+			ext4_lblk_t lblk = EXT4_B_TO_LBLK(inode, i_size);
+
+			ext4_es_remove_extent(inode, lblk,
+					      EXT_MAX_BLOCKS - lblk);
+		}
 
 		/* Clear the content in the xattr space. */
 		if (inline_size > EXT4_MIN_INLINE_DATA_SIZE) {
-- 
2.53.0

