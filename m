Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385801;
	b=pPmsZ9gHjMXEaODYhaIUMAyW4bJMqVSMJPSRek7N8QCwylA5Snr90LT1l63L2schrrDl
	 sG8Xnyn3nCax4CsOxPdGbKk4tqZCoM/7Ma4e/B1qrbkYevk9rcveDswwzwviYKhiFWleI
	 5l12j6DfR0vM9cBth014nBWvBlLB81tWQSEMBGUnGkYEDK6lxHbeT0yq24dQJ/17NOXcv
	 aihIuebYCYeRO/XQnM1W2QvcZl0uhm/gloz5UintKSaPFws6Gi78iJooxacizW7KC6so/
	 VWqfF6SGS4zinIkB15UiDYOPXsXfe5H4D22WeJi/ePhrHz3MXypiE9+PkkBQaAQRHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385801;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Hpi5oRd23F2c2Wu/lSUgiSWLRAP/A36+otI/eysItg8=;
	b=02I9MWubqKb5ai8OJunQRvWL6yWydKKVGTJg4+nyEYl0XFP0oB3WZMVVc1ddNlqHpPvD
	 QlVpaU6BrVL/xXYjaH4N5IuJzUSfG0RKvIPnroKKHHVv4IPgT+ZnS8nVs8lKvha1z/vFz
	 DPn45LWoHT8rYzFuW8fU9FjhH4sOY723NFmtRtX3t31Ly0FD3ei2xQFMgcdA3W8FP44iu
	 xSUZYYGDjUXGd65ek15C8EyW2mvfXxm9pK0+6okgTW0t70LaDUm9gHl+Y5TwuZjownipq
	 JlMh6IjdzLFPLEXUfohAglp7hbOAeOG6oiLqHhH63WbkccuCna1487UW4+zv8Af2NZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmbaGYY8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E9F4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmbaGYY8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F9421F00936;
	Wed, 16 Dec 2026 01:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385801;
	bh=Hpi5oRd23F2c2Wu/lSUgiSWLRAP/A36+otI/eysItg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LmbaGYY8Xjqwud0or6QlHoIMCYrnHTUcBKjDLfSXQhwo/8UEndriI+oNCeY9Os2HQ
	 KzJuP2QNtk/CjfT5BknepDUrx7rwXIrZMkF6+38IBJqP4dmVJe27xFE0C+dAnIgF6J
	 80DVKrnvfMgo9TuyRyEKNB+9UUHcteBzSjMUUwlPWMJRmQDc9UKcbmtv4PApGirmZo
	 tFHEu2JF7HMWvNi9Fenf4GzFXzcccRMvAX8p/UiiIlHVrgosOAZIO1WG6YqUN3qvZt
	 XFIGmv2pfJAiS656aVDdKPaLPYLp9uKojHrtjh1bJC3CGatCo5wQDjl+woD85Ds/j7
	 nRLFWgQzvxbEQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Chris Down <chris@chrisdown.name>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/2] selftests/cgroup: Test parsing of long fractions in cpu.uclamp.min
Date: Tue, 15 Dec 2026 20:49:58 -0500
Message-ID: <20261216014952.1461843-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121519-willing-doormat-981c@gregkh>
References: <2026121519-willing-doormat-981c@gregkh>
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
index 735a53bb222ba..40d4a2bd91732 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -809,6 +809,76 @@ static int test_cpucg_max_nested(const char *root)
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
@@ -823,6 +893,7 @@ struct cpucg_test {
 	T(test_cpucg_nested_weight_underprovisioned),
 	T(test_cpucg_max),
 	T(test_cpucg_max_nested),
+	T(test_cpucg_uclamp_parse),
 };
 #undef T
 
-- 
2.53.0

