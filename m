Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347373;
	b=LnSRWv89m1GnCaL0DwScj3U16Brfik22/n6CZ59N8XQIN8380voAy+KgKs0kq10VP0Tf
	 xFtbv6XecgRYT7B97XRmtpw5h//Z6O+zXTjM5wPTs6K7u88scICJK/ohfdSfidrjIXhJ+
	 WOjX+CdvG0OI3aa3+sFBItVlCER33o0TF1fNaZLl6Q4yMw6qMbK7q/ngvq1giXBUV1AQM
	 2nRd7VtzugTnHxlVwtjTeGqR/qA3XUqbO7MW4unRgulZ+83/vmiwFTB7Iae5LHzeOmF7M
	 HS+xGaVbCk55nF+sstu+N4u5ptWC6mYrwRNlzFQXDlXHvIvfOLHHdJKaUJAUffML7Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347373;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=X+E+3RLqVw9LzJ3YWblIHCT8QrWIosx+yRjY5ASIPdM=;
	b=OKVd48YCAQKWTDGX1x+n27+UKluftbrCkP0HmewC1ph1GS79qCdscoj4ijgoSrdw8hUx
	 gb4YMq81R1ymZIZOdiHr3WGz/zROhUkaMK4lvX9t0Zi3/5lisWIhWxt4APWk2YE6JgapS
	 UoNzp/MN5g6Jb+oeoR7uV4uqdMkLDOTm8TXOauoGOpYy7Yq/l4vIx1QXY1KvaVQr0M0d4
	 xwIWU4G7LbuFTe8xlvboGJPXF6WS8NVrWwwsIeE+YVjeviaBUz7SmyWUljANf0Q1HF6g8
	 b7r3KkPEaQ5kh6zLkpkRrx+fyRIWc+v6Ki6zrxZNt5/lzaWFUehPz5c+xpEYnqs0Dbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av8SR1Cx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA91606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:09:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=av8SR1Cx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E11F1F00936;
	Tue, 15 Dec 2026 15:09:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797347373;
	bh=X+E+3RLqVw9LzJ3YWblIHCT8QrWIosx+yRjY5ASIPdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=av8SR1Cxym8AU/Matcbq8RM9TVdP0KHklJiMvgXRGLMrFpP3p75qSys62luEvBOnU
	 YQLGmvEdRCETqQAfc5BVHGUar75t3jSG/lHn5TAAJ17+2KM1Ga/H2dENSN8fzpvGOe
	 u01onNSZeUiqqmkwzEYKC3iBefQIaZh7jbzCRa/V0ogzaGX43mOu4NJtps62oECarP
	 dlCe8RKUkLv66j9U6N8uKT028RQ/IC7+7pveRS/voz5s7mYgcXBdAehTqelSauskt5
	 8+3L41fm6K7LTr52qQD0ju3B3/CmpzLD2VZ7UTwoBCHVEIpDl4fZQvMLgp3Ey9Y3g0
	 rtmr0rD+qg5eQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Baokun Li <libaokun1@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/5] ext4: convert EXT4_FLAGS_* defines to enum
Date: Tue, 15 Dec 2026 10:09:27 -0500
Message-ID: <20261215150909.3507829-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121521-subpar-depose-0eb2@gregkh>
References: <2026121521-subpar-depose-0eb2@gregkh>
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
index 9463fbbfd61a9..c3c517d51c107 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -2234,9 +2234,11 @@ extern int ext4_feature_set_ok(struct super_block *sb, int readonly);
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

