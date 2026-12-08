Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796720301;
	b=kK9a5W92+pI4nJSkC/hcbVlHgFFyRZyv8srKmzb3qXc5vfZPB+kvLUyBpava8jv+9OPP
	 ojNwIxXKQOg4vZjiZVzUTF0yetHIrDdp3BdmDATt2nwsq+wH3G5rwkf2ZldCvBKwQ5CtB
	 s1bFL+wJ2CMRVvlTN0CAdwzbN2Z8yNp1Q5T9fcOoCzu2aeoVM4Kv0tvqi1YYAZ70HreVA
	 NY10Jtu2JZBVMk3EX/zsYYI0woANsPlA3gY3/z7LP1dWO5PWBUzoOLzkSVNIJn2vuBH0o
	 pTiJ25O+pB37zgTaDJOjdIHRGdOuE9t+eVPzHbLpI7uEzL21Qed6qiy7CVqyQxBMY1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796720301;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=66Vejo86ck39J7ve9uXdcKoorSAwHwLxvuCNV+kllKk=;
	b=BqcgNbeXo+KJxnZWYXufObBWYX5QQVVKziNK37cbu1bh55GxKWMLq2pwIOp4f8e8R3L/
	 h2/ONzcKAqD6NreGHa1j3IFmDbxefSKj7LbGrEaLAp5Zy6yohLH06nVqb4voIGVb/3Xln
	 9gyqcMFp9YpGsdclG1OPTn9KoZTiiMhc0bk+0ZkdBmIyR2RB/iTKMUtXkHnRo3wYE3W0C
	 2QaW+cbu1izxRH/fyX9jHJswqPNjIHwDA7C6w62lG2mDmym82Deb7bk1gclu9UZ92gAFl
	 uQ8Iyh4yGxfF+8RjRq7qQyQkVKXp4100Wwl45Vtw8Wb5bM9CO8yqjrhcWImzM/roLGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nejJ6h8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC0EB606A31D;
	Tue,  8 Dec 2026 08:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nejJ6h8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9532A1F00A11;
	Tue,  8 Dec 2026 08:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796720301;
	bh=66Vejo86ck39J7ve9uXdcKoorSAwHwLxvuCNV+kllKk=;
	h=From:To:Cc:Subject:Date;
	b=nejJ6h8goZoHVAN6V0K0BYIayQSXd5nfNkiJbtLJCQBKX/E3OhloyCwJVOTxa1uLw
	 0eQQTwWZadVMss5dhGaGEuUKeqYdexnRoGgjlULN2FVTfeg1JUtdYOInAR0J0BdnkH
	 HViXpknZNKzTmRjtFls2ab0f2mrXDM3amUNQwkXe46h7qFQe6iZUeN7SUu9j4D5HTp
	 i82xXHfsQgB75UlqSAYN4YMsgekZ2ZL80NY4aeIc+p3eVSPtVD2rOxPWZDXTSQsq/9
	 Ddn1FPf8K8FDr8E40SPiExfynjH0p96SuhQ2Ym/Jy0OZoVKYKlAakBYgvWt7yqlBY9
	 +maGjkSlavbRA==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/6] f2fs: fix to clear SBI_IS_CLOSE in __f2fs_remount()
Date: Tue,  8 Dec 2026 08:58:15 +0000
Message-ID: <20261208085814.1779213-7-chao@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

From: Chao Yu <chao@kernel.org>

If f2fs_sync_fs() failed during remount ro, we need to clear SBI_IS_CLOSE,
even filesystem has already shut down.

Cc: stable@vger.kernel.org
Fixes: dafb84f092a6 ("f2fs: fix to propagate error from f2fs_sync_fs()")
Signed-off-by: Chao Yu <chao@kernel.org>
---
v2:
- no changes.
 fs/f2fs/super.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index 659b646284b9..c1233800f7ba 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -3032,9 +3032,9 @@ static int __f2fs_remount(struct fs_context *fc, struct super_block *sb)
 		set_sbi_flag(sbi, SBI_IS_DIRTY);
 		set_sbi_flag(sbi, SBI_IS_CLOSE);
 		err = f2fs_sync_fs(sb, 1);
+		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 		if (err)
 			goto restore_wb;
-		clear_sbi_flag(sbi, SBI_IS_CLOSE);
 	}
 
 	/*
-- 
2.49.0

