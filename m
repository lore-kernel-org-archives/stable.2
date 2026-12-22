Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909973;
	b=lIYKRNkwZNRXyHWLopxPY94p7Tzmja7wGlI0obJ02INPE1/0Okp5urycknWTZnCGGJKB
	 c3BpjfWgoV0Q3019D4swe5AnDoOJbxdwip0gZ4PL00soeZnMd3FcHoxWBTil0FdXU+9lH
	 pbVlKJZ4XbqopAxieHqKurW1x3anDnx4SxVVaEVqhO1IFLxdGv8qffMx/iFvhr+rNapAE
	 HedjUyD31qflOfX3CfqM0Hlsqsr5utGXO7y/vvxEfU9SDAHDgi6GH3T8cT5vNjSo3mxcE
	 uQfqXJEws5RbEfT3ptoESHHdEa40mY9Af6YZwOhAu7rSTb5figixY8hm3x7vrLUcLHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YS3loSoN+NrWIJgMHf+VdqGYrSn92jcTAFbHzOJ1C2E=;
	b=YK2wKsWLYR7i0YXipOpCGrI+oiDUOn2dtc4T2cRnYQnHrqkKvk9ij9kAQlj99MC9GWF+
	 D5+OIYgXLvYRrsRz5RgmZFkFbbmRjeXKKPiRo2yxl/4fMg6H7CmUbyLPWVZZbx6Ne11aQ
	 NVhjR227C9kLSO7nOkTtLC47VV8CIc1lcBHYKKpTWnTZLYawfNeKea92jeVPxBYjb4Kdy
	 pYG7z3Sn/tbhImpxHUY2HTSoIllS2AZ/AMT5JlrYeLItgpaYSb/IYfy7+kpHV5U0CuUmJ
	 9KKLPM007ak0UYhhz5qhTwQn8C69ZfZdqgiYECOaB6TekyOfSkbyfFAcqJVmljRaeFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McThHPPk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FBA1606A339;
	Tue, 22 Dec 2026 03:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=McThHPPk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A59F11F000DC;
	Tue, 22 Dec 2026 03:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909972;
	bh=YS3loSoN+NrWIJgMHf+VdqGYrSn92jcTAFbHzOJ1C2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=McThHPPkVpNlptELz6sS2nJzIGEwmtExtD1lHehOOfeX0aP5INXCnrbkEzD7Ff1zy
	 mi4hjjyGBd5JlMSN2EPgU5SOIN+lu3BkaQyz53X2auOSCf5eWFPEcnrExZZGOPzn5M
	 lDwhw8TCc4M80wIO3uxR5v2rB7mDC/PcIUIJ18MZIxPx9mEOrcOKlaI/4ZLiwl3zKF
	 XSqgGW92v6JRBgGDHCeUK60ieV7YUubGHIBSgZGNOCdJtdD9iNRyQ8MCoPneCsHFSQ
	 TRrC5eopYw/bTnj1BM3lwRQgGelEW8Nu0ltV3+MA9Dfl52NB4o9c/aHF2VLdy+racY
	 AgH5FIrweyaCg==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] f2fs: reject segment_count_nat that overflows total node count
Date: Tue, 22 Dec 2026 11:25:58 +0800
Message-ID: <20261222032558.481855-3-chao@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261222032558.481855-1-chao@kernel.org>
References: <20261222032558.481855-1-chao@kernel.org>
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

From: Chao Yu <chao@kernel.org>

Both init_sb_info() and init_node_manager() compute the total number of
NAT entries in 32-bit unsigned arithmetic from raw_super->segment_count_nat
without checking for overflow. For example, with 4 KiB blocks (455 NAT
entries per block, 512 blocks per segment) and segment_count_nat set to
36874, 18437 * 512 * 455 = 4295083520 wraps to 116224:

    mount
    - f2fs_fill_super
     - init_sb_info
       : sbi->total_node_count wraps from 4295083520 to 116224
     - f2fs_build_node_manager
      - init_node_manager
        : nm_i->nat_blocks = 9439744, nm_i->max_nid wraps to 116224
      - init_free_nid_cache
        : allocates 9439744 free_nid_bitmap slots for the huge NAT area
        : while f2fs_check_nid_range() rejects valid nids >= 116224

Mounting such a crafted 4 KiB image succeeds while allocating ~2.3 GiB
(under KASAN) for the 9439744 free_nid_bitmap slots. Probing the wrapped
max_nid boundary via open_by_handle_at() accepts 116223 (0x1c5ff) past
f2fs_check_nid_range() (returning -ESTALE) and rejects 116224 (0x1c600):

[   95.784876] F2FS-fs (loop0): f2fs_check_nid_range: out-of-range nid=1c600, run fsck to fix.

Compute the NAT entry count in 64-bit arithmetic inside
sanity_check_raw_super() and reject superblocks whose count exceeds
U32_MAX (so both sbi->total_node_count and nm_i->max_nid, as well as
nm_i->nat_blocks, stay within 32 bits, while read_raw_super_block() can
still fall back to the backup superblock).

Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index cf0fbcee080e..d72369f45e61 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4139,6 +4139,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 	block_t segment_count_nat, total_sections, blocks_per_seg;
 	struct f2fs_super_block *raw_super = F2FS_SUPER_BLOCK(sbi, folio, index);
 	size_t crc_offset = 0;
+	u64 total_node_count;
 	__u32 crc = 0;
 
 	if (le32_to_cpu(raw_super->magic) != F2FS_SUPER_MAGIC) {
@@ -4220,6 +4221,15 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	total_node_count = (u64)(segment_count_nat >> 1) * blocks_per_seg *
+			   (BIT(le32_to_cpu(raw_super->log_blocksize)) /
+			    sizeof(struct f2fs_nat_entry));
+	if (total_node_count > U32_MAX) {
+		f2fs_info(sbi, "NAT segment count (%u) overflows total_node_count (%llu)",
+			  segment_count_nat, total_node_count);
+		return -EFSCORRUPTED;
+	}
+
 	if (total_sections > segment_count_main || total_sections < 1 ||
 			segs_per_sec > segment_count || !segs_per_sec) {
 		f2fs_info(sbi, "Invalid segment/section count (%u, %u x %u)",
-- 
2.49.0

