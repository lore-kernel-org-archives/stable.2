Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386044;
	b=W+QQ6DMKuizosz/YALP+0k9PF1IFG1ZYZLLiEOWyu8/SstIp2uGrMG0SKRAhXJfkPNWV
	 d1C6ySIaKMyD5xdU1momhm6ri+33GRsL6F3g02ujkZXN8e/5smIIXUd0M5C4+K2TUN4Wq
	 /mFHvLvcbCcjfX70xWV9g/l9dDnNLOBYlHTMZ33U34fQau0QiVeuMtobYpj51tWsyMfCS
	 nHRF7OGhAUo9Yzp8aIxoGq1SyQ3aUEp/CnqGHby+C3iLGgKzwDHlOCwmxBaml3R4pLeLI
	 92HWAH4yYKMLe6duCmaZTR7NHAkKbCF9g/RqnASnwNfBhIb1BlllnL3mosdxm6BExGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=VQFTGBQra2HW0S+kVkYd0xr64iIRM1e19Q/IKAMbMt8=;
	b=tiZ0mZNgkcxIvNuSWAuqfehO2JuGp1Mz2qFMD0LqhdXO1tql4xn+pIH1miFsZb+IluN7
	 gdvseh1V7Hn9Opx/9mtGaZO5kCyda/WJ+fiwLabKDiMeH8vZKJ6V9NVso0OOBXuIg5oLW
	 Th43BvS/S0vb9wLQWzfRPPa3hNOzT/RYmTHLvVG+cMJiW6EBiH4/XoAi8kydsoo8wuhkE
	 Fy9P4KqFsOXYONlZFe+9ftKX4wFsjlPqgDme4PpBm0bFJVlK28W67WxsQ+1ByAKNCPmZ7
	 6bcyQD436RzyZ57onZ/Dl6lws3AzV0XP+0xkOugFRYSQolIolG7BRvzGyTyoyDk77RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS5obZjm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E0D606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YS5obZjm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A37B1F00936;
	Wed, 16 Dec 2026 01:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386043;
	bh=VQFTGBQra2HW0S+kVkYd0xr64iIRM1e19Q/IKAMbMt8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YS5obZjmK8pJ1BvsH950rFHDcxLeu5NhX5rpaB7PDY0hpa515W4+9SqRxjUg9hr4m
	 76kgpO77/MTQiw6lsSuyrDURNfDkHTJs2nR6R/yKGDDsXTrNOS3AzhmshvQstzekUV
	 O0P3iV+zNh6vjh36OY/PnmXVzxjbxFAGnbKV63WAUO5B7uVw3cVov0PlFaMj+s9ghB
	 hrrR9PcfWQjJSG82lz55V7mpULUW6JU8Oye3VCRIkf1UwOk5atp+ti3N+fscRKj1Tv
	 nI86FRRLuHDipWrgunPwj0IwnEVDHUBUKBYIoM4d7KSMDzv0uYNaCYlfNLWB8n0UT5
	 9Iu2Cg0zV2Gmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/2] selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
Date: Tue, 15 Dec 2026 20:54:01 -0500
Message-ID: <20261216015356.1472144-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121519-outwit-grievous-cfc8@gregkh>
References: <2026121519-outwit-grievous-cfc8@gregkh>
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

From: Chris Down <chris@chrisdown.name>

[ Upstream commit af8b797b745780ff011d38e3fe6aeae775248242 ]

Add a test to test_cpu that writes values to cpu.uclamp.min and reads
them back, checking that they are rounded to two decimal places and
that malformed or out of range values are rejected.

Signed-off-by: Chris Down <chris@chrisdown.name>
Signed-off-by: Tejun Heo <tj@kernel.org>
Stable-dep-of: f7d2a428108d ("cgroup: Preserve sign for fractional input")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/testing/selftests/cgroup/config     |  4 ++
 tools/testing/selftests/cgroup/test_cpu.c | 71 +++++++++++++++++++++++
 2 files changed, 75 insertions(+)

diff --git a/tools/testing/selftests/cgroup/config b/tools/testing/selftests/cgroup/config
index 39f979690dd3b..c8b2c95a186e1 100644
--- a/tools/testing/selftests/cgroup/config
+++ b/tools/testing/selftests/cgroup/config
@@ -2,5 +2,9 @@ CONFIG_CGROUPS=y
 CONFIG_CGROUP_CPUACCT=y
 CONFIG_CGROUP_FREEZER=y
 CONFIG_CGROUP_SCHED=y
+CONFIG_CPU_FREQ=y
+CONFIG_CPU_FREQ_GOV_SCHEDUTIL=y
 CONFIG_MEMCG=y
 CONFIG_PAGE_COUNTER=y
+CONFIG_UCLAMP_TASK=y
+CONFIG_UCLAMP_TASK_GROUP=y
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 55394f8a63979..4555df4db1808 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -807,6 +807,76 @@ static int test_cpucg_max_nested(const char *root)
 	return ret;
 }
 
+static int test_cpucg_uclamp_parse(const char *root)
+{
+	static const struct {
+		char *input;
+		char *expected;	/* NULL if the write must fail */
+	} cases[] = {
+		{ "12.34", "12.34\n" },
+		{ "50", "50.00\n" },
+		{ "0.125", "0.13\n" },
+		{ "0.999", "1.00\n" },
+		{ "100.01", NULL },
+		{ "abc", NULL },
+		{ "0.5000000000000", "0.50\n" },
+		{ "0.123456789012", "0.12\n" },
+		{ "0.99999999999999999999", "1.00\n" },
+		{ "0.0000000000000000000000000000000000", "0.00\n" },
+	};
+	int ret = KSFT_FAIL;
+	char buf[64];
+	char *cpucg;
+	int i, err;
+
+	cpucg = cg_name(root, "cpucg_test");
+	if (!cpucg)
+		goto cleanup;
+
+	if (cg_create(cpucg))
+		goto cleanup;
+
+	if (cg_read(cpucg, "cpu.uclamp.min", buf, sizeof(buf))) {
+		ret = KSFT_SKIP;
+		goto cleanup;
+	}
+
+	for (i = 0; i < ARRAY_SIZE(cases); i++) {
+		err = cg_write(cpucg, "cpu.uclamp.min", cases[i].input);
+
+		if (!cases[i].expected) {
+			if (!err) {
+				ksft_print_msg("%s was accepted\n", cases[i].input);
+				goto cleanup;
+			}
+			continue;
+		}
+
+		if (err) {
+			ksft_print_msg("%s was rejected: %s\n", cases[i].input,
+				       strerror(-err));
+			goto cleanup;
+		}
+
+		if (cg_read(cpucg, "cpu.uclamp.min", buf, sizeof(buf)))
+			goto cleanup;
+
+		if (strcmp(buf, cases[i].expected)) {
+			ksft_print_msg("%s reads back as %s", cases[i].input,
+				       buf);
+			goto cleanup;
+		}
+	}
+
+	ret = KSFT_PASS;
+
+cleanup:
+	cg_destroy(cpucg);
+	free(cpucg);
+
+	return ret;
+}
+
 #define T(x) { x, #x }
 struct cpucg_test {
 	int (*fn)(const char *root);
@@ -821,6 +891,7 @@ struct cpucg_test {
 	T(test_cpucg_nested_weight_underprovisioned),
 	T(test_cpucg_max),
 	T(test_cpucg_max_nested),
+	T(test_cpucg_uclamp_parse),
 };
 #undef T
 
-- 
2.53.0

