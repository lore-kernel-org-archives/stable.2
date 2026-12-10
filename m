Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890109;
	b=OTzNZy3CHbkdKKci8iel8hPv/+gi3UoLdLWANbthNe6o6uUOA0M0ARezAp6hE8MEpTaQ
	 UiFHBbdki5EvE9SyWnO46UOwfMb+9HstPijSzZVuBGo7XzCbqjYu5rc0mD0021HUJqf6p
	 GKm/sAzm9XejgKuop6fDryiFJGFq90QIWfRkWrrJl7DzyP3eWDkQevKGKS+4jrmbZVO8q
	 dMlWCp4ZdJxi8WjB3I8NcW9+FaQLemW6xnp6Hli30+tN9VthD/tVxXzBC+cAwslLptJuk
	 fAk+FeqCrQ+7cD9kwK4C/cq00QZomSISUHTIIEVEe0OFaHW3Y+jziKaKLW8u/1tddlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
	b=BcO2/MLi9ACN5pJrL5/Yx3HxIA4kLRZy6NA3TjF35FcuZF5YQw1HjnxTeEX882BY2YKq
	 N5TY/N9SlhHS/Hhu1ZDMtQWuiC3pRjzq8xXXX5xJTdmveHYqxxTO0E1TaJZsRto3OihLe
	 YS7uPqm+rf6a4L9KaAw3OcPtfPg4xhI6kbVtmMhv8qkWsf8DSEbet+jwgqWqVJXaPpV9x
	 WQA7arqZ2EQ7Z8DzStM3HSsEJCxai3hPG2hZlC31iGy5rPcXTotX/oVDuv5zIssP6spD4
	 gc22cTKnjABT1TQylNzNBfZuR3fEaFG822zD6f99WVjDyZr60oCgoJe2KeuTAgxjy2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKmJ8XZ;
	arc=none smtp.remote-ip=209.85.216.66
Received: from mail-pj1-f66.google.com (mail-pj1-f66.google.com [209.85.216.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD203606A32D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 08:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD203606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pOKmJ8XZ
Received: by mail-pj1-f66.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so739613a91.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 00:08:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890108; x=1797494908; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
        b=pOKmJ8XZuzp9/DnEZtNtzmMPAQT9W/96xeelIxo7ssAao4uyEKzZC5gTGD+7f2A7Mv
         guU2U3scnUeJcUtxXJOtkoKghvmt11fJt6nq3el1q96mb1jyAgv5cTDgsJWZBKpZhltB
         rIqXPqwmvK6U9+T0st6vLQ7pI8eD8XSxNNXXVAzwE7mliRcc9Ij/ZDfsv0wDO+72kb1i
         lZpvPJs3BP+tYJgghngYqN3YjwnpI6zVS+XmvqU3IjCiYwM0G6YiYCiF++82Jv/COM9w
         pcV/IupeR7hhnaSydnY4zK0EXYT84EPI1nav+HSflfSkh9VaVZ7PmIzerdvUnYQ0AOID
         tm9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890108; x=1797494908;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H7Qnx8UaJO93twWX0BZHALvuAEszm7Vhcl1t5M1LyjE=;
        b=Pec2t8g8YldUjmopTfjCawsxUrRiwn8/9grs4CGO4V9VtXv44uu6TQ6T5nV+Aql8M8
         3/pdC2Ofxv+pnz9vL9GZskk5OTFqYxe4bfQgLgA6mRLux+EzYWQB34s9xuOneOz3WOOp
         2iTVc8e4/f6BueVIrG5CCBF0SMDAYAlTn4GNR0vOYu7gMVMpG3S6e5bJbmHi3Upce4+S
         uAbOCxT+rYBFycCDC+SpybVZct6kQrBpsqTnisQFF+ouLMmO17Bu9lsq1O9TjfDUW1oC
         IbcNv+uqK17W9Bjs2yLcuwnEKr9WlRwiT/Qlw0TMFWKIrsnkOx93GW6ABFVzTIauvjUe
         xzDA==
X-Forwarded-Encrypted: i=1; AL+hErEYg9EaOBfV20E859PBGIG2Nu4aBAA/yXk+HygteHtpWoOCOGwdFEGZQB4XaUJb+4H3XhkuTKo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKJR5C49ezJsBMrjfqUV+PuKTKoiiyjZhNWRq4BMHqBw8FVjTL
	s74INUvY7TNd1HhVA5sHUWryOmCCo3B3dCqZElxDkLReqTlSF9wDo1jm
X-Gm-Gg: AZFdTZehysptdlNUhPHik16z5Yl8riSlGt+z5AuD0wWbTDPHf3lAXjM+ZyKh4ThVSth
	raOe2H6f80FvNWwx4Kp4kobMiDYAsJCsQuxOVKJT8DJJFMmZg3u5HaSRRReE8d16l7voRtG1FCm
	u276sLi3HJq2GvNbZZENa6YNTyraC0cGpJrS1B8ND3ex+kxwBJHZ9xOkFDStX8+4eNFDvMjuUgZ
	u6dJZL9nJlbEqkL0FpTr9TSMFKXTLagLHjC4xkGGMu8lpmNQTVqaZUwJ3vLVwWv1nizn/0MstRI
	IhHRz//O273B+D/YBQ4jCi9BRDo5m5jeLBXOQhIJhn0UKhUq4u/hqm2enB+nxIqIw1K7ayjhKdP
	3YxsMEn3h6RQ9MOnSIvZ2dMGG8gX77liffDUNrREQ5H5yy95r4q3x7LxRt3/jtBJcb/QsefinLv
	MMKlHaw0fwerALscc9nqD1Qfg6kabpteY+tqDAtTnOcdPCZPwt+ODT8qcJYToOI2qWZQPvZRMAX
	RG/+wOzdMtoK2dMQ5MQjNRYXd3wtsLwNtuNSw4YRA/ZJKA8wlX/eDSMuUeFJSuqofvCWmzBcDrm
	LlEoLfqRSBWqJf9nashTut+0Qu7NSRUe7L71NwKiiQ==
X-Received: by 2002:a17:90b:33cc:b0:3b4:1d3e:3d5b with SMTP id 98e67ed59e1d1-3b89d1eeffamr1475245a91.28.1796890107987;
        Thu, 10 Dec 2026 00:08:27 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e65a03b286sm1382704b3a.6.2026.12.10.00.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:27 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-f2fs-devel@lists.sourceforge.net
Cc: Jaegeuk Kim <jaegeuk@kernel.org>,
	Chao Yu <chao@kernel.org>,
	linux-kernel@vger.kernel.org,
	Yifei Chu <yifeichu24@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] f2fs: don't hide a failed symlink rollback
Date: Thu, 10 Dec 2026 08:08:19 +0000
Message-Id: <20261210080820.538533-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210080820.538533-1-yifeichu24@gmail.com>
References: <20261210080820.538533-1-yifeichu24@gmail.com>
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
