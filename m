Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796456674;
	b=qXbbn3qX3soIO+u/mpC724QwpUlbvsIhp9hfp3CrZAS9kv1hJiFfn4zCcXe+xnU9NEwG
	 AayyxTitjIpl6kpwvhGxMEPdm4fgx+Ue5Ll+wtUbHWDeeaszY79EhQFjkdXRlRl0036UY
	 lGKG0XN9qUL4c4u4Lugnsoace4GyLmZVeVSOdXGECoj8cMM0a/2CXkuyoMKFhyqS+PDq8
	 pPU5+Xex9VxFDDlF++KSGSErntGWYlNBMLTxBR1hOOSu7wf9m4ICq5o9OmjPQR9jlO5X7
	 7zm8+mgnFdtXtNsZqoAiO0c8LyIeyYWGVOIhbkBkDnN6N3DOjw/oAbw1p8D3oRbAbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796456674;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=97KP3FZoYNIQUFqDK854B9yfckcoYa0vY1zv6cVFePQ=;
	b=CjtwTv4MVHQ3BhDkWHHra36L+iMyJbsEgcfZA1BOY/A92kPGun+lNfR0BvUWh8QERe4u
	 u6FBJAoqjYE3nSDaMezn1wZgqLqaB7dNsb235ie7CmO2D3ApfWGKZ0fW1MdqftHKjf1aV
	 yRXQkpRhlYZrEYIZ/fa3SuUIJcuEwrS0pWXKDlo6/1HKHgOdFulzmD4IKr5lK2anDar5K
	 ILzuLb+SCeMt5FU6DmktXF0ko168LGdjj+cvmpokzZzgGNYsmDGRsQDpO1d+5uqyltj3B
	 7fY1yG9OMXupFg2K2WfA4FO6G5XkuMg/UovYrFhfxaCyvpidzVzieJ1iRulO6l2BXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SnA+7Zt0;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C070606A33F;
	Sat,  5 Dec 2026 07:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C070606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=SnA+7Zt0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=97
	KP3FZoYNIQUFqDK854B9yfckcoYa0vY1zv6cVFePQ=; b=SnA+7Zt0qKOLpJcESl
	KIBUFYpxShTnNkzdgPHPsKziX6TwlP20WPeGrmN/Nj9ygupOMuLYDrq3e+jZSgbO
	N1begXsjAsPSsLGYwcnB2Cp0S1SyCVwdrhPPYPsXFKtEs9JOEWe9GU7j9K4MAwHl
	nKfT9ILfSi3b9V4u8es42me1c=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wDHtji7wBNrEIjfMg--.9000S2;
	Sat, 05 Dec 2026 15:43:56 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>
Cc: linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] lib/test_hmm: hold devmem_lock in dmirror_fops_release()
Date: Sat,  5 Dec 2026 15:43:54 +0800
Message-ID: <20261205074354.83986-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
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
X-CM-TRANSID:_____wDHtji7wBNrEIjfMg--.9000S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7CFy3Kw47JFWftFW5Gr45ZFb_yoW8WryrpF
	1rGayqkryDAr1Igr12va1jgrW0kF1Fva1v9F18tryfCa45X3s0qr9rK3yY9a4Fk3ykGF15
	Xan0gr1kJayUAF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jkR6wUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hz+T2sTwLypswAA3d

dmirror_fops_release() iterates mdevice->devmem_chunks[0..devmem_count-1]
and calls dmirror_device_evict_chunk() without holding
mdevice->devmem_lock. A concurrent HMM_DMIRROR_RELEASE ioctl calling
dmirror_device_remove_chunks() under devmem_lock can free each chunk and
the devmem_chunks array while dmirror_fops_release() is walking them,
causing a use-after-free.

Protect the devmem_chunks walk in dmirror_fops_release() with
mdevice->devmem_lock, matching dmirror_device_remove_chunks().

Found by LLM-assisted static analysis. Compile-tested on x86_64.

Fixes: 744dd97752ef ("lib: test_hmm: evict device pages on file close to avoid use-after-free")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 lib/test_hmm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index a09a766b1..cd6e30138 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -243,6 +243,7 @@ static int dmirror_fops_release(struct inode *inode, struct file *filp)
 
 	mmu_interval_notifier_remove(&dmirror->notifier);
 
+	mutex_lock(&mdevice->devmem_lock);
 	if (mdevice->devmem_chunks) {
 		for (i = 0; i < mdevice->devmem_count; i++) {
 			struct dmirror_chunk *devmem =
@@ -251,6 +252,7 @@ static int dmirror_fops_release(struct inode *inode, struct file *filp)
 			dmirror_device_evict_chunk(devmem);
 		}
 	}
+	mutex_unlock(&mdevice->devmem_lock);
 
 	xa_destroy(&dmirror->pt);
 	kfree(dmirror);

base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
-- 
2.43.0

