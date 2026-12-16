Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386275;
	b=wVWUXcVj3lFR2pzU5/SEOsrWITCr4I5zGeC+ZpjoXpUTx5PDRKqjhCRQq3TgdC/5frqP
	 aGlL/RRfSsQYB2ScEUjHCD7OMhkeyET3MDr6tJAH0vb8lxIYmVcWbFO7vriJyHHO6x8LJ
	 ysCnGl83H9lAmSTt4y1AoQquHuYWrS8QhKT38j6+WuuuScxVKyWKQ/mGSzCvQuguFIdgv
	 Ry01VHqo8Btob+iJt8rcrnkrXw/yi5ZQ2P4joH28Z2OuAFxfeDHNLl/XPF0cOmL8oLs6N
	 2Z0aC485SJc8jCba6jSi5ani5tEmKji8SOkswqALH44iAU2aA18geVk7P+M/PC8ppuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=ujem6jPDFRDRH5Rr98wjJmRZ2wMJdekCkg9QwWX2UZs=;
	b=FqC79E/cGJY4gi0kp4VkMp8b8wW0TK5kywsIdjS9UnHUm9Q/nUn/jQoNDOE9nqH/nmnW
	 M6RcAJS+KmXQvy1+TssZ16m1m14GiZkT2e9isui7RbOob9n/jPOOj9k+Se5v/GkVijI8/
	 yLdCyd7GkpDhtEQ2/KSmernhbH7H0HI4AGYXje9R4Huu52FbPuy6f7ouXoy9bewtNUEcn
	 iwkaqwlg6SinoMYXCYxcVuyCI/84zOOvj1awadtLkatBqxBvGKPhzLJ5QfJQTLyCY57lS
	 9fc/SNWowZiJ8IB1zwu9Va/uJZLlyWauimLo2pDsNK9ElP82DnyE71etJWkSk9xnMHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHKg08tf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D97606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:57:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DHKg08tf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E03951F01562;
	Wed, 16 Dec 2026 01:57:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386275;
	bh=ujem6jPDFRDRH5Rr98wjJmRZ2wMJdekCkg9QwWX2UZs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DHKg08tfXArCpcE2bN1eSuPhm4DSHSC7HhoSHorShzJKmJSAAZrX4V5Osf+oVUmj0
	 RNXWL8bMTxhhQYm+gTLl0h8FEkX7DsinaU0MI6VzQN2FC5cJNKlQCCHvosk6OO/3OF
	 wI28IVU/ngtctY+d3GXYJHhlaSl2d1VgaL3QLbIbLtBTQsx2CmzM1lyNewC5vgBgiT
	 UUz70AQ9JbJ+ZggNhe5Ia6qoYwxGD9HSTBuuCw9HAAlo5Obs64yTue3Doo5b7cIRUr
	 /SnAbu4AsKE/wJ9q6ZAXXVmKC9GWq19kbIGpiCItzqrDk0bWibmkJze8lh3/O98ZDJ
	 vxDbbvEIl7efw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 2/2] cgroup: Preserve sign for fractional input
Date: Tue, 15 Dec 2026 20:57:53 -0500
Message-ID: <20261216015746.1479095-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216015746.1479095-1-sashal@kernel.org>
References: <2026121520-clump-islamic-083c@gregkh>
 <20261216015746.1479095-1-sashal@kernel.org>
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
index 3221ea038208e..e4807629a5e31 100644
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
@@ -7172,12 +7173,19 @@ static u64 power_of_ten(int power)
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
@@ -7196,7 +7204,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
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
index c8bd7c14710f8..7c983352dc7af 100644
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

