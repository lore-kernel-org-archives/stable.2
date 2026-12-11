Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993304;
	b=ZwKvKTbePoafWzM+OC6fJw/bhPBZTp1EwJPOs8IP7R19eskl8wFGoSpvUqabm6PY1gu+
	 pcnY59yVlJI9g2DYVHQJpdRAQSnnxq3v5KguUsu9p2MV1vhrB3m4sTI02lg1Ou0RqWmPE
	 VZ5NYmtdB8nvNPoF/PCG0ZuNCb8lIY2NsxMsdYMLFFVLhVVb550+Bs8Iw9x1zAY5MHQpR
	 FqmFtFRb7elTDQSZpEi90jHbfOsmNPb63IbvR4yG6cvEuGp1LtL8ya2ZLLIOmMp6RrmtX
	 bs2OVOKNLn1vPGmascMiWmwYidLpRp7k/x8wmskudMCNQfMOlL1udi1SOcEOfq8GF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
	b=ANMMbnWbWM/9BVYLQx7Pf4buxWcih6+NhFb4KyHrYzYeXkxoJscs/CBi9uzlklw0z9BY
	 OYZ9HrKCvJbEK3B5QlFbtLzrPReQNLhIOjxXv8AoP2sItqeVXVvTgiSHWW0CtDE3JXufN
	 ff/oCOHjg+nq5ZkOE1CtS5QIQyz/y1NeJhZ53bNZl69EieZp/pxtPD7c9J8oM0oa8yyvs
	 UzyFs+PQbbrclX9tkcGjrtsOz2U7JlpIrv9dCpFnu8u22AVIRPoZUy/LMmmfutRks0Iyn
	 fq44NUasy59GUaD9U14sSEVTUYw1RR07R6GTr6xeWYSK35xCtfxZtnDGpLTrTY2mC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB9jYjo;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBEE7606A680
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 12:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBEE7606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpB9jYjo
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so316744a12.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 04:48:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796993303; x=1797598103; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
        b=UpB9jYjo/tcO8r6ESp9Sce9B94BMOqI/PoOsJdKDxMfUn+SSmboRjJmLO+yEMRoibn
         u4Dq+3qXfrCuGtJM/sRseojo7LwIYOr7D09vgWP8oSUKgphsgMRqYvkKhEflTt0GJ30A
         tT7IL+N+kX/xTzFen9Bbv2Zt8goZf9vgJ9ti/WLQS+4dK047rIOFJfSA7k8K1iWwhkug
         GFBAhiJp7t5dHqS4TxduOJzbZO8RYt3ohOzHzHG5Ru5q6SvGvwAla9v6fXH9QGQFTitO
         7KD8RKZV1HPKwIuaQxkCne4yYZcxXYbceXrw5AYJe+FDCvdUfqvlIJgQV8w0LDJ5Iloe
         GBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993303; x=1797598103;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AeBUba3Ry8aTshJlwsc5SKTOodLR3E+RLfegvziNOGg=;
        b=yXn+1RkzDUy82XT6ip6pUvlElwV+GK+pE5NJTr0uoRf5mxL4IMuFKhF8sJzSDmGyp9
         7OZre8GxqWcn8ajhQ/DNfckiNnwAJRikRESq4kiMtj65kz6zoCNlHKNrL8ADKV24USSk
         qdmdO1yAwga6aXPq6V5cLnwIsyx20ucSgZKIzfOA7eYJAOkmXqUTIId73t+9k1SPebEp
         jYLXQwmVmZSHWjlxszp4ZnpooTjnVAlO9+7yrhlMgABpZOGbYvObYIyh16c2JXLOFwRZ
         joQZNHrM0YwvpfhRlKlG6GLDiPIlvm99FhBU8a+87Y8QiSntchdE8DqxF9dDHK83isaI
         8M2A==
X-Forwarded-Encrypted: i=1; AL+hErGkyHLKKFGXbNK+Mu2LDN/qKbCyu6lXaJ8kCwFR1JPkPNPVp8/oLB7i0hWXPBGjHTkN1WPfC68=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ggeAMsKzK3iiAZIkXV5mEMBqOZ7x347ijCQo8ptMTcBwW1Jl1
	yaSF6if5WUMoHnb3QBxW1Yv9ikDDtEvKI2G1wC0T1/fsVfkCOUqjfU2C
X-Gm-Gg: AZFdTZdX36WOv2ygYfYauNNupjwO7T5aCNn/5jIQr9KNr2sxsvw/Bcc5mNFaFT26sJw
	8+uheZnF9O81eJtM2H4teoilJVlHwgbZSeXnZoEzgAYcTyrVPeiK7TcgB21I9H5Dad0YQi2rDHG
	uSP1KZrU0yrUPE7pPLbXEBlQjkwTeXfcd1POnXbP1fPLbjs0aWpHDU0tIS3xZOEGsuBxv1mKgop
	fErCRui07CKeXbkT+rvbUHj896nG/tvyOh7BDaiuoi24ClJSgTjRB+DFBKU+mR9r2RCdxgPCaHk
	XSflCk/akLsHgi1BX8/mNzkBCXwvobY++WsrvCNtQCQUiMOjcDkTL6zUODSCqYD2ZcKQZfLvb8W
	Ii9TMMGh/joaKOkFm2TSH7NCBygVb8C2fkrqpIkWtVBeb01MFCusHX8xksAf5Ej/UTmwekvPkwZ
	uuQUrQIXdbSZmXAAL7GBT3FPrFgIwFaqFN0K4V2tuo+TNjefLouAIDHgMHym/NqW+rXK0qI8MiR
	rnlux1/Wh2UJYu2L83dQHRq/IMKokHqv2krubOXLQ4ts825IKrCre6kBsccX+ZCYJTpPaYhcKRT
	Cit1nxIRu3ZWCeqMU6JthX4683HdKPkBXsoQXtAuVA==
X-Received: by 2002:a05:6a00:14d3:b0:8e4:342b:5f12 with SMTP id d2e1a72fcca58-8e7c3fb2dcdmr2562328b3a.1.1796993303270;
        Fri, 11 Dec 2026 04:48:23 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e8be0859casm551981b3a.27.2026.12.11.04.48.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:48:22 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] f2fs: don't hide a failed symlink rollback
Date: Fri, 11 Dec 2026 12:48:13 +0000
Message-Id: <20261211124813.719943-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211124813.719943-1-yifeichu24@gmail.com>
References: <20261211124813.719943-1-yifeichu24@gmail.com>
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

When page_symlink() or fscrypt_encrypt_symlink() fails, the inode is
already linked and the dentry instantiated, so f2fs_symlink() calls
f2fs_unlink() to take the name back.  The return value is discarded.

f2fs_unlink() can fail on that path: f2fs_cp_error() (-EIO),
f2fs_dquot_initialize(), a failing f2fs_find_entry(), or
f2fs_acquire_orphan_inode() running out of orphan inode slots (-ENOSPC).
When it does, the directory entry may stay behind, pointing at an inode
whose symlink body was never written, and nothing tells the caller that a
name was left over.

Observed on 7.2.4 with the f2fs fault injection points FAULT_PAGE_GET and
FAULT_ORPHAN set so that page_symlink() fails with -ENOMEM and
f2fs_acquire_orphan_inode() fails with -ENOSPC: symlink(2) failed with
-ENOMEM, the entry was still present after a remount, and readlink(2) on
it failed.

Keep the error of the operation that failed -- that is what the caller
asked about -- and log the failed rollback.  d_drop() runs for both
outcomes on purpose: d_instantiate_new() binds the inode to the dentry
before the rollback, which makes it a positive dentry, so even a
successful rollback leaves a dentry that no longer matches the directory.
d_drop() makes the next lookup look the entry up again.

Fixes: a6be014e1d28 ("f2fs: fix error path of ->symlink")
Cc: stable@vger.kernel.org
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/f2fs/namei.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/namei.c b/fs/f2fs/namei.c
index 4f93e1e..451a0ed 100644
--- a/fs/f2fs/namei.c
+++ b/fs/f2fs/namei.c
@@ -717,7 +717,18 @@ err_out:
 		if (IS_DIRSYNC(dir))
 			f2fs_sync_fs(sbi->sb, 1);
 	} else {
-		f2fs_unlink(dir, dentry);
+		int unlink_err = f2fs_unlink(dir, dentry);
+
+		/*
+		 * The dentry is positive after d_instantiate_new().  Drop it so
+		 * the next lookup rechecks the directory entry after the
+		 * rollback attempt.
+		 */
+		if (unlink_err)
+			f2fs_warn(sbi,
+				  "%s: failed to roll back symlink (ino=%llx, err=%d)",
+				  __func__, inode->i_ino, unlink_err);
+		d_drop(dentry);
 	}
 
 	f2fs_balance_fs(sbi, true);
