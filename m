Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031655;
	b=3nL/EqllV3ljhwaO0vx5sk8CUl4Xq3sZLyEcw58qWY9vdqL66NRC6lmBm7UH24hrKypk
	 JZiLIu9u5jCoy+JkqnT2if8JYRzXH0d3FczM8m6uovJ9//Qih32vWBIZZZ+VkrICYhOb/
	 fTb3rrytUzeoIpkCcqbU6YxM9zD5EegtDK493wwpbrrxz9lNsoErWlJa7d6mMlx3VF9Zj
	 wN+qGjajwSMr0IupomBr7obf++tyGrAYDYFMwZ/63+4ybT9ztm7BnV/n6jcuIS5XiuNug
	 wx8722/Kq2OjYFFAeJj59CbzQmudyqC1AaBV9lqHLQl99M0wbSamBRCjh2bzd5QdWfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
	b=rGdt5LrC3A098krzsjOQFBZYqgOj0NlJt1ZyAo7jeNshRsZg6Ck/9KMYMZDKbx28bROU
	 tKGRgW8pid6KsGrE2uY1O4nRuuKR1hq3V1aQCB6YxRkRAgu6v46mnOkG8z+CsVu8tqoGB
	 /ampyhkpaaqaJc9GJGAcRa8LKXrQwUAfI2JEggkKOCeF36niZiQ3W1eENOcgN0Cr9jeEK
	 rAtlSRr729tvfiK3SiE1aWbQW3yMeZJA8kRdoE9pq/bb6WU6i+3E/gXZldgmKBuX/TwsR
	 V7YXRZQr0jkGKet4OY08AqgHy/HISK8YhUn20OX+REYI89J11pT1GL6Ynxf33/AqzAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=RGOAzLk3;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B0E606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 09:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B0E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=RGOAzLk3
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso102071685e9.1
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 01:40:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1796031653; x=1796636453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
        b=RGOAzLk37tiVU7GSNbjXVo7SgTjj9KSyYSQOD0HLLEiBMg1c6xKv5fpsnkzhMlBy+P
         nPqJ9NT3y3OsuumcbT1kqPXyHecZ5pcud5xemzpGdGhSpnVQo6Cj1/0HfItJaWTp0qyr
         Vzz9PsCDYAt4wr2gpqfBWErloe2/I/KV7ds2k8LxWd3Ni93Uo8h2NcRhUc21uS3vIgLC
         bqdaoUzCSS+qTLwRGpFK9q+CVId+WUMcBx+IjYfoTibeL5Cw/nu0ulkRisk4XzoGDWyg
         gYkXaOCp/e0ogwAhzQWNEcE7eW5prpRO2wB6TzXtF6WbfgMU24coqORcdF7upPOVvao0
         XL3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031653; x=1796636453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QP2hfkHIeBmxe2HuIWbiNf2dF05+/oNX+Pm1nCIb5Fk=;
        b=NCRtQ/sklgDUjpfK3pBWpW+H8yglR3DlMs3WJKrU9mqDw5+3g1iCL9R6RZ8SvPAMrX
         Wb3Fe39hP3bt7rdpWmbqzk6or/Luszn1wowW59PJY6HocguEnxlAsY2TXjdbG0Au3hXg
         VvTMHQOB3K/kjyBY0eR1i6dHe4GCfjsURB5Xn54QoStcKROljDY26ohZ8sAC2m4AcqJm
         cWFZSQq/ZJaeDVGaSTCCuf9mcmINBb5PvYghniIAGfpF9V41Sb4vHE2a24ZiN+fTvXdQ
         Ir/8LYYn3xBocZYuPOHRob515Wy8Hhfx2fG7SJzz7eo5EU/CqAxx3y3jTry0aMzYIIPm
         /kCw==
X-Forwarded-Encrypted: i=1; AL+hErFJ3NwRMFhxTgdoyTnJWC6w8ffLbu+tJ6dc9lQvSHL1Gt3LM2O46bG3WcdFiD2YQo6UbAd0ik8=@vger.kernel.org
X-Gm-Message-State: APuU4Z956Sre0hNA4bqtcRLnn/PbK2gvRhzDP+J1yqGPBeWk4j50hsXN
	zJBzQ72/rFtV5xjXMCJ/YbqHlHr4x2GFQdJzM22/x0gt2FQYWVV8Tdfz/1CXU4CiPjM=
X-Gm-Gg: AZFdTZcmOvxdLhjDTHXCXlL+UVovOaffoMmkvbBpcLOy7IgOEkjJGTU6cX2l0JkA9M1
	JGlzOXXTp7mXjy1aXZ1dKVSqKfEHxS260hW9mfqcros6ZAiEjMYoGlgN5Y2ivpRwWRhGDssvxMX
	yiBi/5XPNRIKvD9SO6cb04m6JIW8KnOACeFN4VI0nzVy8mR29/X6MFTujczI6LozDMuOCVMmi5v
	FGg7d8Njrn8qx3am+3UELnM+1m/mNUdCN5t0iyaI8/SERxNhN6PPoDiekt4zE0w05SVFcBUlf3K
	IZoutDXOxxMSzTual2n8xCOwPQnOTjhvdpzqav0EPIffxNQRERrtibND6gDkbukyDfsWuGAtvoU
	7hxIMZ+y0c/9qMvIYPpk+jmcVcrFUk1AhT6wffFyXYrS5VQ65T66vWBxJjkXvCAEx8HqMpTBSDs
	rhieU1vcz+aH3NcUrb5yoLQ9Q40sq7mcDqWUzfCDwqkkcImqDQxcNrPX5Y+R1yacz9rETMtQ5Kr
	J5Be186No49jQ3ZwySMy21mZ4HWVMAoA+C4ouVU9HwXs5DUN36c04fsjJYNEOtm4Zx7TrAdoWku
	3u/+uCIMNVOVyB2G7boSphG50ix7Y2o7fx9+v6Nxx/hofMzHKw==
X-Received: by 2002:a05:600d:6504:10b0:4bb:b378:a003 with SMTP id 5b1f17b1804b1-4bbb378a00bmr152219025e9.2.1796031653162;
        Mon, 30 Nov 2026 01:40:53 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2001:1ae9:6617:a200:4752:c78a:bea5:1bc3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b10b2c9sm65726477f8f.31.2026.11.30.01.40.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:40:52 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: "Theodore Ts'o" <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>,
	Sashiko <sashiko-bot@kernel.org>,
	stable@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: retry inline data conversion on -EAGAIN
Date: Mon, 30 Nov 2026 10:40:48 +0100
Message-ID: <20261130094048.1869586-1-petr.vanek@e2b.dev>
X-Mailer: git-send-email 2.56.1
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

Commit e2c4c49dee64 ("ext4: restart handle if credits are insufficient
during allocating blocks") made ext4_block_write_begin() return -EAGAIN
when it cannot extend the handle, and taught its callers in inode.c to
retry.  ext4_convert_inline_data_to_extent() was missed and passes the
error to write(2).  It always needs the extension, because its handle is
sized before the inode has an extent tree, so with nodelalloc a write
that converts inline data fails with EAGAIN when a commit starts.

Retry on -EAGAIN like the other callers.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/linux-ext4/sashiko-outbox-236164@kernel.org/
Fixes: e2c4c49dee64 ("ext4: restart handle if credits are insufficient during allocating blocks")
Cc: stable@vger.kernel.org
---
Found while checking a review comment on "ext4: convert regular file
inline data through the page cache", which has the same gap.

Reproduced in QEMU (x86_64, 4 CPUs) on a 1k-block filesystem with a
1 MiB journal, mounted with nodelalloc: 8 threads create a file, write
42 bytes and then 300 bytes at offset 100, while another thread loops on
sync().  In each of three 20-second runs, write() failed with EAGAIN
about 300 times on e2c4c49dee64 and never on its parent.  With this
patch it never failed, and every file read back intact.  The ext4 KUnit
suite passes.

After a failed attempt the error path has already dropped the inline
data, so the retry continues from the data in folio 0, as the existing
ENOSPC retry does.

This patch was developed with the help of an AI coding assistant
(Claude Opus via OpenCode).  It analysed the bug, wrote the fix, the
changelog and the reproducer; I reviewed the change and the test
results.

 fs/ext4/inline.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce4796..274cc96daec7 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -682,7 +682,8 @@ static int ext4_convert_inline_data_to_extent(struct address_space *mapping,
 			ext4_orphan_del(NULL, inode);
 	}
 
-	if (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries))
+	if (ret == -EAGAIN ||
+	    (ret == -ENOSPC && ext4_should_retry_alloc(inode->i_sb, &retries)))
 		goto retry;
 
 	if (folio)
-- 
2.56.1

