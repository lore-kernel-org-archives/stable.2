Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793890;
	b=LbA+xsiDp+GwHNfIRiTofKXX4kUC8xOe2EpSciyIwUd8hyot0WZ+uhutYMYFWssA2Lhk
	 nkI+v/OntnHdm9oCITp71F8Qjlcon6iHJBn7R7sJlr7hZUgIudemyzBdz5Yj8jEIaCxfn
	 uKyzc4v/EZt6vASA+WE56q2TdXNlzvCTu+MdiTZIjR6qGY8U+4mKMRicnq26Usz4v2WOS
	 E/u5FVw4o4tC4sCbEf8eI4CR4Mfldh4tmS7RdmSzxdsNpI6h3ZjFySE1rqHB/8ml8+py1
	 8XKXxMcdXTdwI2pPnf3hww6js7rTxEIoHQA6ML6aRGWILBoEvLMZ5mzSWoW+7qpgCUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
	b=b6ddq1tWHb49CNaUDABqBherTwHQrgDqIiwhWcYui788o+4SBWf8wqgMQM6w+0MAU/Ud
	 Jd5I9B94pOS4mne7yG6unEo6FIXU5tMKpsjaH6zWnPWvgcsP0Sf/+o7lNVe6tgr8ayn+1
	 i/74gmb0ry6VpXahx8Vv9zYUL305cv2Km0cTv2Cv34aXDUqQEAjW0IcjAM1LN+F2AO6UF
	 v6XMaWd5zVTo3/GngHP2UU2okqaZKoSCPAQkdax/tSQUD4yVEAc0VusUhcCKwkuQeQRMW
	 8GblBtCf1K/Mlu+fHNpsI53zT9ZF3ab3p3Wi0GO8yTqPfl/ud5AVwHz62kmwJLdYxVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgxkpsgN;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FAE5606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 08:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FAE5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dgxkpsgN
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a456f1491so2054036eec.1
        for <stable@vger.kernel.org>; Fri, 01 Jan 2027 00:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793889; x=1799398689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
        b=dgxkpsgNkW0bRMJKhBYkQY4t8ICx6Yk6HyCgFEc+l6ZvjtXwL+o5vmq5WQIXEepavC
         JTUexgIimV0HBnOUw3Vz+ki/Ns/qbqzf1oOCayynPHZkSHI1ltS2KN7W3umAZZGHgMSz
         OBtSBpTU11u6Vo7vdGH50FUPsEOozSAWMwbVNWCgjIhmMRGWXDUCWXDAXL5/IGW+tPLn
         06wJbBa/XebyC3aRVVx9p7LslaNUX9VtKvFCeWQRCszz4uGAolQyMSC44tswoOacuUxj
         qNbpcS1kMpr1qe77YAh1vn4LsPUGVduub/Gr6Y6XwQV0kWRQoAaXGA9iRVohZKiOWjx/
         gexw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793889; x=1799398689;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YbWX5wcKIn4WDFcrS6ZIu7lPnXwzvappNQAW3H8Yqlw=;
        b=c54YpNg4kspqILu5HqqB5FIWvhhPlfjBo3ujT2YEKX/Wn4TwzA/0QnUfS+Twv+fYfM
         Rh1FWbvmq2fYuckCque+PqZtu6Aj3mGEjKuurdv7MspsHbiDiwPSuIHDD3Hq1HV/mbXk
         NxF/qpiiviTjTHo7cKaNn8yhj2KR2e08DF00dk5D3xtZyMdx7tpKZK6D32Jv7WwzEXXa
         LMWmSEJu2/JwF6G3c0/iwsBH3k7/VQsXirB/q4W7jQm7XjIoxcWvv89leK6OP81dNJ9S
         46+CMTPO1sOjo2Nye1YEMWjNRafTnTYJmi/TNjuFmav+4kju0HwiKNzlipqm71UqsahT
         fDmw==
X-Forwarded-Encrypted: i=1; AL+hErF8XFgF44B9JGhUqdyRNMh1v0XnYyIHwtnSzgEcmWbPlPNH3790BCCtbBhGyw9pdRp3jki8QHo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuhL+T5vCgLyZe9SHHR8aMuTplZg6/RZufN2H7hUG6U2DhW3o3
	DspnW+g1LSA1ahYHKO/L2ZdKtP+CwJ/PXDKe78AoiQTdlqLRLYDohHKOnEdTPg==
X-Gm-Gg: AZFdTZfeOJ5a9gRwsCOaxaDstn9e/8wfPOQpdFohGFNFCUo4E36ZiiXXD//FylafmvN
	YYhEENAciRgO+jZBsjqwNgNQJ33NJz9YYDOdNFOju/LicIWjTZ7AVbYnQpkpPXLL6brcQQYUJ/p
	RfQDUosYX1at1Gc3jwNxDOWQx2MLHyhdtO5Ap9MwmTqfe8OMHia8sxoGesgcS2HiBd9KQbsMErQ
	mT6gVeEkVxhIJzaG/V8p+4/CLp5uMO8EdTietCKAnsrpUor5VxY9hI81D8nkCe85piSW1uXJHM0
	R7kuaUQS7rTVbNT5ypzOuWmRTsBu8p2JkzmJ2JhVKsssP3oc+hSc2XgmvDDlT1RBMEHmO+pVILB
	IpoEsPH5GLN3qAEceqVJsd5FcFInof16oSS1W3VUWjzYBZQKV8LMSEzPXyuVUNKrBe9MyfwwXyM
	YkuWW4CjCOqY4LmitU77ACsBKiJD8TK9Sl9IkYGyMZVU2BpFhfpPba5GenLWnKoV+yRWIBXrbvE
	SLdAAA6Z/wbuvpJvf2mOsUn1RSdO00BnNbp9s3gdvPb+G0KGGrX7pbXEfzLLfT2XVQw9aGQZPYC
	wc4CAF658DXaqQynRcCiyuP+fuIPmH8LoL06EK4VyKdz9aiPyAZbdaIuXt9C152fstFKfHM=
X-Received: by 2002:a05:7300:dc05:b0:38a:91d3:1ccd with SMTP id 5a478bee46e88-38b182066a6mr45207812eec.5.1798793889274;
        Fri, 01 Jan 2027 00:58:09 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm69213448eec.13.2027.01.01.00.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:58:08 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: song@kernel.org,
	yukuai@fygo.io
Cc: magiclinan@didiglobal.com,
	nixiao@fygo.io,
	linux-raid@vger.kernel.org,
	Prapti Patra <prpatra1782@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] md: move the bad block log when a v1.0 superblock moves
Date: Fri,  1 Jan 2027 08:58:01 +0000
Message-ID: <20270101085801.28026-1-prpatra1782@gmail.com>
X-Mailer: git-send-email 2.43.0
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

With v1.0 metadata the superblock is at the end of the device, and the bad
block log is at a fixed offset from it. When the devices get bigger and the
array is grown, super_1_rdev_size_change() writes the superblock at its new
location, but it doesn't write the bad block log there. md_update_sb()
doesn't do it either, because it only writes the log when the list of bad
blocks has changed.

The superblock still has MD_FEATURE_BAD_BLOCKS set, so the next assembly
reads the log from a place where it was never written. What happens then
depends on what that part of the device contains:

- Zeros, as on a newly extended thin volume or sparse file: the first
  entry has a length of 0, badblocks_set() refuses it, and the device is
  rejected with "does not have a valid v1.0 superblock". The array starts
  degraded, or not at all if too many devices have a log.

- 0xff: the log looks empty. The bad blocks are forgotten, and md returns
  whatever these sectors contain instead of reading from another device.

- Anything else: the real bad blocks are forgotten and random ones are
  added.

This needs nothing more than "mdadm --grow --size=max" on a RAID1 with
--metadata=1.0, no internal bitmap and a recorded bad block, after its
devices have been extended.

Write the log at its new location before the superblock. bb_page always
matches the superblock in sb_page, as both are only filled in when the
metadata is loaded or synced.

Tested in QEMU on loop devices grown from 32M to 64M, with a bad block
added through sysfs on one leg of a RAID1 and different data in that
leg's bad range. Without this patch, the leg is rejected when the new
space is zeroed, and all reads of the range return the wrong data when it
is filled with 0xff or with other data. If both legs have a bad block and
the new space is zeroed, the array doesn't start. With this patch, both
legs are kept, the bad block is still there after reassembly and all reads
return the right data. Not tested on real disks.

Fixes: 2699b67223ac ("md: load/store badblock list from v1.x metadata")
Cc: stable@vger.kernel.org
Signed-off-by: Prapti Patra <prpatra1782@gmail.com>
---
v2: add the missing Signed-off-by, no code changes.
v1: https://lore.kernel.org/all/20270101085420.27847-1-prpatra1782@gmail.com/

 drivers/md/md.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/md/md.c b/drivers/md/md.c
index 73fe58cf261b..6a4aed960b98 100644
--- a/drivers/md/md.c
+++ b/drivers/md/md.c
@@ -2473,7 +2473,9 @@ static unsigned long long
 super_1_rdev_size_change(struct md_rdev *rdev, sector_t num_sectors)
 {
 	struct mdp_superblock_1 *sb;
+	sector_t old_sb_start = rdev->sb_start;
 	sector_t max_sectors;
+
 	if (num_sectors && num_sectors < rdev->mddev->dev_sectors)
 		return 0; /* component must fit device */
 	if (rdev->data_offset != rdev->new_data_offset)
@@ -2507,6 +2509,20 @@ super_1_rdev_size_change(struct md_rdev *rdev, sector_t num_sectors)
 		rdev->sb_start = sb_start;
 	}
 	sb = page_address(rdev->sb_page);
+	if (rdev->sb_start != old_sb_start &&
+	    (le32_to_cpu(sb->feature_map) & MD_FEATURE_BAD_BLOCKS)) {
+		/*
+		 * The bad block log is located relative to the superblock, so
+		 * it has to move too.  Write it before the superblock that
+		 * will refer to it.
+		 */
+		do {
+			md_write_metadata(rdev->mddev, rdev, rdev->sb_start +
+					  (s32)le32_to_cpu(sb->bblog_offset),
+					  le16_to_cpu(sb->bblog_size) << 9,
+					  rdev->bb_page, 0);
+		} while (md_super_wait(rdev->mddev) < 0);
+	}
 	sb->data_size = cpu_to_le64(num_sectors);
 	sb->super_offset = cpu_to_le64(rdev->sb_start);
 	sb->sb_csum = calc_sb_1_csum(sb);
-- 
2.43.0

