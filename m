Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221555;
	b=iEEApY4Ao/EIqggmDFJEZKh9HmfFVtC7rSRWIC4cf/zhw4Fhit0ThjvzFwKJTbI+Bb8j
	 IkXEL9NZg/yF4bvlCK0KN9Q2Xb6X55Pivk3ABF7KHEGFqCN5ZklA4MFVjqpKCqentZoqu
	 aoAc01xSbpKtZeLAt4gUSbR+qn+5hV0XejM2DheH0XVKe4cYUB/zdyrI7/m/FarPeE6lJ
	 zgeIcRTCWQOA9Xvu/lzUkbb+BNx2gP+XlvFl0rvE460K4I4baKHB++kLPdN2dpUcreo2g
	 2+pJZfVG06y5UJQBkcNahi2qn46YQj95uLHh45xW+mHgXuZtDbK/JkPOgItkLNzCIIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221555;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fMkJYWI/wqtpQP/XiBhObjpDipgoOhKIZtj1mmYC2hw=;
	b=UAY6Ha1mUUmcyqRhqE3D7ObqA5mDoOfj/hL+8EDpVyBPWWfG1uswdcaU0zNmBhnV+0QR
	 /LwVoHJRZ3DO55O5pP0wfQu81/lVnbXFy2qCIa9A75QmidNtLgDmKq4np2GpknchhgkIi
	 QpsGEeQeL2Wd5f+d4sibKWvlb6ncp4My3y2sD5dkX/ZoApxCSDxQsV92O4y5yWjUgijc1
	 E/ceWBOqfh9XDH+n/jU4Zsqx0fLaiujFaVnunUWeoOhuoclfnzKrNxfQZTBELSP2EfVus
	 Gg1dEw/MuccABzA+897EQI2WiJwN/oIayajJHYkmvFQtkhawllKSsma401RK6o7IN+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="M/Y3QeWU";
	arc=none smtp.remote-ip=91.218.175.65
Received: from mta0.migadu.com (out-65.mta0.migadu.com [91.218.175.65])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26B68606A32D
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 14:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26B68606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=M/Y3QeWU
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=2S6Y7RWoz8RSdQ4diYnHuQodgCKx7+pHR8YjCIEb0S4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221553; v=1; x=1796826353;
 b=M/Y3QeWUrSlMsuvqhcxQTfVkF2TpdmKOtbXtb62iaVgxvVB51pGdgxunc8VU+hR1TvVkZ5Kf
 qjsrTDBDLy3YLxNhvIh5UGLNmUdeDfpFSIxaAkWN9pzZ47UkMmcu69yXOZfElxSVFxzDec3cLlB
 5Dur9gxXO/T748iiI1aV9JU8=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 34be4ec6d8f8db3a;
	Wed, 02 Dec 2026 14:25:44 +0000
X-Mizu-Trace-ID: 34be4ec6d8f8db3a
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH 3/4] mm/filemap: don't drop dropbehind folios with interrupts disabled
Date: Wed,  2 Dec 2026 06:24:38 -0800
Message-ID: <20261202142513.2951661-4-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261202142513.2951661-1-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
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

Forced-threaded interrupt handlers pass the in_task() check in
folio_end_dropbehind() but run with interrupts disabled on !PREEMPT_RT,
and invalidating the folio turns them back on. ext4 RWF_DONTCACHE
overwrites hit this with threadirqs until commit 7d7c9c83c822 ("ext4:
complete dropbehind writeback in task context"), and folios marked
dropbehind after their writeback was submitted still can.

Skip the drop when interrupts are disabled. The folio stays cached, as
it does when the completion runs in hardirq context.

Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Usama Arif <usama.arif@linux.dev>
---
 mm/filemap.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/mm/filemap.c b/mm/filemap.c
index a49cca600f8c3e..6674c4ef8fe036 100644
--- a/mm/filemap.c
+++ b/mm/filemap.c
@@ -1663,9 +1663,10 @@ void folio_end_dropbehind(struct folio *folio)
 	 * but can happen if normal writeback just happens to find dirty folios
 	 * that were created as part of uncached writeback, and that writeback
 	 * would otherwise not need non-IRQ handling. Just skip the
-	 * invalidation in that case.
+	 * invalidation in that case, and also when interrupts are disabled,
+	 * as they are in forced-threaded interrupt handlers.
 	 */
-	if (in_task() && folio_trylock(folio)) {
+	if (in_task() && !irqs_disabled() && folio_trylock(folio)) {
 		filemap_end_dropbehind(folio);
 		folio_unlock(folio);
 	}
-- 
2.53.1-Meta

