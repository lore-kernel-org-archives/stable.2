Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348031;
	b=ke3TX2Fuc6y6T+6AUQMIK0W+KEPO3RGsKlPgzFFZhtzzNLUc/otipP12b28adEh26pGQ
	 OrbfBujrerkhvE2WCqHCXkHTwOjeQJ+J+tVbV82cM8KVbTKZczXQdOulBgR4q/AcCf3nk
	 cznTbQa5wWIUt8VfXXaIOx2mYHLyaGD24/W60WQytPg44609qC2XYKkO/BP3ligFx85gn
	 w1OO43rXz2TFu7rTL//NOvthUODERZU10YQjHpBQDKSAd4eUAUFjJJHutwQASGD9UCNY/
	 ZeDJ6zFYuakmCj37zvrwiHopcLVHfP63cnaV+NS9bO0VaVuWkTDa+gFGsdDXq3fGIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348031;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=l0o/HUWrmZhcOO4M/cpwCO3VkvizR4vx08BdRTVAm6Q=;
	b=vPYQAtG+5/Lj3fWdIr9XE2lGywxln80T7YrOhOQC+wWawZEToW5FktgppsVKAvnjzJQn
	 GnJGMppd8oW/LdBOGEOCVgUjA0katYB4RkHuxl55/0YWqdJtSqlQFrK8UA3POAqySe4g5
	 tekF8NN2OKOQiL+Ryla7wmmE2Mab8t9/cUFWwElysuAY0bFp1Z5qg3QoYq7XPaHmqtSPv
	 KC5YNtFHkDRw3T8dStiK5LkhDJVrx5QYLyrZomrx4Wum/mkV41QRIQZPMNA8hyaygT8Oi
	 6wAGeH3JYwyv1ZdQJ8AkJwOIDlg6Vc1lAXksDIjoQiMMp1G2tTXKXqHFj+siTJikozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDvFOwd0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ACC8606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:20:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SDvFOwd0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 284B81F00936;
	Tue, 15 Dec 2026 15:20:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348030;
	bh=l0o/HUWrmZhcOO4M/cpwCO3VkvizR4vx08BdRTVAm6Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SDvFOwd0B3erE82p2EojgiwG3Ur96KxKY5C9xwg1DLxAy1jRgFEZ0PB/mKz7NeZTi
	 HXER07WANHGC5lNSV3yuQAnNbQzU+xAwNfRjzsCtHW7sPqeAJwJddFpR9qKlf91zAq
	 foJUUIciJQQvtbO1BXbKryvqZJ6TSE8L7xSphbi/Hnskukhu0wIhzH1yThyh+K3/tf
	 N9JBVjfoNU+gBZmEl6WxDGbMOfyPDWaWoDVjKW3cpMKoP6RnAkURmbtsswLxZV1fG7
	 EVo7LnRyBnzxl1pwfG0bKI/WMpvblR7/YwqQ8YM9lMuIagUhvLtvok5TAXpL3/FnsM
	 oINubvPICrQ9Q==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 4/8] ext4: convert EXT4_FLAGS_* defines to enum
Date: Tue, 15 Dec 2026 10:20:21 -0500
Message-ID: <20261215151850.3570993-4-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215151850.3570993-1-sashal@kernel.org>
References: <2026121522-rumor-showcase-c619@gregkh>
 <20261215151850.3570993-1-sashal@kernel.org>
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

From: Baokun Li <libaokun1@huawei.com>

[ Upstream commit 99708f8a9d30081a71638d6f4e216350a4340cc3 ]

Do away with the defines and use an enum as it's cleaner.

Signed-off-by: Baokun Li <libaokun1@huawei.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20250122114130.229709-2-libaokun@huaweicloud.com
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Stable-dep-of: 2cfcd9fa8734 ("ext4: return an error when a journal block is not mapped")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/ext4/ext4.h | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index 2b79e5a012d45..be66ee27f445d 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2240,9 +2240,11 @@ extern int ext4_feature_set_ok(struct super_block *sb, int readonly);
 /*
  * Superblock flags
  */
-#define EXT4_FLAGS_RESIZING	0
-#define EXT4_FLAGS_SHUTDOWN	1
-#define EXT4_FLAGS_BDEV_IS_DAX	2
+enum {
+	EXT4_FLAGS_RESIZING,	/* Avoid superblock update and resize race */
+	EXT4_FLAGS_SHUTDOWN,	/* Prevent access to the file system */
+	EXT4_FLAGS_BDEV_IS_DAX,	/* Current block device support DAX */
+};
 
 static inline int ext4_forced_shutdown(struct super_block *sb)
 {
-- 
2.53.0

