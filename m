Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105197;
	b=Xmg8MUMk0BnobrUjF7oUEmnunoINOkO9p7diJiJVBR+YGaGpM/lz9Ma612XoOJ7cQotc
	 x+0uGSMTL8J4wuCo9W/StgEMIv5HKVZrgKYtqt6isBikkiEvfNSYAZpn9JG6mLRoGiiZP
	 ai2QYSRFw3cA1Id2VUcd9DgxRpJjLIGofxMTXZGS8NCrLb41OyKpWjQXKB/pYlhTI5f0+
	 spMcETOuxFVRNDjj1R1NQYGY9pUTmrges3E9DQDFr+MMqXr8TkJozefg0Z+aXS3GSzG0B
	 eOGjNai9tjThWoYA084rcNXn2HnDnlhEqsdS9VNcO2Ynz1n2oBzIL9unnqtQ+IP2OtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105197;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
	b=lkgqsMHonoEt8LMT0Bqt9xdS5CyS+FJCbFmJmnBP7u4WO8whMjjGfMwuPSe2P9I6qD+z
	 M/SzlmGiIxZXzd4v2ExoyTIYNs2IAiqUgRDdycjDto6sb1YyJ78nNkixwY4iT5bZlVWKe
	 84Yf+V80epHPhdkFv4nvslyyaNZmL4lUzuQ6PcMjs1EPPd+Olw3BavybgW9FTYm2QbjK4
	 dKtsiphwCyan2AiP44PnOvgrUiNXWYjYX8P6/c1cumdgSDvXYQMI/0d30YgwodwQIeFt9
	 syz9v1/Bww8XNX3duCaLZQpSVFWY+7mZfAxEvSodd0o45bIZvP7DEyuYYFaGDnXYbdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0E91606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 06:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0E91606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwOyKFya
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cddc597d062so6824932a12.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 22:06:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796105196; x=1796709996; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=UwOyKFyacpAd3qncBb3CQifKhZDNWuHW3x34nHVEpKEOZ6J0Ah4zmQUwjxSjBipfIf
         ysqHnONc/Xzqi9FDQJ8/Ln1pqYtFSxymWRxAxj2q5Hb5L9mmKm9/SMURckPtZoRk/NMR
         Gtoq3YYCqSnTW1qktzSqo7p7KGvwAsYQOw9djXbGhiJn2Rf+TlCFysFcw+PWe9h2RJy/
         Vmt9CmEtW0LIhcZBeZkWhqCLVF+jxqb993qWrtIdbDtcWnImt1EC1yMVE4Xlr7BWZoCp
         D+YeC4CDn2/V8rcz38jkC5jAjyNYd8MsgRJIMBPxOTgKeZJVvwggXD2n3Hzlcvc5/v8l
         dURg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796105196; x=1796709996;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0YMo3n5Fy7s/drbW9GbvNEF+91Mj8D1r6jLVBzDYeQ=;
        b=otXAqCNkN8jt90OHMrYAwhG/lx6iIfIgvHbCycWahbhqNNdZxlth5WLHcacscMbsVJ
         SM/uapBH6g97gvxGllAIriWRpOxq1mTRW25Q99zZoDS2eok6iZ8iYE5kwZ4k07CHvwPC
         9EqMH1iFAxMQx64xhUfAzu8783i+Ai09bMoZWricjG/BTXM5jAZUpRXdgnYXc2lYNIBy
         FKNT4QY2vhXNqkhOsxrthV/rvBmhbyKRMCJS+3xcScO57mK2B+sgXWH27kItOTROtIEJ
         j86qfnhnYYddMgCFKeEJNBVOmYl/cRRCkGo2bCLWMvw0YJ6F9RPiR65DYGUs6tWe8kK9
         35sw==
X-Forwarded-Encrypted: i=1; AL+hErFckW/rHpStDh9pMMUpjQiuUA2m91Hl2Ndet4ODJk93xc3gkBXLp3cIBlH2mSPgkpzRW/gInJI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9O+dsJ8iKS+OOeXQ7sYIPDMxpt9mAMBUjDuWIWib/NVlkMwfZJ
	Tr72TTqC+cOhU/i1FqsuWGQYBmdFTr7uQrv+p3AlDq2W2hqxgMQi9wtr
X-Gm-Gg: AZFdTZfFLYgtE7RxwtU3SJpXrh1CgMFlZgj3ts0pK2JsHYjCNlNW+870ctL2oqcuUWZ
	nB3HnNihynQcJBWnLZLe/YGjABw0+wJKHWx9lS1LgV/kMoE21z1l04ZuuNxb1lJ8dxDFMbLe8X5
	HLH+XbahIOGTtopa9qp83mM5z9XT55BiVUh7sJg75GfGYgIZSANopZRLBtDDaSi8MMOOVsxBxtU
	VzBGId0spg3IaVXFckPfe6KAZFi76LB6/zkAHp4SbXFw8Xg64Bdfzduc6BXTi+kTK88nlUhP2Jw
	QJotLHoTkJiXto0lM51oKb56juXGX0/MdpzTTFUUWje20bIeyZBTHVeRqiSgrzUhpQNLXagaGd4
	qsYmakyJRi+UYM33cjW1QDmK3P+fwj6Qe6q3OV8Ji8WV5+LdvBgQePOHf9SME9sQusO2NSHq4p/
	VDY3ZsV7cmK2NsF94wV2z+ykrjKEZv0L+y9G6+olTXLjk8MIlVFRAt7Hf+kcUA5r8dceGgq9NCA
	fBJmTylji7g+4+9vWf1IeKfPylbPF+LZhqqsqcN1MEMafA0blcu/2RtAMZ9AhSXPN8DNLMPmfNs
	srKgV7OOtJcKiXCYqZFEKdQa9Pwnzgti/ZCWldV4nJbvQEmRJqUKWlSwwCYB+cFZJ+y72Y5Ql1n
	Y5IJGbuk=
X-Received: by 2002:a17:90b:258e:b0:3b4:fd89:5f99 with SMTP id 98e67ed59e1d1-3b4fd896a22mr20992299a91.17.1796105195766;
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
Received: from DESKTOP-TPPBPA1 (36-226-254-86.dynamic-ip.hinet.net. [36.226.254.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm24460178a91.11.2026.11.30.22.06.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:06:35 -0800 (PST)
From: Lin Tzu Yang <rongh7426@gmail.com>
To: "Martin K . Petersen" <mkp@kernel.org>
Cc: target-devel@vger.kernel.org,
	linux-scsi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] scsi: target: fix one-byte overflow in dbroot show
Date: Tue,  1 Dec 2026 14:06:32 +0800
Message-ID: <20261201060632.880022-1-rongh7426@gmail.com>
X-Mailer: git-send-email 2.51.1.windows.1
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

dbroot_store() accepts up to DB_ROOT_LEN - 1 = 4095 bytes, as long
as the string names an existing directory. A path made of 4095
slashes resolves to "/", so it is accepted and stored as is.

dbroot_show() then prints it with sprintf(page, "%s\n", db_root),
which writes 4095 characters, the newline and the terminating NUL
into the PAGE_SIZE configfs buffer: 4097 bytes. KASAN reports it on
the first read:

  BUG: KASAN: slab-out-of-bounds in vsnprintf+0xdd8/0xdfc
  Write of size 1 at addr ffff000012a37000 by task cat/109
  ...
   sprintf+0xb0/0xec
   target_core_item_dbroot_show+0x28/0x40
   configfs_read_iter+0x284/0x46c

Use sysfs_emit(), which is bounded by PAGE_SIZE. It is already used
elsewhere in this file.

Fixes: a96e9783e058 ("target: make target db location configurable")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
---
The bug was found with a small configfs fuzzing script and the fix
was written with AI assistance (Claude); I reviewed and tested it.
The patch is against scsi for-next; it was tested in QEMU (arm64,
KASAN) on configfs-next (2e0fad9d2eae), where this function is
identical. Before: KASAN report on reading back a 4095-byte dbroot.
After: no report, the read returns the 4095 characters.

 drivers/target/target_core_configfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/target/target_core_configfs.c b/drivers/target/target_core_configfs.c
index 2b19a95600..199e5e79b7 100644
--- a/drivers/target/target_core_configfs.c
+++ b/drivers/target/target_core_configfs.c
@@ -101,7 +101,7 @@ static char db_root_stage[DB_ROOT_LEN];
 static ssize_t target_core_item_dbroot_show(struct config_item *item,
 					    char *page)
 {
-	return sprintf(page, "%s\n", db_root);
+	return sysfs_emit(page, "%s\n", db_root);
 }
 
 static ssize_t target_core_item_dbroot_store(struct config_item *item,
-- 
2.47.3

