Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474594;
	b=RA6ajhlD7AMq7Q+0WfuXrUUhEGs5+idwXcEFXOKHuMCKyaf18X7ijkKrODnvGg3ssAJP
	 VRgygh08ZnsxqmE95p5IIWjzSLGc7NmT6EIAhy3X1gVhn1WStBxCAs5TMZgrUVCg4rekT
	 2mWE+6pHifHED8YiMs0hAgVCm5j9eHxnVYgQbSZRokvp6puEdByAq+FQFF3Cpk+HLYskV
	 R+wkryTLV7zBwOkzEAJ/PLfb1IAjedlz25jS7etLYUYznfH7BcpxB4K8P6Tc38YKMh97l
	 omCjGrMF00oJjqr1vUaafrEMEdPlPlM8gkNK4fObxB6XPyaYVU8RuhopPkVORhHjlBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
	b=aM5k41dAWDP0FpuPXb1wgZ/Rclwi+sdz24bSk5D3/VjJjJKIVOKLtuntJeaL56pm+YD+
	 6YG8gRtfYCvoSPxq/B8K6aEOzj6+asQW0lBOCZEbh3Myhb3HorezRdG7sukNda5yhLp0n
	 lUEYBUoGBMEesO1Tw8pnM/jpk4kj8xPwc0ZJBJND6Lrb5lXE24NH3B1uD5rb3jmetTsNC
	 aLW9YbBhU3tJYTVKg5XxkmPTDm3cbewBhCHV4yj+It1Kn2Gx5df03oC8u6swvg5UfRg5z
	 9ScE466nvByL1EfcUxHTrgq3zaV106gIJMp7jHWlIujtJbCXxtjRCawtrOsI/x1V3mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVrCPaqN;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18106606A68B
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 16:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18106606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVrCPaqN
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-48e94879f02so2025921fac.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798474592; x=1799079392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
        b=dVrCPaqNqh0amtwq+TudOHwQk+23Oy7cVMM+7DprQbgMsUueDpWKaT2NG3scajoTCK
         nGkYDukxWhTFS//Da8/CVlP+E2SFW8aMIjsp9uh7RntMs27pVLr/YPo8yOSg9OBxI3z5
         r4jBT+1tMmaq5VYkMvbjSpyO+MVv0LGJg+It5m3/sXu3LakFCV+cWzpVGAPGh3p/xsFd
         ETQ+6s7itjqne/4hX5BSEde922I3UpahH4f1PVYIjKJg3WfX0yj2AScgDWYyU5qDkJQT
         tz2Kk5UuroKwvktloLGc/O4ahNVlEpI1wQLyq6b5sOzB/QIet5UzHaxA/+pwoXz0RR7A
         Agyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798474592; x=1799079392;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cu2EQCi1QKPn4kiPqwX8PPL49TEx1zn+fYTGHbqjeeg=;
        b=w6HA3/+IuY9sN6jXxG7Xffw3hibsjw31PX5yr+2Fyi/tapcx+c9NULluFlhFGSxMb9
         JArds9mUDxUZNfhxWiPLE6nt4ErXXQRtcpg6I2PyYJtrLyNHNFTDRqu6fN8pitpd7s86
         2ZkaQO7xBR2D7PLyvsUDwW6f9gJYuSjokRu8RaDbRhm6HjupzFcwR75JQKjIou9YxJlC
         O98pLc0RnT8hqcaNNZJ+VLdxzq3pr4594KJUvFUU5kFXf/TPA4BIigQGxiUm6IGktWR+
         nZRsWG4tOm+6G8Tnyl0cTSEplyBkwK7+R6iGMtnFHUay0hRt6ogKeSlZ7ShZ4JJBiR/c
         tq7Q==
X-Forwarded-Encrypted: i=1; AL+hErEZKlXfO/eHvu5CbKmUvE6uQjK1d+40Agxj5ofQ0YgZzRV2WC46eLWDPzqfkOzeoEMmmUEJQxI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFl1optV+UggJGh9xhk3jbY3xp4elEiDi8R6mrKt8MynCOmjdMV
	+A5Y+TjDlyuNwa66XwlHktCtCfbii5cW4n93ZEtd21rrXS4MdswUK0Fv
X-Gm-Gg: AZFdTZfFIesUS3Qr6kXO2fvyqRYDP5mvs3IA1wprjhglBLtHFEBRxT8FhNn+bZJswMc
	DhCUfEqD09pGBCMdwvxpxsqD8wb45widqCTW4ctpiolPa4eZYzzAIiDjRCHsm93fZ39DiAHxf6i
	vss4qZ/j/RJUue/sR7KGZ1RrieG7wktwoIOKr0xjHP3Y/S+q+qH25HtdX6MdnHNDCGG52GkDWII
	CtzvJsJrGiBe/oTVhRJEKKLF3W1O2uIAG4l4XSk2ysp/lnQVlLk1DkdXyI1uJZec/GRuILsZM7d
	uCZlReB4meZTTo1Bf83ojyY/ZCQmgPud1szL+ymtjmPyivWlON+ViPubf3yz2FE+cujVhdn2Zfd
	Cl8xEJ0fvi7tTKa1MlhBNWalPf383aH9AAHjzb3Iq9beVWB72NaTAB8keedVXRFGwzpXmvpXCoa
	pb2+f2QD/v+nDVtB7NzjHirXdUard2UTPuqP6+4dksXwOQsvBN1p0OaUa6+jafpLGtiiWEnXpSS
	gH+TKbeXmskZkg7MYQfv6rHEhaVWwbX1cgZF4zI7dfcGET7Ro8WSpk2fC/+K57enMo+sezKkZme
	eKrwqVTUfnlsiqDdwfcMwDi5fAO6UA1kI4Idy/9FnK3sjIiHWM3iG5blNHtltdUtjpmwEN+COgU
	CvwitWKtyCzwzTw==
X-Received: by 2002:a05:6871:530c:b0:518:c8e:dd3d with SMTP id 586e51a60fabf-51a781deb1bmr16919256fac.22.1798474591993;
        Mon, 28 Dec 2026 08:16:31 -0800 (PST)
Received: from linux (static-198-54-128-124.cust.tzulo.com. [198.54.128.124])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5294c4dc7e2sm6040372fac.4.2026.12.28.08.16.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:16:31 -0800 (PST)
Sender: George Gaidarov <gdgaidarov@gmail.com>
From: George Gaidarov <gdgaidarov+lkml@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: dsterba@suse.com,
	mason@kernel.org,
	wqu@suse.com,
	johannes.thumshirn@wdc.com,
	fdmanana@suse.com,
	gality369@gmail.com,
	stable@vger.kernel.org,
	George Gaidarov <gdgaidarov+lkml@gmail.com>
Subject: [PATCH v2 1/2] btrfs: reloc: unlink orphan reloc roots before dropping them
Date: Mon, 28 Dec 2026 16:15:02 +0000
Message-ID: <20261228161503.3697222-1-gdgaidarov+lkml@gmail.com>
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

From: ZhengYuan Huang <gality369@gmail.com>

When a mount finishes an interrupted relocation, clean_dirty_subvols()
drops the orphan reloc roots without removing them from
rc->dirty_subvol_roots. btrfs_drop_snapshot() frees the root, and the
list_del_init() of the next entry then writes to the freed memory. On btrfs
for-next of 2026-12-28:

  BUG: KASAN: slab-use-after-free in clean_dirty_subvols+0x395/0x410
  Write of size 8 at addr ffff88810acd0810 by task mount/223
   clean_dirty_subvols+0x395/0x410
   btrfs_recover_relocation+0xf6c/0x13e0
   btrfs_start_pre_rw_mount+0x828/0xe00
   open_ctree+0x4899/0x4d1c
  Freed by task 223:
   kfree+0x1dd/0x5b0
   btrfs_drop_snapshot+0x18cd/0x20e0
   clean_dirty_subvols+0x269/0x410
   btrfs_recover_relocation+0xf6c/0x13e0

A power failure during a metadata balance is enough to trigger this, if a
transaction was committed when only some of the reloc trees were merged.

Remove orphan reloc roots from the list before dropping them, as is
already done for subvolume roots.

Fixes: 30d40577e322 ("btrfs: reloc: Also queue orphan reloc tree for cleanup to avoid BUG_ON()")
Link: https://lore.kernel.org/linux-btrfs/20260310075447.2088205-1-gality369@gmail.com/
CC: stable@vger.kernel.org # 5.10+
Signed-off-by: ZhengYuan Huang <gality369@gmail.com>
[ Reword the commit message, add a new KASAN report. ]
Signed-off-by: George Gaidarov <gdgaidarov+lkml@gmail.com>
---
v2:
- Reworded the commit message and added the call traces, as asked by Qu.
  ZhengYuan agreed that I send it and keep him as the author.
- No change of the code.
- Tested on RAID1, on copies of the disks taken during balances: 19 of 19
  copies with an orphan before a merged root gave KASAN or SLUB reports
  before, 0 of 13 after.
- Tested on for-next of 2026-12-28: 5 of 5 mounts of such a copy gave KASAN
  reports before, 0 of 5 after.
- v1: https://lore.kernel.org/linux-btrfs/20260310075447.2088205-1-gality369@gmail.com/

 fs/btrfs/relocation.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/relocation.c b/fs/btrfs/relocation.c
index 4f8deaeab321b..3f5dc3bac0a24 100644
--- a/fs/btrfs/relocation.c
+++ b/fs/btrfs/relocation.c
@@ -1595,7 +1595,8 @@ static int clean_dirty_subvols(struct reloc_control *rc)
 			}
 			btrfs_put_root(root);
 		} else {
-			/* Orphan reloc tree, just clean it up */
+			/* Orphan reloc tree, unlink it first and clean it up */
+			list_del_init(&root->reloc_dirty_list);
 			ret2 = btrfs_drop_snapshot(root, false, true);
 			if (ret2 < 0) {
 				btrfs_put_root(root);
-- 
2.56.1

