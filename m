Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386534;
	b=QAOmckdqTzcZqSnycnPOsm7HzV+9NDQSyrc1q8PXk3kfYurvnV8qq9SvwwdRQZYRP44Q
	 SLshby358O5MosigaV6EeqtNhuT7E1mKWr5Xi6NaLC2yCIPXJvN2Iv7b2jpGSxoQAzs3k
	 hGHaJS0VmHo7XAM1rZaIfyuu9KLa+9K53/RMCCSvHUMOJBBCx/Wpryv3f4/NzrOA2DtHE
	 tq4doxIAch4swPZMbRicLO5TTsr0Om3RfcWW2Y8vDCvp5IELnFg0beJyMF/ONc2XyEYXR
	 3PZ0/Y6aRBvoKGWbtLz/PEtmO2XS707HF0JdKJAyOPxL3fxhBY6HB4V5bPhDjY14SKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386534;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=4zGVCo0F9W3uJlh7MYn2DlJvTQuKRzTxJGW6rPM3TTI=;
	b=enioIjs5R9WT6iHOnzMktowBYHyFP4r+JQedidbAvFMl9RZiH/p7wQKdSQF8E93odwjr
	 j4epyRVA4mgbmyHNDp8lFg2dWdqQZcwhHG5t/GGEIq+3aw6TbsEH1cSDYK5kQ3+WlYIoT
	 SINE0nReL215XErEezhSu5sSRmkW+sQYH3bZzALbLlkScGbqJN4fOKbb3pCDXiV9Cnv78
	 zT0DJbGZH06k+XXGoDr4gd2zcpo7WQhroVzu0Pq+83nEtZ1W0g0O+xapRHlsfxdpk7lGe
	 9eGqnir5o5md2S4AIp18xs998pXTR73R/uuUlX7qtKHuLa8ycEAh95SFOL3KZqhccAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpvYUyWK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE6A606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KpvYUyWK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 402131F00936;
	Wed, 16 Dec 2026 02:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386533;
	bh=4zGVCo0F9W3uJlh7MYn2DlJvTQuKRzTxJGW6rPM3TTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KpvYUyWKXKXkZfDo6rPA4IIGtffJbVCsf4sOcYUGGqkM1I8pNkn+Sr0f5duYgPCXR
	 2xJ01r11qB5os8vrOmyKRp1ZAci7DCcXwksLcbpx4c0EOk9kwTSbjyRbDpiSYS2E6K
	 RGMfpg4MbBBTcIkAmcX3dYLDc537NVETkuGhXcmz6S+mXwslDcXHlXxrvh5sOUeQtD
	 wcrQRrTSAXh/XuVosrXwvEijEQ3lmLKE9sa0jXwDt3sIr60rZWNktjxEXXJwckeZEi
	 +qs7Iw8xvxWT1tB11E3Keu+/EVlvIUAmn3qIHLqfcgMcvC+CiljemwVCZjC+pP+PUn
	 TIy9ipbtNSEfg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
Date: Tue, 15 Dec 2026 21:02:11 -0500
Message-ID: <20261216020203.1484350-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121520-upcountry-smog-725c@gregkh>
References: <2026121520-upcountry-smog-725c@gregkh>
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
index 97d549ee894fa..13e4b199fdbb6 100644
--- a/tools/testing/selftests/cgroup/config
+++ b/tools/testing/selftests/cgroup/config
@@ -2,6 +2,10 @@ CONFIG_CGROUPS=y
 CONFIG_CGROUP_CPUACCT=y
 CONFIG_CGROUP_FREEZER=y
 CONFIG_CGROUP_SCHED=y
+CONFIG_CPU_FREQ=y
+CONFIG_CPU_FREQ_GOV_SCHEDUTIL=y
 CONFIG_MEMCG=y
 CONFIG_MEMCG_KMEM=y
 CONFIG_PAGE_COUNTER=y
+CONFIG_UCLAMP_TASK=y
+CONFIG_UCLAMP_TASK_GROUP=y
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 186bf96f6a284..c2c6a3cd2b1c2 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -679,6 +679,76 @@ static int test_cpucg_max_nested(const char *root)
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
@@ -692,6 +762,7 @@ struct cpucg_test {
 	T(test_cpucg_nested_weight_underprovisioned),
 	T(test_cpucg_max),
 	T(test_cpucg_max_nested),
+	T(test_cpucg_uclamp_parse),
 };
 #undef T
 
-- 
2.53.0

