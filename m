Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797199312;
	b=LHMZCqUEsLMIsbXtgASaSsBKebG2twjPMkYB0IvWQ/9Udn1Svd++2J4bU6OgqhKYL9B9
	 p6jzlWOOlUNTdeVL5B1MD5nD+RhhYeF5GAJqqvbjv68CjIZbE+O/zEkKrFhp0L2hJSKht
	 abDzWMbklQ+lYtUg3WJymM7MC3QUfC8GZq9ollR0TY8q1QsuMBP7+vy4J+f7H0v2zer9/
	 TNtci7foLQiGknZVFqrUpSj8TpRjC5OqGZzNRjykJsl0/KfC5A53YqRzHfCVP++OGrPSB
	 9XmNEovWFdxP2fD9zyW4U4lRDhMV7LYJ3H/WT+S92EUEj17tRtuEQY9BkZyp3sZGuew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797199312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XM6rxCFN+TckbMjkjjY6ViVlFU86P6p4J0XzKYcgfE8=;
	b=2uU6pK4Kwrx9VtKYKPC8jm2B8+zWUvuPsfB6kiHMVMi5c8Iz9h4lMZ2cN/d2FdfgrFex
	 hN2/6GgFUBkRDwd87+6zhUVAVTChsIUQlwe3YYv1dgFqJpFF51wQqll7/cdOEaWpam5QF
	 SIZFPW+JJLNQOFDwnxVSfn/4k+90ezfEyZz0pf9O0cDMnFAKEOw8cmeDailQ/cKr2U2dy
	 gSBtpJHh9mKtGQB7c0VKAeCEIsSjQd5WYRSii9kkQWT5DSbp/s/qgBW0odpev8eQoLHaG
	 wMzwT1V9d19y6pE8t7g7AHXBoHiC83hyFMJ4KDqhrXtYfdagmq85vmsBinxA/l+PnBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="fLuyE1/9";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 471F0606A31D;
	Sun, 13 Dec 2026 22:01:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fLuyE1/9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7196A1F00936;
	Sun, 13 Dec 2026 22:01:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797199311;
	bh=XM6rxCFN+TckbMjkjjY6ViVlFU86P6p4J0XzKYcgfE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fLuyE1/9U1mORwLrLTXzsf9rhEk49vagFCQYZbQgUxnOUtUuylkSjB+OVZXA6S6hB
	 vSuxs9mMZ5lkC2E7NwikRzrahnNr+Hq00x7lXcY6FUrTVT61x9VkARMbvwBjN+L8lz
	 QYPJ97g9y+C3qXBH2iK80pIv3O5dbc1LcNUY3LL6RweTAS8X8celB4KxOZF0VQWE0b
	 RV9auiBXnL6tKnDTNiq884rf4M4JRjFwsaCHCPiwC87jUJ8K1JLPYaAIn5/gRXFL3R
	 rzJbyTI8DNuJeAP1CWy5HzsbBKGl4JO87J+e1/qkY2Z8KZ16v7Z05x8MyeAsP1wa5L
	 DyGC2Jv36UVRA==
From: SJ Park <sj@kernel.org>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org
Subject: [PATCH 6.18.y v2] mm/internal: define mmdrop_async() out of CONFIG_MMU guard
Date: Sun, 13 Dec 2026 14:01:41 -0800
Message-ID: <20261213220142.7760-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212202418.664587-1-sj@kernel.org>
References: <20261212202418.664587-1-sj@kernel.org>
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

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") on linux-stable-rc.git fails build when CONFIG_MMU is
unset, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by putting the definition out of the CONFIG_MMU ifdef scope.

Signed-off-by: SJ Park <sj@kernel.org>
---
 mm/mmap_lock.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
index 2b2ea9507a63e..347380a2f835e 100644
--- a/mm/mmap_lock.c
+++ b/mm/mmap_lock.c
@@ -454,6 +454,7 @@ void __mm_reset_vma_seqcounts(struct mm_struct *mm)
 EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
 #endif /* CONFIG_PER_VMA_LOCK */
 
+#endif /* CONFIG_MMU */
 static void mmdrop_async_fn(struct work_struct *work)
 {
 	struct mm_struct *mm;
@@ -469,6 +470,7 @@ void mmdrop_async(struct mm_struct *mm)
 		schedule_work(&mm->async_put_work);
 	}
 }
+#ifdef CONFIG_MMU
 
 #ifdef CONFIG_LOCK_MM_AND_FIND_VMA
 #include <linux/extable.h>

base-commit: 7493f3943d0d2200c16c8bb0f74be2463dc094fd
-- 
2.47.3
