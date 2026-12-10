Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893724;
	b=O85rNLiFIyEFnRo49DawH7XKXRqFCC8kGuyuTJ1ek/DtyBMPDM+3LOKDQkq9FLSSj5By
	 eRnu2jwxP/g3ogVezZlNfHrGD5rWi3XVUR6V90Zg4SLidrDPeEakAlDL8JyDp9aUlRXHu
	 +RisIQIdkDWH3+E2DiBtjtJlCb73QxbgAx4jLb2UEdC1ctcmuD1O2sUjXThkTJoyWPXcr
	 le7n1bY94HyEmuqyMAutTuendwP6ZejCW7Um43WsueoN6o4gRFsLK+BrLq6kX/18uDYlC
	 tXiLLmuLicyows/G01vsF7jV67eUQDTb2jGSMqoKBHDCFJsAzoAF5GqZTDSnbbJXQgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893724;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Xl91sN26+FFIH6I36+eUWCZdyVp0th5Arv1h+DOtCpw=;
	b=Ki/Mx9pb1GFiGs+oj2afUlCWJFIPTtrGSxCnslbfl37TStedJ+uJiQQZNv400BAlvYQz
	 EDrbdrzMLiOpget3ioxwvuw0qphHHbwVLBinkFzcbmV2DExq/vUmnKyjSsvtRZSswMijl
	 uno5Vzl2sdlcUUmMknPicvzhBpzBQGYvhqq3xgufIvXW8mjE7w7TG2Ktz8SahDCVNxvhy
	 vCzss2193KoGrB4BTT2CW0Ql/ylAHpMu4mEeS6BfdSbF192tbu7WL2aObdAuI3TnNTaEa
	 ADN603HePsAhpWoqSJA6yXJizteghGynT/pV8d8ho88gC4fyhziWtyKsbGJErgPKHFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="R6LBH/sD";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 13C2A606A31A
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 09:08:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13C2A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=R6LBH/sD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 91DF6143D;
	Thu, 10 Dec 2026 01:08:40 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C1E8F3F86F;
	Thu, 10 Dec 2026 01:08:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796893723; bh=knBZYPYeSc0F4mBqLNpj/T2cfxMBvOL+yHTm4KTlg6A=;
	h=From:Subject:Date:To:Cc:From;
	b=R6LBH/sDEXk7lYNXDGWDnE/LCQge4cBba2WBFf2x6iFC5R9qmrGQxiFPmjN6ekZbH
	 xomNktJOXm7yurYYsYtBB8IkIdebVaeqVA21x8jydjBfhtrRItlMLmnA+6D3QZWfeu
	 J0WvwYOgfco+k7XCJNDawjDSvRZfWhETOAOu51wc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v2 0/4] mm: gup: handle fault retries in __mm_populate()
Date: Thu, 10 Dec 2026 09:08:25 +0000
Message-Id: <20261210-infinite_mm_populate-v2-0-e895230d07d5@arm.com>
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
X-B4-Tracking: v=1; b=H4sIAApsGmsC/4WNyw6CMBQFf4V0bU1bpIAr/8MQUvqQm9hHWiQaw
 r9biHGpyznJzFlQ0hF0QudiQVHPkMC7DOxQIDkKd9MYVGbECOOUEYrBGXAw6d7aPvjwuItJY65
 41ZYt4W2lUFZD1Aaee/baZR4hTT6+9peZbuuf4EwxwQ2R5GTqeiCNuYhoj9Lbrf5Ryx+qEpWhg
 5RDKdhX7dZ1fQNF/Vx48QAAAA==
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
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2550; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=knBZYPYeSc0F4mBqLNpj/T2cfxMBvOL+yHTm4KTlg6A=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrGmwWHOwR3sQ915GdyVXBYW4Xn/gHOQ+rJYmc0
 2FD8yEsxRiJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaxpsFgAKCRBt1cPRWsUx
 MwAwDACpwlMba7rLDuD2mFTe9bchCmSEIUifd2S8aTz+E0FPuAJ1XywVDznto+0rVzN4sSCVtgn
 CTzoG6V5GpuFaSHiWA/9ogQUbPLXWZQBu8b2J0SnRWgt3veGWIEexkmMZqPlgeE7vSuL2bt1H1Z
 Ww/3pMJSjp9WHDpInJF/URc5S8XF4qVSZq8ZJQhu08SLwl6JxccqF5bEjQ2T1mqLufS945aXm7p
 7NF53N6Mi30KM4I/XSHrJd8fCPVIH2yB1VY5ROKZSEZx/nL2p8dtq2inBgkMSJyFbcpI7ULNUr1
 aVdIJLqG15wtg9K7pbhyie1gq+arNDl5n4ZjqsI1R8Vu7bYjc4Qo6Q3sl6Ra7hWV8o+RL7WE8Z1
 JUvPcQlQFBGCu/Ze/0u7Dh+ZzbsPq28/CJqf7yMT9WFPqTGW+uOn6KXp82elVXm0uhf5AR6WlQ1
 eHw/Jb/1T1Chu2BU3B9FUVqkF2H2ALrDKzSuiTFGBWSAhRsgAx3n1oBeyK5biPk+QkB1Q=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

When populating a file mapping whose reads repeatedly fail,
 __mm_populate() can retry the same page indefinitely [1].

On the first fault, filemap_fault() may drop mmap_lock before reading
the page and return VM_FAULT_RETRY without reporting the read error.
__get_user_pages() then returns the number of pages processed, which
may be zero. However, __mm_populate() retries the faulting page without
FOLL_TRIED, allowing this sequence to repeat indefinitely.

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
Changes in v2:
- fix modified vma case after unlocked.
- reparsing commit message.
- add missing testcase.
- Link to v1: https://lore.kernel.org/r/20261203-infinite_mm_populate-v1-0-da5f1bccb3a2@arm.com

---
Harrison Crosse (1):
      selftests/mm: add a test for populating a page that cannot be read

Yeoreum Yun (3):
      mm: gup: handle fault retries in __mm_populate()
      mm: gup: remove unused argument in populate_vma_page_range()
      mm: gup: make mmap_lock acquisition in __mm_populate() killable

 mm/gup.c                                  |  45 +++-
 mm/internal.h                             |   2 +-
 mm/mmap.c                                 |   4 +-
 mm/mprotect.c                             |   2 +-
 tools/testing/selftests/mm/Makefile       |   1 +
 tools/testing/selftests/mm/config         |   1 +
 tools/testing/selftests/mm/populate_eio.c | 410 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh |   1 +
 8 files changed, 454 insertions(+), 12 deletions(-)
---
base-commit: f9816eb74fe6435ab3dec2b627c3231003113699
change-id: 20261201-infinite_mm_populate-6d659390695d

Best regards,
-- 
Sincerely,
Yeoreum Yun

