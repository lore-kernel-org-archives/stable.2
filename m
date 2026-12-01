Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796111303;
	b=heyd6mPDxQZ4JORph/bSvhZo23y2+AtC+oV2rFY1sUzvuDxVft33uR8T6I5KzpT4bkGe
	 pxiNS3yFbSM34pgRXOZjGGdUBB42hQc39n1/7wu0uPGpBlvcfR7HO2S4Uj0zAcM3/n23Q
	 6WALI80Y1+J0rJmbzumlnKQtKRrCCu9IXakzjuWcpVwep2EVXvm3TN53XWRarJhocK6gu
	 SAgQpiC+j47X7fEmXRrz/m8CAfTXYBt65FOrwvbVnYkAQDf0GXjGVn9pCNNvnSNPhf54I
	 WnJU9l8o/npg1ipIX4fF43u1QD9nf3QORp8OTkPv4uexWWexIrXrBD0mmVp6EEVuHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796111303;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Nvif/zy8nXwMzdlXpzWNmPVYu5po1CWs69prlB54yA=;
	b=1mgVzf+Z4yR5yjbThCRr+heqNILYCJyg2M4kNouySS/W2D0Q/fkagHP86qfMvxFrjxCU
	 j7a3Cd6fnVAttHkROllG7HyGZFJ54e2I+g7yl96s56TKBkmtk3dnZtHegxjMQhxc/Z1Ao
	 I1ZgSbcjfSp+HrSbDssx5hInUwGC+4WRyQ8KXRFKGVMsZG3i5pUajgJSUxITrz5D6V34h
	 UbhgM6AWeF8fnpqN9Aw/Z0Q+yVoWpbQWCiC1gu9nE7TTqpErn5OKOoDAikgvM9oqI/aLR
	 tjicpCZS/5UVo1rq59cv1S1ixN4gmRBs5HmJOOxFJPEQnMMcKxur2yHnqxOuVQlnhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FP91WoVu;
	arc=none smtp.remote-ip=91.218.175.110
Received: from mta0.migadu.com (out-110.mta0.migadu.com [91.218.175.110])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF2C606A333
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 07:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF2C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=FP91WoVu
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=mpVQuChkSuXh+ZwlF2xIGNECJvmjaO61XAtxHhPKcik=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796111299; v=1; x=1796716099;
 b=FP91WoVu8PYnHhxoYvStfMwL9Pg6BaxxVFOXSPv91wD4Q22JBvYwJsEvaR+RzdySOSUu7F8g
 c7MqaPLmFv05tm1vVduHMUBFINf6JPK1vB4NhaK94cyOpEx1QPaBpCT4+rmY7G1Wb2XYBnIrOyg
 ydZXdryEZ3cPPJf1Y8JP/GlI=
X-Envelope-To: stable@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id cdc97c29fbcdc953;
	Tue, 01 Dec 2026 07:48:19 +0000
X-Mizu-Trace-ID: cdc97c29fbcdc953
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
Subject: [PATCH v5 2/3] selftests/mm: fix false-positive and racy KSM fork test
Date: Tue,  1 Dec 2026 15:48:05 +0800
Message-Id: <20261201074805.540729-1-xu.xin@linux.dev>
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

Currently, test_fork_ksm_merging_page_count() passes wrongly even if
fork() fails to reset mm->ksm_merging_pages, because the child process
calls init_global_file_handles() -> ksm_stop(), which unmerges all KSM
pages across the system before reading its counters.

Fix three issues in test_fork_ksm_merging_page_count():

- Drop init_global_file_handles() in the child process so it does not
  call ksm_stop() and mutate global KSM sysfs state (unmerging all KSM
  pages across the system) before reading its counters.

- Use '!!' in exit(!!ksm_get_self_merging_pages()) to avoid 8-bit exit
  status truncation (e.g., 512 pages on 4 KiB systems truncating to 0).

- Introduce ksm_pause() to pause ksmd (write "0" to /sys/kernel/mm/ksm/run)
  before fork(), preventing ksmd from scanning the child and incrementing
  its counter before it is read.

Fixes: 08ff89b5659d ("selftests/mm: add fork inheritance test for ksm_merging_pages counter")
Signed-off-by: Xu Xin (vivo) <xu.xin@linux.dev>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
---
Changes in v5:
- Add Fixes tag (suggested by Sashiko-bot)

 .../testing/selftests/mm/ksm_functional_tests.c  |  8 ++++++--
 tools/testing/selftests/mm/vm_util.c             | 16 ++++++++++++++++
 tools/testing/selftests/mm/vm_util.h             |  1 +
 3 files changed, 23 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
index 135191f99962..b871d5656688 100644
--- a/tools/testing/selftests/mm/ksm_functional_tests.c
+++ b/tools/testing/selftests/mm/ksm_functional_tests.c
@@ -668,10 +668,14 @@ static void test_fork_ksm_merging_page_count(void)
 	if (map == MAP_FAILED)
 		return;
 
+	if (ksm_pause() < 0) {
+		ksft_test_result_fail("Stop ksmd from running failed\n");
+		goto unmap;
+	}
+
 	child_pid = fork();
 	if (!child_pid) {
-		init_global_file_handles();
-		exit(ksm_get_self_merging_pages());
+		exit(!!ksm_get_self_merging_pages());
 	} else if (child_pid < 0) {
 		ksft_test_result_fail("fork() failed\n");
 		goto unmap;
diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 4bab0d3b599b..8caf917d9f7c 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -1137,6 +1137,22 @@ int ksm_stop(void)
 	return ret == 1 ? 0 : -EIO;
 }
 
+int ksm_pause(void)
+{
+	int ksm_fd;
+	ssize_t ret;
+
+	ksm_fd = open("/sys/kernel/mm/ksm/run", O_RDWR);
+	if (ksm_fd < 0)
+		return -errno;
+
+	ret = write(ksm_fd, "0", 1);
+	close(ksm_fd);
+	if (ret < 0)
+		return -errno;
+	return ret == 1 ? 0 : -EIO;
+}
+
 int get_hardware_corrupted_size(unsigned long *val)
 {
 	unsigned long size;
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index 8d706f2009fe..21ba6b18c508 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -198,6 +198,7 @@ int ksm_set_smart_scan(bool enable);
 int ksm_use_zero_pages(void);
 int ksm_start(void);
 int ksm_stop(void);
+int ksm_pause(void);
 int get_hardware_corrupted_size(unsigned long *val);
 int unpoison_memory(unsigned long pfn);
 
-- 
2.34.1

