Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443536;
	b=S+lgXSZJsJCTQV1+l0DlWuLzFrytkuFBHIG5m9OYM+kg/u3/HtQ/Ipe8mo14mpbVUPeG
	 f9OQvu61JQ7hGF3QrsggV5+VDqfCTShcMlbEg8z2PtiEBBVfBNt2GHK3INmyUG/s4kl0l
	 CTIb88Zr4ujwrFJDtLrtlN/8lm1O4t4LCZ1yh5QaK4STgCNY86rNlAQQN7g2Eebqzz3YX
	 in8BshQsvS6WxFp7hRuMeYrq55Vk3ySgmSnE602I/qxOR2l2Al2qf0xa+arJ+AR31abvF
	 vrQHO8N/3QLT0H0yo/ywYo0e5qeCoPAqJQfmZjlQe/89Twif5Siu4xhETct2xwwdEWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443536;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CPqwPaXLksZ8fg2pBSOFxuiLnc2c71uFcAmsm3iWYzs=;
	b=3Civ8K19is+GLwF32Tl9A8h5FdlrisoEh0ifHa+Ya183689NRZ3aACG2JhAH5cdhNwPq
	 Z/8ibtV38n8VFWApIPqYXaceX5ObEqPeBRO6mdLxzV8LPRQcfNYIQae5zBmSP9QXyAUbF
	 8AzRQZigXL1tCmk85nsL2AanDFs+YNNVMpgQ/BxlLLLItAYbZWhlXc1UM1kwM/GVhdR7F
	 udcW1p2PVs5G9yl0MT4YqzbpdRwH0U2LiYQnfda3B5GOW05dQiDcaCviwfR8F59EUi0eA
	 6RYoE4d3eEjrZhNAFluYDfh0yWumP/nxMimEDSZ9/PNzru8icl4XUA42dp91Auulv2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK5LVOUc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7905D606A686;
	Wed, 16 Dec 2026 17:52:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mK5LVOUc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A82D1F00936;
	Wed, 16 Dec 2026 17:52:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797443536;
	bh=CPqwPaXLksZ8fg2pBSOFxuiLnc2c71uFcAmsm3iWYzs=;
	h=From:Subject:Date:To:Cc;
	b=mK5LVOUc03mMyXIagquieJkxB48Npp6eNTG4OOgG4/ysN5ImD6YCctFiZ2t7UwlxJ
	 1ZMPaAttvnFNkUn4BHZwtTRy3yGGvBKhgo0vvuxl03fRtyEujeKaf0no0MOmHXBWrP
	 rPZ2cwxIKTQuxmGX9Z2mgz4zz8sjghryPuwhsrl+WdPE0Y3tWSA2xmg7l+4TRW0Jp2
	 jxRVUYgOJ0+6tURwelhAsYaZa0gk6m1WS3wM5Z1tWuPO61QiU37OOJ+Nr7Um3LjidV
	 Lvm3l3vKqPGgK6TdJng4isJSdDp3PV0DOKN4bFEWT63np3vOg3P6ZptRe5pEhszuAB
	 nWOqBMTmeHIDg==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH v2 0/4] mm: yet further AI fixes
Date: Wed, 16 Dec 2026 17:52:02 +0000
Message-Id: <20261216-some-more-ai-fixes-v2-0-547e9a8dd805@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/32NQQ6CMBAAv7LZM2toBUJ78h+GA6kLbBRqtqbRk
 P7dyAO8ziQzOyZW4YQedlTOkiRu6MFWgGEZt5lJbugBbW07Y01LKa5Ma1SmUWiSNydque+n3na
 uNTVWgE/lQ6CH61ABLpJeUT/HI5sf/ZvLhmrirmkcT86dQ7jcWTd+nKLOOJRSvggh80O1AAAA
X-Change-ID: 20261215-some-more-ai-fixes-5e88f8269510
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264; i=ljs@kernel.org;
 h=from:subject:message-id; bh=HihEyP/ducDrlP2blA2lVPLziMMVwbegljFuDmEI5xs=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLKVzp9MfvUxR1iV5YX4fffSMMVO4+kvDBas2uPCVabZl
 35aWUOoo5SFQYyLQVZMkeX5F/H9QSJh8zov+LvBzGFlAhnCwMUpABOZYsDIsDard85XlXzWLPcw
 lUAfj4o9t26/ynl0YIVA4RvpOSX+6xkZDk35z768n2H2d0Nzg1lyaTxrxLim/U5OklzLc/7tVuF
 ARgA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14

The usual deal - some more fixes found by our algorithmic overlords,
filtered and beat into shape for your viewing pleasure.

I filtered 11 patches down to 4 (!), and we're left with:

* mlock (~medium priority) - per-CPU mlock batching could race in such
  a way that folios are left mlock()'d even after being munlock()'d.

* mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
  ever munlocks, leaving the Mlocked count too high.

* madvise (low priority) - don't hold zapped pages while waiting for
  uffd.

* madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.

None really need to be prioritised for 7.4, can send all for the 7.5 merge
window.

Please take a look and make sure it all makes sense. Thanks!

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
v2:
* Propagated tags (thanks everyone!)
* Fix lruvec slowdown in 1/4, as per Andrew.
* Fix folio undercount issue by draining local batch before second mlock of
  a folio in 1/4, as per Andrew.
* Skip ZONE_DEVICE folios in munlock_vma_folio() too in 2/4, as per
  Gregory.
* Tweaked mlock_may_batch() code for clarity.
* Don't let a direct mlock which set PG_mlocked add to a non-zero
  mlock_count in 1/4, as per Sashiko.
* Benchmarked 1/4 with 64 processes mlocking the same memfd - now ~2x
  faster than without the series.
* Tested 1/4 with lockdep, CONFIG_DEBUG_VM and CONFIG_DEBUG_LIST enabled.

v1:
https://lore.kernel.org/r/20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org

---
Chris Mason (2):
      mm/mlock: don't mlock ZONE_DEVICE folios
      mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal

Lorenzo Stoakes (ARM) (2):
      mm/mlock: cap mlock_count at 1 for batched mlocks
      mm/madvise: don't hold zapped pages over a uffd wait

 Documentation/mm/unevictable-lru.rst |  5 ++-
 mm/internal.h                        |  6 ++-
 mm/madvise.c                         |  7 ++++
 mm/mlock.c                           | 81 ++++++++++++++++++++++++++++--------
 4 files changed, 78 insertions(+), 21 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-some-more-ai-fixes-5e88f8269510

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

