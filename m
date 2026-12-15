Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355494;
	b=O4kGJYKbg+8597ap1tgJK2xvfVcaYacZoTv1MZ8/XUVv2N0sFmLciroNOg4qQMt6F2lh
	 2cRoy20cGkfsfOdwrIWyU4FG8fKbet/RRNY18idmTvP2Pie60f7+2z2v15w4H/aifYioh
	 fDnGXVQZTeqeArtkUn8PeArNnObuV2okAQFSBjsPXdoOOlIpR3a3cgPkkwI+Bew5rJ3ka
	 loTdMLHgdbLgX2NL7Nb+JnvZMx7n1T0qORSIhFKffGF1xe2PnN6l5aJbRnyS3NrfiXWFo
	 E8RMs9hUhizPCViccJKJFiPL5ARCPxOwUcznT4R5STmEuE0iu8cU3Qx8sQfx3dXalGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355494;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=9G16JS/ILOrsEys6vuj00PZ1iG26z5jc7v1IXDylTZY=;
	b=JwrBq7fNECcKEwVDwo9Vl48YhXgQdqUSiRinIKXPnm6eA+cDj3gKFdqMEHkklEnmGFV5
	 NNNxjGoNNHYmcQl4VVgkBWxBLwT4jxZlNxuVo1tl/LkJ6/CgpYchTrF2iIvX/7gZzGuHl
	 7bNfeGNMJ3LAizk4CLfiroTisd03OFLX7XCCWd4igLYQbdiouMRxQScGXu3skshX/v+OM
	 lmnBlsgUS6H3Y287vkDZF7chj0UsPrK8dDAgzO/9ILDWfuacpBnE81haS+1SwrV6KtKSf
	 6RigqrqWv5g5A4NPv1Mol28YClw73/iYq8CEJqalGk3rTLahqsxrgeM+VZ8Fid8rRJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoIuSCVd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B25A606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FoIuSCVd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D743B1F00936;
	Tue, 15 Dec 2026 17:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355494;
	bh=9G16JS/ILOrsEys6vuj00PZ1iG26z5jc7v1IXDylTZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FoIuSCVdC5UnxgExTcuP0XMnj8RVnA7TB3R0SCksaSbtp7HpGmfjN69y3DH9U0l6v
	 4zq3KsojoEUSP7BEpo40uytaiUEttagtJBOPaJ5rlHMkB/1s3d2Dpteoa1wKcuI40l
	 1LVdRDi2Y7KaroRZsqSKX7y9qL3cv6+j+i4hCySUJPrZdWce2ei2vser7Gqfsj4xoZ
	 4J4stUoYc4lyfniT0mK+jlWadjnQn7r8k/Oa+edjmmRSLe2TEhUhhglKavyi9EqFjd
	 /doQ+gfU3SycGcvETi5t5IDLkHCPfLkynXXyNiahgRQRCnFW9PaKHDlsJh1jYdKkG/
	 c+k2BPrNuQWiQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Oleksandr Natalenko <oleksandr@natalenko.name>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Rafael Aquini <aquini@redhat.com>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] mm/swapfile: really fix integer overflow in swap_show() and swapon()
Date: Tue, 15 Dec 2026 12:24:51 -0500
Message-ID: <20261215172419.946865-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121518-scrabble-wispy-37d4@gregkh>
References: <2026121518-scrabble-wispy-37d4@gregkh>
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

From: Oleksandr Natalenko <oleksandr@natalenko.name>

[ Upstream commit 190936e7a5da594ffcc3bee75eabb586a3866443 ]

One of the enterprise customers uses 6 TiB of swap, and the values
reported in /proc/swaps as well as in dmesg are still not correct.

Cast si->pages to long explicitly so that the bitshift in K() doesn't
truncate the value to 32 bits.

Also do the same in swapon() for the same reason.

Link: https://patch.msgid.link/20261118112610.122799-1-oleksandr@natalenko.name
Fixes: 642929a2ded0 ("mm/swapfile: fix an integer overflow in swap_show()")
Signed-off-by: Oleksandr Natalenko <oleksandr@natalenko.name>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Nhat Pham <nphamcs@gmail.com>
Reviewed-by: Youngjun Park <youngjun.park@lge.com>
Cc: Rafael Aquini <aquini@redhat.com>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: <stable@vger.kernel.org>

 mm/swapfile.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

[ sashal: Widened the result of READ_ONCE(si->inuse_pages) in place of the upstream helper that returns long. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/swapfile.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 170f0d45a0758..2f7e7a0f74deb 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2649,8 +2649,8 @@ static int swap_show(struct seq_file *swap, void *v)
 		return 0;
 	}
 
-	bytes = K(si->pages);
-	inuse = K(READ_ONCE(si->inuse_pages));
+	bytes = K((unsigned long)si->pages);
+	inuse = K((unsigned long)READ_ONCE(si->inuse_pages));
 
 	file = si->swap_file;
 	len = seq_file_path(swap, file, " \t\n\\");
@@ -3203,8 +3203,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 		  (swap_flags & SWAP_FLAG_PRIO_MASK) >> SWAP_FLAG_PRIO_SHIFT;
 	enable_swap_info(p, prio, swap_map, cluster_info);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
-		K(p->pages), name->name, p->prio, nr_extents,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
+		K((unsigned long)p->pages), name->name, p->prio, nr_extents,
 		K((unsigned long long)span),
 		(p->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(p->flags & SWP_DISCARDABLE) ? "D" : "",
-- 
2.53.0

