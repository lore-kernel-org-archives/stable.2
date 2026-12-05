Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434300;
	b=lcoHH0BLpH+qsk7s7Szhw4tgYA7N2xwkUFKdE1TsSA2rD6ybxnAd136pt4EOZrz5FAAx
	 N2PabrePUyE/5ljYgEu4C24G70hVWs2we59BizEFQ+WNVcbYgJymvRrxzKIYuLZLen8X3
	 O7sPFuQNHwHmYv0Q9muvP6bx7RHT50TNpzRuXWQA6dzKVpwWxVDcjQY2M+AvLOcix+747
	 7Q6oFItq21A20cfe2ak+j7Um8HCsPtDaoljL+964CXvmXhv+VoCtBPcYQdUDNX7nXqbLh
	 zYbbEqO5oN5qTXJtJKMt1k8AusMeTV84+Ibor7dUdZ39s3RyhoGus/u4z61rZzHpmXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6OpbCpJ+xSurtDNkIhiIXfD5AT8ZUSmSgA0zP8+bQ9U=;
	b=iG7aFfPXabvRTaxKqy/muA+BrtOIvZSS/jBWxjmY2VZQxR1KAQXUXD7NQTjiQXG8H95k
	 IUpH98XwZOon5wtUK9uWpiQkDI0gcdjdoX7x/k2/DA0x6FyByhJjc2LL7RaNi1KH/d5zN
	 bY+dg+eYVehinFGp4VhWGg9+JaEffM8Ka+07Fp4pzgyWXVefA9OLyufWjvAM6RALR/Vui
	 N8ARroAyaT0/jP6LVliy47e+1jumWJFE+2gwq/CH/fx7O5cANsadk/kT+n6+VgI91bYEz
	 Vz+ctV4xDC0jhm0lypLBJkiPWkrl4kWAGRIoXEN9E0/b+m3b23oT6HkeyYLBfx+YdDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=boDSMesW;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C3A7606A693
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C3A7606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=boDSMesW
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da564d9f2so1806043d50.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434298; x=1797039098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6OpbCpJ+xSurtDNkIhiIXfD5AT8ZUSmSgA0zP8+bQ9U=;
        b=boDSMesWcwRFNQ6Bh5SLtlCB5DOS2fjH5gvmqRn1uuE8QTjD0GgCYAiAyQAEOBQYcH
         3jgPTbUIT4c5gtHFQkBlljSILXZXuHDVs7203vNdj4JNLuEBl5YHOd/oORue4UTHQsl/
         QzeHeiL3fCiV7SVE0ULzGKLn9pfI/aPw0W4d3URDZ3SiOpgIhAeQ8iruSs3keFhXFH/z
         PfMa+iGJ2m17BSklEyLBaquR/WZgkEJk8SO808rFGiW+Zoy3BfBtlDFbs3pecTyYGtzS
         7UXUWDZCluH5ntlHQ2PgNaAkeEuRumMdmLhwsUZ+oON7n4bzvm0v+0oNqNNItGcV+GGL
         77ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434298; x=1797039098;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6OpbCpJ+xSurtDNkIhiIXfD5AT8ZUSmSgA0zP8+bQ9U=;
        b=St8OQnaE9iXQjoYe+ghwT7oFpiVcvNY4HkkVNPhY69k9DyFHH32bFoYMsgMa8RV2IP
         dPAsvy6GiXlmwuVktBZJb3XjQIYY+NMSPMZjKGknniPCpjTIrUfWIZSTXKu1IzxMJG6X
         aNMIG5PhKd6bHIDMsXfRsWzmCUzcLHZhxQbFDqgOwzVMVDb2jBth6v0p7DoJx5b3k7lp
         DUxZAoKDwYvaIMeOf5NWJZPIfsKuRFvN8+Az2tO4P97ivfw3pjXtHN8CS3zCWKi5klMV
         iqJpCSTCjUz4hOBXT0Pd9SZ1C+mSE5g9C/mDblq8mOmkS0lM0lHbWhuDZH/WoP2u9gk+
         zgzw==
X-Forwarded-Encrypted: i=1; AL+hErHA0EpGkMu+5ZkrCglDv1JqYt/eO2j3+YKl2idG6CC3QFLb9Ez8s1YsBpWz+p+GUFVyI9HrtWk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGu7Fbg0+KhF39uiM0FhIoL9YrI4QRsQOBKb49u41qMJJyuJh7B
	ey6hhXAxlBIWKkmKfSh1btvNPB+9Yyq4ma9kU95d9V1U0Rq8op3eNZeB1gJAfe+gYSE=
X-Gm-Gg: AZFdTZdm1rtWfmA5Yq3MvIUioCKugICui11uGY63kGSfa2OHqTT/CJ9S8BkZIr+4Way
	Fg37QFmzpXR01MXEmbY5CAgs86rK3r7Bjz0s/u2of4RtA9u6TcV9huKULIF3PWZte1rmSwpQmeu
	73gsqq91K9DmZ63uHMgMqthQNIIfF7cUQCqVzjQbVFnZw0bpVCgtW7Oy5o8NHcYQEVk1h57GFc8
	JjRYA6+Qg38IXjeVYHfhtxFIREhLCB6LQZjWdfXa+xWuG51A37pj5aLpDgl7XafdIIasUEqoLQC
	l+SKp/sgbuuz8aZ5ajyGEubWwGMa+B2LSNpFVA0dHn7LJz46Q+J6TDhed826JlwoCbYpDC9JdCu
	ZHJGtJy9L2txJ5DqB/aQisRgfNc47StRachg7taluzgKrPSsrGvdHr0nevEXLp2YpPeehqJlMIY
	GZzmMFgA4GCpP3aU7YzB7ThKVhf7S0b5ma8XIVd7JUZkQ6EK2ciWCS1+L6G2VfwepjEjiMfH6p6
	1FtD98c3c/ep108SGtFl5SUPzZVilPL39IiAMjhgc1xRzzll1vgotgEe5InIKWAi1J4KRqrPiXL
	9uF71wRDjlzjuLvdP6YeGKVLdeS92JdT+gFakgy6OpTd0lNPM4bltwfjaMfRcY8XpOLAYZnIHIL
	5JQuLGUDo/La2cxcpHI/S0xcp/Sn4lFfu5pZa1CKmw6lGxcgx5wZ0btCD1abgvt3pHTTxca7dAi
	NYtg05s0+bfRzK6sg4
X-Received: by 2002:a05:690c:6f82:b0:8b5:6331:79be with SMTP id 00721157ae682-8b660d5e13fmr20333807b3.39.1796434298050;
        Fri, 04 Dec 2026 17:31:38 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:37 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Aymen T <atijari00@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/6] hfsplus: validate the partition map entry before following it
Date: Fri,  4 Dec 2026 17:31:24 -0800
Message-ID: <20261205013127.1533652-4-slava@dubeyko.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205013127.1533652-1-slava@dubeyko.com>
References: <20261205013127.1533652-1-slava@dubeyko.com>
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

If hfsplus_read_wrapper() finds no volume at the start of the device,
it calls hfs_part_find() to look for an Apple partition map and reads
the volume header at the start of the found partition. The start and
the size of the partition are used as they are on disk, even if the
partition overlaps the partition map itself or goes beyond the device.

A partition cannot overlap the driver descriptor and the partition map,
which take the first sectors of the device, and must end within the
device. Check this for the found entry of both the old and the new
partition map, and fail the mount if it doesn't hold.

Reported-by: Aymen T <atijari00@gmail.com>
Link: https://lore.kernel.org/linux-fsdevel/45bfa4d7-e9e2-45f2-9e12-a794defae64a@gmail.com/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfsplus/part_tbl.c | 48 +++++++++++++++++++++++++++++++++++++------
 1 file changed, 42 insertions(+), 6 deletions(-)

diff --git a/fs/hfsplus/part_tbl.c b/fs/hfsplus/part_tbl.c
index 9ec21664eda6..4076609c51a7 100644
--- a/fs/hfsplus/part_tbl.c
+++ b/fs/hfsplus/part_tbl.c
@@ -15,6 +15,7 @@
  */
 
 #include <linux/slab.h>
+#include <linux/blkdev.h>
 #include "hfsplus_fs.h"
 
 /* offsets to various blocks */
@@ -67,6 +68,28 @@ struct old_pmap {
 	}	pdEntry[42];
 } __packed;
 
+/*
+ * Check that partition @part_index, which starts @entry_start sectors after
+ * @part_start and is @entry_count sectors long, does not overlap the driver
+ * descriptor and the partition map, which take @map_count sectors from
+ * HFS_PMAP_BLK, and ends within the device.
+ */
+static bool hfs_part_valid(struct super_block *sb, sector_t part_start,
+			   int part_index, u32 entry_start, u32 entry_count,
+			   u32 map_count)
+{
+	u64 map_end = (u64)HFS_PMAP_BLK + map_count;
+	sector_t part_end = part_start + entry_start + entry_count;
+
+	if (entry_start >= map_end && entry_count > 0 &&
+	    part_end <= bdev_nr_sectors(sb->s_bdev))
+		return true;
+
+	pr_err("invalid partition %d: entry_start %u, entry_count %u\n",
+	       part_index, entry_start, entry_count);
+	return false;
+}
+
 static int hfs_parse_old_pmap(struct super_block *sb, struct old_pmap *pm,
 		sector_t *part_start, sector_t *part_size)
 {
@@ -79,8 +102,15 @@ static int hfs_parse_old_pmap(struct super_block *sb, struct old_pmap *pm,
 		if (p->pdStart && p->pdSize &&
 		    p->pdFSID == cpu_to_be32(0x54465331)/*"TFS1"*/ &&
 		    (sbi->part < 0 || sbi->part == i)) {
-			*part_start += be32_to_cpu(p->pdStart);
-			*part_size = be32_to_cpu(p->pdSize);
+			u32 entry_start = be32_to_cpu(p->pdStart);
+			u32 entry_count = be32_to_cpu(p->pdSize);
+
+			/* The old partition map takes one sector. */
+			if (!hfs_part_valid(sb, *part_start, i, entry_start,
+					    entry_count, 1))
+				return -EINVAL;
+			*part_start += entry_start;
+			*part_size = entry_count;
 			return 0;
 		}
 	}
@@ -92,7 +122,7 @@ static int hfs_parse_new_pmap(struct super_block *sb, void *buf,
 		struct new_pmap *pm, sector_t *part_start, sector_t *part_size)
 {
 	struct hfsplus_sb_info *sbi = HFSPLUS_SB(sb);
-	int size = be32_to_cpu(pm->pmMapBlkCnt);
+	int map_count = be32_to_cpu(pm->pmMapBlkCnt);
 	int buf_size = hfsplus_min_io_size(sb);
 	int res;
 	int i = 0;
@@ -100,12 +130,18 @@ static int hfs_parse_new_pmap(struct super_block *sb, void *buf,
 	do {
 		if (!memcmp(pm->pmPartType, "Apple_HFS", 9) &&
 		    (sbi->part < 0 || sbi->part == i)) {
-			*part_start += be32_to_cpu(pm->pmPyPartStart);
-			*part_size = be32_to_cpu(pm->pmPartBlkCnt);
+			u32 entry_start = be32_to_cpu(pm->pmPyPartStart);
+			u32 entry_count = be32_to_cpu(pm->pmPartBlkCnt);
+
+			if (!hfs_part_valid(sb, *part_start, i, entry_start,
+					    entry_count, map_count))
+				return -EINVAL;
+			*part_start += entry_start;
+			*part_size = entry_count;
 			return 0;
 		}
 
-		if (++i >= size)
+		if (++i >= map_count)
 			return -ENOENT;
 
 		pm = (struct new_pmap *)((u8 *)pm + HFSPLUS_SECTOR_SIZE);
-- 
2.53.0

