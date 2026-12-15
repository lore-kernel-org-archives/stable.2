Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349668;
	b=akr409L8hihE3tz35XYchX8xLH2c3yyMdp8Uuj5xXLeDvuebG8kBFBuM/Aa5uY6sib/+
	 73QTGjw71yQRS796was+22I7d5QhmqJA69Y3fztxpwQl8AN9AhIc4ZJM2o6KyHpoIHi11
	 ZjrHQ7VARowoQ8632szb7KmsnwOxMATKaWNOWBq5oEKXgd/f7ZGlbh01V4kMJ/cq9JdSn
	 wb3Ss/l+e86ImLIpGwr+eLIkvcH/JZN5OOpgAFCBSZEFT1ysqLaygY4/FQ7OMkNVXYxd5
	 6TAr0XTLcr3nDVT30NtCggRUSISIGvU+wW8xcNstdrQU+BgR7sJ+cP5Vcv0kNgRS5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349668;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BzlFynHwKmd51l6r7T2JVIu7U/VPvCCDDkyOfZXkB2M=;
	b=UVJrinWeyUqHAZA6g5igi3Ml5qF+Wgdf8Xf8iE+B6l5m2gUZro64/QEbueIY94ZgMRo5
	 uebirJCu3XmiHa7et5ZQ1IwBn4F4P39nGR8kUWwFFO0IyLkh11C5l0ZHgebxS94vu2Huk
	 10jrD3rWal7cte3rIicojXoplq9tV9pXnnjfV2/hLwq6z4z0WCIukZDLuQtJt0M/tF+Zk
	 1ZaCCwe57YvIVA9E0djr7YWFNnrjrMGBBDWS76D8UkuBu4+6B5ysRuw0QlB/qj/r8kpXQ
	 baD+/P5TcfBbqllUqXJ8EPIKt59zfY9uN3XPW7rpbt3/PKtbe4EMtD3XeC+/ezuiiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKN94hbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 652F3606A31D;
	Tue, 15 Dec 2026 15:47:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKN94hbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C937F1F01564;
	Tue, 15 Dec 2026 15:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349668;
	bh=BzlFynHwKmd51l6r7T2JVIu7U/VPvCCDDkyOfZXkB2M=;
	h=From:Subject:Date:To:Cc;
	b=KKN94hbr07t5VsBWL3/vaVMMjvdaWqcoaqwoxZG5jCRo6301o+TK+74/Kndq19XqB
	 Cuu9TFXndSf8QeJTuXN5ybHTkFymtAgE+gGnfrsY+HPDN2O952V0AqjDGkYnefLHQT
	 /otlCjg51Pn3bwUofjAxJLCyZKjH34w7CAMhOXkT8OjDKlgTQW2NsH/cwDKr3VIqiZ
	 EmYxsrX4R0pWrjIw1i7sbqtDb0Ojh6xxDao81OhNUoNDcXpV39KB8SQ7lPTKkbhkFa
	 wcxW/nPQpzbFW1aQ3a3dNyAFHSXgCTjPynOCwAclLgqtg+2POLBIpCXa/QRkF0nfVv
	 Ji7VKBhlxO7cw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/4] mm: yet further AI fixes
Date: Tue, 15 Dec 2026 15:47:34 +0000
Message-Id: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JQQqDMBAF0KsMf+2ACURirlJcSPuts9CUDIgg3
 l3o274LzmZ0FLnQeJhb3VEkdIL3Ou9fqn1QBLGPQ4ghqdeNutVGnU0XO+mamPOS4zCm0KMT/Br
 /gSKv6b4fJKMvWmQAAAA=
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1552; i=ljs@kernel.org;
 h=from:subject:message-id; bh=xuDcl3ZqWHC/ELXMqgdz5K92MgsfJLB638T3uyeHfF8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2XunX4ZNqHPPsFmgodc99/QR7NvrmPhXPKwS3E2w
 zLHv1syO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRT1mMDKveZu3dw+R4huHv
 J557Tz6sP70wi7O6p/PPycx0vxdsTZqMDNfSmns/3K9sNJ+i6L/jgm1oyNnmj0aPZ596we/9qts
 6iBcA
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
Chris Mason (2):
      mm/mlock: don't mlock ZONE_DEVICE folios
      mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal

Lorenzo Stoakes (ARM) (2):
      mm/mlock: cap mlock_count at 1 for batched mlocks
      mm/madvise: don't hold zapped pages over a uffd wait

 Documentation/mm/unevictable-lru.rst |  5 ++--
 mm/internal.h                        |  3 +-
 mm/madvise.c                         |  7 +++++
 mm/mlock.c                           | 53 ++++++++++++++++++++++++++----------
 4 files changed, 50 insertions(+), 18 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-some-more-ai-fixes-5e88f8269510

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>

