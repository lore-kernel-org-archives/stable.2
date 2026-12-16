Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428488;
	b=I1KRq6j5CNAM9LhN/WEfNZVgXalTijvhPIuAgJmGayl4atjKFP/Tf/PicN4GefzuB0On
	 L5JNPCSgw5he44f7K5gt0MKCW5LhPtycKxcZPz5tWLB1qEXcJT3xnvZX+tVWKSaam1CU6
	 cGqkcpwcabpw67UovE3gu2cHIBtswLvXfMXIdwMomWHhVz9e5RzhNjY107aI7NnwcHlFC
	 oPC75lFJD1aScpbBBuIDFm3LafJa8JJ+SLCaMJyk3OijsYZJ+P3mAOF0O7QATqRqLt2ym
	 lRjkeW5s+SRBSZw85ZCjZwCyig2HjYLLU11Zx8PdA4JgSP6BNwRJibIiEH4n1sC4jUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428488;
	h=DMARC-Filter:DKIM-Signature:To:Cc:Message-Id:Mime-Version:
	 Content-Transfer-Encoding:X-Lms-Return-Path:Subject:Date:X-Mailer:
	 From:X-Original-From:Content-Type;
	bh=FA7vVk1B+kFjhSL11dksDRSP9uqw+bu+6q0DIvMU1Ds=;
	b=4lxcBC6MWbojLDy4CIwRoLB0M5THdbXjw6Wzc+A+aJUfONNxp83Zu/uCJv38ii481leD
	 h5PkfnPq3ONkUT3O5vAgmvN82eLhVTAgA+9JKhngfIot79SK+rfXC+hfhDtZchA4Xrpg4
	 qMJECsyS7j5jK28z4EI+IygQahV+Wr2BqW9OM0Tht34eOhq2UQ8Ovbvtllf3JlAm8jS51
	 vlA3sk4410U+7y5OB93MLxEVjlSUYG25PrlSXDrx6hQZOJ8M1DjlNtEiBeFBLBCZ8RWJD
	 MHXRJ4e1lj0gwIzcD7zvSlv9ZxhF+IxeYwdvi3gULUqHlm8atJgBlDgU/ACYg8u80gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LA1cZFO+;
	arc=none smtp.remote-ip=209.127.230.111
Received: from va-1-111.ptr.blmpb.com (va-1-111.ptr.blmpb.com [209.127.230.111])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 192E2606A32C
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:41:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 192E2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=LA1cZFO+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797428479; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=FA7vVk1B+kFjhSL11dksDRSP9uqw+bu+6q0DIvMU1Ds=;
 b=LA1cZFO+3AxOrbEK7uLUY8wFeleSw7iAyLIxXU2OLR30Yqv5QGZsbf4iD4FeP0rcU7mGlt
 vm4C/s3gCM8jr70YUOpesEPJhqtCr0qPpmfQjIHR08dfizQwCUlVRawOaYHLT20sFx69VN
 JVF067A+MKDA4lijqFpKmjfYCkUbzBvaJSmIQql1jpyxATkk0n6Zq0/ZyaraE3TtBXHCDr
 Q3a34bvYBpbV1gmZMgKrDfLFYxFAvJZLixJrQ8M0RjMwUMiXazfP/6wQxeOSykxm8yF3Oi
 BcDrtu2SJ7aM5txGm4FWVMmSoNSULk5KaykbQCf9Q6pDwrZbdc7JNKbHTaAs9Q==
To: <netdev@vger.kernel.org>
Cc: "Zhao Gongyi" <zhaogongyi@bytedance.com>, 
	"Willem de Bruijn" <willemb@google.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
Message-Id: <20261216134050.9165-1-zhaogongyi@bytedance.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Lms-Return-Path: <lba+26b2294fe+228101+vger.kernel.org+zhaogongyi@bytedance.com>
Subject: [PATCH net v3] net: reject oversized heads in alloc_skb_with_frags()
Date: Wed, 16 Dec 2026 21:40:50 +0800
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Content-Type: text/plain; charset=UTF-8

alloc_skb_with_frags() checks the page-fragment capacity but does not
bound the size of the linear head. An oversized head can reach
kmalloc_reserve(), whose pfmemalloc retry does not set __GFP_NOWARN.
This can trigger an allocator warning and panic with panic_on_warn.
The original TUN warning was found with syzkaller:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
  Call Trace:
   kmalloc_reserve
   __alloc_skb
   alloc_skb_with_frags
   sock_alloc_send_pskb
   tun_get_user
   tun_chr_write_iter

Callers can request oversized heads by moving payload beyond the
page-fragment capacity into the linear part. Fully linear requests
also need this check, including those from older AF_PACKET code.

Reject header_len above SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE) with
-EMSGSIZE before calling alloc_skb(). This accounts for the aligned
skb_shared_info and avoids overflow when checking an unsigned long
header_len. The common check covers tun, tap, AF_PACKET and the other
alloc_skb_with_frags() callers while preserving valid paged allocations.

Fixes: 2e4e44107176 ("net: add alloc_skb_with_frags() helper")
Suggested-by: Willem de Bruijn <willemb@google.com>
Link: https://lore.kernel.org/all/willemb.2a642f9c61714@google.com/
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Changes in v3:
- Replace the three caller-specific v2 patches with one check in
  alloc_skb_with_frags(), as suggested by Willem de Bruijn.
- Use SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE) as an overflow-safe head limit.
- Use the introducing helper commit for Fixes, covering older LTS trees.
- Rebase onto net commit a219d9ce3b85.

Validation:
- x86_64, GCC 12.2, allyesconfig/allmodconfig, W=1: full build summaries
  report exit 0 with CONFIG_WERROR=n. With CONFIG_WERROR=y, full builds
  fail on warnings outside this patch; targeted rebuilds of skbuff.o,
  tun.o, tap.o and af_packet.o pass without diagnostics.
- x86_64 QEMU/KVM: non-OOM oversized TUN writes change from ENOBUFS to
  EMSGSIZE. OOM summaries report baseline WARNING/panic and patched
  exit 137 (OOM kill).
- TUN/TAP normal, large and GSO inputs pass write-acceptance and driver
  receive-accounting checks on both kernels.
- ARM64/ARM32 (LLVM=1): skbuff.o compiles without diagnostics.
- Selftests: run_afpackettests PASS; tap FAIL (0/3 passed); tun not run
  (binary unavailable). The specific causes remain unverified.

v2: https://lore.kernel.org/netdev/20261208064041.21819-1-zhaogongyi@bytedance.com/
v1: https://lore.kernel.org/netdev/20261129020508.70428-1-zhaogongyi@bytedance.com/

 net/core/skbuff.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 8ac7ad1378a1227699fa26c3c204b4dad251c2d9..76ab0444a7097402fe6f15037b8161069389fd94 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -6964,6 +6964,9 @@ struct sk_buff *alloc_skb_with_frags(unsigned long header_len,
 	int nr_frags = 0;
 
 	*errcode = -EMSGSIZE;
+	if (unlikely(header_len > SKB_WITH_OVERHEAD(KMALLOC_MAX_SIZE)))
+		return NULL;
+
 	if (unlikely(data_len > MAX_SKB_FRAGS * (PAGE_SIZE << order)))
 		return NULL;
 

base-commit: a219d9ce3b857f5ee15fd9c410213d24e78a56e4
-- 
2.39.5 (Apple Git-154)
