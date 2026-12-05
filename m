Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434301;
	b=u0WlBC/QPiZi2Ao1wkkuzALAWHOd99RzWfCW1bdpfqX4qxjbJ2FBNxWOa7MTmGQLN0FZ
	 /f/rDs1aNj0SN08N3YDnCYi5ZiF8N8fdgn6BcIP03Zmt+uPdSC4pHeF/ByBQyrD4476cp
	 1OP51FMT0MhSR7LHKZZlHvESrSYuQy+x866axd7W396HY91CpzH/r9pscvfsZm7WEDmOq
	 FAtrE9NohpLC8BKI/YlaFuzMrHWGKLLC3pkwYHBeqjEmQyeck/l/OQ8NvAERbrcHOGD1J
	 BS/l/74zBcM95e/rsnuRRB1gn6YKEzA64jAKBWIdsLMzhvj9qAp8UiahJpHnVQYahyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9FpQp34NFo0fMCaONOV/1a5GtrW9Uc4LJ+JZ5E5LyHU=;
	b=xaATRG5DPJjRqU1YSAmcOPC8JQZqG/BlLju9c/TbWEK8U+TzU5ANTI/jPh7gTgaXpm+W
	 M3sA89nWbqd1xAn9OEnMbKWI+v9sxtnZMlz9y1I0+OpsOQXuvxvobQP5nq34bjz2YBRnr
	 to7bY3bKqBmbOPtOAYHIviN2PXfBT1hI1cWzswfZWQtI2ZLVnAJ2+piIwB7d/vxzDZzoQ
	 gN2r7QKH09CjBLsVadsHM7W1pM1aq2ZU1BTF4p4KbchfzDTpmv5WyKI7mbHP2EfaPjpf3
	 kVmRc/VM9sz2LKNT2BPgQsg1DpbExIhDLUbcg5TgpxQe0ApOkl2DUYizvkxpSHCGJ3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dubeyko.com;
	spf=pass smtp.mailfrom=dubeyko.com;
	dkim=pass header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CoG1jILa;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B092F606A68D
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 01:31:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B092F606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dubeyko.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dubeyko-com.20260707.gappssmtp.com header.i=@dubeyko-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CoG1jILa
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b315dd057bso9455797b3.1
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 17:31:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dubeyko-com.20260707.gappssmtp.com; s=20260707; t=1796434300; x=1797039100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9FpQp34NFo0fMCaONOV/1a5GtrW9Uc4LJ+JZ5E5LyHU=;
        b=CoG1jILaOxmlXUscCcVhuAOt6DHO0cdonUteY0+N2JkY6081nzFAkZs52cKrsLlOy2
         AueobShV0jdnLvBKqPtwfM4uCD1HgwPMWFMiwtJc521lCZDGbof0SGnc3bJm7wNMB9t6
         XBeyEL05YD+WT9b5O9DDWIe1ntKpCDaR2S7hZQyIB6CDVnV/UWlL9S1M2LNxftdkmohI
         QGttRFWVH71d5yCw/GPbyoYV60NwHSRru8irUlPgM9G683R6L/vVoEkN/bzJHxc0CB1S
         foYE8vsGnC+SuX8gDOCsfAhiT7DsK0mgEDCeg5K3ctruTE61QV+xOxZBKBFvWbMDDMpB
         IXBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434300; x=1797039100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9FpQp34NFo0fMCaONOV/1a5GtrW9Uc4LJ+JZ5E5LyHU=;
        b=uATfYsOogRANgR7+WXKwMf0phX18VanFbJdhoQUIGbcKs7/gD7zseuUzcebwrJ6R6t
         lPNv9rsBikZtISGqVRJmNdlDilxVgOOXOLxSSquMhQX6cuj0kJstKdHuYa7UCfSMzP7Q
         Ho+oBE0yeIQ68d40KAN0UTSS5o+7gJXDRWKZ4ZQSF5GN/c6MI0oBcXvorUevA92r3OK7
         xCJkACUkVMf86OSxD7WiT65rW0vKazU78dQQgNV1GBgv1kyif4usUqfXxen5E2Jcbnl6
         /LGuFNjtX6hlJ+0cXMZNMxXbvu7OpEW/WJmj0PAfvbNUarAgDHqOVjkEq/2UIyOGY2SK
         2J1A==
X-Forwarded-Encrypted: i=1; AL+hErF8kAlF8FOuERrzkZ76qHX2RNmB510/nzxB6xH9IgGxp6gFw+RH4WYeaSQ/OsOziso6MkILmvE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQjqVBXGnE8g/v9iA9ETJXq3UdpT8opDfACVa7jIqfWdWeT3xp
	6KLmWNGroOfC93QCnqpHd53oV+K/XK1PwW1nVimgjVzqv+jgkTyFkzBjG4287mDsVEI=
X-Gm-Gg: AZFdTZfcZJADkWTMKGJfKoiXCyLqzQCSTVNnJJbgOmnd+ihX3i0u3Re+EXCqXgfd5Gj
	7Pl5lkIATkywYdM2G2tOvZBSpW+Rd/EXu9Ahsdx+3MwrEf+OOSY/BgMpbnLyjtJv8p11RlqVR38
	ttbO1vaPmSFehrQ3vsayT3HBzcrAzSqwu7vNyOlUnRUjWQrfk1vqq6AMUzrP4KpbLW3cYUXCBxe
	oo9PtAyEGvAMJnX0XGjETd2+RjiOFxzJee4sL5B8h7QUMFkDWt91MKvnpoMylc/Wv7QPa6hq9qh
	JWsBm9BcCgAb84hoG/yR2hSriEVT70kD4gsjT0j9KlY4Z/ViQ0tYIRee84+utuH0MAhv3wI7Z+B
	9fT3POdDtFLSPMaT6dBtzAHOD2HmqpH6v+Rlav8AVh7tdJYJf2XKRawwnn9LuLlPC3lC58Hi8rr
	zNYQ3AMDZvSnAKahCNYCSSVNqFNkBDfX2JbSM/nHllv0gzSEnagt80dvfADBuH+IM5mQauFLMBk
	4YCrjUu4cVc/xlWzOzu2YkTZE78I/FU0LMVxY7YYkz55A7v02FhSlljeJLXfuJGEf8x+8v83YWy
	Hwc7YiS9tLiLXfg8vceF1Wt7yRKA4P8F2WOSGZnM0UHlVWYpXg1ZtjFpYdmfufEZHb0j6GM0olc
	/9jpJzDFt6GGhZlh2ok6LiXvyZOUhmS+f00lzoGldGWVFzol1lTm9dDdqNtWJ3ix5r/1SCYU=
X-Received: by 2002:a05:690c:6182:b0:8b4:dba5:f101 with SMTP id 00721157ae682-8b660d9a90amr19842367b3.52.1796434299860;
        Fri, 04 Dec 2026 17:31:39 -0800 (PST)
Received: from system76-laptop.attlocal.net ([2600:1700:6476:1430:d9f4:eaa9:479c:5d66])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e183acsm17228137b3.45.2026.12.04.17.31.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:31:39 -0800 (PST)
From: Viacheslav Dubeyko <slava@dubeyko.com>
To: glaubitz@physik.fu-berlin.de,
	frank.li@vivo.com
Cc: linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	vdubeyko@coreweave.com,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	Aymen T <atijari00@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 4/6] hfs: look for the MDB in the order of the on-disk layout
Date: Fri,  4 Dec 2026 17:31:25 -0800
Message-ID: <20261205013127.1533652-5-slava@dubeyko.com>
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

hfs_mdb_get() looks for the MDB by rereading at part_start until it
finds the HFS signature, calling hfs_part_find() whenever it does not.
hfs_part_find() moves part_start by the start of the found partition,
which comes from disk.

For an Apple_HFS entry with pmPyPartStart = 0, part_start does not
move, the same partition map is found again, and the mount loops
forever. As the MDB sector is read from the buffer cache, the loop
spins on the CPU without any I/O. There is no iteration limit and no
signal check, so the mount(2) caller cannot be killed.

The on-disk layout allows only an optional Apple partition map at the
start of the device, whose partition contains the volume. Follow it
instead of rereading in a loop: look for a partition map only if no
MDB is found at the start of the device, and require the found
partition to contain the MDB. As there is no way back, the mount
cannot loop, whatever the metadata are.

Reported-by: Aymen T <atijari00@gmail.com>
Link: https://lore.kernel.org/linux-fsdevel/45bfa4d7-e9e2-45f2-9e12-a794defae64a@gmail.com/
Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Signed-off-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
cc: Yangtao Li <frank.li@vivo.com>
cc: linux-fsdevel@vger.kernel.org
---
 fs/hfs/mdb.c | 31 +++++++++++++++++++++++--------
 1 file changed, 23 insertions(+), 8 deletions(-)

diff --git a/fs/hfs/mdb.c b/fs/hfs/mdb.c
index 277de712f9d4..d17d7f9ac4f5 100644
--- a/fs/hfs/mdb.c
+++ b/fs/hfs/mdb.c
@@ -142,21 +142,36 @@ int hfs_mdb_get(struct super_block *sb)
 
 	if (hfs_get_last_session(sb, &part_start, &part_size))
 		return -EINVAL;
-	while (1) {
-		/* See if this is an HFS filesystem */
-		bh = sb_bread512(sb, part_start + HFS_MDB_BLK, mdb);
-		if (!bh)
-			return -EIO;
 
-		if (mdb->drSigWord == cpu_to_be16(HFS_SUPER_MAGIC))
-			break;
+	/*
+	 * The MDB is in sector HFS_MDB_BLK of the volume. The volume can be
+	 * in a partition of an Apple partition map at the start of the
+	 * device, so look for the partition map at most once.
+	 */
+	bh = sb_bread512(sb, part_start + HFS_MDB_BLK, mdb);
+	if (!bh)
+		return -EIO;
+
+	if (mdb->drSigWord != cpu_to_be16(HFS_SUPER_MAGIC)) {
 		brelse(bh);
 
-		/* check for a partition block
+		/*
+		 * Check for a partition block. The partition found must
+		 * contain the volume itself.
+		 *
 		 * (should do this only for cdrom/loop though)
 		 */
 		if (hfs_part_find(sb, &part_start, &part_size))
 			return -EIO;
+
+		bh = sb_bread512(sb, part_start + HFS_MDB_BLK, mdb);
+		if (!bh)
+			return -EIO;
+
+		if (mdb->drSigWord != cpu_to_be16(HFS_SUPER_MAGIC)) {
+			brelse(bh);
+			return -EINVAL;
+		}
 	}
 
 	HFS_SB(sb)->alloc_blksz = size = be32_to_cpu(mdb->drAlBlkSiz);
-- 
2.53.0

