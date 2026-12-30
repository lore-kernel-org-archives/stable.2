Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.154.239.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654099;
	b=QopL714pW4khaRcHEqeXX1+iJcRdANNe6q5mLi1f3IpC6M2hWk+LInU3vME0LnGoHQCY
	 wnatRaeN9+qXFM5EDMtbSZSj85uBZxNyw/TJElLNjtE6rBBLBJniXbVe6fEPJNYJVvjqd
	 xK5V4QKBUlcZ2xWSSJH7H5st857xjojkKNJyZ3+39uZXvp0VLdqYsA8tCawgs+MTGadsn
	 Nq9PgDdXjx5RJXi4Odqrj9KOJbumcT8wKDXBp4jt5z9NSLuoO4VSpEaRGmCg/sL8Hz/Ow
	 hyH04iN/LB5aPh6OA44kR8tJ2L7xbTHkFs/GxvnUkt67Kap4zDuI2x701lvFheFECGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654099;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=nRWiFXqfe2Jes52WtXBEpbm5pP6yTBZDMt4u2fx8oT8=;
	b=JvJefKX+7hgtdlFz7Mxx1C48CK/tF3jEX4JaPXI7hl1CHyazMA/wkF/GVFg6w4180dV8
	 iY32B6oAzzcSQq1saRmKYSWlChyL/r22jtjK+4EFMNheWSgUXcHjJxQmr8pkWPyP8rNdE
	 9u7qJuY1NV2f1M15lQbDKhSsTaB050lijyQI3Lpl2DjW6K3sWJ8LciZZtVSly9Kgnt4CJ
	 zT06VDGAwRCPIwd1wWpLiuBz+2kK+dMFImCcpQPgdFRXGqwDSejam2eN1v+DX9BjCqejm
	 JIrNp3UeszvllTwE5kRmhE+9lc7HuE8J6N4Njn8rEnuxrN69GPM6xzK3vs6JoCpOiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ZwILoStH;
	arc=none smtp.remote-ip=178.154.239.72
Received: from forwardcorp1a.mail.yandex.net (forwardcorp1a.mail.yandex.net [178.154.239.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4515B606A684
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4515B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=ZwILoStH
Received: from mail-nwsmtp-smtp-corp-main-57 (mail-nwsmtp-smtp-corp-main-57.yp-c.yandex.net)
	by forwardcorp1a.mail.yandex.net (postfix) with ESMTPS id BB247C01AE;
	Wed, 30 Dec 2026 21:08:09 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id 68s9pY3tLqM0-UkjM4ErJ;
	Wed, 30 Dec 2026 21:08:09 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654089;
	bh=nRWiFXqfe2Jes52WtXBEpbm5pP6yTBZDMt4u2fx8oT8=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=ZwILoStHFy+8o8aHBU894RDb/yapEwhO3rXvF89tkt8rqv+kVFt2OLxUhvvWuRk7T
	 W73HVL5sahcKUKpkyx7wn0CLWh263a3IbTNmzY7GaZTqLRMnE3krdX2T4ZH9Q6c1KB
	 TTcPRaDMDZ89Nhj48WxUz9U/BeqT6ogidNtJXX/U=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 30 Dec 2026 21:07:51 +0300
Subject: [PATCH 6.12 2/2] selftests: cgroup: Add support for named v1
 hierarchies in test_core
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-b4-stable-6-12-selftests-cgroup-v1-2-139c58168f19@yandex-team.ru>
References: <20261230-b4-stable-6-12-selftests-cgroup-v1-0-139c58168f19@yandex-team.ru>
In-Reply-To: <20261230-b4-stable-6-12-selftests-cgroup-v1-0-139c58168f19@yandex-team.ru>
To: stable@vger.kernel.org
Cc: =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Tejun Heo <tj@kernel.org>, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

From: Michal Koutný <mkoutny@suse.com>

[ Upstream commit dd7588e455f847d3b0108d9981b1fcff4441f77b ]

This comes useful when using selftests from mainline on older
kernels/setups that still rely on cgroup v1.
The core tests that rely on v2 specific features are skipped, the
remaining ones are adjusted to work with a v1 hierarchy.

The expected output on v1 system:
	ok 1 # SKIP test_cgcore_internal_process_constraint
	ok 2 # SKIP test_cgcore_top_down_constraint_enable
	ok 3 # SKIP test_cgcore_top_down_constraint_disable
	ok 4 # SKIP test_cgcore_no_internal_process_constraint_on_threads
	ok 5 # SKIP test_cgcore_parent_becomes_threaded
	ok 6 # SKIP test_cgcore_invalid_domain
	ok 7 # SKIP test_cgcore_populated
	ok 8 test_cgcore_proc_migration
	ok 9 test_cgcore_thread_migration
	ok 10 test_cgcore_destroy
	ok 11 test_cgcore_lesser_euid_open
	ok 12 # SKIP test_cgcore_lesser_ns_open

Signed-off-by: Michal Koutný <mkoutny@suse.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 tools/testing/selftests/cgroup/test_core.c | 31 +++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/cgroup/test_core.c b/tools/testing/selftests/cgroup/test_core.c
index 14bcb9c741534..1390d1f510472 100644
--- a/tools/testing/selftests/cgroup/test_core.c
+++ b/tools/testing/selftests/cgroup/test_core.c
@@ -150,6 +150,9 @@ static int test_cgcore_populated(const char *root)
 	int cgroup_fd = -EBADF;
 	pid_t pid;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	cg_test_a = cg_name(root, "cg_test_a");
 	cg_test_b = cg_name(root, "cg_test_a/cg_test_b");
 	cg_test_c = cg_name(root, "cg_test_a/cg_test_b/cg_test_c");
@@ -279,6 +282,9 @@ static int test_cgcore_invalid_domain(const char *root)
 	int ret = KSFT_FAIL;
 	char *grandparent = NULL, *parent = NULL, *child = NULL;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	grandparent = cg_name(root, "cg_test_grandparent");
 	parent = cg_name(root, "cg_test_grandparent/cg_test_parent");
 	child = cg_name(root, "cg_test_grandparent/cg_test_parent/cg_test_child");
@@ -341,6 +347,9 @@ static int test_cgcore_parent_becomes_threaded(const char *root)
 	int ret = KSFT_FAIL;
 	char *parent = NULL, *child = NULL;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	parent = cg_name(root, "cg_test_parent");
 	child = cg_name(root, "cg_test_parent/cg_test_child");
 	if (!parent || !child)
@@ -380,7 +389,8 @@ static int test_cgcore_no_internal_process_constraint_on_threads(const char *roo
 	int ret = KSFT_FAIL;
 	char *parent = NULL, *child = NULL;
 
-	if (cg_read_strstr(root, "cgroup.controllers", "cpu") ||
+	if (cg_test_v1_named ||
+	    cg_read_strstr(root, "cgroup.controllers", "cpu") ||
 	    cg_write(root, "cgroup.subtree_control", "+cpu")) {
 		ret = KSFT_SKIP;
 		goto cleanup;
@@ -432,6 +442,9 @@ static int test_cgcore_top_down_constraint_enable(const char *root)
 	int ret = KSFT_FAIL;
 	char *parent = NULL, *child = NULL;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	parent = cg_name(root, "cg_test_parent");
 	child = cg_name(root, "cg_test_parent/cg_test_child");
 	if (!parent || !child)
@@ -467,6 +480,9 @@ static int test_cgcore_top_down_constraint_disable(const char *root)
 	int ret = KSFT_FAIL;
 	char *parent = NULL, *child = NULL;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	parent = cg_name(root, "cg_test_parent");
 	child = cg_name(root, "cg_test_parent/cg_test_child");
 	if (!parent || !child)
@@ -508,6 +524,9 @@ static int test_cgcore_internal_process_constraint(const char *root)
 	int ret = KSFT_FAIL;
 	char *parent = NULL, *child = NULL;
 
+	if (cg_test_v1_named)
+		return KSFT_SKIP;
+
 	parent = cg_name(root, "cg_test_parent");
 	child = cg_name(root, "cg_test_parent/cg_test_child");
 	if (!parent || !child)
@@ -644,10 +663,12 @@ static int test_cgcore_thread_migration(const char *root)
 	if (cg_create(grps[2]))
 		goto cleanup;
 
-	if (cg_write(grps[1], "cgroup.type", "threaded"))
-		goto cleanup;
-	if (cg_write(grps[2], "cgroup.type", "threaded"))
-		goto cleanup;
+	if (!cg_test_v1_named) {
+		if (cg_write(grps[1], "cgroup.type", "threaded"))
+			goto cleanup;
+		if (cg_write(grps[2], "cgroup.type", "threaded"))
+			goto cleanup;
+	}
 
 	if (cg_enter_current(grps[1]))
 		goto cleanup;

-- 
2.56.1

