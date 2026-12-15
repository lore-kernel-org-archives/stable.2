Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350535;
	b=m+V4idzGtM1S2Wl0s/jXQAp+eRcyRWz6/qiEj/2lMyRsEMBNiKTcEV0Qpxc4UjnSlYv1
	 InGt7RMVAYe6QukRv7LWENgY9hgcgBatQlHo7jxW/WvG7eHvornBZSoaW/SRMokLuXwEk
	 84j56DEpwLcoZ5etitAOikaItshyW1M158uhp+gqRFn/EmB0+bm4+zPPUrtmBu3rkdM3l
	 +AA3bFG2skeFL61KckgBU0cUrtvLmbUqG+PebCUKjZVzZyMCDxKHJ59T7NkEjGxH/5Fwd
	 /i1ip+ZeZFgozcq9w+OfsMn/OoM9/HDfpShmj8G6ItMjH0xZMi6WGFuJCtnUcxXDA9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350535;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=6Q9SI7K3KjL61bvtD6akfe7pD/XXHYPQ54fMDWuoNek=;
	b=XjkDYpObUTF8O5VRpuLFSKyfoZwpHc+pr6pbWwIUf4DCav8ZM6Q93sWkW8j7T/RQN4z8
	 OSbb8feyuabq1BWuSKb7KHYw4ieFuGd3eP5nsNMUcWRz4RnvU6Zj15OIn1i19tIoJyiQn
	 UNjL2f0pskoib9iDB8u/7HnMA1Sm7DiXUHGn6vRV5RvFbE6vXvoEIrjP/eranCorMI1JK
	 xlUQt5/osxh4rtZ5eaOgwsj8k2fIh3BFeHjDR0+NwBdsilfvCeL311MbyEp03oYCf4PyR
	 l4mA0OlGCepp8HZ7dcfbmWhaiwDLMQIdAiWnKISiJKCGT1lorPWgmbi/LXtFVSeJ3yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DRGLGGc/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B06E606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DRGLGGc/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F8D41F01564;
	Tue, 15 Dec 2026 16:02:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797350534;
	bh=6Q9SI7K3KjL61bvtD6akfe7pD/XXHYPQ54fMDWuoNek=;
	h=Subject:To:Cc:From:Date;
	b=DRGLGGc/aw1MBC/A2nZy1KxkgiDgbA471kQYvI0lc1Ze5leizSH0Yhj5kFkajMa8/
	 ZxIcckwMJsVasl7ehgtJdJmyEg7o8oMkgvOWvKNwnFxyJ/P0AcMBiRD/Dm8jVu+M5T
	 T2EEdF61D69E93jZfHpHazCuJZDaEhszsiPKv6I8=
Subject: FAILED: patch "[PATCH] cgroup: Preserve sign for fractional input" failed to apply to 6.12-stable tree
To: zhiqizhangg@gmail.com,tj@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Tue, 15 Dec 2026 16:48:20 +0100
Message-ID: <2026121520-clump-islamic-083c@gregkh>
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


The patch below does not apply to the 6.12-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.12.y
git checkout FETCH_HEAD
git cherry-pick -x f7d2a428108d90a4e3fdd2c4d7e4660e780855ff
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121520-clump-islamic-083c@gregkh' --subject-prefix 'PATCH 6.12.y' 'HEAD^..'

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

