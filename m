Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797532405;
	b=WRtYf/c45b7rQUKqJDKrx7vEXzb5u24orB6NRLsrSfHVujd8DdrYogoSGmLcHDsbaoBE
	 YnZkFxkl9gUJt5lYAKOkbkBqwvl02THIx3HtKCtFL6RF8t32VJopAAiM1DENL3om0K+XF
	 vpQRh22hsSe0uC9cUqMZMnQ6zPot4VN6xbCHjFcYi0gI+Dj14/DjhG4pi+odkalXDfmbu
	 CPdXZrPVm4Qyeoz6QFMgaluNYrOAbxkq+sCOSBRvDm9Kjk2GzznsaEQAWiAYgmRM/C2cK
	 1wh12uVDRc+aG5C/lw6/wiinsLlshVkR1AmjFEkFCn2c58TMmvQAKi1SKmvcQAgVnsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797532405;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/ha+A1TJu2IxTqRHycqLnPGrXmpO4nd0FITQKDHuDHU=;
	b=0+fEH1Y/yIl03Nz9GXkP/gBv59OSHFj9Md/wTE66x5T10IXf28TxMjx8zs473QJv8pCZ
	 xO17nCTBLLRRNZOIhzzpwxuMAhcFvtDSHNhJA3U8llOMe3QBUatCQOJ4ywSjp+356+SHx
	 0HKOH1i9YQDJSBxPolvS2MKC3BKH6YjMflU4q9emoTIBSMUTlKmgNr7BajrOuOGrkJUhR
	 nuifI77uYJxl2B+L503jbv/t8Yn0MtrG7z8MUM9VfbC1W821ZQCff0kfB6wgzeKgUPDYF
	 p5EwbyJh59kTesT+cjQEWGa/Uj0WB0ZFuIwerQZ/MaemD5aTUMtCPFMwQNzDdDZ2aqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hf/VnNhQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14C0606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:33:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hf/VnNhQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488D41F000D9;
	Thu, 17 Dec 2026 18:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797532404;
	bh=/ha+A1TJu2IxTqRHycqLnPGrXmpO4nd0FITQKDHuDHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hf/VnNhQjTvBYZ7STY468WQYEnWh1h6/gGvLlPmC6AEbaWagC8erZ2OMHSmyy+H3D
	 u9j1o0I14Zq1zsl37lEOUVx1LgHsqrMkDI+2xTw/lA7KFDHUmvAQxGdJiByN8eg0yG
	 KSL5/BYF4f3/bfcyMvVZUz0mvs9sbEzn/gT5fyuSDWFxN8fp71XVT8prrOoxoz/gNO
	 8H/1ZBE2ctzgSllWn38BJlZFHLvwEZsD494EyMZfw0HTxrvbrDwYBuFXhqQUcn9oEw
	 aUyY6hxWxp+gdoeZWmex/kacJ7xIxxRiFot/67TqMRSYDFJJJiOAPwWlc1GR5RS9VQ
	 IOn5lqY9tRbfg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Jingyi Sun <1045704958@qq.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] perf: Avoid 32-bit truncation of pgoff_start in perf_mmap_aux()
Date: Thu, 17 Dec 2026 13:33:23 -0500
Message-ID: <20261217183303.3518126-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121611-semifinal-fiber-44f6@gregkh>
References: <2026121611-semifinal-fiber-44f6@gregkh>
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

From: Jingyi Sun <1045704958@qq.com>

[ Upstream commit c9ff120c9d6f2f38b029552bb24bd9d8158766bf ]

In perf_mmap_aux(), `pgoff_start` is a pgoff_t (32-bit unsigned long on
32-bit architectures), while `aux_offset` is a 64-bit u64 read from
rb->user_page->aux_offset:

    if (aux_offset != pgoff_start << PAGE_SHIFT)
        return -EINVAL;

On 32-bit kernels, mmap2() accepts a 32-bit page offset (up to 16 TiB
with 4 KiB pages), so `pgoff_start << PAGE_SHIFT` truncates the upper
PAGE_SHIFT bits before promoting to u64. As a result:

1. A valid AUX mapping with aux_offset >= 4 GiB matching vma->vm_pgoff
   is falsely rejected with -EINVAL.
2. A mismatched mapping whose vma->vm_pgoff has non-zero upper bits
   (e.g., pgoff_start = 0x100002 with aux_offset = 0x2000) wraps to
   0x2000 and bypasses the offset check.

Observed on QEMU ARM32 (multi_v7) with vma->vm_pgoff = 0x100002:
perf_mmap_aux() returned -EINVAL for aux_offset = 0x100002000 and
returned 0 for mismatched aux_offset = 0x2000. With the u64 cast,
ARM32 returns 0 and -EINVAL respectively, matching ARM64.

Cast `pgoff_start` to u64 before shifting by PAGE_SHIFT.

Fixes: 45bfb2e50471 ("perf: Add AUX area to ring buffer for raw data streams")
Signed-off-by: Jingyi Sun <1045704958@qq.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/tencent_40A131780634A296AB532F77305DD80A5B07@qq.com
[ sashal: Replaced pgoff_start with direct access to vma->vm_pgoff. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 285f55ec794dd..916fd41dde8b0 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -7370,7 +7370,7 @@ static int perf_mmap_aux(struct vm_area_struct *vma, struct perf_event *event,
 	if (aux_offset < perf_data_size(rb) + PAGE_SIZE)
 		return -EINVAL;
 
-	if (aux_offset != vma->vm_pgoff << PAGE_SHIFT)
+	if (aux_offset != (u64)vma->vm_pgoff << PAGE_SHIFT)
 		return -EINVAL;
 
 	/* already mapped with a different offset */
-- 
2.53.0

