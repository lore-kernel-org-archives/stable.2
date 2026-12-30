Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798630713;
	b=L0VJRxHzOY1cvPhBlcHxp9F7vbOpav+hmnkxFh0LEfUiI/a5KbhUZyccvF9aSmkVZmUl
	 WiCIYbbQEVmzmwee1ePa/haj1tY99xM7B3NOKGps7OtHF246zMVwysl5qDAk32pSpEV5x
	 pMCIEzXwlt7eiHxsYb9lJHURuRuL6wZG7nAJXUNhATlpFnX+ynsrvi5wIdl+Q9PVjTcSW
	 eCxYh2fvv42eNKmqKOordJOSn4dpFMHw/+xEtxdLTW4o1wlk9x5WpPfh+fmVfzyP3zP1J
	 7hCqNE/ZCYjIwl6YHFCfmbxbJktbdKXCask56B69qgZmzXNJpNC9hrmbB2eo/Kx63OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798630713;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
	b=RSfBknWS5tMzd+785kU9+zqGfUkFbtofujUnaPDrGTU9Yk9cfsCuN/FoSLqChktC5ruU
	 txsvbPodSDQI9dTF47LDxVZEs26egNNKK7YNcePfO5lEqqujxEP8w9rkLlpLSKozXDkJa
	 eXpfaHtIN4nOJdzrI6pAObydkkccxA31c1qEa1TNgWgEX0r51AXqCvVE8jJdTUPAHxP2j
	 mgbuoQH19ynUT3Yjt5hykmbWvokJaeWZ+oPRtJWh+98HrA19U/lyEAlhhakpQOnMaJa+w
	 vWAYESbCY3hnSxxB/Qa2sE0OaIrLf1UT7jpMojcQgozFMAVintnm1Mb0/uwv+YTi3Ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCOBiz4;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37A3606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 11:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37A3606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fTCOBiz4
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so11601928eec.1
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 03:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630712; x=1799235512; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
        b=fTCOBiz4c4SR/MgTidM4D2hnNkhUhsxaMvS6tZCM2UskGEKZHqFLkQ1fCc1vPGF8SC
         FNkuF2pmPrNRw8IjrDst5ismCG49Kk1QUAFTbTlIlRENbLwkHPTG885jmeyQu8ZYL8p9
         3R3iDQvLaa4Wwy605FS94ONyrVABAUB7NJXQMuM47rVqOe5uy9JKvNY1wZKNKrw9kO6q
         b8DIgmyhuVsr8UeD7xu2XKYKqDnga7n1XEqIL1nMXeG7Jyx6BLAKgnzrvwp27DDshEGW
         64nCp0UxVWE1EjZmstXya02VIthFmh+l02gXyDAfaDqRhiPMfR2FQkQm8S25VjzI0I6m
         Y+6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630712; x=1799235512;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5bLD0XKp6lERI1R6IuRxuPvNY4swl207c5f9Y7+WJ4=;
        b=eb5JAGIS8HmPSKInMh43Qji1fHruoXf/cIq5FToyEQGcAKNxVIs6Go0TeVwTtCIUjN
         9NxJWM41stT3FZN2XfTcZKJOQ+X5sZGMXzSFxydqOdYF92wROHa5WHzbGGkwpuIQ+4Xy
         7F1YCDzS2hL4NMrLtr7GgZcWjelsEBjiAm2nNihXz6rne1cacTu2f/HdLEHJYz/h5lvD
         yAkg69VoXvNSanBaAsEXfldnCGlyV2ZWUkF5avyjOyx8qFsOEYXERf0wLWwGmmPsSElF
         DcQYWezNBehkUwS/auegtSG7ddJ1SKO0Duy8RF/6yweZv5mFB4Ln8ZCHoXg5AMMrRLIF
         ZFTA==
X-Forwarded-Encrypted: i=1; AL+hErH31YpfrWoh+Hsgzp0sL7ZF3VCuMRmBoXx5BY3mDIvGyLFp82/xKWYKnzvu1SZTu/9CpLh3nDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uENDp6B6Wg+oMbsRZer0iDjU6dv9D+aI98LDRb/zBXYWW8boAhO
	znwTy6E6AgD4+uB1E+FbOPB8rDHxTDOFxvsenF5FNhSdds0lyUu/RnxjL2dn+4TffFY=
X-Gm-Gg: AZFdTZfddPxwNjQVqq9oFPIDZswZOgxvrouVL9f96O2NEf+sU1oJ7tKVcXCefXAwLtC
	+FMtlfmEcQwNgiKgkzXYAsZpVwtU60EwTL1cd8Gk/sJ0founy1hMnK5+Rb7WVFLxlesP7ZybLCl
	mL/e8iq30lV8g4UIlxh16X0AX1TgTuEGV/VovFgdZjUTCF2g/wrHbpPC0+vE/g9HzSUtbTTb5b2
	mwiBDOeDLTVlwFLYEXlevx5L8Ci4sIL2KBt20PsVF8o7apLHwaoWc5QVVgJ1ud9daMcZ1WI8hzu
	oioBwwTThrmHv/ZVVshsG+9bnN8XUpIlpZlgs9cnTf9SiG608JpMxmiqSDCXmyxooHIQY979R57
	VeAB1SarhRMRvdQj2nl1qCaYkXwMZG9tSFjg+L64z2jbBLRMiVm/IoKO4ATQcw5pdwf9g7D8RPg
	y6eBaUM+o/cgN4chubkyAHMm4YTPQuFGKPY3VSBfB7VcmI3tar2pAwiRJHlqYemkBkmpKpLBVq5
	0s5f9fcpwBj9s11DrZXPngoVC55lu6a8qFs+4wIoec2ECnXFG56GEQCyoErz0C4oypAtDJP9USR
	TEKjZHLcBR7XY47y+qq4l0tV6qJ/FF0EYPAIgDNVcko0IgiCZseDEIYSWaaOhGyau6qqu2uhkcU
	b+T3w1aZwSg1C2loHxwNP72m6d4Rtm0hpZhsx646FVuwqTYsrIw==
X-Received: by 2002:a05:7300:4349:b0:387:5117:e0 with SMTP id 5a478bee46e88-38b2785a3c2mr39596621eec.7.1798630711687;
        Wed, 30 Dec 2026 03:38:31 -0800 (PST)
Received: from DESKTOP-2E8F1OB ([2804:1830:101:301:a145:af4f:3d95:d6f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm46843864eec.6.2026.12.30.03.38.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:38:31 -0800 (PST)
From: Davy Felipe <davyfelipe34@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] hfs: release allocated blocks when extending a file fails
Date: Wed, 30 Dec 2026 08:38:21 -0300
Message-ID: <20261230113823.200-1-davyfelipe34@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

hfs_extend_file() reserves a clump in the volume bitmap before it knows
where the new extent will be recorded. Two error paths return without
releasing it, so the clump stays marked as used and belongs to no file,
and each further attempt to extend the file leaks another one:

 - hfs_add_extent() returns -EIO when the offset does not match the end
   of any extent in the record. Only -ENOSPC is handled, so both callers
   fall through to "out" with the clump still allocated. This can happen
   on a corrupted volume, where the catalog record reports a physical
   size smaller than the extents.

 - On the insert_extent path, hfs_ext_write_extent() fails while writing
   back the cached extent record.

Nothing refers to the new clump in either case, so clear its bitmap bits
before bailing out.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: stable@vger.kernel.org
Signed-off-by: Davy Felipe <davyfelipe34@gmail.com>
---
Hi Slava,

thank you for the careful review and for testing it.

Changes since v1:
 - also release the clump when hfs_add_extent() fails (Slava)
 - Fixes: now points to 2.6.12-rc2, since that case is older
 - add Cc: stable
 - new subject, as it is no longer only about writing the cached extent
v1: https://lore.kernel.org/r/20261229135901.763-1-davyfelipe34@gmail.com

Tested on UML on top of mainline (not for-next), with temporary module
parameters forcing -EIO in the extent insert path or instead of
hfs_add_extent(). Two files are extended in turn on a 20 MB HFS image
and then removed. Free blocks, starting from 40305:

                   no error    insert error    add_extent error
  without patch       40305           40001               39985
  v1                  40305           40001               39985
  v2                  40305           40297               40305

The "insert error" column does not exercise the v1 hunk, as it gives the
same result with and without it. What leaks there is the second case:
after a failed truncate, hfs_add_extent() returns -EIO by itself (74
times in a run with only v1 applied), so it can also be reached without
a corrupted image. The v1 hunk was covered by the test reported with v1
(39969 without it, 40297 with it) and by yours. The 8 blocks still
missing with v2 come from the hfs_file_truncate() problem, which this
patch does not address.

I will look at hfsplus_file_extend() in a separate patch.

Thanks,
Davy

 fs/hfs/extent.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/hfs/extent.c b/fs/hfs/extent.c
index 03f8e974fda9..feb216eba744 100644
--- a/fs/hfs/extent.c
+++ b/fs/hfs/extent.c
@@ -453,6 +453,8 @@ int hfs_extend_file(struct inode *inode)
 		} else if (res == -ENOSPC)
 			goto insert_extent;
 	}
+	if (res)
+		hfs_clear_vbm_bits(sb, start, len);
 out:
 	mutex_unlock(&HFS_I(inode)->extents_lock);
 	if (!res) {
@@ -468,8 +470,10 @@ int hfs_extend_file(struct inode *inode)
 insert_extent:
 	hfs_dbg("insert new extent\n");
 	res = hfs_ext_write_extent(inode);
-	if (res)
+	if (res) {
+		hfs_clear_vbm_bits(sb, start, len);
 		goto out;
+	}
 
 	memset(HFS_I(inode)->cached_extents, 0, sizeof(hfs_extent_rec));
 	HFS_I(inode)->cached_extents[0].block = cpu_to_be16(start);

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.43.0

