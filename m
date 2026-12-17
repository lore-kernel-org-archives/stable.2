Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546699;
	b=OPiynBrz5AjU/ohdCTtXsjFzJCbPP0nH42pK37+d/lyXpDWlrZ+hfct6fc+dKDzp/EP+
	 e7njt7mE27fqbZRhpW/+41i2NXv8HhCu5nHWVa4EcE3nEjbBM1KY2OjiWRJj40lLL7hf7
	 lTIPVBavbabFANrwaEckxMCDx27G3vtfalTBdU+tJ24waW/HakZvgiAPesW0+QgL6ZRmr
	 /WQMNBIsaXt2uKT2VD+Jbf3k54i149gsQlc54PTmtfbWHb2BTq6CQ/Q/lpHzfXjqyaGZH
	 QIbdLmfU/syd+y2ZQifA/EKKgERlF72oHXYYxDI6rfoLMarUjn0xu85ZyEkrTLRwqZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
	b=BtzjOVOC+4aCKMPyVdTwMPhjNna9AI1S/GH+IlFq4FayyBPZ901zHL37VqrBnCc7LRAH
	 SaBxf+fj6OWRG9jcjRBBx4Zq64fnsv/TN4uFzJEaL94k43BuAWAZdwsjzY3Qj5NI7FLml
	 jiPvq6hxXufnTZthdy30YBkMzMxnKkVugh+48+W3tyfzoBbv/MfYbdtKpUXDGcFuIWs1U
	 3aJvs62qXnZtAeIF4C4tLD6Vvw9718RLNyPmEPcpKR9QQXRzerTN5XO53+TuxIvi45TCJ
	 XtMKPpid3Db4jBZHO19E30XiDcrLK8ooi1LlUA/3lb5j9XiriNDGKzIbK9V8M2k/WfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c6aMwONT;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C28606A6A7
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C28606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=c6aMwONT
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55eba406428so14692841cf.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:31:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546698; x=1798151498; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=c6aMwONTiaTIK8b0YpdHnjKh1KTqYNYRm2fgYkjLbYSArMZkcPXFONhbdKEBvzLSG/
         3nlHZ89+iag4v0rsNw11fcUXnjD6oa0A/DJtN6Lwvd9zThds6qnCSY9bYuupdf1MzuCr
         2NstQEcKlky0MBYlARPCBaZ8eCpG3zVJmOns31iOa+Aa0nJOji6Xl4O3sNPod4qRPqvc
         gMrTre+LnM+zJS6m5HJO8u1l83kAxAyy5i9yNSnBgielkIEpYIglnSCwWSCx0tYD0V7j
         uNFuNk3NKFswuwN1kTa53KHfROIawm7AbHrVzja7siidtwCvJ1ddHgewrt6KuwdlQvbD
         DZlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546698; x=1798151498;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LLiuMi7aEuyLDoko3zy+ntGcp0Z7aE0BFDkonqNsYF0=;
        b=c1u0+npGzGBtFPZ0E4B3N4nRhDKmVgrviFvyTjNUS71hZicRSQZRHyHX9D5ytaSF2K
         E1f9vqeEq7GxXd467hTcNS/bU1L+C6uzmXof/5gwyesgKMZE0AqsryPV9Lg788X+Aoz9
         mv8d7UchFSj5Jf8fLLQtOITrM+bzqXCiPf5goaBe50n/a5iwgBHX0KubyNUU2lVNt0y4
         +6M9oWI7Ck+x31nOJo4BVzvmFS4fx4wL5dzn7CFeX8LJMczjQdItIR4rYPhH0/Zi2LgU
         INhK9geUhnR6Ur8IGbPLRPM3E5Yo/HMGUz/11ioINjuXZd2HQUzqtB4JvEYk2DtIY53f
         hV5w==
X-Forwarded-Encrypted: i=1; AL+hErH5rWHj4zD9sXl0T0P/lJL5FcKKP7LWpMX8RnQtfpA3FB9vfxq8knPic5q6VxqAER19Ad6/DkU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhKUdZ1HHkK4SZnM+16EzsIAdIUDoi93eeYoNRB2dJVyuMOGOv
	uZ46v51yw2cthL9iRByoq6uVD1SkaGO1N/6C4P9t1drCQbuDd3jHLfpH60yOTBpvNjw=
X-Gm-Gg: AZFdTZfduRgsJzJ1WfQLpYUDVCQfwf1jXgfZCbSbj3kQ1t8WgrpRTrohHXGxiYKktef
	x1RkrzvedDXRiNIXLRoxe9Kdt6FAmF46pMoiAqoH69lLO753U0AXNrb4LOWoYKNCuRYNgjWuyvs
	6iQdT8ibk+pt+i4wnpadexMkOro7DZU3IJxa4at4BQI3dy3xjay2FYVKFirQ3hZQVnDzAzQ2OgI
	XFSa1cHfbCo9hlAxJycZSatBpUulqlYwQfQrccgKVVRM/9snRYLYZBLRDXrnGkdNsuDAZziVkPZ
	Od0WAMCKNpDO6s+4uXv1LX9kzvTIXRzjapt5nKZpM9CUsTH1qpGJ2lCVu8WlWoUaT9bWJYQRhY4
	TJfn3MG6MLNck8ureK3yTE9ovGYp4fbBBAT4Pce0kIf0wpRgoWHX6p9u/htX7lDvuU4V5Ji7Wk4
	m8mQ6RRZX7HF9HB1FBBgHT78eISH5IQHI2X3tjofjtxKGQmRKQzARGbGIClLe0xFgMJcBCL0A0C
	qUnEXOXk7DvAfRkHKNpruKIrp4T1inXjB4G25nrijsph/7z5184ghj5h2h59QyBJ8jzhchJTh1L
	Svi66QM75t+tLZUSSCe5gRvfh0rXy1s+FnIzapWfvpxNSi8BmCeuVH+YKUNVMiVto3O3kkUsCfY
	TMz1mwzdKiwFh0GCts+0Pau6CEhf1I9WBmkvShbIcjAkpSnkv
X-Received: by 2002:a05:6214:19c3:b0:924:2f0c:fc7c with SMTP id 6a1803df08f44-924533acedemr67950746d6.34.1797546698012;
        Thu, 17 Dec 2026 14:31:38 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:37 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Date: Thu, 17 Dec 2026 17:31:19 -0500
Subject: [PATCH v7 4/9] sched/numa: record VMA scan completion when the
 budget ends with the VMA
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-4-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, Zi Yan <ziy@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Nico Pache <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>, 
 Dev Jain <dev.jain@arm.com>, Barry Song <baohua@kernel.org>, 
 Lance Yang <lance.yang@linux.dev>, Usama Arif <usama.arif@linux.dev>, 
 Kiryl Shutsemau <kas@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
 Gregory Price <gourry@gourry.net>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Lorenzo Stoakes <ljs@kernel.org>, Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, Yang Shi <shy828301@gmail.com>, 
 Johannes Weiner <hannes@cmpxchg.org>, 
 Matthew Brost <matthew.brost@intel.com>, Byungchul Park <byungchul@sk.com>, 
 Alistair Popple <apopple@nvidia.com>, Yujie Liu <yujie.liu@intel.com>, 
 Chen Yu <yu.c.chen@intel.com>, Raghavendra K T <raghavendra.kt@amd.com>
Cc: Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 Chris Down <chris@chrisdown.name>
X-Mailer: b4 0.17-dev

task_numa_work() skips updating `prev_scan_seq` when the scan budget
is used up - but if that chunk of work was the last chunk of the VMA
then this skip is incorrect (we completed the scan of the VMA).

vma_is_accessed() forces a scan of a VMA without recent PID activity
once mm->numa_scan_seq exceeds prev_scan_seq + get_nr_threads().

With a stale prev_scan_seq that check keeps passing, so the PID filter
stops skipping the VMA.  This is a bunch of wasted work.

Leave the chunk loop with break, jump to out only when the budget ran
out before vm_end, and check the budget again after the completion
update. The next pass still resumes at vma->vm_end.

Tested a 64MB VMA w/ 64mb scan size that no task hint faults on.
We would expect this VMA to be skipped aggressively because no one
ever faults on it.

Before: scanned 66 times and only skipped as pid_inactive 4 times.
After: scanned 98 times and skipped 96 times.

Fixes: f22cde4371f3 ("sched/numa: Fix the vma scan starving issue")
Cc: stable@vger.kernel.org
Reviewed-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
---
 kernel/sched/fair.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
index b031361527c1..cd16e2b07a98 100644
--- a/kernel/sched/fair.c
+++ b/kernel/sched/fair.c
@@ -4513,11 +4513,15 @@ static void task_numa_work(struct callback_head *work)
 
 			start = end;
 			if (pages <= 0 || virtpages <= 0)
-				goto out;
+				break;
 
 			cond_resched();
 		} while (end != vma->vm_end);
 
+		/* The scan budget ran out part way through the VMA. */
+		if (end != vma->vm_end)
+			goto out;
+
 		/* VMA scan is complete, do not scan until next sequence. */
 		vma->numab_state->prev_scan_seq = mm->numa_scan_seq;
 
@@ -4527,6 +4531,10 @@ static void task_numa_work(struct callback_head *work)
 		 */
 		if (vma_pids_forced)
 			break;
+
+		/* The scan budget ran out on the last chunk of the VMA. */
+		if (pages <= 0 || virtpages <= 0)
+			goto out;
 	}
 
 	/*

-- 
2.56.1

