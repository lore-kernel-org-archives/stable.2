Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.113
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917944;
	b=rXEP/ia5rNyL1rVoSfqjuHx0ZCmcnTCj5onl70WUXK41UC88AVERkYS6g4oZP9okkVXi
	 qoJGChq48wzUoBbbxB+frdONhOIG4WL021k7HUvcDb8Psp5lYKP2XGau5qQoFM/wFuIXd
	 6IE+ZJFoFbjWW/ghhk2ujB8KJ/tFjPFjSJSfndna+hLwDvBM9xSo0G6f0hdw9OWguvPI1
	 rlH1WQcJc+gWf7d6C/ATs1DlRKn1IY16AnlewUdNZfKOLBUP6ByitCBuB/N2hQkvr5ZvD
	 zWGDZ26DC8RuKyItV/kNA+D2cRxMQFELz4bhLieWyBwWHmueVSgQKPjH2fgbTDu7MEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917944;
	h=DMARC-Filter:DKIM-Signature:To:X-Mailer:Cc:From:Date:Mime-Version:
	 X-Original-From:Message-Id:Content-Transfer-Encoding:Content-Type:
	 Subject:X-Lms-Return-Path;
	bh=pjN+ykfGG6wgHMfBjUlVq97lCbwitzbnv4vorEy7WuM=;
	b=VxklQlIuy5ySP3JROyF8YllbWUEfuYZCRUahOi10AMo+DCIQgf2BsbzDsCs5kX6Hh58o
	 PWGjgt9TZ8iw3UrQE1SPWtiDMZ78SV24gLnK7kKUtR6D/3R6JI0yEb9G0L5RKuxszUnEF
	 kb/NcoRo0mCGXTrVx2lvo+om3+7O5og1qM0QFvWt4jBSFLxGUpVTj3j9IqqM/JiCnQ8Jp
	 3tRo7egK7Gnk5R7vp3TrRudjcV8hmdU7iRO0m4tnhftlArrZV15t4PUtex7K9UWofpUR8
	 eOVYfcl9i/PEogavzM2r/jB744mXNrzSVa3Eof/s77PRsXJvuDeC/hGj/oSBGf3UKqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=F01avAuy;
	arc=none smtp.remote-ip=209.127.230.113
Received: from va-1-113.ptr.blmpb.com (va-1-113.ptr.blmpb.com [209.127.230.113])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA7AE606A31C
	for <stable@vger.kernel.org>; Sun, 29 Nov 2026 02:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA7AE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=F01avAuy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1795917937; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=pjN+ykfGG6wgHMfBjUlVq97lCbwitzbnv4vorEy7WuM=;
 b=F01avAuyw2QqVmHY4qUE9jByiivLZ8UirjKJjM1iuY0X47KeaEH9VRfmPqIb+NytzKGCBB
 Rvq+Nx1qokF3G2d+1rK8SiW1S3/UKc14TceTBU6ZVDsVo4sLDYfgh0EfrUkadZWLkKxGe+
 3rbRo5pnkX2qx3gFjV6xDpyQUwOWsi3slocz5Dzo8x/ctOTkFG1SeXyPtLiihvVP/ysXA6
 aibYqwkHbVyGdVqwe5E02v23W6c5l6uMDvenHS6mJX43FbjpO4xNzhoKEuQAT2yEk+a9Bw
 Eh+CEPQs3Q1gjKeyaycwG2sSM1IhtybCLze5dEuHX4N8wQI/xKmFTVLjImNhrA==
To: <netdev@vger.kernel.org>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
Cc: "Zhao Gongyi" <zhaogongyi@bytedance.com>, 
	"Willem de Bruijn" <willemdebruijn.kernel@gmail.com>, 
	"Jason Wang" <jasowangio@gmail.com>, 
	"Andrew Lunn" <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, 
	"Eric Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, 
	"Paolo Abeni" <pabeni@redhat.com>, 
	"Haishuang Yan" <yanhaishuang@cmss.chinamobile.com>, 
	"Narcisa Vasile" <narcisav.kernel@gmail.com>, <stable@vger.kernel.org>, 
	<linux-kernel@vger.kernel.org>
From: "Zhao Gongyi" <zhaogongyi@bytedance.com>
Date: Sun, 29 Nov 2026 10:05:08 +0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Zhao Gongyi <zhaogongyi@bytedance.com>
Message-Id: <20261129020508.70428-1-zhaogongyi@bytedance.com>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Subject: [PATCH net] tun: reject oversized skb head allocations
X-Lms-Return-Path: <lba+26b0b886f+a2f420+vger.kernel.org+zhaogongyi@bytedance.com>

tun_alloc_skb() moves payload beyond the page-fragment capacity into
the linear head without checking the resulting allocation size.
If the head exceeds KMALLOC_MAX_SIZE, kmalloc_reserve() retries
without __GFP_NOWARN for tasks eligible for pfmemalloc reserves. This
can trigger a warning and panic when panic_on_warn is enabled:

  WARNING: mm/slub.c:5459 at ___kmalloc_large_node+0x111/0x140
  Call Trace:
   kmalloc_reserve
   __alloc_skb
   alloc_skb_with_frags
   sock_alloc_send_pskb
   tun_get_user
   tun_chr_write_iter

Reject requests whose aligned head, including headroom and
skb_shared_info, exceeds KMALLOC_MAX_SIZE with -EMSGSIZE before
allocation.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Link: https://lore.kernel.org/netdev/20261108180953.67715-1-yanhaishuang@cmss.chinamobile.com/
Cc: stable@vger.kernel.org
Cc: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Cc: Narcisa Vasile <narcisav.kernel@gmail.com>
Signed-off-by: Zhao Gongyi <zhaogongyi@bytedance.com>
---
Full W=1 builds on net (x86-64, GCC 12.2.0) passed under
allyesconfig and allmodconfig with CONFIG_WERROR=n. With WERROR=y,
baseline and patched builds failed on the same existing warnings.
No new diagnostics were observed after applying the patch.

TUN/TAP selftests had identical A/B results: TUN 7 pass / 84 fail /
12 xfail; TAP 0 pass / 3 fail. Geneve and interface setup failures
limit regression coverage.

 drivers/net/tun.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index ae05b1e58..771c8bba8 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1570,6 +1570,9 @@ static struct sk_buff *tun_alloc_skb(struct tun_file *tfile,
 
 	if (len - linear > MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER))
 		linear = len - MAX_SKB_FRAGS * (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER);
+	if (unlikely(SKB_HEAD_ALIGN(prepad + linear) > KMALLOC_MAX_SIZE))
+		return ERR_PTR(-EMSGSIZE);
+
 	skb = sock_alloc_send_pskb(sk, prepad + linear, len - linear, noblock,
 				   &err, PAGE_ALLOC_COSTLY_ORDER);
 	if (!skb)

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
