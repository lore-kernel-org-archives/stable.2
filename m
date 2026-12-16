Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386535;
	b=Vst39IBuHeJJ0mh8kHtPjgTyCTj0uSMhEts21Zr6Qs2dz34S2wF3sWE/X/YWYNpM1J2s
	 CPKyJ3loKRs8ntUX4oA14PqbptysMt/NqnM0mey2Qb9UG5d4hM2pLfUDBNODPNsXbmeHe
	 2Avwp2PrHLIHKWPlYQ4CUvO1pSZ4lD8h7kCk8DBhkVjuXVDi6XMviZaZNfT5buz4qWQIF
	 ibtTKU3Vc20a53XTsCRIFQsmA8bWdxk3spXawr2hC3C1AT0wjPACu0VAFwOshiHcLDrah
	 BMKP5193pZQwNDBU95FEksReF8alJaebGrHMmVkUPw3RgLXVtZJjxpVwrFSWKcmOX1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=RcH3p6QOZEvz9BsUC8SrWBir+uPRFrAW55qthWhToDs=;
	b=DPyF0pYH0nCpykPIrJzkVu2G8nzRcAQQcrjz3yz/SJc/Z9xyXgEXMVMFUCEz5yTq2GlG
	 7KPBdYAQja5/hwyGmhkRZzDvnVwzCTA2voyFbd0lshEtKu7xaxgqgfOMib8t84hWCswh3
	 owk+2DU2wjJbnAMS+xEBflUyQ50IrvH5bTF98/UqqPVEeK1xhIG56uhLekWX0z5GHtM/T
	 X56Dno6qKUE2ksVKGVOCDmsqBP2qoyyqffgNqUu/F6CwuWm0HtDjp5EOTnxU66RaFcXrY
	 g1vXghFlkAych1rF5lsUI/hHASGmrpwnyqrjvmn7WYukN0ZJH3DULYWs0tgbZqH2NJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPkTCPTH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5E1C606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 02:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GPkTCPTH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088901F01565;
	Wed, 16 Dec 2026 02:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386534;
	bh=RcH3p6QOZEvz9BsUC8SrWBir+uPRFrAW55qthWhToDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GPkTCPTH3vln2lDTAgDP2ZNcgeeevlvtklX08TT0nh452zRP83uoMKn1FN9VCk7KZ
	 Cgcdv5CYAhBtM+xbkfBDAvIn6r3KUXV1PoIieUfmsptxms7JlIH3bbvIZRxSFhr+IP
	 OXtXkohcXs/wJHVZVUTokVeGTRyo7if5U3EpfOoigiEj6+3EBU9mUDX752NEajoPH1
	 EFU02WlC+unVl+FDvaqmwud27oSBJMvZRzeQrIlNZ446yp0YojGsua82PBFTL3EWyu
	 p5fCd1+1IRohzqHU4FdhktkkxMzYRn7yn/JaV7MyZHiTGn9FZ5XoKTpV5cE6L3KavR
	 pGbKiImL2w3XA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 2/2] cgroup: Preserve sign for fractional input
Date: Tue, 15 Dec 2026 21:02:12 -0500
Message-ID: <20261216020203.1484350-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216020203.1484350-1-sashal@kernel.org>
References: <2026121520-upcountry-smog-725c@gregkh>
 <20261216020203.1484350-1-sashal@kernel.org>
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
index 9504954d7fa83..8ee28626316a0 100644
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
@@ -7009,12 +7010,19 @@ static u64 power_of_ten(int power)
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
@@ -7033,7 +7041,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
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
index c2c6a3cd2b1c2..a45e675239873 100644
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

