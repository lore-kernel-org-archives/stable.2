Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773298;
	b=l6IDnM4ClBkQhf3Wx6pe4oOCmnvrElrNk1bUtZj8TSBRsFxJ9YJKnypRSpsuakG22dny
	 5EJMBZNEyzPRO3DMCwgqh3TSeX0fQHYwX210/uQawua/J6+nbYuR24Esxvpxfu1fk521j
	 8CCjiSvWF0lyaa9I5wRCRblfmitNBn67LwX0akVbljnxuJ8oGE/Ktj9d3uegSgihHK9N4
	 RGOkG9I0dgbgf3PEgcjGd6kf6vDxxz4KwjLfzZ4F29eewdNjY0GTNoGxw6gLNfyEGWOrc
	 8zMHqYugdGNNuyyZ1RATCVOBFCiaik3OLT7rRl02jfRMruJ03xYcmrVG9lg3rWAXn8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
	b=F9I7lhDC26uEnwiZl+7l2GtiK8nvrhX1jYNeR/szy1wxuMO/Dk02J3YZx9+tp27MJneg
	 48GAn9ex3QkCxmiFSGw/v5z7aVG6bV1QjTyD0yJDlhURRIs6xXtfnAe4CaU2DO8WqYr1l
	 eSxjDaSD7q9aGzqu4tVsrrsvTPAlxZw6CRQxuwvtfrM+Y72KSKyUmq1IcTrinxsk0tosM
	 knHxRZCT3q/OBxgwVJXho/7Q+YgPaES4mWtgAzoeOdj3BgKCSgGV+0bDA+2J96lb0ksD6
	 5AuiB58968EUdjrl4Om1ADReimyd9+NH278RRQPPhw4wFAawaD0Nxi/hAsDvnJmk1SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFSrphYa;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E75B606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 13:28:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E75B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DFSrphYa
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso273058a91.2
        for <stable@vger.kernel.org>; Sun, 20 Dec 2026 05:28:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797773297; x=1798378097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
        b=DFSrphYag2Vii//1dANUEu6I5hbxfzKQLPvS6EAAaXdZbKFtQq0xhQO/cLaA11sbyc
         /sdp7wUsQWqtqfC2XXfa9jDflsq1AN7Mbg6KfqlBS9qOAPp2lnvpl9D2dvJ0O/D7njKq
         LDk/6ihK13QpWrox5KWzL56Lta0bMRCxE/9Emxfhl/s3wse7wKvu5P0ZLhHByZwYvrlX
         W837wgGTSL8EUFVZrT09afrJlXteyPovwU+it9uRTldYABLXrSWVRiqslt/anljNN433
         T2MJqDsXqhl1ZmjogwlwlYEfo1oj6juxN9eMjfYfTx7nT1Rv5rYPixBxgDcCqw89Nvx0
         I3LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797773297; x=1798378097;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/DJMhLh2Ybwf+sqdsHI3sLvURLXrJ5OXGrtMqz9VEhs=;
        b=F4da4W4f6jK92j0mDqRBBKfetTSIgEzALH+GUeHAqiCrPmW2OXzgcScvCgkrUUi85f
         w1TtEEBUORdK4aywtQxh3NjnF4GLd9yArnk5by8jtV+ym73CWdOPWdTE8BkRA8G2MRLi
         fzpY0ZHuTFR+bsWlpHaaJ6ZfI/n3TaCEJ52Ux/cDfC+mKNnwxBMK55G9YrQ+H8WGWcxu
         RQATArAkQ+WomUEVNFcRkgA9842jI1nfISvCPo8M5+li5B4xRMuOsKCEvXhqEiGHvtOL
         K5zNcxIS3AhdBL8SlGXUS0vtcAFFozOgMrkMhT1W/YsI9ZDLu6jWnKnnbQlpzOugJ7/0
         f8AA==
X-Forwarded-Encrypted: i=1; AL+hErFJ0TtuVz2DUgPFM/ONKAOpirsHS46sbAvZD5/SpsXDP0awarEBSKSNaZA7Peb2YcTcOV+e9aU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHtnfq07X7Exdtq+d/W3GiOmOGb8h3TVQh2rRulNxARL85P1rRM
	0FD2orvPLUp9iLVsroGbLy2JDU8TGmA5qPhspe5gDlpoTg1KUN2Emv8w
X-Gm-Gg: AZFdTZcCk1HHWIDiUXxzZ5QAwDuOyuDIkkL6PiJ24L+co0RhYDAhAaSZ/QvCM3x0Qy5
	vMaqninGGiJUNsRgRWzHGlnzda+VqLgQ1j1kqFVEpH/E+dnARn5Cy7BPyzRDQqVPsnFyes54jms
	gAYHhtJiN4WcPQJq0hBioYj/v/RjnplelIz0gAL2U6vX+GR4lFqdrkvSj4Dwwdb2NXWhUdGZFBs
	GhjXXyuKNVKPHuhHAlnD2ZDUxpiBiHZmV1aAZrlQgPP9h/HiQNWDn8K5/IxcHym9CVkfSoOpGFs
	fBaJ6LOqHjnJpWRZDgxC8vnklXz6m/Ao8K2ruNZyiMhLqDOBQGllmJU9IH0m4NVb0dRU8GAi8mw
	HNSU3SQ8zQHQRtIEvG8npvZ7b2kIkBfnKzkfxSkEMOQAfCDP00/c4PZeBmQnXPrj4GSSu3yilSM
	Rjh6p1APGvPifzq5zppqOriXEpHx2YgfQKjuS62ZVHGCr85xVH/GBLCgbOfCH0i4ymudbaCj3ZP
	whF4pZtdax+MOc8N5kKZssLH52g6svS7AJ4UMM2c22kV3baztKyStPucw9xvI/SnFQ6NbsQGT8h
	fQKZXTIB+rZCMNnv3oEZOQ4bBMw8Hu1iwnKT98B6TvdBuzvWNl9Imd6NhWkwEfcBnRI+163NogW
	adRjgoUojdnNjNt3sd/zdbGxJ2Own/A==
X-Received: by 2002:a17:90b:1d46:b0:3b9:4248:3847 with SMTP id 98e67ed59e1d1-3b9b4493480mr3338528a91.62.1797773297212;
        Sun, 20 Dec 2026 05:28:17 -0800 (PST)
Received: from masaki-eng.taile96923.ts.net ([2400:4152:5865:9b00:ed02:4e84:cba4:27fb])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm7333421a91.1.2026.12.20.05.28.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 20 Dec 2026 05:28:16 -0800 (PST)
From: Masaki Yamada <masakyamad0815@gmail.com>
To: Phillip Lougher <phillip@squashfs.org.uk>
Cc: linux-kernel@vger.kernel.org,
	Masaki Yamada <masakyamad@pasona.co.jp>,
	stable@vger.kernel.org
Subject: [PATCH] squashfs: reject xz dictionary sizes larger than the maximum block size
Date: Sun, 20 Dec 2026 22:28:09 +0900
Message-ID: <20261220132809.69531-1-masakyamad0815@gmail.com>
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

From: Masaki Yamada <masakyamad@pasona.co.jp>

Mounting a corrupted xz squashfs image can make the kernel vmalloc up to
1.5 GiB per decompressor until umount: squashfs_xz_comp_opts() does not
limit the dictionary squashfs_xz_init() preallocates to what a block needs.

Reject dictionaries above SQUASHFS_FILE_MAX_SIZE (1 MiB), not above the
block size: gensquashfs writes dictionaries up to 1 MiB regardless of it.

Tested in QEMU on mainline after v7.4-rc7: three dictionary sizes above 1
MiB fail with -EIO without allocating. Tried images act as before: xz from
mksquashfs 4.6.1 and gensquashfs 1.3.2; mksquashfs gzip, lzo, lz4, zstd.
Found and fixed with the help of an LLM-based coding assistant.

Fixes: ff750311d30a ("Squashfs: add compression options support to xz decompressor")
Cc: stable@vger.kernel.org
Signed-off-by: Masaki Yamada <masakyamad@pasona.co.jp>
---

Notes:
    An image from another tool that records a dictionary above 1 MiB
    would no longer mount.

 fs/squashfs/xz_wrapper.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/squashfs/xz_wrapper.c b/fs/squashfs/xz_wrapper.c
index 6610af241..796a4724b 100644
--- a/fs/squashfs/xz_wrapper.c
+++ b/fs/squashfs/xz_wrapper.c
@@ -64,6 +64,16 @@ static void *squashfs_xz_comp_opts(struct squashfs_sb_info *msblk,
 			err = -EIO;
 			goto out;
 		}
+
+		/*
+		 * The decompressor allocates the whole dictionary at mount
+		 * time.  mksquashfs and gensquashfs do not write one larger
+		 * than SQUASHFS_FILE_MAX_SIZE, so reject anything larger.
+		 */
+		if (opts->dict_size > SQUASHFS_FILE_MAX_SIZE) {
+			err = -EIO;
+			goto out;
+		}
 	} else
 		/* use defaults */
 		opts->dict_size = max_t(int, msblk->block_size,

base-commit: 01501348095533e86c662735e2b45e32950f77a6
-- 
2.54.0 (Apple Git-157)

