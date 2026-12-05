Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434303;
	b=OrTsPYv0EvZJnZQlOXvSCLosIVG+jZrqvKmW92//MUTM7cyDyz9ltDeQD39iQNuPqWQL
	 vrM2U5UorO5MAiqgq93W4t3h9EPKi1t0XROuQv0FabRhK5FtqSuWpUkSeAMZGMeXNjeEC
	 gHKfkvplqWGRD98vCB59ZQWnyrVphXtqieU5MxzZ/YeMNURSqg+U4L1UZuKzZ7DUM56aS
	 N1AX2G+CNS3eVCxnPrTjRJYiMSKBOAOs1XomXjsxpOMpcoDh/+ESk+MT2oGaA33xCVNpj
	 NSRKQML2iGaqZ8FcmyzQ/8YOAb1NMu7Hn3LZG84L57pZT3sUgPUtmkCxom1DYzzQAFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7rAuG1yncFvGvj7SkIG4E0tpkWPeWfXnqC3pza8P4EA=;
	b=zNfiVep2v9/ygnyxxZ2HTvKmb4U5di8t0vFS9mUX3gi18jsvSoaCZRcDWIH8pCTHnNIp
	 dvnSpVFds26zCkrEp+bUGu29zoK8sXJKJ8YwnBy+dihiQ09Jka7Y6S40R3tmTFwVEO8br
	 cEWbvtOOrDxraKcwn7p90RtY8A3OXTCgfbsRYoJAwVkaDPOFwzLUwTC1BnBtWQ83ZXj79
	 cgtJqQPTcZhnrVvyOM3tuDiwAThKnNoMu5GFPuaenrYJ2znyo1OXgG5ScNbLQDg6nV8aX
	 xuKEumEDWONWKQiEwjcMUjY8XGWNjW8x3CWfZDmdRdZJr0AA7jDMUyG3IOdu291lEyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RE51DOwp;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB5AD606A6A9
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB5AD606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=RE51DOwp
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67da3d03263so1568669d50.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:31:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434302; x=1797039102; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7rAuG1yncFvGvj7SkIG4E0tpkWPeWfXnqC3pza8P4EA=;
        b=RE51DOwpCEccbFJq3phVITS7lembxRTCCf0RzAAT5LSpbLvz4jbs6oxQPTTE5dEp0x
         n7JaQIvRO66PqOSacE8afjtFMWLL1s+D+yhcjP0qaUt+aOajoTHP8tG7C8n1h2+D7pSH
         X8si36KhGZsgiJJVVueZ+iwXgT8S5EEAW4fHz1DFcBueWbe4ALNq2GgLEpeLCbDu84EI
         5rVMaT+C6mkzD4ANsuaBt7llshev2yf6NejTTnQ9VLTpsd18YwhBa+jLFmXviDXyQxAP
         zs8MCgtV2za648dSkVhk7CJGemm6Yz4getxTQDNL2XWrdCHYd5tu9XmwD3UZmbUuHKr8
         8T9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434302; x=1797039102;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7rAuG1yncFvGvj7SkIG4E0tpkWPeWfXnqC3pza8P4EA=;
        b=zVDQr8wbTXoVhbGrg5jTU79dh8v99KGd3itAN6eYmsq2ybQdnLQPECYhnyV2+tYabD
         RH0OGRnIRPdZaRHgOgsyL1hUBUOesFYHYbJYOo85huQ9UTLuHUETv9IAKyGrOpHDM+vO
         GtFspVyeHOeDBDdf/9YXbxOeP4oOBbIU4W0hLcZhyUkjCHIoVEXfoDMi2D3PFu31fInG
         KWOn8HOfl8EkDCGvJ7C28DMN8lAdF8Y/g1M/JgbTpUB+aTEiXDEdLi57bMV/jqyaJ9GP
         nkaKF9hUSqDYKH/P/CP8KAIomzOI3YdTuvo44UGbehWm2+7ooj0fASeEvtibsXQXVF4m
         Z9bA==
X-Forwarded-Encrypted: i=1; AL+hErGxdyqr7sCA7BdSAs+tX2aaE7SxYQIbb1bGm8ziKbt3gNOH7YTtVk/Y25qUxEUz/mtI1shXyKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3YUM/eOTp/Zf3d2kXfv0foLAlnFxzhMODvtq/8cj68nmeN/xs
	w7bcPIwtWRlBLazOiVsHDQyd6Uax1VY6ZZI3SlMrZjvRGk0sNNCT584lwYlxpTjBA0A=
X-Gm-Gg: AZFdTZeJMSZZUG/Q6cM5z4Gdxm8euPNoj4zLnQrl0T4dmc1m1qy6aGOsyqjir+vJzO/
	gR9yD4z/I+QQGauSOqqUcVDDtfZQ3v30mkmSkOGb9ombp/NF/KHIlBcpfT/cqoZOyG0X5NwDKpS
	izOYQc6sqVUumAbfTJKx1hLi7QPlR5rqATSXrb0zsJeMWFLM2uNeXyflQguSG5i423qf/inzrui
	rvJc6mUT2Tf255Lu04CDKogVCXhH4PZD3iE7EUPYqhpUEMIDpoo2jLwDE6hD8t4c00IUi53xskt
	xJdO2gUFh0cJudQvTAGH88Q3T5A5/JY0Q6JZwwL3l2GH1mbXZC3/H/t+M0KnHmOtMYmg3406+3W
	AOiNZbSENPgdPFgtqUJIWhMdKOPImmJgsrgbkBdaL1P1RhHhpry4aWpcKP5zfChV6iANFamMHIH
	ktavtgeiD8cA/DgeqPNd0WJVjdEtYr5oT+PM5fwZZ5dW0iIRsMxFqFWO+8V8klH1WQEzrpS1mIA
	mQl3sWL3FP8Z94S2zb8cYwGDy7koiKDmeq9WXhHCEbgvhMAW3VKEBORgDThzL5df9X++E/QtxdA
	b6mnzeZL20iITH8wpAZDvjW6x7Ut+8HjdQxCmzgPx16QhpjlllHI6b41FwAITGFD3qU4nKaZxJz
	OiqFYyQy+S5qdZv3I++oYkVARfsjcJo1y6X6DMDETY2JJeWhUcUEgs8Xlu4w2gbY6JLoux6lD
X-Received: by 2002:a05:690e:47a2:20b0:674:1fdd:6116 with SMTP id 956f58d0204a3-67f7242507cmr891094d50.100.1796434301928;
        Fri, 04 Dec 2026 17:31:41 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:41 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Aymen T <atijari00@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 5/6] hfs: validate the partition map entry before following it
Date: Fri,  4 Dec 2026 17:31:26 -0800
Message-ID: <20261205013127.1533652-6-slava@dubeyko.com>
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

If hfs_mdb_get() finds no MDB at the start of the device, it calls
hfs_part_find() to look for an Apple partition map and reads the MDB
at the start of the found partition. The start and the size of the
partition are used as they are on disk, even if the partition overlaps
the partition map itself or goes beyond the device.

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
 fs/hfs/part_tbl.c | 53 ++++++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 48 insertions(+), 5 deletions(-)

diff --git a/fs/hfs/part_tbl.c b/fs/hfs/part_tbl.c
index 36add537d153..05c4c360bd68 100644
--- a/fs/hfs/part_tbl.c
+++ b/fs/hfs/part_tbl.c
@@ -9,6 +9,8 @@
  * a patch contributed by Holger Schemel (aeglos@valinor.owl.de).
  */
 
+#include <linux/blkdev.h>
+
 #include "hfs_fs.h"
 
 /*
@@ -49,6 +51,28 @@ struct old_pmap {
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
 /*
  * hfs_part_find()
  *
@@ -80,8 +104,18 @@ int hfs_part_find(struct super_block *sb,
 			if (p->pdStart && p->pdSize &&
 			    p->pdFSID == cpu_to_be32(0x54465331)/*"TFS1"*/ &&
 			    (HFS_SB(sb)->part < 0 || HFS_SB(sb)->part == i)) {
-				*part_start += be32_to_cpu(p->pdStart);
-				*part_size = be32_to_cpu(p->pdSize);
+				u32 entry_start = be32_to_cpu(p->pdStart);
+				u32 entry_count = be32_to_cpu(p->pdSize);
+
+				/* The old partition map takes one sector. */
+				if (!hfs_part_valid(sb, *part_start, i,
+						    entry_start, entry_count,
+						    1)) {
+					res = -EINVAL;
+					break;
+				}
+				*part_start += entry_start;
+				*part_size = entry_count;
 				res = 0;
 			}
 		}
@@ -96,9 +130,18 @@ int hfs_part_find(struct super_block *sb,
 		for (i = 0; i < size;) {
 			if (!memcmp(pm->pmPartType,"Apple_HFS", 9) &&
 			    (HFS_SB(sb)->part < 0 || HFS_SB(sb)->part == i)) {
-				*part_start += be32_to_cpu(pm->pmPyPartStart);
-				*part_size = be32_to_cpu(pm->pmPartBlkCnt);
-				res = 0;
+				u32 entry_start = be32_to_cpu(pm->pmPyPartStart);
+				u32 entry_count = be32_to_cpu(pm->pmPartBlkCnt);
+
+				if (hfs_part_valid(sb, *part_start, i,
+						   entry_start, entry_count,
+						   size)) {
+					*part_start += entry_start;
+					*part_size = entry_count;
+					res = 0;
+				} else {
+					res = -EINVAL;
+				}
 				break;
 			}
 			brelse(bh);
-- 
2.53.0

