Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515819;
	b=jpabDYQ+1nKS8seTit56Njf/kjSUUVkE2P79T+eSa8SBW6Uf/S7pkP4yOh0eTHhxC8uE
	 Al8+ZAX/NMDH2Pb9b1VOQALVKSx/+iTuaJjFqohSUYCcfpgFlblyKYem153lWmb5A07RL
	 aFEKE9U7IzSOIDtfyjvvNRngbec0wKkgSO+alfM5ELAFPpyuHtTt4IYn3bdzRPh83VR1O
	 FkYnhO3VJ+pBCvel1oO0dj1b/YayWuSKpigz1J27ujUHd6pE91hZKOQGYTLD0IiTPErD8
	 AHcZUNV0M4PlyPfY3wtChi06xv/oRjZaUWr0ydgjPY7+OvhCgSaNek0NzqZ7uRhNb+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515819;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QghLxpH3XAswb6Ai80i0Mw0UJtIh54R+jqlNkjvmRuY=;
	b=IRMwUh7n95ziyH3W3zXg0+mfleoCLHh1+MRfy6E062iL+1A0FBqLEPEn1lLkE+hxJpVM
	 ofzlW2YT4xqaSIHUVHvmuGVEH8BdDOVYjhScuBtGxu2xhUFvo3wLHPPqBOJMdIoQdNW6e
	 Nh8acnEiG03wMXg9fRNlqh33P8p/+K9TVF/jbzR2Yqc3hWBqoEblc4chY8FvFnxggNotZ
	 1Rs9Q0WSyqk3T/Hzb6N+x0BPey50YCO5UyfsO5Iy9p7Yay7GTKT6jf+PaZNNUeKtWiyXl
	 h28yYEoSomQL8kF7dzv4oB2j01YqTGao6umjzaAsLirJLp/SyfsTmLgQ2sLlWCnEYLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pJwJxauE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65AB4606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:56:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65AB4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pJwJxauE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91874143D;
	Thu, 17 Dec 2026 05:56:54 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id B70BE3F632;
	Thu, 17 Dec 2026 05:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797515817; bh=iCE31XMqSei4UCfCN5q6wnLpsmAhaDWd+z7do6pgxoQ=;
	h=From:Subject:Date:To:Cc:From;
	b=pJwJxauEpj45aEtR8OlqWucFzmdqa1PL3oBkKwro9KzoxK8pMoYTJT0HA63tof1Av
	 NeJOOkTpCm167rV5hfwR9qYBdCI5Qi+I7JhiGiiS7ePf+TnaxfZAAdPfALMSWL9Xqv
	 eK0uu0W+ZkvUBjvRQmgoL9linxxmreQ1grJNXBnk=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v3 0/5] mm: gup: handle fault retries in __mm_populate()
Date: Thu, 17 Dec 2026 13:56:41 +0000
Message-Id: <20261217-infinite_mm_populate-v3-0-240e400d76e4@arm.com>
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
X-B4-Tracking: v=1; b=H4sIABnqI2sC/4WOyw6CMBBFf4V0bc20tTxc+R/GkNKHTCKFFCQaw
 r9biFE36vJMcs6difQ2oO3JPplIsCP22PoIYpMQXSt/thRNZMKBp4wDo+gdehxs2TRl13bXixo
 sTU0qC1FAWkhDotoF6/C2Zo+nyDX2Qxvu68rIluuf4Mgo0Bw07FyWVZC7gwrNVrfNUn+q4odql
 HSs0roSir/U5ZORf6wz+JLgMWHzQnIBBjIj34l5nh/LZ5E4NAEAAA==
To: Jason Gunthorpe <jgg@ziepe.ca>, John Hubbard <jhubbard@nvidia.com>, 
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org, Jan Kara <jack@suse.cz>, 
 Josef Bacik <josef@toxicpanda.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
 Jann Horn <jannh@google.com>, Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Harrison Crosse <harrison@crosse.dev>, stable@vger.kernel.org, 
 Yeoreum Yun <yeoreum.yun@arm.com>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3096; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=iCE31XMqSei4UCfCN5q6wnLpsmAhaDWd+z7do6pgxoQ=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrI+ojZJuQozUFLxG/BdB1ljGteQRoFtK1vC+VX
 GCpMmrIygeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCayPqIwAKCRBt1cPRWsUx
 MyNlDADYGTDjuGyQGqMDa9w0Rprm2GOphbaU3tT9OOHseZRgf7RZXD5DApsDUIXo2xlv8s0HAUz
 VP4OP4LE/PtdkvbxJM+u5qrqeMNmWgtmKikNAG2svoyn56QBr748lG1hIUfZbkwKb7f+cY1Wfa5
 0Erb0zUIzKTKe7mCXMquPKQnBl0aomGgd7sSmAh/CM53zoLcJ3dyvnX5oDfXFNkEuIreImxTr0N
 Ilbdm0IsOjkwSKmKVZRrr47ck8BcShEAfeXfpUauQ7G0MSUwYuI2TcF+uf+LCF/ucj8lI06cijh
 mpvbbq42rOoVvXsslQpcNvkp483JiCE2NY/srDq6uLseuPvAm7XEOXFggpm/t8b1zafS/D5foCN
 oD/A6JQZiaqk+/xy2gnpnmxU+mAcGD7XlkgKR7YfF3x951lrDLXGEvVVR5odhhbUTJlgIRGdkMn
 nVXObOjbk1OWGRLOpb79liQftX0D0WdfJTe/N7OeApv+lCkdztRY3iiGNONMgv9jkDjPs=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

When populating a file mapping whose reads repeatedly fail,
 __mm_populate() can retry the same page indefinitely [1].

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

Also, There is no need to drain at each VMA boundary while mmap_lock
remains held in __mm_populate(). The batches hold folio references,
and mlocked folios are marked PG_mlocked before being queued.
Therefore, let __mm_populate() call lru_add_drain().

This patch series addresses this problem including small cleanup and
based on mm-core/for-next

To: Jason Gunthorpe <jgg@ziepe.ca>
To: John Hubbard <jhubbard@nvidia.com>
To: Peter Xu <peterx@redhat.com>
To: linux-mm@kvack.org
To: Jan Kara <jack@suse.cz>
To: Josef Bacik <josef@toxicpanda.com>
To: Johannes Weiner <hannes@cmpxchg.org>
To: Lorenzo Stoakes <ljs@kernel.org>
To: Liam R. Howlett <liam@infradead.org>
To: Vlastimil Babka <vbabka@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
To: Suren Baghdasaryan <surenb@google.com>
To: Michal Hocko <mhocko@suse.com>
To: Jann Horn <jannh@google.com>
To: Pedro Falcato <pfalcato@suse.de>
Cc: David Hildenbrand <david@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Harrison Crosse <harrison@crosse.dev>

Link: [1] https://lore.kernel.org/all/20261118-mmpop-populate-v1-1-9c561d178d11@crosse.dev/
---
Changes in v3:
- add r-b tags.
- reparse commit message.
- move lru_add_drain() out of __populate_vma_page_range().
- Link to v2: https://lore.kernel.org/r/20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com

Changes in v2:
- fix modified vma case after unlocked.
- reparsing commit message.
- add missing testcase.
- Link to v1: https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com

---
Harrison Crosse (1):
      selftests/mm: add a test for populating a page that cannot be read

Yeoreum Yun (4):
      mm: gup: handle fault retries in __mm_populate()
      mm: gup: remove unused argument in populate_vma_page_range()
      mm: gup: make mmap_lock acquisition in __mm_populate() killable
      mm: gup: move LRU draining out of __populate_vma_page_range()

 mm/gup.c                                  |  50 +++-
 mm/internal.h                             |   2 +-
 mm/mmap.c                                 |   4 +-
 mm/mprotect.c                             |   2 +-
 tools/testing/selftests/mm/Makefile       |   1 +
 tools/testing/selftests/mm/config         |   1 +
 tools/testing/selftests/mm/populate_eio.c | 412 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   1 +
 8 files changed, 460 insertions(+), 13 deletions(-)
---
base-commit: 315da16fd4ae9b962979eb9909a241b5381886dd
change-id: 20261201-infinite_mm_populate-6d659390695d

Best regards,
-- 
Sincerely,
Yeoreum Yun

