Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348563;
	b=EX+knZMzAJC1uWlI2oVxsHiWZaL5c9518oXFuZuQiYdVNW0sq8Qev8ku3BZng8bW2bab
	 5uRiv09MztMtmdsOqY/X3W+FuPPVR4OaBeGRTEbsRfJsnHrDMwlx+wRSeWvlOasowXLQV
	 EGC0V9qP8nd89qV/6bYYTrtcFjBgcoLKWloTjnKW9QJOWrOSkjK1AGvidyCuOh+X58+U4
	 S2hOst59rAjcM+RnqcEs09FLiFtHPc9g05LGyVuCNcxSgDKLwTO6tH9PaPtpPF/jeUNvP
	 0tD4Acw5KaoFYC09Aybt32/+vXErno2LxfjeRJH/gK+lTh++LJaZ88S51Hzo406OY2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348563;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=UJDurqET5dPJeg32g6xadQnK0OqAkU03Qx5FY5AeXd8=;
	b=YeLQDDeVRk7+Us6wOTGYhplS7TIytz4k6uoezzdmB9Abd0QpjgHzl1M6bMU64rkNuQOF
	 ZJe7RzaYzUgjwIC1DeZTZvE7SpmgsMsQiPTY7qe4KfA7pDvLUl0IHS82vu3Z/oR/0fxmJ
	 WE8UHKJAsx1q53YQP2DX5xbycOawjpMrvYotCNpKEr21iKZ5krpIZ5UNbtP9U2VEZOEzc
	 f0yRRUI5spWRSBcw/g0/6UrYJKyTInz6IRo7VL+SJsRj8oK3A/W/dlpDT9/EDhExa5aqx
	 BOsX9Gf+cRBMLIsb6q2Zwfh8//25VfYjQbG8GgJWQREH+dZxViG2WJiWebYYFeuEfcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQI8bmTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49C90606A32F
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:29:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jQI8bmTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 471881F01569;
	Tue, 15 Dec 2026 15:29:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348563;
	bh=UJDurqET5dPJeg32g6xadQnK0OqAkU03Qx5FY5AeXd8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jQI8bmTP67iHkLSD1PZUuCdB+RXSk/SrzJik3gp1u0tOeEU9A2SHWUmb0qsAFzUB8
	 02u76iyo7J4mdi89lQEqufC9Z4Z7IkPT4WkgCUyMjObrJ3JkKsAqb9lUBHjYXfTzI9
	 V/RMF3uri4e4SHwekV6CrJANq3r31Z5YRU2jm5MaOJw8g5+W7+G3DvPG5GJfxob5VF
	 9/Cet+UTkpHCqxUXyHZdFmg4nQGwYkAVOyGWQPL1cvo9v48AoiVQQsN56l7UoSOnJU
	 kW4YUnkv3u5I4K/UlfkbOIhpH0BvvhnSiWiiyDBVPtm7/ADdz5mZ8vx6Ah0ykxdlh7
	 4FmKBoSf2xXXw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	stable@kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] ext4: return -EINVAL on hole in ext4_convert_unwritten_extents_atomic()
Date: Tue, 15 Dec 2026 10:29:21 -0500
Message-ID: <20261215152854.3742477-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121513-banshee-crux-7cc6@gregkh>
References: <2026121513-banshee-crux-7cc6@gregkh>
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

From: Ojaswin Mujoo <ojaswin@linux.ibm.com>

[ Upstream commit 43fd15ef7deb3fb6dbf749112c80046e3c1926fc ]

We should ideally never encounter a hole during the endio conversion as
that indicates something is wrong with our extent handling. Still if we do
find a hole at atomic write endio, ext4_map_blocks() returns 0 which would
be returned back to callers by ext4_convert_unwritten_extents_atomic().
This can be wrongly interpreted as a success. Fix this by bailing out with
-EINVAL instead.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261023-ext4-atomic-endio-fix-b4-v1-1-f91feb0b9613@linux.ibm.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
[ sashal: Changed %llu to %lu to match the unsigned long type of inode->i_ino. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/extents.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 3d08489438978..650aaff397643 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4974,6 +4974,14 @@ int ext4_convert_unwritten_extents_atomic(handle_t *handle, struct inode *inode,
 		map.m_lblk += ret;
 		map.m_len = (max_blocks -= ret);
 		ret = ext4_map_blocks(handle, inode, &map, flags);
+		if (ret == 0) {
+			ext4_msg(inode->i_sb, KERN_ERR,
+				 "inode #%lu: block %u: len %u: "
+				 "hole found while converting extents for atomic write",
+				 inode->i_ino, map.m_lblk, map.m_len);
+			ret = -EINVAL;
+			break;
+		}
 		if (ret != max_blocks)
 			ext4_msg(inode->i_sb, KERN_INFO,
 				     "inode #%lu: block %u: len %u: "
-- 
2.53.0

