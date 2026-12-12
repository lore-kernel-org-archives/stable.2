Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797106907;
	b=XQtMhb+I+T2a2OKFGSpZJJ0/fk7F2TJl5+yuznT/I5emkJzHW07nYxzyCn/cYZCpfEMW
	 YXY33BCU3mDnF6mwd15AahW2KUhjEcSp8Snz6iGjOudFj3LKp+vdrg9ZBR5zZJNpC0hXG
	 ZPV1ogSGWCTTAEwUVJCfpXE1XsMvn/xcERNYBazFw24xzfpp/rlrUF1CJ+KqKGk+aiXUe
	 apWhaE8S4oqglwor3LTIpt/+SfTyUB1qCBYzWBIv80LUWSe4InjZtu1YXLZ+EehN0cL27
	 2AExHmAS5v/pZyiS1oYq/PhEoffFZP9UsT4jEwrpYGvKVGRssp60sCX0IbCFI11xOMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797106907;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=tKKJsEcbf2wcvv7y2vDYaosSA18c26hLPFUgKEwPZnM=;
	b=XaYmup3Epi5qLWjXQLAPELyy3j+noTVZ8ySD6M8VgTbYzlqviWb5Wnce9jobeghCoV7y
	 6/GBOmdwYI/6SPHrdZZkIKCNgr7eRR+vTeX2zVsmvw2syXLUom4Ud99mbVhs6ZIuCvrZM
	 D2L1dbf5JfoAyGy4ax+kf4O2L7wuwGY24vr5paoVZ5TFgphysGA6RCJQebkSi9tnnBnZ6
	 QpbZma7fgUe5ikGY/VOHeNNz0fiRBRtHAYnhzXi/DajfnAtYfivEBBaMchOZG3LaxM/6/
	 f+Cqa/iPeCtMLPnh3s9WSJvhqjTkInuvPmJIXZPRPOxYa+C/ZJk1w9qNkxwzHmo9iAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxz3Uwe7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9E40606A31A;
	Sat, 12 Dec 2026 20:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yxz3Uwe7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01C061F00936;
	Sat, 12 Dec 2026 20:21:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797106907;
	bh=tKKJsEcbf2wcvv7y2vDYaosSA18c26hLPFUgKEwPZnM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yxz3Uwe7LB8Dievf80+kPlirlo6frWzzRxNAV300I67qELJ8+xwBxv5vh6/ynNqhd
	 DiUxHevxpBLdgFd/We4jjzzuiETzL/EBOMqs9lAcKjCV8oC9iCA/hy2v8XyNYN/95s
	 0aHba7SFTHrSC/KQ1vaYYnvqusPDlRjriDRH+TnOENwx5N0bos92u0Vosjny6r5A8W
	 l+RzZcamaefiiL06hNa/5W8XFPfPk2PLVvBeY2HKwuIOs9z9iVcQwtJvhO0A3nm6Xi
	 G0j6uDMt0kHXyV1HnsGyOJ3yPh1HK4hyS5GNxi2zRqiEOdYDeX3yHEu2ox9pQBh6W4
	 2FK63cr/BT8rQ==
From: SJ Park <sj@kernel.org>
To: Sasha Levin <sashal@kernel.org>
Cc: SJ Park <sj@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Liam R. Howlett" <Liam.Howlett@oracle.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <lorenzo.stoakes@oracle.com>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 6.18.y] mm/internal: implement mmdrop_async() for !CONFIG_MMU
Date: Sat, 12 Dec 2026 12:21:39 -0800
Message-ID: <20261212202140.664425-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <2026-12-12-1-daily-reply-0022@kernel.org>
References: 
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

On Sat, 12 Dec 2026 15:02:06 -0500 Sasha Levin <sashal@kernel.org> wrote:

> > +#ifdef CONFIG_MMU
> >  /* mmap_lock.c */
> >  void mmdrop_async(struct mm_struct *mm);
> > +#else	/* CONFIG_MMU */
> > +static inline void mmdrop_async(struct mm_struct *mm)
> > +{
> > +}
> > +#endif	/* CONFIG_MMU */
> 
> The empty stub leaks an mm_struct on !MMU. mark_oom_victim() takes a reference
> with mmgrab(tsk->signal->oom_mm), and free_signal_struct() -> mmdrop_async() is
> the only place that drops it. Before this backport kernel/fork.c had its own
> mmdrop_async() that really dropped it on every config, so with the stub every
> OOM victim's mm_struct stays allocated on !MMU.

You're right.  I provided the diff as only a proof of the root cause.  But I
forgot my own intention and unnecessarily rushed posting it as a patch without
properly taking care and wait other's opinions.  Sorry about that, and thank
you for catching this.

> 
> How about moving the mmdrop_async_fn()/mmdrop_async() definitions in
> mm/mmap_lock.c out of the #ifdef CONFIG_MMU block instead? The file is obj-y
> and already includes internal.h, and mainline has had no such block there since
> 47e725702b0b ("mm: make per-VMA locks available universally").  I haven't
> compiled that here.
> 
> 7.3 has the same layout and the same link failure (7.3.9-rc1) with its queued
> copy of 44926897b6c2 ("mm/vma: drop mm asynchronously in vma_start_read()"), so
> it needs the same fix; nothing has been posted for it yet.

I agree this is the right fix.  I was trying to find a clean dependency patch
that would do that, but failed in time.  I quickly confirmed below attaching
patch fixes the build at least.

I will wait for others opinions and post the patch as a fix that would make
sense be squashed into the original patch, tomorrow, if nobody stops me.

=== >8 ===
From 255241d66236189e8e32e49301ef005ed0375e25 Mon Sep 17 00:00:00 2001
From: SJ Park <sj@kernel.org>
Date: Sat, 12 Dec 2026 12:17:51 -0800
Subject: [PATCH] mm/internal: define mmdrop_async() out of CONFIG_MMU guard

Commit 05ba2b7861c2 ("mm/vma: drop mm asynchronously in
vma_start_read()") fails build for !CONFIG_MMU, like below:

    kernel/fork.o: In function `__put_task_struct':
    fork.c:(.text+0x7e2): undefined reference to `mmdrop_async'

Fix by adding a definition of mmdrop_async() for !CONFIG_MMU.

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
--
2.47.3

