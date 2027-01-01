Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816251;
	b=KVY1Ud43kfrtDlQ1HdyyMJv99R2RyTmmkzlb3aJv8b7BKQhjtvrT3P08HPGKVhhpKqKL
	 V7Nv4VpITpINPJZN+eTwcPZJIqnRUQWHD3R5j/PAmIlTdNBaLvHLi/i1a/dcoYobsnKn6
	 BzYVdYhvB8X9rVzuW/7JhJIWDQTyM4GFZkeJCFTf+60sQxL0WJj0iVV4risqhduXaKBmy
	 ZXXZu2mpkEXCbJBe9tZ9AtW5nvUVQIkkVnAPaWoQBB946pxrsG5JYin4ND8Ky4br3b9WL
	 CoouQJ5qFxFPBafCixYgkUG6sS50zf13TVa7EeuU5XGNaDU+77O6brTyu5FxjbfkBWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
	b=OrGCbtnx+UkQS0YqWA9pUaiBEb+V8EcMonxGLwIgRFtghTsE1CQJMG9bcaWpg6fhQ3WQ
	 u0KNpseODRfjnkBAcdgJVn03PdDpE1ypcph+uGxs8K1zaast0bYqZCYBVCDTawJbmUpWT
	 i48dk9fu3XTkIpZbmMy7EIoploUxpOgNDd5TgEXXt/9gJmH2ne+pr5GcWyB0J/qJWXxcG
	 Pxvw+NHiZhFLYupQcWPVjKCtSHTzu30HtfYCWuTDXalme7Q9DXtV81dG4csfAu9SXgHg/
	 haPeN+oA3XMtpGQg4mf+YAvzZCm4tz0ycegdf91+iuPo6tEuokKQGUvq2Q0q3gBvX1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DXvDscrM;
	arc=none smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B39606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 15:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08B39606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=DXvDscrM
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c74124660bso2965249e87.0
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 07:10:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816249; x=1799421049; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
        b=DXvDscrMkHKQiQk+IbnOHZlRqIifDxCQjcWpccB/MDiRdo8fGYOGNEwCBZPkfpDYY0
         +w4lDiRAQKaHf5TiBdtPfyZZxcXXeinm+Iimw5g04Rut4YfFmxdZwAZwmXPC2hvVDefp
         9oBxYhTjhfzA3TuCOGEc33cDweDNohw8ueFwRyM49ewq/Aj5kv8GM1anPG/TpAdo50+f
         E5ms5TjUAILu0bQpTgAdoYCYCKz95OvA5YxdUR9Ckn+m3GNFbZw8WuFxEo/dwhlK8+zI
         UHk4mUFCJpzoKK0GMb6wjnZzzPe2eK5i7honz0rXIHhlh2KEWc5ebozln43gx2UiDy4a
         /2yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816249; x=1799421049;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZMT1naIMfWOs2T9uqExioJ608DCSshat67tSdlIO10=;
        b=oUiS1KAGoH8jzQqqTN+J5mrT1nxRjcoAwa3ZZ/Fi8OT4Y3kSz4QKCT8lQOBhbHhaH1
         kPbh3Pj8rPLf4GIm0TCRktwwnndUHrNfAbaotqrxI2/bDkNJkC0MkgAVl1bbU0ctm4Q2
         lGtsSKEW+IRnJYWeq52KBT0MhoyAtWW+Cm9LQQ1yls7Rc4qigiKwGVhXVpn+nb8OzqX9
         jrHgpM/30glETP9KRTaTY5Jd94d1Ie0dRioXZ0csmiuFGOJ4HWcAHn7tQWPUPXcPpwSj
         pJHrf85qNGEztaRnezrjJvNOjm/xR+ezccV2ROhJD4DQZacO2j7a15ajY0OoGwAMWy9+
         IdVA==
X-Forwarded-Encrypted: i=1; AL+hErGrouITt5u6D3CClP0IUGwxiANUkbsrrbWjo9WWpF+LBq/eD2gznP7XMV+aMe89SmtzPJXv7Bg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbUHvugjI38gY0L9mYETP4btt+xCbN+Dtxqep3JBIexCD5fhZb
	1C2U4qrRxJETwVDOPrLhFi1hGr63X26jIxpMyjCklEm7D8wbN6HYyaLwey1JqJyi57I=
X-Gm-Gg: AZFdTZdWNzqIu4UdV8DKHxQWdFgBGIb8y7ooCWATD8laigREKfgt24yoUt5e0V90x7c
	Vjm/xkPXFIUKptFK1FJQoYZMzFEOeGuztsDCngKhleVCIpmEvpepp7uj5l+OHszGIXEdSdizpQB
	ugHpUx4Ka41DCrC/aq/PzzEHGJIlo3n81FSJdBSNMhZrhgHq4mllpbsdo7pHjGkHdDJVi/qDlOP
	xauSXKBF+LEmJsVx/RzV+W9pGrRX5yWicmyvZqmhM/M8VCLeO3+fiTph97t6FolyUpQbJi6VPsu
	adwQf9soFj7CsVys6TuXCOhXirr4Eze08e4GgvNcgienTDqA4DNGy7WftCrjerDe/QhgMXil2ZC
	U0l9LlAJzMJu7gdd26SjnUU+G5nit2cqlOtNdSh3tms27S5nenI1SwVsLBnkRfnPO6c4DzNGvwt
	5oQIRJD9jbY29zalidhSyu/3lguyJGl7eJcVVNr0CKSOjnG0imEkoJrqy3nCtxLNEnSrvLJhPtv
	NtzNHic2jMC2kOzQmimihprKsMquQxV5Zo7kb9ZxL7ktgVHcTwuWRxeLGp5rtQP89btFVkpRCeS
	SVtIUljiTWdAQ6immKyhPH/kYtOpzaVekr+BxFkKbSwE9Vpx7fEGvQt9pY9nrW3NW5gu0qyKorx
	3LIoc0Q==
X-Received: by 2002:a05:6512:10d6:b0:5c5:cf2f:8551 with SMTP id 2adb3069b0e04-5c5cf2f861fmr5079815e87.8.1798816249129;
        Fri, 01 Jan 2027 07:10:49 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:48 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH v4 4/9] ext4: restore inline data when converting it to an extent fails
Date: Fri,  1 Jan 2027 16:10:27 +0100
Message-ID: <20270101151032.1913906-5-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101151032.1913906-1-petr.vanek@e2b.dev>
References: <20270101151032.1913906-1-petr.vanek@e2b.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ext4_convert_inline_data_to_extent() drops the inline data before it
maps block 0.  If mapping fails, it truncates the file, but by then the
old bytes are only in the clean folio 0.  A write that starts past
block 0 never maps or dirties block 0, so once the folio is reclaimed
the file's old data is gone.

On a nodelalloc mount this happens whenever such a write fails with
-ENOSPC on a full filesystem:

  mkfs.ext4 -O inline_data /dev/vdb 64M
  mount -o nodelalloc /dev/vdb /mnt
  xfs_io -f -c "pwrite -S 0x61 0 42" /mnt/small
  xfs_io -f -c "falloc 0 64m" /mnt/fill            # ENOSPC, fs is full
  xfs_io -c "pwrite -S 0x62 4096 4096" /mnt/small  # ENOSPC
  umount /mnt; mount -o nodelalloc /dev/vdb /mnt
  od -c /mnt/small                                 # 42 zero bytes, not 'a'

Restore the inline data from folio 0 when mapping block 0 fails.  The
folio is up to date and locked, and a failed mapping leaves it intact.
The -ENOSPC retry then finds the inline data again and converts it
properly, and the truncate that follows has no block to remove.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-240817@kernel.org/
Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaněk <petr.vanek@e2b.dev>
---
 fs/ext4/inline.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index 9ea12485d52b1..6d67fe39ab03e 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -24,6 +24,9 @@
 
 static int ext4_da_convert_inline_data_to_extent(struct address_space *mapping,
 						 struct inode *inode);
+static void ext4_restore_inline_data(handle_t *handle, struct inode *inode,
+				     struct ext4_iloc *iloc,
+				     void *buf, int inline_size);
 
 static int ext4_get_inline_size(struct inode *inode)
 {
@@ -680,6 +683,17 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 	} else
 		ret = ext4_block_write_begin(handle, folio, from, to,
 					     ext4_get_block);
+	/*
+	 * Block 0 is not mapped, so put the inline data back from the folio:
+	 * a retry would find nothing to convert, and the data would survive
+	 * only in the clean folio.
+	 */
+	if (ret) {
+		void *kaddr = kmap_local_folio(folio, 0);
+
+		ext4_restore_inline_data(handle, inode, &iloc, kaddr, to);
+		kunmap_local(kaddr);
+	}
 	clear_buffer_new(folio_buffers(folio));
 
 	if (!ret && ext4_should_journal_data(inode)) {
-- 
2.56.1

