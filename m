Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355148;
	b=CCPD0Lusrh9XMfT4KRTQKTSf0WmbRWq/1lrmXZTmPkLm54NlGcp3T5wu4yBd1r9qfq8V
	 5g30sv+zQRxeHSY6U6xwSV2WdwZYs4JLe+3T4718T7EP1OA4erPWHMfpyf1wXWaXMrCxo
	 jC9JtbnnTmHysly9Ch0DKZ4h7AIu+E9RVjtKomFUeo3KGEsJd7GdZYBHOhUdAQ/+fSKlx
	 0F3uVbYRTzRFfaW4igtozGahArHO/GqdH2E7PvyLTHGXsXsLX6/+NG94EBqIx7RkIp/QP
	 c4gw0a0945iqJZk5lmfyYWkUsORkxJicn5/HFCoZ/QarN0rbPHlhkH+4usic7KTq26A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=xyYnG5EvfLV8O+yGd5DUX1tmkjkQ4U5USyFSoutOjvM=;
	b=kBEc8D5y5TvJLZ6FIGIrnO6GVwbQtT6a7tjSptBo30uI1Vkd/9NF0fmuoWfwbAN+VBcQ
	 3wevjWh/Xbg0qtKnxytLm1+cwUOQKWvAvF/GDTvDP+bjk6+Bly+ogf5eD6x1yQNzgR6mr
	 Ez/7cHRHqWCnjDQW3SRh77vDOy5vcgGwWD0iuUIWrWm5kq+9p/5O0FGek67lDoHuLawro
	 o4FxkCNseK1Q/WMy7l4U2XZ2hfyWE3qcc1cGrGGMlq+Z61EvwUF7w2sixDql2UWJ+VS+n
	 2cGeygITGaDT91EeO2yfJZQI5PNcB03LaP5rsyd9/cdZqbj5h5gqNJNRVbH7pCDCAhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sx9SQSn9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 187F3606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sx9SQSn9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6BB001F00936;
	Tue, 15 Dec 2026 17:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797355147;
	bh=xyYnG5EvfLV8O+yGd5DUX1tmkjkQ4U5USyFSoutOjvM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Sx9SQSn9W69l9e7pBuSkvVGXXIABQTCEa45k88X5AZmoM+szZPkHVxQGv2Px4UWzr
	 e7P2Y+FS139JjyyJ49Xj72/gfDsGZWbx/QD0Jvzdr9giHmkf2PZsqbGJWQPlz2c9TX
	 dTB7eosPgPWhHMi/n+i/tCVFAYjaw92OnAUaDt/XvYSXoyIjxTdkK5th9T0oxM5h1n
	 Rqplzbx313OfrDapbil8JTqEfbrQjwsnmUSMVHR+BGUAT0DKi8HX1VZnl8beNMHwSU
	 pJ2qmTFdsvSkp6cfZ6IC2KhA+h2By9IsHxH2UKWjL7MyyAQpP5iXYk3MEP07dbNPWl
	 qFvFdTWD+SW4w==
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
Subject: [PATCH 6.12.y 3/3] mm/swapfile: really fix integer overflow in swap_show() and swapon()
Date: Tue, 15 Dec 2026 12:19:01 -0500
Message-ID: <20261215171849.850862-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215171849.850862-1-sashal@kernel.org>
References: <2026121518-yoyo-editor-a88e@gregkh>
 <20261215171849.850862-1-sashal@kernel.org>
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

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/swapfile.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 1c3fff549fffd..2c9a20b230151 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2949,7 +2949,7 @@ static int swap_show(struct seq_file *swap, void *v)
 		return 0;
 	}
 
-	bytes = K(si->pages);
+	bytes = K((unsigned long)si->pages);
 	inuse = K(swap_usage_in_pages(si));
 
 	file = si->swap_file;
@@ -3538,8 +3538,8 @@ SYSCALL_DEFINE2(swapon, const char __user *, specialfile, int, swap_flags)
 	/* Sets SWP_WRITEOK, resurrect the percpu ref, expose the swap device */
 	enable_swap_info(si);
 
-	pr_info("Adding %uk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
-		K(si->pages), name->name, si->prio, nr_extents,
+	pr_info("Adding %luk swap on %s.  Priority:%d extents:%d across:%lluk %s%s%s%s\n",
+		K((unsigned long)si->pages), name->name, si->prio, nr_extents,
 		K((unsigned long long)span),
 		(si->flags & SWP_SOLIDSTATE) ? "SS" : "",
 		(si->flags & SWP_DISCARDABLE) ? "D" : "",
-- 
2.53.0

