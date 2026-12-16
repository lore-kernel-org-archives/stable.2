Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797386044;
	b=LeyZZTynBQM6rh0uTLVf0SL+FUsVOarIM/23gJ4GHbUMmdxl/zFOudJNBfT6g+OanpEG
	 8P3mW24uXAoEwNuSuqaTLkCdakve/wVy9yyuZP9gBwrwoRrmTmJ3V58Zg8WpA6uGG4Tdf
	 6SF4a7kWp2yUzfoeykcl6VPKHWIhnFbGJQD98tyzt3N9xKQFzVuR6TINokVooOFsui6Ax
	 KeuZ/lXXoG1m2bXfbaBEXfQaz1ZootkZq0sVlU1qJnbgt1tD8kCdXcz3b/2ZhUulKqyjZ
	 tf+JHuBkFDh2gt0wH09jmpgcOXQdpvhgSmKm4PrLqmJU+pbWk6QK2OUOdvvbgLSrdnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797386044;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=5MQOYhySddOkJTsmP1yNuSZoUFpJrj5ErRjaOBAP7Bo=;
	b=jSqJaa4asTlTrAxNMDcWNh2RfQRMrqGQrvO60WemlNMqxsxqgyp3JLczAKfZfuLe1JwY
	 pe9j4E2Kkmg3EO1fdctg4WhnfcQi2REwGoj0cuMAWN7eSntpUALZ8RWQo2JkRNRKTMtU9
	 8rIqFyu/sgXdTHkpuCz2au8wGdeT42L10h4d5IJ2kRPlvSCA54ZtUw66uvr0gAm7n8zeA
	 czoP22TG47qKm8fuvmiwz1a8HZh+gbho/PSwijb4g8GZUwv4EP0Dj+3K9CfdyQu0DLyY6
	 nADl9Yce4pTw2rBUD3CLglJcx/PL8dhkZ3RaWSvC8M5EBTryTU581RGPXZH0GewEFBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkAd6c53;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B126A606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 01:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JkAd6c53
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 135D41F01565;
	Wed, 16 Dec 2026 01:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797386044;
	bh=5MQOYhySddOkJTsmP1yNuSZoUFpJrj5ErRjaOBAP7Bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JkAd6c531k0n8eWkH+413D7n9+Fetn7i/dy7/XXAH4bLJG06wuc6yGnIH2n/zOYY0
	 dvFkJDTL1rHfxR+E6zNI1R5sZTfE+vb45mRzuNZWohRiaLOvxaPVEElLvYXVg0WfUo
	 YJzPinVxzNPAfevFaFQsQJkXRxou/4z1ls2i78bDF3Q8vaH8V1LXiV4MudPwa1RpbR
	 lRbkTl6E4qG1/GD5ZrblwNZWLINmjvvlEezyjlICTkkaB09BwfVm4AjJYHCf4i9Qw9
	 5I8PahBbol0c4XZ1DxBL5RATFmxe1ZM1/HMGErIvc95slrlpass5xriSZsdulvyuRm
	 YWjhDQVK3jAfA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhiqi Zhang <zhiqizhangg@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 2/2] cgroup: Preserve sign for fractional input
Date: Tue, 15 Dec 2026 20:54:02 -0500
Message-ID: <20261216015356.1472144-2-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216015356.1472144-1-sashal@kernel.org>
References: <2026121519-outwit-grievous-cfc8@gregkh>
 <20261216015356.1472144-1-sashal@kernel.org>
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
index 27c3b04edf6ab..6bbf5370c6775 100644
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
@@ -7271,12 +7272,19 @@ static u64 power_of_ten(int power)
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
@@ -7295,7 +7303,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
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
index 4555df4db1808..1e6398df97d53 100644
--- a/tools/testing/selftests/cgroup/test_cpu.c
+++ b/tools/testing/selftests/cgroup/test_cpu.c
@@ -817,6 +817,15 @@ static int test_cpucg_uclamp_parse(const char *root)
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

