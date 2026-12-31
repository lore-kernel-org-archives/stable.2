Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798744894;
	b=sXYI6bBFkIUafYEgzHRFIz1fJZm76zPOPOmcMTiZUT+FR2n9a0EscjKxof1VvrFcbbvQ
	 9xhQifEkV+xKfm2OmCcnGdbubS3VtltBU6VEvCGDoYQSg+qAE4iMUzHYiMUcRDMuMSzlz
	 Ty2nXEJTSscUGi3sOT9nAGGJjBT+zQKK5ugLMMoUrQH+SCQX93W8uPl3mdDa3GXfZQWyC
	 5faKM1zvjnbHlTPS4BvK81sg7hor3e6LnTEI5fzoKjfBac9gjbnffMfL9n+wRt0etN1ow
	 lxif5SjSQQfohdDuooQQfYhq3SKdvpOG++vdoQTFSCxjBhtHENWRIvHqRqdMfpy7gVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798744894;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kNcMr/iDBCKNPXJk3mrXUXJuYUA7pR0mALwQ8penUcA=;
	b=b6T9edacm5t3sYviDZVq0gHYuU6c3cc7BHSg9YzALHGwL9uQxUoN87FgFcdisJtLW9H3
	 ziUNLUmqrv9X6DCo5ETExSv7rr7tqNzbl0udLRaBKDAQV06iBH0KVe1btoBS5gEe6RDK9
	 JBmlAltEnh8M8vTtsUCM8oV54smERB3PkRYItRKiQe9afo31x+FFWoDBnUxNf94tB7I6d
	 ZM9sgpQPgwBKYiVIfz7zoo2gz59Pyz4Uy6XIUq9pt2olCvCEGJx6oqTSTGZS2thNCk4ma
	 +XGxe2ocFAIyn2roZNtMS4Ls6eerFBVp/BXqJlBjWqFx6iFCqXMyJAB81LJelE8Qp3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxa1x7LI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CDF3606A68A;
	Thu, 31 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kxa1x7LI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798744894;
	b=uSH8yrMvQ8lDeR7Y6PPMiuBNDJJDOozvQhPkCpwL7DgbuVmkLgOM4aQZ6uAABUO0pNwX
	 6dS5wubCO4ngDZZx0U+VxFQK3qRhOYqgHaYMIW0Wmd6jQrOzQWIMwUVRxUrER7CVMUdbb
	 EFzWiXMXhWdRqdZsIcyOgH3jRy0bO4rx3DOW1OfcDp9WwQLeMExDN5qFvjyUDl55f3dH/
	 Pl07UgK8tj+kHSJJ7hdOmOrhN6QtDiDxSZo2dHhip1GBlbdM/cPWy+4qXz1HoHRTaFXsR
	 4creSMi2qJZyE5lT5sAukLCVd+RCzRFAqu/3fqH/B+cjwQDn8KNr4AC63pWNQXGmOlw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798744894;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=kNcMr/iDBCKNPXJk3mrXUXJuYUA7pR0mALwQ8penUcA=;
	b=URYK8jI1gXA1MUpq9Qzrp4mIfRPP5RTPAZEE0EVj6rT2/uE0FQLuy83mZulfNcQUQoVr
	 qguK+jiZqbWX05gy5++kkOszLqSXNnVZxMBI9Srspc49nsE0qL6qLC1ivs6XmcmInOg7q
	 mEcBVzZS5DYK8xznVRFme0pX1XjTqoguymS78BtGp3LejxjIkLroxBN1gs2LQE2T//WER
	 ASZfhT/2mSiOv0mHUAsS/uTtPxc80CNYMslTtRR4sTWa7IhQXAh1PcSbuBzd87I80wh6v
	 RcpyGdjufivdqrMgT+rBZZAEYKwW1v+BERWN4b870Nlpa4nSOKV1KcwmQzVMFeBrNVQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DFF781F000D2;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798744894;
	bh=kNcMr/iDBCKNPXJk3mrXUXJuYUA7pR0mALwQ8penUcA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Kxa1x7LI5Mm/pqsUvXmF9MVMRWcto/7vuHaRhjbvRjwY7OdC9jdUW56DmYONULsxm
	 cugNz95NAjzna//K9Jr3huxoNpi1GmdRwDVE1qEzKkZ2G+lHqyIiLpayQ9fhHb3o8g
	 1Ge5MAzhmgVdgCjtGCMr1w9Dgj79JrV03hLCs6HoG9aBssGNvGY7Nd87+XvEvrbKXa
	 rxfK+s/OCXphNDIKU5pPPm4tA5ibSM1UKz48AB+RLqSh84Svcn9D31AGiRiyEIs2+C
	 XRBlult3gxH9HT8O0AHgHioztRlKsae03IZ5IZ1Ot51OMX5UNkOM8jIpD4H+o5tA9l
	 vXj7UOuTmdGdg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 70D6C54E70;
	Thu, 31 Dec 2026 19:21:33 +0000 (UTC)
From: Ernest Borowski via B4 Relay <devnull+ernest.borowski.git.proton.me@kernel.org>
Date: Thu, 31 Dec 2026 20:21:32 +0100
Subject: [PATCH v8 3/9] ntfs: keep readdir out of filesystem reclaim
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261231-ntfs-metadata-folio-nofs-v8-3-03cc4734122a@proton.me>
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
To: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
 Baolin Liu <liubaolin12138@163.com>
Cc: ntfs@lists.linux.dev, stable@vger.kernel.org, 
 Baolin Liu <liubaolin@kylinos.cn>, 
 Ernest Borowski <ernest.borowski.git@proton.me>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2470;
 i=ernest.borowski.git@proton.me; s=default; h=from:subject:message-id;
 bh=EQvCe/5klAXAhCYbk4QU2PNFt9FMYSLDVnRm8ZtOPBo=;
 b=owGbwMvMwCVWzJ65uCpJ5D/jabUkhmyz1Vb/3u8w8f0yj09DSpCd5ZhxuZjjO9Ul2aejz8wQU
 5kRFXuvo5SFQYyLQVZMkaXj/40Qn5Bvn5bFafXBzGFlAhnCwMUpABOxXMbw37ml0pC7c6nR/eC0
 6TdCLj3+fNHkVfeZp3euda2KnXZtcyMjQwt/AfehqbrGF0qlXXI59jMJhVnsquQ6EfJ8d8Xu3st
 rmAE=
X-Developer-Key: i=ernest.borowski.git@proton.me; a=openpgp;
 fpr=88FFD8544C54F6F2A65E2A8E730769A37A6214FF
X-Endpoint-Received: by B4 Relay for ernest.borowski.git@proton.me/default
 with auth_id=1589
X-Original-From: Ernest Borowski <ernest.borowski.git@proton.me>
Reply-To: ernest.borowski.git@proton.me
Content-Transfer-Encoding: 7bit

From: Ernest Borowski <ernest.borowski.git@proton.me>

ntfs_readdir() holds the directory's mrec_lock while it allocates with
GFP_KERNEL. Up to v7.4 it also copies names to the user buffer under
the lock, where a page fault can allocate with __GFP_FS. Reclaim from
either can evict an inode whose mft record is still dirty and take
its mrec_lock.

Run the locked part in a memalloc_nofs_save() scope, which also covers
the page faults.

Fixes: 0a8ac0c1fa0b ("ntfs: update directory operations")
Cc: stable@vger.kernel.org
Reported-by: Baolin Liu <liubaolin12138@163.com>
Closes: https://lore.kernel.org/all/377e2874-b139-4bb4-8b2b-fbaf2b4b3843@163.com/
Reviewed-by: Baolin Liu <liubaolin@kylinos.cn>
Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
---
 fs/ntfs/dir.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/ntfs/dir.c b/fs/ntfs/dir.c
index 3cf5274ed34..35dd60b26af 100644
--- a/fs/ntfs/dir.c
+++ b/fs/ntfs/dir.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/blkdev.h>
+#include <linux/sched/mm.h>
 #include <linux/string.h>
 
 #include "dir.h"
@@ -761,6 +762,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	unsigned long index;
 	struct rb_root ra_root = RB_ROOT;
 	struct file_ra_state *ra;
+	unsigned int nofs_flags;
 
 	ntfs_debug("Entering for inode 0x%llx, fpos 0x%llx.",
 			ndir->mft_no, actor->pos);
@@ -798,9 +800,16 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 		return -ENOMEM;
 
 	mutex_lock_nested(&ndir->mrec_lock, NTFS_INODE_MUTEX_PARENT);
+	/*
+	 * Reclaim takes an mrec_lock when it evicts an inode whose mft record
+	 * is still dirty. Keep every allocation made under the lock out of the
+	 * filesystem, including those of the readahead below.
+	 */
+	nofs_flags = memalloc_nofs_save();
 	ictx = ntfs_index_ctx_get(ndir, I30, 4);
 	if (!ictx) {
 		kfree(name);
+		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
 	}
@@ -809,6 +818,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	if (!ra) {
 		kfree(name);
 		ntfs_index_ctx_put(ictx);
+		memalloc_nofs_restore(nofs_flags);
 		mutex_unlock(&ndir->mrec_lock);
 		return -ENOMEM;
 	}
@@ -1040,6 +1050,7 @@ static int ntfs_readdir(struct file *file, struct dir_context *actor)
 	kfree(name);
 	kfree(nir);
 	kfree(ra);
+	memalloc_nofs_restore(nofs_flags);
 	mutex_unlock(&ndir->mrec_lock);
 	return err;
 }

-- 
2.98.0


