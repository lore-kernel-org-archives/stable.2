Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346256;
	b=av3RdfYI/p1tEihcM9Ih9agauxU04vmU8LWaNB5X7I7X8JgvAn4mHRoFbJ81yei7PCIZ
	 9L/geocakTQjtTQzHsuk4B+RGUXFDXYUs5GccPGTLYoSFNo1pQUcsoPJTOBDTJ+ovd7YF
	 M/xJSOs5HGWAMW8eTp/izOz17tOW8xKUBEeQ2raFrt1NJjqk02URJm4vhvbNBygYNzl/V
	 74ypoawr7YlOgIv1ppROOHhjviy+Zhr44ynAzAKNxjVIa1eFFYjKoNSDsZgyYTiZAAQFX
	 j+SKuG/E4jMkiXEZpe4s5xsAmlwZL56MC+LnGKico4LV8vkL0nuhRwoE5gusB8aT5Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346256;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ozUkdEFVAnMfKjnPbIcJLAw9Po0lm+xrKCj3ZF+sU6k=;
	b=tmSsewY0/1dn/yr5B4WxiJA1MDT57VXVl6f+ZopH6GVl9Y/mKi5ppsT5F9gptAQcDVgf
	 TdYGG07Mkj8AqRpLf7cin1BW0z8yCkh7jdmNCw2Y56wprxbfMURkIcGKnmJaJ/sGFb5tw
	 x/qI34+z+wUVnVwb/O5JVI6KuDVvKGUxyEiHc3q+1E/DXm7IwyKEqdO3uHlXIAs1Rzsxv
	 CKnOKI+mp88TegOlhMhlFXrtLpodg/F3deSqz38z8Mm5aUr6uSmTMnn3mZeg86wLHlD1D
	 8dVLamsqm02YZsNtDW0jnd9/+sMW1mUrEHlACKgTMSkXC+Gog/XuBVApx4LxliYN+Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFwQHX0o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D526E606A31F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 14:50:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFwQHX0o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3B8D1F00936;
	Tue, 15 Dec 2026 14:50:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797346256;
	bh=ozUkdEFVAnMfKjnPbIcJLAw9Po0lm+xrKCj3ZF+sU6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KFwQHX0oGPGuu+nAG1eGU6qIVk4gdxuQODSm0cJLPVv26utm4xw/Aic2WlHEheWFu
	 C/rhRDY6mnFlq5oMk8eWaqEbqe4+mdXvHcNZl55SqPbtWaHxHPjRley7TQR7xxR4Eq
	 P6F077tsyd6eTQeABm8ZgklS0xhBUbuQHDl+DWrRU3Cz1CBJ/F8gNZtF3bsp9bpMiA
	 j3s4k7yS6Tx5hzjcZUQUqo2hj6nWbckxAlaA7nUIARmYftCipqzJcvORP7IyLvUZIY
	 hBOaICj1Okz76UIbfMpqWAFhI6/HYPLLlsGvXpQ0SLrC4TSBED9AkshqI4SrYBeg6z
	 Ma86akPdu0Kpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Daejun Park <daejun7.park@samsung.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] ext4: don't cache unzeroed blocks as written after a failed zeroout
Date: Tue, 15 Dec 2026 09:50:54 -0500
Message-ID: <20261215145013.3239669-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121520-guy-doubling-046f@gregkh>
References: <2026121520-guy-doubling-046f@gregkh>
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

From: Daejun Park <daejun7.park@samsung.com>

[ Upstream commit 79906e00636e7e7831489e9c6a53dad1ec7a3399 ]

ext4_ext_convert_to_initialized() may zero out the blocks before and
after the range being written and convert them to written together with
it, instead of splitting them off the unwritten extent. If
ext4_ext_zeroout() fails for one side, it falls back to splitting the
extent, so the blocks on that side stay unwritten in the extent tree.
But zero_ex1 or zero_ex2 keeps its length, and ext4_zeroout_es() still
inserts those blocks into the extent status tree as written.

Until that entry goes away, a read of those blocks returns whatever was
on the disk before the extent was allocated. A write to them is mapped
from the cache and goes in place without converting the extent, so its
data would read back as zeroes once the entry is dropped. To reproduce
on 4 KiB blocks with -o nodelalloc: fallocate 32 KiB, map the last seven
blocks of that extent to dm-error, write the first block, restore the
mapping and read the second block. It returns the old disk contents
instead of zeroes.

Clear the length of an extent that could not be zeroed out, so that
ext4_zeroout_es() skips it, as the comment at the out label intends.

Fixes: 308c57ccf431 ("ext4: if zeroout fails fall back to splitting the extent node")
Cc: stable@vger.kernel.org
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Daejun Park <daejun7.park@samsung.com>
Reviewed-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Link: https://patch.msgid.link/20261008-ext4-fc-zeroout-v2-1-55cab1e24fa3@samsung.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
[ sashal: adjusted patch context to keep allocated as a local integer instead of a pointer ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index ef031c90d6160..98d62546c0424 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3644,8 +3644,10 @@ static int ext4_ext_convert_to_initialized(handle_t *handle,
 				ext4_ext_pblock(ex) + split_map.m_lblk +
 				split_map.m_len - ee_block);
 			err = ext4_ext_zeroout(inode, &zero_ex1);
-			if (err)
+			if (err) {
+				zero_ex1.ee_len = 0;
 				goto fallback;
+			}
 			split_map.m_len = allocated;
 		}
 		if (split_map.m_lblk - ee_block + split_map.m_len <
@@ -3658,8 +3660,10 @@ static int ext4_ext_convert_to_initialized(handle_t *handle,
 				ext4_ext_store_pblock(&zero_ex2,
 						      ext4_ext_pblock(ex));
 				err = ext4_ext_zeroout(inode, &zero_ex2);
-				if (err)
+				if (err) {
+					zero_ex2.ee_len = 0;
 					goto fallback;
+				}
 			}
 
 			split_map.m_len += split_map.m_lblk - ee_block;
-- 
2.53.0

