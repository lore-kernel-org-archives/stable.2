Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111331;
	b=HfDxgtRJPCdHsXGcQse9R+wGYJvQHr088AgprG0faBe2HSxfEMuPYtNZ8TQ1jBPsBW+r
	 Ut0i9VcQBT7TydWiryvXmHFRXKbQcmFMILS9XwFXW7FS2U8H8oLePWbULjKVs+8NgCdSN
	 y9AdDrIIA1YxB6DJwSHAjungYxeNuE1IpGh7uV+PsoArDuyiYOiyJo8Zau3AaxlHe2tPq
	 5ZE6jrXcmh3M0v83nBr9toaWpYDxOWiPfOxjZgErlRbuo46MILAsEIwpjPPOhc2Of6hkm
	 vJLDCyzvHg2+gMldu3mYDVhTLNPTCmXbMa51mj//BjEud0g8NzxnC3AfKqugvshV+2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111331;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GJQUKZ0KsUAMn81FgR5SdcjPuYB5Uete1XWuNgb+EMg=;
	b=K/H+pSTC5J3imVBqlURFQtHJyM9ACtUzJAP7VT47yqzhO6LtPmtFYuy8IB102quD4mvz
	 i4hkrVnF/W+OSdI5LPOUMdYxf8irRxbV9BQFB15A5yQjUEj9X/UIgQHNoSkHrEBDjWsbn
	 FL9bcC8uaOqCYafBs3GECmdUHU8LPnd0YRwPF5UJytWbcDYNgXnHu/UhToZiYFd1V0SXN
	 iK/2RweuvbbxOJW40YCdVFD4AmehNylDVSz+dB1z2AigfeRs6I8lcagyD+ibooNftAdeV
	 MrMpdQF3Joy4BWzooD4fXqpBIYJRLVFxT++q6+fjso5pC+wnYypq2LA2ffT2pkrJcyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SIHLymRa;
	arc=none smtp.remote-ip=95.215.58.5
Received: from mta1.migadu.com (out-5.mta1.migadu.com [95.215.58.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3235F606A33A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:48:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3235F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=SIHLymRa
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=IBoXhLZLou5CXbSLSRUStwGZbKAr5A3j5W6DqHnnLKo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111326; v=1; x=1796716126;
 b=SIHLymRaPyg/JfIlMb7/KHvIDZbJF9udfLP6clrreVhNv9uT9CZGWGar/wDAyIGSBMpqhKYL
 UESmsJn9zL6rBpWzYlnB8n8KgncvFXY7LHRqGRTsc5VtYwwriABjld9+PgBEo5wJEMDDXLLj24q
 +aOkHR5xipIjHBAymyQRmleQ=
X-Envelope-To: stable@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id 5b8d99fe04647a5b;
	Tue, 01 Dec 2026 07:48:46 +0000
X-Mizu-Trace-ID: 5b8d99fe04647a5b
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: xu.xin@linux.dev
Cc: akpm@linux-foundation.org,
	chengming.zhou@linux.dev,
	david@kernel.org,
	kmehltretter@gmail.com,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v5 3/3] selftests/mm: verify ksm_zero_pages is not inherited on fork
Date: Tue,  1 Dec 2026 15:48:31 +0800
Message-Id: <20261201074831.541094-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201074524.539495-1-xu.xin@linux.dev>
References: <20261201074524.539495-1-xu.xin@linux.dev>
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

Extend test_fork_ksm_merging_page_count() to enable use_zero_pages and
merge zero pages alongside non-zero pages before fork(), verifying that
neither ksm_merging_pages nor ksm_zero_pages is inherited by the child.

Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
---
 .../selftests/mm/ksm_functional_tests.c       | 44 +++++++++++++++----
 1 file changed, 35 insertions(+), 9 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index b871d5656688..7aadce09e6c7 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -655,27 +655,51 @@ static void test_prot_none(void)
 	munmap(map, size);
 }
 
-static void test_fork_ksm_merging_page_count(void)
+static void test_fork_ksm_counters(void)
 {
+	char *zero_map = MAP_FAILED, *map = MAP_FAILED;
 	const unsigned int size = 2 * MiB;
-	char *map;
+	long merging_pages, zero_pages;
 	pid_t child_pid;
 	int status;
 
 	ksft_print_msg("[RUN] %s\n", __func__);
 
+	if (ksm_use_zero_pages() < 0) {
+		ksft_test_result_skip("Enabling use_zero_pages failed\n");
+		return;
+	}
+
 	map = mmap_and_merge_range(0xcf, size, PROT_READ | PROT_WRITE, KSM_MERGE_MADVISE);
 	if (map == MAP_FAILED)
 		return;
 
+	zero_map = mmap_and_merge_range(0x00, size, PROT_READ | PROT_WRITE, KSM_MERGE_MADVISE);
+	if (zero_map == MAP_FAILED)
+		goto unmap;
+
+	merging_pages = ksm_get_self_merging_pages();
+	zero_pages = ksm_get_self_zero_pages();
+	if (merging_pages < 0 || zero_pages < 0) {
+		ksft_test_result_skip("Reading KSM counters failed\n");
+		goto unmap;
+	}
+
+	if (!merging_pages || !zero_pages) {
+		ksft_test_result_fail("KSM failed to merge pages before fork\n");
+		goto unmap;
+	}
+
 	if (ksm_pause() < 0) {
-		ksft_test_result_fail("Stop ksmd from running failed\n");
+		ksft_test_result_fail("Stopping ksmd from running failed\n");
 		goto unmap;
 	}
 
 	child_pid = fork();
 	if (!child_pid) {
-		exit(!!ksm_get_self_merging_pages());
+		merging_pages = ksm_get_self_merging_pages();
+		zero_pages = ksm_get_self_zero_pages();
+		exit(merging_pages != 0 || zero_pages != 0);
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
 		goto unmap;
@@ -688,15 +712,17 @@ static void test_fork_ksm_merging_page_count(void)
 
 	status = WEXITSTATUS(status);
 	if (status) {
-		ksft_test_result_fail("ksm_merging_page in child: %d\n", status);
+		ksft_test_result_fail("KSM counters are not zero in child\n");
 		goto unmap;
 	}
 
-	ksft_test_result_pass("ksm_merging_pages is not inherited after fork\n");
-
+	ksft_test_result_pass("ksm_merging_pages and ksm_zero_pages are reset after fork\n");
 unmap:
+	if (zero_map != MAP_FAILED)
+		munmap(zero_map, size);
+	if (map != MAP_FAILED)
+		munmap(map, size);
 	ksm_stop();
-	munmap(map, size);
 }
 
 static void test_merge_aged_pairs(void)
@@ -842,7 +868,7 @@ int main(int argc, char **argv)
 	test_prctl_fork();
 	test_prctl_fork_exec();
 	test_prctl_unmerge();
-	test_fork_ksm_merging_page_count();
+	test_fork_ksm_counters();
 	test_merge_aged_pairs();
 
 	err = ksft_get_fail_cnt();
-- 
2.34.1

