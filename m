Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386831;
	b=m90pkjbMh5wArdSJgUZ9s899FneRh41+FuOp0ne2H06jCOZcQwd5Xlk4Zr4uNQNBZzX1
	 wQguIXeNb+9ADjRj2b8xoy2XqY4SGkgF2SNUdtfWp+Z1XQ4aHlYByJ5Yw9LDo2bXTA0Dh
	 WZRFtl9gMIp4xt/wlGWR7ZhbCJ/4UP2ngssJRCusD1bT6eS4Qrkj6HQ3RWPCpz3ge+o7V
	 0hcTwG0SLxWHZUvpBjiT5w9hFPNYjuZfuxGCG8Cw94FZiPRWKVGETil8/oc2veVPsZ74C
	 pm0OGu0czWeOs0nR4kAs0ISqtuOxjIB7snd1RVHPc/PQ3kOI8aV+gSM3XNzJOwU1v1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zYy7rgQMeqHoalqIMUc77a5rAKzEFQ6XLzBF19RoPnY=;
	b=mmxbZiyJ0yCZHM/y6ueHMLT2E7tAiEMZKAxAwtoN4wZSWJ3uc7eVDjBugFrWrAqDqbi9
	 VQbs1Dib+Hfxi05+B7z3g89aQLotuiXr9UnQH5TJ6ATUTdy6z1C3XBBx9W1pcc5+AkwEr
	 KGcbr8F9Yj8m9ZJL7m0r+Dd9l5NSoUdejHcOp930QbflnUFg/rONDLMkBWO9ToO3xTpoy
	 IPDlaYFnrvEtBt8ei8stq6lBw4NYyI+qRUuKwFzVMBJwCNeqC6CdJ8LUK5XSFHx1qzWBI
	 eUVNryB73wgpZWa5pRCu+v7qlpmOtZti5Bx4m+64FtYpjXosSGFF1tW0zjS7AWYfMOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgqxd9vP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0DE606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgqxd9vP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93C851F01565;
	Wed, 16 Dec 2026 02:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386831;
	bh=zYy7rgQMeqHoalqIMUc77a5rAKzEFQ6XLzBF19RoPnY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lgqxd9vPdSMIys/eKu6nPPpjz+YWqyOV0EqLIneEeZ25FPaLAfAadjH0pqUtQl7vx
	 agpcT49vO0HrQkFN7MsUUYUILqbhZwrbch1ijWIvPnDoNg/bAHZ6qMTpnvmO6AoyGB
	 t1aCf5NnfSeeQx7u65ltlR0LFR+umc7tPiXq29y21wvsdeZnbdUHkyFXUulFYvyFoM
	 JTZU0b/8kuFyx0rM5BCiTssV9KO3U7lmj+OOlPzylt5Q/5Th2U7IjLQrDRoyLgrWOJ
	 LkdKy9f2OKK4g05gDcVE0sNJgTY7wKDeCTWs+BhZapBh/BaeeTcJhN0iN9OlWFoXmk
	 a6Js73i3hrW8A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y 2/2] cgroup: Preserve sign for fractional input
Date: Tue, 15 Dec 2026 21:07:08 -0500
Message-ID: <20261216020652.1506197-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216020652.1506197-1-sashal@kernel.org>
References: <2026121521-clever-tweet-c043@gregkh>
 <20261216020652.1506197-1-sashal@kernel.org>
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

From: Zhiqi Zhang <zhiqizhangg@gmail.com>

[ Upstream commit f7d2a428108d90a4e3fdd2c4d7e4660e780855ff ]

cgroup_parse_float() parses the whole part with sscanf() and accumulates
and rounds the fractional digits separately. The sign is only carried by
the whole part, so "-0.5" is composed as 0.5 and "-1.5" as -0.5. If the
fraction rounds up to a whole unit, "-1.999" at two decimal places is
composed as zero.

Callers such as cpu.uclamp.* and io.cost.qos reject negative parsed
values. Losing the sign lets negative fractional input bypass those
checks and be accepted as a nonnegative value.

Read the leading sign once, after skipping whitespace, and parse the
whole part with unsigned sscanf(). Compose the scaled unsigned magnitude
with overflow checks, reject results above S64_MAX, and then apply the
sign once at the end. This also rejects a large whole part that used to
wrap during composition and be accepted as a small positive value.

Extend the cpu.uclamp.min parsing selftest to cover negative fractions,
rounding across a whole unit, rounding to zero, long negative fractions,
whitespace after the sign, and whole-part overflow.

Fixes: a5e112e6424a ("cgroup: add cgroup_parse_float()")
Cc: stable@vger.kernel.org # v5.3+
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
Signed-off-by: Tejun Heo <tj@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/cgroup/cgroup.c                    | 25 ++++++++++++++++++++---
 tools/testing/selftests/cgroup/test_cpu.c |  9 ++++++++
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index 4d7b3a077c44c..c060b0ac93c01 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -39,6 +39,7 @@
 #include <linux/magic.h>
 #include <linux/mutex.h>
 #include <linux/mount.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/proc_fs.h>
 #include <linux/rcupdate.h>
@@ -7026,12 +7027,19 @@ static u64 power_of_ten(int power)
  */
 int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 {
-	s64 whole, frac = 0;
+	u64 whole, frac = 0, scale, abs_v;
 	int wlen = 0;
 	unsigned int i;
 	const char *p;
+	bool negative = false;
 
-	if (sscanf(input, "%lld%n", &whole, &wlen) != 1)
+	input = skip_spaces(input);
+	if (*input == '-') {
+		negative = true;
+		input++;
+	}
+
+	if (sscanf(input, "%llu%n", &whole, &wlen) != 1)
 		return -EINVAL;
 
 	p = input + wlen;
@@ -7050,7 +7058,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
 			frac++;
 	}
 
-	*v = whole * power_of_ten(dec_shift) + frac;
+	scale = power_of_ten(dec_shift);
+	if (check_mul_overflow(whole, scale, &abs_v) ||
+	    check_add_overflow(abs_v, frac, &abs_v))
+		return -ERANGE;
+
+	if (abs_v > S64_MAX)
+		return -ERANGE;
+
+	if (negative)
+		*v = -(s64)abs_v;
+	else
+		*v = abs_v;
 	return 0;
 }
 
diff --git a/tools/testing/selftests/cgroup/test_cpu.c b/tools/testing/selftests/cgroup/test_cpu.c
index 019c919b3544b..d9b7efc7431a8 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -689,6 +689,15 @@ static int test_cpucg_uclamp_parse(const char *root)
 		{ "50", "50.00\n" },
 		{ "0.125", "0.13\n" },
 		{ "0.999", "1.00\n" },
+		{ "-0.5", NULL },
+		{ "-0.005", NULL },
+		{ "-0.999", NULL },
+		{ "-1.999", NULL },
+		{ "-0.004", "0.00\n" },
+		{ "- 0.5", NULL },
+		{ "- 0.004", "0.00\n" },
+		{ "-0.5000000000000000000000000000000000", NULL },
+		{ "-18446744073709551615", NULL },
 		{ "100.01", NULL },
 		{ "abc", NULL },
 		{ "0.5000000000000", "0.50\n" },
-- 
2.53.0

