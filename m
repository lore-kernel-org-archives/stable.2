Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546695;
	b=YCP7sF//Xp/ynvydNL8QJrMUaSvXXKakmgoAwFcOaFGn3nz/T62E5V6IwGUXC/3qJQZj
	 mAVWy0PDCR3ubAStGaRueqzFWnFQzWIqUA++ca5DOEgbBfMKvCY8nOGrxctK4ZrimQYUo
	 0FB3g6H+yYaOMGqNnS+lLjAD8S+txfBBErwCqskX9lkjvqar1O0o+Rlkpg0S+qXMzmt1R
	 mAJkLt0IvNYTeWG0tS0eqYapk3jgbp2WE6nJH8lbnh7HCA/A/Nra9YHTS/xs9Uv1mEiNc
	 4cCKO+er9xzUrh6dRcAIQoY5B8V4qFALGiXIlJ3VYH1bU4VCRVlpalZSYuyvkIUEyuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
	b=NV2QDctDCfvv/aF6kMR7damCGu8vL6O1kBN+LclSOhysBZhuw/OvGa2qpnuHf3HhUpFJ
	 uAC3653O0L13b+0MyCP2AC5rFGWK+BOsO5/UoDGDljDbaGoHQmlooQfoL1vkWbVb/Cuhr
	 sv6l6ypEAl6RlFw4uoWZfIpgLh7tXMZOuUR7ui4NDQrdZIkn/nMNAT1rLuZjaQ11DXE8r
	 68SPGd4uawHKoQYZ4p8VHrq9VCi/oabtoN7H0MBD1T+rzK3IaC1PyROPZNfOK/Q4cdYe5
	 pkSh/HjOBXvAFagHCe70OGRwcQJ9YjlkwG4NMOhWgWHKml/avZX1zNhBxXZiiBeKroQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EBbHgIFo;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 301A4606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:31:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 301A4606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=EBbHgIFo
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d556c05dso850796d6.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 14:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797546694; x=1798151494; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
        b=EBbHgIFoZGbW6CtiyeLVbXRBAi+J2JluPLkq8AhnfNTdAbQFqgXE0sdW/lDrVV5Ovw
         0UTEqD6PC1MwXkykyRkVlVqrlbqgzRKKsrCdaJqusQg+HFB/xpnhJIvKZi4dHpaCTNGB
         +XYBFanxpF5uWOx7rOfbh2KMaqfjKgHMZn4LIzOWdSg9E+bHix41Ylk2iA1Tm1JzSXE9
         b05CZHrXtMKuWEVLKGnGep+Hv4A44YZ/AwYkFi32b7jmI6cKiq/nJcS8BTk37Lfshi4H
         N1i3b5OChA5Cm6TMxFTzSR7qzQzXAeQxbol6QZnYGZebEHDu/SiNiLxAb2Ay6tzJDZSJ
         qj6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546694; x=1798151494;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rlGDhMMbf5s5+IQaJ+fPLi1+c9m58V7TjAwfQG32CRg=;
        b=xlw0myf57PQAsdXkwj+rvdknrmjb7IwYIb2xVxBs/7tDyEl3SWr5vScgSauQASGXzr
         QTdAf/VRUtIsHffltcWuELQR/HRVCALq0bvcGQEl1dVv0eqhGY7AZH+ga0EedtbDgMCp
         npOx8wxmarwpuL+Je0qlMf4f9ufwmBW8Smy+h0xQYWxxbnxJ0s2YHkXwuUFUwVwMVOZf
         TlAFh4tq773jntTuRVahU7MHeYzQJ0jR1XuC7FyMkLWwov3NCTLSy4lNL64sdGQU8kRF
         4aXENSt0HIUN0Y8cXxLrvNyye7MOKJFBSjU3f5cwVqIhLcVjSvfXhpF3LD7lD/zYVxuc
         AhHw==
X-Forwarded-Encrypted: i=1; AL+hErHY0HBmyxYI2mMVuDSpEh4TEDHnIsefybMPSjDjeWI+d1B5hls1UdDmZvQPIuvkwLMivbHKQT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjeBYS9RYF9sagUFrop+mAISP5Khe7oDWsp8SjUEPXgFMyCxsx
	BxnsZeOFuvlki0AJAz4W1xBVYJ1WEfl1kgR0UstRHVh+MkqF/WawcpZv4pwb99zcrZI=
X-Gm-Gg: AZFdTZfgYMdYuCUiCv6E/YZRy9/dzgJZVhcB5JBnWkaltCSlVAhevoDpaJPCQVB4RR9
	ojadQdvt0ytwK5NHkT7f2QdnKLQFzEvdPusJwpY6WZd95pcEMCbOcePGCJD3W+RBv3pRTdlbMx3
	uf+onPBCW0eR6EixCfE5Hol91cVhEfGrpWBzxkX9p4s3P+UfbvXwERsPLuWP7do8G31fsgDxmhv
	xJF4ImCjoU4zWMrB2CmUZzkJm1jMhwX6I4E4H1wkCZZj1qV3Wt6iwcppeqTQR47ssg2DEg0lxB0
	Ag535fCCuMsemzbFR8YjxMjpWmYGBAube/7OodnaN8cxqPcKsWowUU3RYPO79H8RKvHA6lvDdwu
	jjfwa9poJLZZvDf6oaYR+/Yb2Q6zOVJ1PKjAixK1PJxhKNcbod8vEQYStjNt4ei4Fjlzw3Mi6Dq
	ncsiA1D3rKWDM5YEQ437QBn7DFEkmKcTJU0T2WD3nM6qdRzC9Bw7WLsFAUACnpvaNlXLz0HQiU+
	uJdAlSg+GBaPCzPxh/CRK1g42U54VVS/5TDMwr6sXIiW9TmbqKPbQNO8AbFAMMFvCGweh68lqcq
	r0dFUfSk5SpBg6iEgkfta1Gm33KTtPao8Eu+f0b5Fzt9PcaNJVdt55GaTu+om6w67IdX7j2yvJt
	sbeVx53wlFWiMhPDK7D58bluBW5Q=
X-Received: by 2002:a05:6214:246d:b0:921:1049:269d with SMTP id 6a1803df08f44-924534d2c72mr62114816d6.20.1797546693749;
        Thu, 17 Dec 2026 14:31:33 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d38e0sm55189036d6.15.2026.12.17.14.31.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:31:33 -0800 (PST)
From: "Gregory Price (Meta)" <gourry@gourry.net>
Subject: [PATCH v7 0/9] sched/numa: stop VMA scan filters from gating
 promotion
Date: Thu, 17 Dec 2026 17:31:15 -0500
Message-Id: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/02NQQ6DIBREr0L+2m+ERlFXvUfTBeJHaSoYQNPGe
 PdG3XQ1M8nMvA0iBUsRWrZBoNVG6x20TGYM9KjcQGh7aBmIQlRccIlRj9SjWyaFMfkZ18No5dD
 Yd6IQ0QQ/4aBQVkaVtel4Y2rIGMyBjP2cqMfzynHpXqTT8X80zmUaA6l/ZFEIURdlfit5U8sKO
 Q5+CeF7vyR3lGDff969HgzJAAAA
X-Change-ID: 20261217-sched-numa-stop-vma-scan-filters-from-ga-76fa58fb19f8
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
 Chris Down <chris@chrisdown.name>, Bharata B Rao <bharata@amd.com>
X-Mailer: b4 0.17-dev

NUMA balancing uses hinting faults for both task placement and
memory-tier promotion. Several filters designed to avoid unproductive
socket-placement faults also prevent promotion.

When testing fairness controls [1] we observed unexpected
bandwidth utilization between tiers. We found that numa balancing
was completely broken - starting with a recent shmem fix [2].

No other numa controls are used on these workloads.
  - no numactl / mbind / mempolicy
  - no cpuset.mems

These fixes impact the fault-injecting side (spraying PROT_NONE),
not the fault-handling side. So mempolicy and cpuset doesn't really
come into the picture.

The core issue is that the global balancing mode says which mechanisms
are enabled, but it does not describe the intent of an individual
VMA/PTE walk (placement vs promotion).

This series plumbs the scan reasoning into the prot_none injection
while retaining the placement-scan filtering.

Testing
===
We tested on an AMD Zen5 platform with 768GB of DRAM and 256GB of CXL.

We use kernel.numa_balancing=2 in production, but there are subtle
interactions with numa_balancing=3 that are also handled by this set.

Workload: two ~430 GB databases with large (separate) shmem VMAs.

Before patch series:
  - 150-200 GB/s DRAM bandwidth
  - 40-45 GB/s CXL bandwidth, saturating the device
  - request latency above 5 ms with longer tails
  - Large portions of hot memory permanently stuck on CXL tier.

After patch series:
  - 250+ GB/s sustained DRAM bandwidth
  - approximately 5-10 GB/s sustained CXL bandwidth
  - request latency between 800 us and 2 ms
  - Hot memory now gets correctly migrated to the local node.

The production numbers above predate v7. The v7 changes were tested in
a VM with two DRAM nodes and a dax/kmem lower tier because they mostly
affect other corner-case starvation issues.  The core changes here
are largely the same.

Stable Backporting
===
Patches 1-7 form the backportable fix set:

  1. Add promotion-only NUMA protection walks and derive private VMA
     state in the folio eligibility check.
  2. Permit eligible shared folios to be promoted to a fast tier and
     rename the promotion predicate to folio_numab_promotable().
  3. Scan mappings covered by the legacy file placement filter using
     promotion-only scans, without letting them move the forced pass's
     restart offset past skipped VMAs.
  4. Record a VMA scan as complete when the scan budget runs out on
     the VMA's last chunk.
  5. Separate VMA placement eligibility from partial-scan continuation.
  6. Scan PID-inactive VMAs for promotion in tiering-only mode.
  7. Scan PID-inactive VMAs for promotion in combined mode, keeping
     the PID filter and its forced pass for placement.

Patch 5 is the groundwork for patches 6 and 7, which build on its
continuation handling. They are split to make review easier but
should be taken together.

Patch 4 fixes a pre-existing bug and applies on its own: the scan
budget check jumps past the completion update when it fires on a VMA's
last chunk, so prev_scan_seq goes stale and the starvation check in
vma_is_accessed() keeps the PID filter from skipping the VMA.

Patch 7 records its promotion-only scans at the same point, so without
patch 4 a VMA whose scan ends with the budget is scanned for promotion
again within the sequence. Patch 7 needs patch 4 when backported.

Patches 8-9 are independently requested cleanups.

  8. Use BIT() for the change_protection() flags.
  9. Use the VMA flag API in the touched NUMA-balancing code.

[1] https://lore.kernel.org/all/20260807202059.2620949-1-joshua.hahnjy@gmail.com/
[2] https://lore.kernel.org/all/20260629163337.1264881-1-hannes@cmpxchg.org/

v6: https://lore.kernel.org/linux-mm/20261210022805.3519876-1-gourry@gourry.net/
v5: https://lore.kernel.org/linux-mm/20261110150446.2452975-1-gourry@gourry.net/

Changes in v7:
- Rebased onto mm/mm-new.
- Patch 3: return early from task_numa_work() when no balancing mode is
  set (Sashiko).

  With tiering, completed VMAs no longer move numa_scan_offset past a
  PID-skipped VMA, so the forced pass still reaches it.

- Patch 5: test scan continuation with the window's local cursor
  instead of mm->numa_scan_offset.

  Mark promo_only accesses with READ_ONCE()/WRITE_ONCE() (Sashiko).

- v6 patch 6 split by mode:
  - Patch 6: skip the PID filter only in tiering-only mode.

  - Patch 7: in combined mode, keep the PID filter and its forced pass,
    and give a skipped VMA one promotion-only scan per sequence.

    v6 bypassed the filter, which disabled the forced pass and delayed
    placement by get_nr_threads() sequences (Chris Down, Sashiko).

- Patch 6's changelog notes the remaining costs: walks of top-tier
  memory that change no PTEs, and change_pud_range() invalidating
  secondary MMUs before checking PTEs (Sashiko [5]).

---
Gregory Price (Meta) (9):
      mm: support promotion-only NUMA hinting scans
      mm: allow shared folios to be promoted to a fast tier
      sched/numa: scan read-only file mappings in tiering mode
      sched/numa: record VMA scan completion when the budget ends with the VMA
      sched/numa: separate VMA placement from scan continuation
      sched/numa: scan PID-inactive VMAs for promotion in tiering mode
      sched/numa: scan PID-inactive VMAs for promotion in combined mode
      mm: use BIT() for change_protection() flags
      mm: use VMA flag helpers in NUMA balancing

 include/linux/mm.h       |  23 ++++----
 include/linux/mm_types.h |  12 +++++
 kernel/sched/fair.c      | 136 ++++++++++++++++++++++++++++++++++++-----------
 mm/huge_memory.c         |   3 +-
 mm/internal.h            |   4 +-
 mm/memory-tiers.c        |   9 ++--
 mm/memory.c              |   2 +-
 mm/mempolicy.c           |  37 +++++++------
 mm/migrate.c             |  13 +++--
 mm/mprotect.c            |   7 +--
 10 files changed, 170 insertions(+), 76 deletions(-)
---
base-commit: 7e88edffe8d5810a4e2d64e6d46741918ce0ab80
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-stable
change-id: 20261217-sched-numa-stop-vma-scan-filters-from-ga-76fa58fb19f8

Best regards,
--  
Gregory Price (Meta) <gourry@gourry.net>

