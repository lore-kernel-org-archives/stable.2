Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748904;
	b=gcgN+1aX6UaGkBCwwFjINFci94BupV8Fn/giWmbWRV3X5rFs30QyQHSJXvLACJNZL8gu
	 Whfj6U6tHfjQV5yufXwxp2onm6uEnISfxO1s7hXUF3Xjn9ezkt13w+oQ/kDLw0OpHCpfq
	 4rGw9gBQ1OOlQZ5Iadcn9DVixNd3bNFRi6XSx4bSrVThf1gb7ggqeW0clK9OFynvitb0q
	 yMKg4fQxJvE2VTVUM1/qxJ+eHoIK52wRCJUQwy8ShHHQwhcM5DfJV1ArSd80uihXsPhrw
	 PlR2lWifC7/lHr2ntuQh8tsHPKCW9IUYX/u6Q/QtQhOSNOKd4POphnMgDdLkzFxDTug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748904;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
	b=qgXhXYUzpmT6teIiLSAVONwzOHeqsQWPs4TCa6Igf4liKv4ScuzV71bsCdDRGdqTd+Ci
	 SaGl3oMMM+lLfJPBN6yP1QuD/k1oSxVcOLFlmIcUOeHKGGM0gJO2ucJ+Oots2hnVSu+L7
	 4P8URppF19GCYInzm+t0iJKTp5ix2yTlUlpXixha9jidLCbRjrf6DozW86ikP8QG4rJgz
	 NsRidX7c9QYXEOjO/raWVRLNOlH4C2e7cNdBzO5tAiTC8bVwlsWIuynYrT2f5hD55+8vB
	 +RnUP/JlQIhDbhF2Q0q/709irsipuY/yvjASMYOMoVq1Kb5If6Qj9V+jrWlr3EIcRSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E725606A31A
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 06:41:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E725606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=buoidEdJ
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f715e64388so1662865ad.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 22:41:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797748903; x=1798353703; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=buoidEdJ2+iSqJCMuYWsmv5rSwOnU1Qj8QeDPBvjO+rk9VVH6cwthgjtLkTxk5T1lA
         03TfN/PZmyiXsVPPDet9+Ip3ZyW+tOReACgEOYadfLRS8kocLH62VV4UUeceWMegrN8X
         ILV2p3gO8+xXMRiS7tnC/CGkkdvnh+1SyoeflYdtPgCuqkt/MDplnrUHemZouUzr/7P3
         klquvSCmTV9DtL7G+GihUn4oQQMCB+GzlQ4ileDrD2f/CcfQOT8wzbnC/sQa71cOTis5
         GZEBIlGa21mIC/ECNepPbd3bVYBon7LIRSMuRGfhS+SdfFLVDg3LgNh989elljoRj29S
         IpMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797748903; x=1798353703;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qXoL3QFiCH5dlGzzz6U578Igw8moqbvXf5ZukANviuI=;
        b=vVzVy9hja5CumLLs98e55F04bSLP0AtwrmdVMybixuFiOtKtFpo118wWrw52JoRHwt
         uM9KzQGNUPUtc8lQ8zjjXXHbpAuThlp0vcgeuAEpOeI2bI/o/Onek2rUmLnFLeTE7027
         BMbOQeQK2mhekMRWf54AshOnjQYkRudyNMeuuokc7JWCgqJzQz7P/Gs892ypIhevOCsV
         +Qiin+nShgSrEsTgH3M1ATspjAxOYpM9z6HzHHIt/AWka2g6/LIS3pijAmytTKVB3Tsu
         dk7DHYmXSXGDvEPutupnSYndW2naNNuYUiAxXiYGrgid/akvfnhW84vsw+HCf7rbfTf+
         jrcA==
X-Forwarded-Encrypted: i=1; AL+hErGjEDC2sJepzwy8ayewzFmFIaZIB0x4fktyqma8UmBHdPtV6hgPenEPdZ7xYK+YlmiMSK/Nsxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxE8dAyWXR1oJck2iSXvJGfyuBoF58ki6/8pOJStlXszzHFKqM
	9ekyNQC6Gmv8++2vW4SObbPl9A5WaslEBbrYhs5UaH7+xtmXYosoOxp1
X-Gm-Gg: AZFdTZeFN9vC5N54G0CsJq1KiZ/PC1oa8mqNNS1Rm9Y5gSufAvHf5DIcAKeuD0wxpP+
	rX+ilqE6Rqunjn53x+mKdPvIuCsexxHlkKhEanwuk9dGRpVYZT4Rh2l+FSHl1Z81m+6yejXnK/7
	+cYTPlziqjzzHIaXE6AaU55goG2SM/kN3uxdrNvlMDDp1BLfL09Wu+D5f04yQs7K69noLlw8Hhp
	QFQlovdpy/Dy+eN9qUzToeMQtLvQ88wSypi6kGU+J8ZTUXQLFaGkoaVFrLuHY8XjFo/okiE9YTp
	upXsyY+VxRb769tNBHJMPkCBAYn1tCpuVo7+3/1sPB0T+rb0omCorAGawiuuaImqzIvXw8Zr4pP
	yBKGZdSSI8pOon8fzOaApREv6xTCmv7LYEo9IXtPOtEWOa9BCgHl6K32sBpp+0j3rg+XHb0gVo9
	fNRz4P6BNRqra5SMsqjiucbuMmTtrgAbBwrwDEA+lH8kd00su5zAnEaIRAj0baNdmVeNDUjSx4q
	CisZCOxrefHovOk/pMkzUGU/ZLcxDnnNjKWWX3AQ2KXBwgIU7SHxz6huRN8jnLvw62Up9WeYG5v
	EPA3sxfEQffKZOctprWQn5PKLW6n0/QCat45fQ1zJ57fgiyZ5l8DTIvnnw/G9b0vynWNhNhRJCd
	xKpnRUt6CKN2I9TuIbcegplY=
X-Received: by 2002:a17:903:2983:b0:2db:733c:fd1f with SMTP id d9443c01a7336-2f58f947332mr27433505ad.8.1797748903518;
        Sat, 19 Dec 2026 22:41:43 -0800 (PST)
Received: from NV-J4GCB44.nvidia.com ([103.74.125.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm21584505ad.73.2026.12.19.22.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 22:41:41 -0800 (PST)
From: Jianyue Wu <wujianyue000@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>
Cc: Jianyue Wu <wujianyue000@gmail.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-mm@kvack.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] mm/swap: skip swap areas without a block device for hibernation
Date: Sun, 20 Dec 2026 14:41:06 +0800
Message-ID: <20261220064108.9457-1-wujianyue000@gmail.com>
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

Attempting to hibernate a system with an active swapfile on a network
filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
dereference.

Network-backed swapfiles have no underlying block device, so
claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
__find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
kernel, automatic hibernation crashes in find_first_swap() and
SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
the NFS swapfile precedes a valid block swap device:

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:find_first_swap+0x64/0x80

  BUG: kernel NULL pointer dereference, address: 0000000000000034
  RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70

Skip active swap areas with sis->bdev == NULL in both lookup helpers.
Regular swapfiles on block-backed filesystems remain eligible because
their sis->bdev is non-NULL.

Verified with an in-kernel loopback NFSv4 swapfile:
- NFS swapfile only: automatic test_resume returns -ENODEV without oops.
- NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
  /dev/vda, and automatic test_resume skips the NFS swapfile and completes
  snapshot write and restore on /dev/vda.

Fixes: 21bd900572f3 ("mm: split swap_type_of")
Cc: stable@vger.kernel.org
Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
---
 mm/swapfile.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 697ee88f7010..b3dfe68d81f7 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2308,7 +2308,7 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 
 		if (device == sis->bdev->bd_dev) {
@@ -2495,7 +2495,7 @@ int find_first_swap(dev_t *device)
 	for (type = 0; type < nr_swapfiles; type++) {
 		struct swap_info_struct *sis = swap_info[type];
 
-		if (!(sis->flags & SWP_WRITEOK))
+		if (!(sis->flags & SWP_WRITEOK) || !sis->bdev)
 			continue;
 		*device = sis->bdev->bd_dev;
 		spin_unlock(&swap_lock);
-- 
2.43.0
