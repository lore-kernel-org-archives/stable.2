Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797909971;
	b=1FB/P0ll8Zt8aMf8UK150S7G/PHAZaRdkr9kSCZ2hU2bo6ZDJb1tDu4UD2BQzilOCedh
	 YCcU3g35jX2AG+d3P+/hxD+W38pxPRuOkKsOTn136Vrdf54uKlF1WGOSFL737/4sIgVbI
	 8my44RavkbEfPFtRVjMgvwGjVLQU8rZHGRgNQfe8hePeLv9Xn8yfFTEb+z1lMWRr2cxMZ
	 OYEsXFzvxT+1w4qVjHW4RqbSVk7IaCltyjb5e0ywsf9e/YDDcQXTI6Ze3g1vsXAlQW+k0
	 WYNGa1+RAZcTtJHUPPw0t7RdncYwn794/IOAtKRL5cSjkvpGTDz12i8/0Qu+UEQUsyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909971;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lbCLD0+rffrtTTjaLAsLRMMQVSh7h7B+z4qc0rOvGcE=;
	b=GcucsD7rW7Jh86nfPSTi4wV/Vx7ifw/21PzUYDqDRqZQVG/yucwbOYDZNr7X+yxgSz+z
	 Bf8Gmd4+4xy1xaSi+K/HEtw2eCdxA7PDmEs4rZfvfdPTAD1R1rtTN4fKkSTCEC+W1oqSb
	 AwIVnVp3xQa6GQGk7xtLH4WtxaCGv43DDKjjijs/6qLfenNiqSHPCJaxQkeRuInpABkwi
	 4rKS0NzGaEqpoQ8nHsFvTb3zF9WYhB5InoEqp9YjViPin66dJeJc2B/HfPXNi9ncVPX1I
	 pGU5nBQac5MGuwohegbgQ8+nTiATkSW2cp0OaY0UPAsyUv/0O7651U7MnurWNwdHjvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8TASiBJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5A20606A68C;
	Tue, 22 Dec 2026 03:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R8TASiBJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09C451F000DB;
	Tue, 22 Dec 2026 03:26:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797909971;
	bh=lbCLD0+rffrtTTjaLAsLRMMQVSh7h7B+z4qc0rOvGcE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R8TASiBJBoEaNKwxazgxnwb2lLWnwLBRkI/1Mw5Xj2YGy9wJ/RM3TPjJu+FHTgZLm
	 WR1iq7c2zbcS4ASnlz0ooxFNttGi7gA9hsRvXj6n+vfshMGyFEKmv961xyXeeekCCK
	 GIl3GiDPSwUR26reUedybB6sCkqL9QDCxAdx8rIebmiwNpnM5OW/ZGlRzERT4/kn9W
	 mFplapabALRXxY2Swyn6HVzHT3iDu5Jpt0oIuJPk8Y3uopaUu3vslV16j4fW/z1B/r
	 XqOkPUwzjbwdAlyRs7aYfZQnK9B4K4YjbgS2bzoaqIo5JoNyk9TbzCSYk1gwSTaJBk
	 eW2ggg9Y0HD8w==
From: Chao Yu <chao@kernel.org>
To: jaegeuk@kernel.org
Cc: linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	Chao Yu <chao@kernel.org>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] f2fs: reject superblock with segment_count_nat less than 2
Date: Tue, 22 Dec 2026 11:25:57 +0800
Message-ID: <20261222032558.481855-2-chao@kernel.org>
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

The NAT area consists of paired segments, so both init_sb_info() and
init_node_manager() divide raw_super->segment_count_nat by 2. However,
sanity_check_raw_super() never checks that segment_count_nat is at least
2, so a crafted image with segment_count_nat set to 0 or 1 slips through
and crashes during mount:

    mount
    - f2fs_fill_super
     - init_sb_info
       : segment_count_nat < 2, so total_node_count = 0
     - f2fs_get_valid_checkpoint
      - f2fs_sanity_check_ckpt
        : avail_node_count = 0 - 3 wraps to 0xfffffffd
        : nat_bitmap_size == 0 matches checkpoint header
     - f2fs_build_node_manager
      - init_node_manager
        : nat_blocks = 0, max_nid = 0, bitmap_size = 0
        : kmemdup(..., 0, GFP_KERNEL) returns ZERO_SIZE_PTR (0x10)
      - f2fs_build_free_nids
       - __f2fs_build_free_nids
        - f2fs_ra_meta_caches
         - current_nat_addr
          - f2fs_test_bit
            : dereferences nm_i->nat_bitmap (0x10), causing GPF oops

[   24.475708] Oops: general protection fault, probably for non-canonical address 0xdffffc0000000002: 0000 [#1] SMP KASAN NOPTI
[   24.479253] KASAN: null-ptr-deref in range [0x0000000000000010-0x0000000000000017]
[   24.481612] CPU: 0 UID: 0 PID: 346 Comm: mount Not tainted 7.4.0-rc1+ #102 PREEMPT(full)
[   24.487081] RIP: 0010:f2fs_ra_meta_caches+0x2c8/0xb20
[   24.513935] Call Trace:
[   24.514770]  <TASK>
[   24.519858]  __f2fs_build_free_nids+0x20c/0x1020
[   24.528477]  f2fs_build_node_manager+0x1fbc/0x3210
[   24.531284]  f2fs_fill_super+0x28eb/0x9120
[   24.544385]  get_tree_bdev_flags+0x328/0x610
[   24.550162]  vfs_get_tree+0x8b/0x2f0
[   24.552635]  fc_mount+0x18/0x220
[   24.554761]  path_mount+0x87f/0x21c0
[   24.565384]  __x64_sys_mount+0x20c/0x270
[   24.568122]  do_syscall_64+0xeb/0x660
[   24.606037]  entry_SYSCALL_64_after_hwframe+0x76/0x7e
[   24.627883]  </TASK>

Reject segment_count_nat < 2 in sanity_check_raw_super() so mount fails
cleanly before init_sb_info() sets total_node_count to 0 and
f2fs_sanity_check_ckpt() underflows avail_node_count, while still
allowing read_raw_super_block() to fall back to the backup superblock if
only the primary copy is corrupted.

Fixes: aff063e266cb ("f2fs: add super block operations")
Cc: stable@vger.kernel.org
Signed-off-by: Chao Yu <chao@kernel.org>
---
 fs/f2fs/super.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/f2fs/super.c b/fs/f2fs/super.c
index c8ed294ed74c..cf0fbcee080e 100644
--- a/fs/f2fs/super.c
+++ b/fs/f2fs/super.c
@@ -4136,7 +4136,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 					struct folio *folio, pgoff_t index)
 {
 	block_t segment_count, segs_per_sec, secs_per_zone, segment_count_main;
-	block_t total_sections, blocks_per_seg;
+	block_t segment_count_nat, total_sections, blocks_per_seg;
 	struct f2fs_super_block *raw_super = F2FS_SUPER_BLOCK(sbi, folio, index);
 	size_t crc_offset = 0;
 	__u32 crc = 0;
@@ -4200,6 +4200,7 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 
 	segment_count = le32_to_cpu(raw_super->segment_count);
 	segment_count_main = le32_to_cpu(raw_super->segment_count_main);
+	segment_count_nat = le32_to_cpu(raw_super->segment_count_nat);
 	segs_per_sec = le32_to_cpu(raw_super->segs_per_sec);
 	secs_per_zone = le32_to_cpu(raw_super->secs_per_zone);
 	total_sections = le32_to_cpu(raw_super->section_count);
@@ -4213,6 +4214,12 @@ static int sanity_check_raw_super(struct f2fs_sb_info *sbi,
 		return -EFSCORRUPTED;
 	}
 
+	if (segment_count_nat < 2) {
+		f2fs_info(sbi, "Invalid NAT segment count (%u)",
+			  segment_count_nat);
+		return -EFSCORRUPTED;
+	}
+
 	if (total_sections > segment_count_main || total_sections < 1 ||
 			segs_per_sec > segment_count || !segs_per_sec) {
 		f2fs_info(sbi, "Invalid segment/section count (%u, %u x %u)",
-- 
2.49.0

