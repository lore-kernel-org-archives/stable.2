Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111154;
	b=33UlrNGbJFLJiHGf0mTqv1lcbZriduR2eH/CQdSiw0ao5ZvSBEYxeVohQRwr8JebUeIp
	 FsWNT+NGzDEkmx3lgezhzCZL+Llz/Da7MVJ8lqczQihBMvjQcLeKOLTT7ReTuMdyrZE3P
	 YeN9jE4hJQ+ZwKRIbXtDZB1fEvP2NiDnrgYwSsLR1Nv1OJZQ6QFKPCMMs/E8dj9KP4hHb
	 Ga644zNJwMR58ncNnpVybHj6zvBzipUpwmoqZCax6Xk50rQ19DU07gpHDFQZjb1+nw8vM
	 vIq3cS3fmsOWNnrBzTAlyzxvevyM++8Y+1hrXVynISInSO40HpGOOADsEEEFuHde3HQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111154;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RVrAS/ozSOP2HOhEfA06lQ8nUX8b7TSIrEdpX1oEF54=;
	b=dPzolgl9X/F/ikZxOC/zZKtuQ+6jOcyKfxGwUl7pUL097zgr0x8du6YKUz4j85wdL2w+
	 se+Nn3z1G8hur9daC4Y1oqS8lYD38BTUY2UQ9O1FLqptKjXDZzDt5XZ0TP1aKJpyJ+5v5
	 iLTCCOqsEf+08E8HQTFcFDaRAICrpJcgQ1oBTy/Q48EZwtAqYezJsO21aeVu6Gcw3Gya1
	 eH/lC/VLu/cAuwTjqMJLbiQ+5dSB4V+T6HPeJMJt5S2XrIessIdGssrUb4N9n64aDIIaM
	 M5x6vInEWsqraIuczhRlVoWlIW0JpdxFNZ1LDjv9Sl5x3hWn6vSY6r2m+r0fVjthWFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u15hZI87;
	arc=none smtp.remote-ip=91.218.175.66
Received: from mta0.migadu.com (out-66.mta0.migadu.com [91.218.175.66])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE3E606A32F
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EE3E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=u15hZI87
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=0lk2kxRaqeiAfPCA+WzZnghpzyGklN5pWwcmpuVG0S0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111150; v=1; x=1796715950;
 b=u15hZI87ZA9MZdtSy+jy94NI95qluLWsSYDm6NJsCe02a2sv40YfvYNB0bFHc4FS8b7Qqei2
 3QJk11zP0hYIOvms+B6e2ZFE23G/HQcuAeekLtpX1KKLg+94wwFRtZmMiLCporUd16Z5LRrdb4n
 ML+YLSBYtys3lQXAdKl2dKAU=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 234b0b5d3e0fa614;
	Tue, 01 Dec 2026 07:45:43 +0000
X-Mizu-Trace-ID: 234b0b5d3e0fa614
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: david@kernel.org
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	donettom@linux.ibm.com,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org,
	xu.xin@linux.dev
Subject: [PATCH v5 0/3] mm/ksm: fix ksm_zero_pages accounting on fork
Date: Tue,  1 Dec 2026 15:45:24 +0800
Message-Id: <20261201074524.539495-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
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

From: "Xu Xin (vivo)" <xu.xin@linux.dev>

Currently, fork() wrongly inherits the parent's ksm_zero_pages counter
and keeps the KSM dirty-bit marker on zero-page PTEs, inflating both the
child's per-mm counter and the global ksm_zero_pages counter.

Patch 1 fixes this by resetting the child's mm->ksm_zero_pages to 0 in
ksm_fork() and clearing the KSM zero-page marker when copying present
PTEs, and documents the behavior.

Patch 2 fixes false-positive and racy bugs in the existing KSM fork
selftest by dropping init_global_file_handles() in the child, avoiding
8-bit exit status truncation, and pausing ksmd before fork().

Patch 3 extends the selftest to verify that neither ksm_merging_pages
nor ksm_zero_pages is inherited across fork().

---
Changes in v5:
- patch #1: Rename ksm_fork_pte() to ksm_fork_zero_pte() (David)
- patch #2: Add Fixes tag.

v4: https://lore.kernel.org/linux-mm/20261124130143.128411-1-xu.xin@linux.dev


Xu Xin (vivo) (3):
  mm/ksm: do not inherit ksm_zero_pages counter or PTE markers on fork
  selftests/mm: fix false-positive and racy KSM fork test
  selftests/mm: verify ksm_zero_pages is not inherited on fork

 Documentation/admin-guide/mm/ksm.rst          |  7 ++-
 include/linux/ksm.h                           | 24 ++++++++--
 mm/memory.c                                   |  5 +-
 .../selftests/mm/ksm_functional_tests.c       | 48 +++++++++++++++----
 tools/testing/selftests/mm/vm_util.c          | 16 +++++++
 tools/testing/selftests/mm/vm_util.h          |  1 +
 6 files changed, 87 insertions(+), 14 deletions(-)

-- 
2.34.1

