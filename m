Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350526;
	b=1vBgww/EuTr7dNJstSgb+4x4w8X4IJs7fY+OVoIUCqEmv3fwBFl2xMmVr591rJerAyRU
	 EEWHm/JjHxdSAF2oehgAjlcOx6uWMZLg4+ak6xJT6bIVfZMqPhoO2LOmu3GbXfwy40Muq
	 D7W/prcvfwFtJfTu0U+Aew8+cVqCSMC+FmBDvTloV+0Q+LN+B+fkqXKpvD0BJWocD5xim
	 c1YMb7em0KAWpO6rCi8SZTsCZ+JrZuiZCGhV+E1MYQcj7/Kj95O8vZIck76QwPk5O8uyP
	 TF/C9aSLlp96J6IViK8JK/TXkfr9kjzGRdbupfR6kIsVGhPNVtFyCqqXLVmbI5AObzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350526;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=szEuKhjO/IpGTAU5QevEoocJz7ce/dK6WhWIGWmT07M=;
	b=G9unXQ1n9WHmydcNU/T/zsUsodCidLprrwJ00R7UR4ZGi97IQjyb8QYW3eEe894ScGo6
	 nYfJjKOv2AgpnR3QhEV6HUW22g514LS/QbQsX4Vm/IZ7smE9x3araVW8KjlTCXZ5EV6D3
	 j/HYFFzebwTWBzXO4GGLAQSR1ZQxD6Gw5kPAIo71EmEeFe0HjHjqZsUYW4wsAl6UKquzL
	 OSH0FvdkcxjGBt8FYz2B/H9kfm8yxPtxX2Bx8SQbr5qKGwaICVStF6RlD9MBwBExe/JCF
	 +NGKzcccWVRIEfGykwdzowYRZ8PR3GVafgbxF/hlZxbE717UiCVHjIY1xyTyciZIcUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QfLA54yV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A9D7606A322
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QfLA54yV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E0E6C1F00936;
	Tue, 15 Dec 2026 16:02:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350526;
	bh=szEuKhjO/IpGTAU5QevEoocJz7ce/dK6WhWIGWmT07M=;
	h=Subject:To:Cc:From:Date;
	b=QfLA54yVKR32X6pRrPBGP/hGBec8qvAN3xnTG2RTnbVLnKSafknnLwHWDp8KZnYuG
	 4iGneuSGzDjP2Yn1R0IbodjqhP2A6bd1VwAQysnDS7IyK6sZ53P9gm6Zf2caZJkrtZ
	 fu5WoN/Mi3TNI10udG79xtbEw8NMKcH1+lg5XbGQ=
Subject: FAILED: patch "[PATCH] cgroup: Preserve sign for fractional input" failed to apply to 6.18-stable tree
To: zhiqizhangg@gmail.com,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:48:19 +0100
Message-ID: <2026121519-outwit-grievous-cfc8@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=ANSI_X3.4-1968
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 6.18-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.18.y
git checkout FETCH_HEAD
git cherry-pick -x f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121519-outwit-grievous-cfc8@gregkh' --subject-prefix 'PATCH 6.18.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From f7d2a428108d90a4e3fdd2c4d7e4660e780855ff Mon Sep 17 00:00:00 2001
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
Date: Wed, 2 Dec 2026 15:17:33 +0800
Subject: [PATCH] cgroup: Preserve sign for fractional input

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

diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
index f6df19241772..e9625c92c3b9 100644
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
@@ -7541,12 +7542,19 @@ static u64 power_of_ten(int power)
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
@@ -7565,7 +7573,18 @@ int cgroup_parse_float(const char *input, unsigned dec_shift, s64 *v)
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
index 369d4930c1f4..b8105bb0000d 100644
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

