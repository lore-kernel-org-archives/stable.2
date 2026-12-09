Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782206;
	b=ZUdQldJNK7EOgEUb10pWLhNIh0Bl/5xB1W04PbiWxDhiuzWblAh6odn6iRTuQQAhlAzL
	 ZIeXmLMjYPkRcNDcrQ8RdiUGQO4wlCMZHSBslY8t0GTFUHJMdzdoi3l3R57Nn61DDfJVy
	 SplmjjTiAWlR0pH7F10KeLrBOFjNsCtjmOm0xc8fqckJUKbydfU5bdBVUZkAg0tPHsSuX
	 gwP2J1wJMjPt4HkSLIwB9Khvr7rFRP3s/Sq9HmzNIEAQAqckQdkbdr4te7bgSKANE912L
	 MFldV5AJQTzPZUNqzZRpJwql5gs9NLsY4MjZWE4Luij4O21EDuamSgieq7gFJ3kC4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782206;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
	b=Oak7zLAJ5VNZKIvQUiKX4lDwwNZn5kLMbNwFRNcVicD8qVwGd21xMiduoIrb81sqlyHA
	 H7H2EicTSIpMeC+eqjOnpSv1EN6vm5XIfJgoloOiYTzC74co9fxrGd8i0BdrHAH2ZGJHM
	 qotKdAbn9C/LYBdgHH38ytF46ufT69pyzR82KuTDGjsJQY5C3tsep0e839cUbH5Mozh+3
	 2lA/zpGEmthiiAw0fIXtxiDaH0QHQfdIz5naMzlGZvFoK03C/FG6Goef+AbUGrYj8F/Kv
	 YS0ozW93qiGpQk2iG37hdzq4moIxGIiK6sJvv+dkqTBjl+YNMm6y6AwKT0I44PkipoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hng9KLQj;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5572606A320
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5572606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hng9KLQj
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso352336b3a.2
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782205; x=1797387005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
        b=hng9KLQjCfEW68BowrRHb04V9EJwknEmtO9rHxL7zgCrPYGJOhvbtC3EHNrYIE7xP0
         s7HO2UNgZYmOWyECjeGNfDFwiHv6JUyxLUWY3aCVVUq7LQtR/HevjbjpNGtBe0G3NsFG
         D/eFjK/w+Sjtb836HdD+dUMiMYAFg4tGPeQkenmtTmB+DsKrW0SzmQs2X61fJszos59L
         DeFEVdjtHT1ZZxazhTxXJSjuKGl3pRjB9fxbb4l2nobAjYI0kx0JOrL3P1zHPq1zjX68
         jDF8y7NtLNgLH/zzSSf+fa3bBU+Y8yAc8QXLfBO7qUPD/vQzX97SkpC2GMze97S706CI
         QNIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782205; x=1797387005;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/y9FHPBgG4tS4P5XauVVU/+y6ktAvyJ9xzxNk+ZBS4=;
        b=CO5vvJ4HrPE+ongKQkZs3TXS9UtzJFdnBWUx85NAD/NGUIeCmsq0FS99iI/lM03SzX
         g+8qZqDy8sMH4l558JAJrEi94eVUnah2YWsnzidfwFAJuEXTJHo9O4z+EnXOc8EEUo4a
         bkpj63djuy5YmHvTG16K0Yb4by6ZOzX+Gk7YmoBWyAoDmk8aPGiW7NTPN8qdukYdcIzn
         kqjowMmE62/xvWJJRV0A7NUnKx4/IlRLY7dNWtjL1/NjmbGDI9UN3/d9bG2E7sNlzjVw
         PwxZ08v97gWqkwZIJWf42uqswDnZyInj7JAQPikIiiIkSvxqhKQuQhtF2rsZ9YHhIB5v
         Dnxw==
X-Forwarded-Encrypted: i=1; AL+hErHacuvBicj72mENgUoo4gP4sg7HFra1ooIO6OpPu7jKThjhAo8oBFxB8LxNWxizb83v/ug0M/Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpoj9xxV4eFkx8aQuHsKtMBwrj3ol0/1cpQoZmiUS4fXwUto2m
	OYAqE5rQYc95bF1NilwBkjy3+eeOF4FGXpK4M6TqgutC6zWlK70+P7eg
X-Gm-Gg: AZFdTZeRJ7YwRyZzM/BcypJ7S1nzC7FvTct5I9gtlTb+u1DHj9qHdbeG9wBdvFnQ7tx
	OaDdTdkVO7NKG00J83l0beQqAVVTNYpoxPToVXNREoXgBRXi/Ooe5rk8TYat6GGBWNXdLmDnOX0
	ZbrRAAn4j5QUwH7sDePu18XSJVVgNbZq3zw31cW+fhbxFr/Zi/Db4lN8NN9gI6vHaK+gxeXSMME
	mimOITmmnhXc5hr69/m59HIQ5x70eKeXy6OoXvEgHiMnoxkKWd+H6xHr2002dVqsa3EwWdDir6K
	THTFgf2s+hAy2SFwNetMc5jbYwqrmuzCSbw0GxL2IjEgPdzcJt1yjnUtQu0nzLkO3HI3e//LOHy
	/nSlvQwmAqa71Kow7A9XoGAb4288Bhfe5onan0/fHnzrdsdpDhn+0adJUG0TmAVhrNVp0CZ7g8A
	rnodsrzmC5W0W3hcZXyyVLvaJbjo7aW81wZlKkAvgjYRqt5CIWcFXUIhVg4xbVVU4rAi107pTXz
	aFaZ4fFac06kBva28/FhLzf7qN+GqqDek52dhpYaKONEDRIakVASjuGOHXVMVZPkgXL3io/k+Mu
	DDbPMe3H4nysD/Z+XsHkw5YHHIGi9Vk8cT2FOn/iS3BObg==
X-Received: by 2002:a17:90a:dfc8:b0:3ac:7556:8ee6 with SMTP id 98e67ed59e1d1-3b86f3cc614mr1585484a91.16.1796782205106;
        Tue, 08 Dec 2026 18:10:05 -0800 (PST)
Received: from osman.mioffice.cn ([43.224.245.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fea19d4bsm656760b3a.17.2026.12.08.18.10.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:10:04 -0800 (PST)
From: Zhan Xusheng <zhanxusheng1024@gmail.com>
To: jaegeuk@kernel.org,
	chao@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	zhanxusheng@xiaomi.com,
	Guikun Yang <yangguikun19@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] f2fs: don't WARN on a dentry of a missing inode in roll-forward recovery
Date: Wed,  9 Dec 2026 10:09:59 +0800
Message-ID: <20261209020959.752505-1-zhanxusheng1024@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

When roll-forward recovery puts back the name of an fsynced inode,
recover_dentry() looks the name up in the parent directory and, if
another inode has it, loads that inode to unlink it.  If that inode
fails to load, for example because its NAT entry is missing on a
corrupted image, the WARN_ON(1) fires at mount, which panics a machine
booted with panic_on_warn.  The error is already returned and recovery
fails.

To reproduce, create a file, sync, remove it, create and fsync another
file with the same name, crash, and clear the block address of the old
inode in the NAT journal of the checkpoint pack.  The next mount gives:

  WARNING: fs/f2fs/recovery.c:231 at f2fs_recover_fsync_data

Print a warning instead.

Reported-by: Guikun Yang <yangguikun19@qq.com>
Closes: https://lore.kernel.org/all/tencent_BB8EEFED1178A776D3B5A8151FED28F55407@qq.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
---
Tested on f2fs/dev-test c1253b638859 with CONFIG_F2FS_CHECK_FS and
KASAN.
With the block address of the old inode (ino 4) cleared in the NAT
journal:

  unfixed  WARNING at recovery.c:231, recovery fails with -EEXIST
  fixed    "recover_dentry: name of ino 5 is taken by ino 4, which fails
           to load, err = -2", recovery fails with -EEXIST

In both cases the mount is then retried without roll-forward and
succeeds.  f2fs_fill_super() already sets SBI_NEED_FSCK when recovery
fails, so the patch does not set it.  The unmodified image recovers the
same way with and without the patch.

 fs/f2fs/recovery.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/recovery.c b/fs/f2fs/recovery.c
index 5205d8f29aa7..122bce473aae 100644
--- a/fs/f2fs/recovery.c
+++ b/fs/f2fs/recovery.c
@@ -228,8 +228,10 @@ static int recover_dentry(struct inode *inode, struct f2fs_cached_block *entry,
 	if (de) {
 		einode = f2fs_iget_retry(inode->i_sb, le32_to_cpu(de->ino));
 		if (IS_ERR(einode)) {
-			WARN_ON(1);
 			err = PTR_ERR(einode);
+			f2fs_warn(F2FS_I_SB(inode),
+				  "%s: name of ino %llu is taken by ino %u, which fails to load, err = %d",
+				  __func__, inode->i_ino, le32_to_cpu(de->ino), err);
 			if (err == -ENOENT)
 				err = -EEXIST;
 			goto out_put;

base-commit: c1253b6388597d9e1ce05c284cd91e932f571af6
-- 
2.43.0

