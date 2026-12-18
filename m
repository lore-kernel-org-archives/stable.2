Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617407;
	b=zfPr1FyljAWnm0cUUrHRk7Bb5CickCCPPe1bmutmGEHoKlkK9ZIIBR7nJ2hYNJ9XbxYL
	 9tUK/2vcUcPBW1b0p6o4S9SBGIx835ToqT96YuIKDOPP/Gfq5BXwP2klsYQgV14aL5qy+
	 ud2aayZhWSZaT9Fjb5KfJF2Kz0JTI3/BlccVpgFxnqlI9WQyd2r1k1Z1eEVmW6fdnpX4h
	 SJihs5oKwl2ks1GCpyiFgZG8Dh9XooTFb47YzJIdITMM44EIWxawOpjcKnF5JtXQ8W5na
	 /IskT9W/B9UqZWuF/2j6dMD06Cs3BSy9SrBl1FRk8gRG0rnhMqqL9Ei8qSHPIR2wMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
	b=u/Gv6/bcImvOeXEt6Nyadasrp09pd1AlRgpMTzfndBXP6YbNg0plQoOvBgAT/9GwQIbS
	 +QAahSj+mUnpbb3stzG5HIxKDKI3od6CoQTQkIPnJB9SWryc3OXHeVQZ0X8m8YXFLG8lM
	 nIbBhr8PdFpyp8d7rIYHYZ6tAGNsEWe3FfwLqagP//fk9PrgUwFCjq2f+ZvGSG6Swwdkg
	 tpS4+YLTZuh4IIt8q4u+TVrLZTyyzWrCX42xjMt4Ib0DFPV4vZKj2nWCxaeMBX2CzVWzt
	 7QgUGuO+iSbkDm+AfhTJcuKmZEJNfm8MABjcJzjaTWtK7xWPwpdDeat+zg1pC18uAmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21A3606A680
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21A3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FaXzgQ2C
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f22a8515eso179438685a.2
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 10:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797617406; x=1798222206; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=FaXzgQ2CL7Sahd9neDUMgMZW8QDGcLdpKwYM/OnAJtQOdvsLSl4X70nusT2vyG4edW
         urkgvEqB4lS8EzFvqnWMl8jTxwYb4zkZrhc3nJpLeWjVUowY3sFWO7ULNxS19yo5gZUF
         3yOe4EWbABo2Dx5NBQmEWXqEKw1VTIoQNYqkSugGeqVlr2qXwBOO/G3nsDibZmS4Fwa7
         Ml78JP1FQYri4HPUem7UKHfeysai40VMxGYRv/UToOJEixjAfqxpLj0tooi+mTNEL97C
         MrU4xfADJuOYcQtglSSYm8IaiEK4Ct+hnFcMdNgeOWG9czmGZEi5QXXQSGfRf6lXOz48
         4enw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797617406; x=1798222206;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GnnnRg0kD6zxIphxiKX6eHx0VIKNKe9mHQt4afZZcj8=;
        b=NBF2xYCHkkoE+HfYc5MAwk18468sRFX0cQnuC0jMNucA/HAgV+LzUganQhB7dettrp
         WRKCGU9cWf1GMnO3R3bx7bj3pQOwwf6hWz28G2V9kK89X5NFUyQgVdnKTTZZnjBAbo6q
         GxA4ccRvePg1vSp/oqp4D3klPW6PQ4TLINQhwVaN5VM6NDPN4kRICPkEkAAlVM/9crql
         mXdYXZYwLXRcRxlgNko0gAzn2JuCSJHLfLFYc9L3QYDZ8/po/Wx6XXJZx+IczVyV8+TT
         2Mak6sHxmLL3gFq2/gt8T855xt1+4yLoAv8rx9KbzWHSJ+tdFWKTZy/ejns+K25Zv8As
         GcMA==
X-Forwarded-Encrypted: i=1; AL+hErHvVXVS/i2OpK0fzxZqJJ6PDSNHLI4tmyWCsYiZy0tftglpecMDcwUuggznN/C8KZ8TbZvCl9E=@vger.kernel.org
X-Gm-Message-State: AB4q+uEULa58fOhvdHvoueFv+eqChHCWUtoGhYHdsTOr9ozMiZww0dlc
	oQZUxXas8w6Qgb6jys5vUmKcZ2OLv7JL+3LgO/9K0hgZjuIfZJUi8w6i
X-Gm-Gg: AZFdTZdj7SICIj03QMwLBGfx58FEPVNI1+vLk0RjSNLHI2uAOaMG/1gmTGCA2BlEwvr
	YFkcark9nvwoGfotMYqUFzTE6pXVQ8pbE0eeHDHZa9mwEE+6II3VNTezkTTxwiyITdzpCY4Q/Iq
	Mt6GX8PzAa68HCFrdFCmBZ9+eIzmzXY2wlzT6BELpbXWB4r6UET8uAl62qgC0e5e1y1AftJ94cm
	UxmKF07WXKHhafz0+ZZ8IPQLWGlbhC9gU+zBpGw8m8klJwXkf1EqtvisVtm2JaEl7Z7mrVolUEv
	aMZFXTgOuVILDu9NeWIfoox4UnCA204Jf5mhBQOi/KvGmW3l5Q/0q0sWqGM5aAaMhPeklTT2gTJ
	U5HfIdicAjVBbid97nIq6Yu46n07Ba8CyZttGgUzII1iT57NLVxGXP//WQPPAUvHMn3bblaubrG
	uSqbZ3VTYA5vRZxryoMeQLaXQYIq/zvL8wW6g6j4KnCwPhfoIE1s4OdY+Bd2/gK9TclqwQJ97zs
	yRfHPIW5GoFN16XBlBKDWcvIq0Ubcjye9ERa6iMzWgpXINtPsIVMo/GMG0WQY3MOSMjaJi2lXbz
	wRdM4gXudKD5Q0D/JyKcbCeMN6G1x+pFsZI6cd1M+ZKghZzmaDk5TEh9gpjDqkb5uBnrlrYiy3N
	hFeTeGEn+x32nvZCHtbTBYnIM5Q==
X-Received: by 2002:a05:620a:3186:b0:94c:6567:1f8f with SMTP id af79cd13be357-9504b60b435mr624713285a.4.1797617405659;
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm709182285a.41.2026.12.18.10.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 10:10:05 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Jan Kara <jack@suse.cz>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Christian Brauner <brauner@kernel.org>,
	Al Viro <viro@zeniv.linux.org.uk>,
	Matthew Wilcox <willy@infradead.org>
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 5/6] qnx6: fix 32-bit directory page offset arithmetic
Date: Fri, 18 Dec 2026 21:09:45 +0300
Message-ID: <20261218180946.77-6-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218180946.77-1-ndokutovich@gmail.com>
References: <20261218180946.77-1-ndokutovich@gmail.com>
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

last_entry() stores inode->i_size in unsigned long and computes the
page offset with a 32-bit shift, so the last valid byte count truncates
once a directory reaches 4 GiB on 32-bit kernels.  qnx6_readdir() also
computes ctx->pos = (n + 1) << PAGE_SHIFT in 32-bit arithmetic.

Use loff_t for the last-entry calculation with a 64-bit page offset and
cast n before shifting the readdir position.

Fixes: 5d026c724220 ("fs: initial qnx6fs addition")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/qnx6/dir.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/qnx6/dir.c b/fs/qnx6/dir.c
index 56bbaffe4b44..165a41351d55 100644
--- a/fs/qnx6/dir.c
+++ b/fs/qnx6/dir.c
@@ -38,8 +38,11 @@ static void *qnx6_get_folio(struct inode *dir, unsigned long n,
 
 static unsigned last_entry(struct inode *inode, unsigned long page_nr)
 {
-	unsigned long last_byte = inode->i_size;
-	last_byte -= page_nr << PAGE_SHIFT;
+	loff_t last_byte = inode->i_size;
+
+	last_byte -= (loff_t)page_nr << PAGE_SHIFT;
+	if (last_byte <= 0)
+		return 0;
 	if (last_byte > PAGE_SIZE)
 		last_byte = PAGE_SIZE;
 	return last_byte / QNX6_DIR_ENTRY_SIZE;
@@ -136,7 +139,7 @@ static int qnx6_readdir(struct file *file, struct dir_context *ctx)
 
 		if (IS_ERR(kaddr)) {
 			pr_err("%s(): read failed\n", __func__);
-			ctx->pos = (n + 1) << PAGE_SHIFT;
+			ctx->pos = ((loff_t)n + 1) << PAGE_SHIFT;
 			return PTR_ERR(kaddr);
 		}
 		de = (struct qnx6_dir_entry *)kaddr + offset;
-- 
2.43.0

