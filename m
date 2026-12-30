Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654099;
	b=iJwvChaywpNTfrEH3AIHfDLt8r4XswNbhn2eY/tp81H72IWB+zDJI1PpcMpxTNg26f9u
	 go65XOZw8zB1zweVC3sB2QcWiUgWSsMVuI3gPLb27cSjfkCRGv4wTCFZrbxN4a/PJd3y4
	 f4xJqCG3yVgcpYc2R13ccFZgJHKbLf/fZZ4euRBfLZJo1ArX8MKjapSqURZnWecZ1kXDt
	 8wex77pCmmWkuU2GovQMR8OwM5jGD9irXfmsCSA0RU6eu6qfKUPBeKdHjFyEwE/7yh8kx
	 RAm5ekGoSw3maFZxzWPK1tbkX4sLhoeY8T3nGZPlGpWfESqKBf/tI3i1h3aOH2JjQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654099;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=EoTg7wAgnA+JnA0yIrHSWlFDxWVuUWzH+1jEuw06n54=;
	b=QG1n29R3cPkOZUjsAPFbu+AOzSGTfJYud18p2qS40kXjxddXN8Yfc65I27dPrOjrs5r7
	 SKg4rMonI3Hbt0/GvpEFhEEHwCIa0KZGgHDWrTXVw6KJQSnMQ/Xad9VcBfncrC/Unvvcr
	 413kQGG+7gd37V2l4GoNiHIOHmTU6aYT2+iklEKOsRYieKTvLtFUAtRvI/V+3Xs4BBiRD
	 iHgT6OYFPH2u3M4opBIlfqgS6qzhU4vn/RAGLsvrXjh2lApUUmzknj3uVRNs5hpbh1YZu
	 JtRZd8feethxezV0mOZnvZdUH2OqCvG/gONlQwHMEm6wtsaGvhoNkqZprC+81FgFNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex-team.ru;
	spf=pass smtp.mailfrom=yandex-team.ru;
	dkim=pass header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=lWrSR3Ox;
	arc=none smtp.remote-ip=93.77.172.5
Received: from forwardcorp2e.mail.yandex.net (forwardcorp2e.mail.yandex.net [93.77.172.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520DE606A683
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 18:08:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520DE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex-team.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex-team.ru header.i=@yandex-team.ru header.a=rsa-sha256 header.s=default header.b=lWrSR3Ox
Received: from mail-nwsmtp-smtp-corp-main-57 (mail-nwsmtp-smtp-corp-main-57.yp-c.yandex.net)
	by forwardcorp2e.mail.yandex.net (postfix) with ESMTPS id 13BBFC00AF;
	Wed, 30 Dec 2026 21:08:09 +0300 (MSK)
Received: from [127.0.1.1]
	by mail-nwsmtp-smtp-corp-main-57 with ESMTPSA id 68s9pY3tLqM0-LhGsgMgR;
	Wed, 30 Dec 2026 21:08:08 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex-team.ru;
	s=default; t=1798654088;
	bh=EoTg7wAgnA+JnA0yIrHSWlFDxWVuUWzH+1jEuw06n54=;
	h=Cc:In-Reply-To:Message-Id:To:Date:References:From:Subject;
	b=lWrSR3OxhaKe8i6a09+v6ZPD/lAahblMwt/6lqb5o02VuoCzjMv6kJzIU2qqCksxW
	 2rdYoSKejjo1mKghkS+ixc4Bi9RYFh89PkSakTJCJiIBvafQG28cfwJv/27TECt7Q2
	 sKNwNxy9thNoYvqNKWYBRjYQTtFmNQ3onIdRhfiY=
Authentication-Results: mail-nwsmtp-smtp-corp-main-57; dkim=pass header.i=@yandex-team.ru
From: Mikhail Rudenko <xyzzy@yandex-team.ru>
Date: Wed, 30 Dec 2026 21:07:50 +0300
Subject: [PATCH 6.12 1/2] selftests: cgroup_util: Add helpers for testing
 named v1 hierarchies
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
Message-Id: <20261230-b4-stable-6-12-selftests-cgroup-v1-1-139c58168f19@yandex-team.ru>
References: <20261230-b4-stable-6-12-selftests-cgroup-v1-0-139c58168f19@yandex-team.ru>
In-Reply-To: <20261230-b4-stable-6-12-selftests-cgroup-v1-0-139c58168f19@yandex-team.ru>
To: stable@vger.kernel.org
Cc: =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
 Tejun Heo <tj@kernel.org>, Mikhail Rudenko <xyzzy@yandex-team.ru>
X-Mailer: b4 0.15.2

From: Michal Koutný <mkoutny@suse.com>

[ Upstream commit 0925275a173d07786bfddf453f629f78d7fc4278 ]

Non-functional change, the control variable will be wired in a separate
commit.

Signed-off-by: Michal Koutný <mkoutny@suse.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Mikhail Rudenko <xyzzy@yandex-team.ru>
---
 tools/testing/selftests/cgroup/cgroup_util.c | 4 +++-
 tools/testing/selftests/cgroup/cgroup_util.h | 5 +++++
 tools/testing/selftests/cgroup/test_core.c   | 6 +++---
 3 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/cgroup/cgroup_util.c b/tools/testing/selftests/cgroup/cgroup_util.c
index 0ef3b8b8d7f74..b7576b92dfd88 100644
--- a/tools/testing/selftests/cgroup/cgroup_util.c
+++ b/tools/testing/selftests/cgroup/cgroup_util.c
@@ -19,6 +19,8 @@
 #include "cgroup_util.h"
 #include "../clone3/clone3_selftests.h"
 
+bool cg_test_v1_named;
+
 /* Returns read len on success, or -errno on failure. */
 ssize_t read_text(const char *path, char *buf, size_t max_len)
 {
@@ -341,7 +343,7 @@ int cg_enter_current(const char *cgroup)
 
 int cg_enter_current_thread(const char *cgroup)
 {
-	return cg_write(cgroup, "cgroup.threads", "0");
+	return cg_write(cgroup, CG_THREADS_FILE, "0");
 }
 
 int cg_run(const char *cgroup,
diff --git a/tools/testing/selftests/cgroup/cgroup_util.h b/tools/testing/selftests/cgroup/cgroup_util.h
index 139c870ecc285..f4c97f4d7245b 100644
--- a/tools/testing/selftests/cgroup/cgroup_util.h
+++ b/tools/testing/selftests/cgroup/cgroup_util.h
@@ -13,6 +13,10 @@
 
 #define TEST_UID	65534 /* usually nobody, any !root is fine */
 
+#define CG_THREADS_FILE (!cg_test_v1_named ? "cgroup.threads" : "tasks")
+#define CG_NAMED_NAME "selftest"
+#define CG_PATH_FORMAT (!cg_test_v1_named ? "0::%s" : (":name=" CG_NAMED_NAME ":%s"))
+
 /*
  * Checks if two given values differ by less than err% of their sum.
  */
@@ -64,3 +68,4 @@ extern int dirfd_open_opath(const char *dir);
 extern int cg_prepare_for_wait(const char *cgroup);
 extern int memcg_prepare_for_wait(const char *cgroup);
 extern int cg_wait_for(int fd);
+extern bool cg_test_v1_named;
diff --git a/tools/testing/selftests/cgroup/test_core.c b/tools/testing/selftests/cgroup/test_core.c
index 040e1832f29e0..14bcb9c741534 100644
--- a/tools/testing/selftests/cgroup/test_core.c
+++ b/tools/testing/selftests/cgroup/test_core.c
@@ -575,7 +575,7 @@ static int test_cgcore_proc_migration(const char *root)
 	}
 
 	cg_enter_current(dst);
-	if (cg_read_lc(dst, "cgroup.threads") != n_threads + 1)
+	if (cg_read_lc(dst, CG_THREADS_FILE) != n_threads + 1)
 		goto cleanup;
 
 	ret = KSFT_PASS;
@@ -607,7 +607,7 @@ static void *migrating_thread_fn(void *arg)
 	char lines[3][PATH_MAX];
 
 	for (g = 1; g < 3; ++g)
-		snprintf(lines[g], sizeof(lines[g]), "0::%s", grps[g] + strlen(grps[0]));
+		snprintf(lines[g], sizeof(lines[g]), CG_PATH_FORMAT, grps[g] + strlen(grps[0]));
 
 	for (i = 0; i < n_iterations; ++i) {
 		cg_enter_current_thread(grps[(i % 2) + 1]);
@@ -661,7 +661,7 @@ static int test_cgcore_thread_migration(const char *root)
 	if (retval)
 		goto cleanup;
 
-	snprintf(line, sizeof(line), "0::%s", grps[1] + strlen(grps[0]));
+	snprintf(line, sizeof(line), CG_PATH_FORMAT, grps[1] + strlen(grps[0]));
 	if (proc_read_strstr(0, 1, "cgroup", line))
 		goto cleanup;
 

-- 
2.56.1

