Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797385802;
	b=qT0cYUlyd6E/Lqyps+Tq+B7YioHwQ/BBBpoEb6/tiqtRFEbwisInehIgnNV9FjrVUmih
	 ZHwAD/xfdLDD8iiyMhvQhaOyvmCSmWLYoOMuR6xIXrWwlFGDulY7QnuOcqXEDjpSDt38X
	 rCQX6DsNRrcy4QVC/n02cMnlOXXxCJ8RRkJq7K6tZ+8H8Ki5ZTxZa0NpDX8d2OrjWwgZU
	 OdZI/rFl8FF04iCxFIzoBSWLtGoi9Pp1aw0jjFHq/o5ISYJtgqgD3FoY+KLvauO4SDWfg
	 F/FGWygc6Y3BwVLHf2RxZD6ZxyGSMPrQX5+os7tJ7Tx9eoNRsDrLX+bt+qOLSUL/IAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797385802;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=7MBby9g6NbtbA2nbXnUlIJQrC8LoUFJ650yB6QU229s=;
	b=z1sEVdqxdKQikJWbo0kpDjjSG8uDlylX/twxahgXWfrkOWznOi8Boess2xzTzt5cjd61
	 sdDryXpgMo/tAPvyp3w3P5wvuly/GvD7Dsi4fG0c/THtvB6M6O9J8Hv5Lfl2erdgIU2bd
	 i6mR8R9e/ol/n8s2EA11RWDmDufMMAmeV0BAPyCXJS2tPoJtzrTmZ4wyKkGZzLAefTPSw
	 fr4eXbG0EkM2GE/o1Hlc0w9m+MOruQ+U5jTgxXlK0ebMawP5NWnkZvgWapX2xWnfSDfTB
	 ctwfCp9S6C/dYWTsDEEf1wdic6h/QKI4ddFv5IJIMHPvtQWalpwPF300QgBNhG6R7tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i+/HvHsV";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDDC7606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i+/HvHsV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49E371F01562;
	Wed, 16 Dec 2026 01:50:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797385801;
	bh=7MBby9g6NbtbA2nbXnUlIJQrC8LoUFJ650yB6QU229s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i+/HvHsVJ6v1eO1Rep1A5rvJB8IFDY/9045MQXphypT6tuOP9iWY7zIoQcoNzz/o0
	 FeMWHH96MfT8yR0ePoAZGx909mNhh0CwEMTxAz5QND3YhrMAhaYNv9XaXc0j4qFtFB
	 i9Kpd6+mQbPKsDW3GfnQfZVdr+CO8zeTkV639nCnG7OqTgzb4CoOQPbhGSXbk6zqma
	 S8Ii8mR4+lbJijRQyvlWmZEfmhvt1w8Daiq6Z1mchZSwVuLud+cliPIFxKQTWy8cFR
	 5MxiAsmSd+ObhJcK3Wc1FAbS4aLT1/CYGluTCyIYfNFXG4OoJPugzBc9F49+chQ79k
	 y67+PWfvuNbmw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 2/2] cgroup: Preserve sign for fractional input
Date: Tue, 15 Dec 2026 20:49:59 -0500
Message-ID: <20261216014952.1461843-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216014952.1461843-1-sashal@kernel.org>
References: <2026121519-willing-doormat-981c@gregkh>
 <20261216014952.1461843-1-sashal@kernel.org>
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
index bd584852bc9db..ee816f2cf88bf 100644
--- a/kernel/cgroup/cgroup.c
+++ b/kernel/cgroup/cgroup.c
@@ -36,6 +36,7 @@
 #include <linux/magic.h>
 #include <linux/mutex.h>
 #include <linux/mount.h>
+#include <linux/overflow.h>
 #include <linux/pagemap.h>
 #include <linux/proc_fs.h>
 #include <linux/rcupdate.h>
@@ -7545,12 +7546,19 @@ static u64 power_of_ten(int power)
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
@@ -7569,7 +7577,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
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
index 40d4a2bd91732..9680a92ca6901 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -819,6 +819,15 @@ static int test_cpucg_uclamp_parse(const char *root)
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

