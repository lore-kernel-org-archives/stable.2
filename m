Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423119;
	b=mLpC3Sn4ufajkz9PhUxKbyyp3bQf/z1kbUtSJEXs8RzNBLElIW4AVCz0wqVD7YjiR4Cz
	 tzoSTwSCkyeqgyUv8O8HSFJb6mFG51c+w2TDH4u7WO7c2dn6kajfSyGk+ptIDaeruY04L
	 qDEhu89+C9epmMm85he/lZv1ze2cipjFQKkL5PT04t7xiCoMHmYqEVUF58FlT2GAYOziC
	 hS7du4F5A8bb8ASCtwMKgmh5tA0tmZgifzjA2U5VLc43t8SVot7JCsVV2dik9O80oz4nW
	 lTn70vSO8/taETLXS5KK8OVEudhxbIAkmQ25fjPt3RqeCKGAZbqv19wGEXEN6GmeFfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423119;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E/l3OYSQcI79l2c65Dkzd/6px9NuI5hKwm+1kTQHbu8=;
	b=lv2O7hSk9kW9Rx2D9hOXuXMHaXyU66jmsrAlqgiZuHRasUJgSQ68zYi8No8l7wMeEdIj
	 ELIjknHsHdKZGihsLOH8bWtS12o5O/KzjH8ylwTqniWCt0vpbgXmH3VE3KXyqzBrnW/3z
	 n0nDzew004yG1WE7P/zIjGG9fgTzFjj/ozVstG4SOta8Ba4dEURUxMtfVvRZmQnlbRQ3i
	 g0UDik5TMQRSnbM6RYq1athE3X9rkB7E9h/cndrBk44nbzwiGScjnJ7Tys1MGQMVnRRRf
	 DfR1k/fOlgHxZn7hEtYqgLSDl0AKgeML/IZfeuz4QcKAtasulzScfjah2ibTP1ZCdxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxqDptLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3938E606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:11:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XxqDptLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 904821F00936;
	Wed, 16 Dec 2026 12:11:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797423119;
	bh=E/l3OYSQcI79l2c65Dkzd/6px9NuI5hKwm+1kTQHbu8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XxqDptLrHQUdafK2F5+s+o+ZcDV6YtCqM6HI6DNDzq/5Jn+QcgVBaf5IpVQqT3JLR
	 5IJ9D9WMSiI4i7/Z8xtDltNyCA4Zzo1lwrfZWkyHHXwE6Jv2rQ+9F5gM6A5c6vsDxP
	 Ig/FqcFUL1wCiWqOKF7I5uxY3425vwoqueuPrYsx8z05zK6zK5wsMxnxwd3915r98a
	 A7xOYnXFAwF01S5BHB81sT0w/ipBCyuvFCPSjeuoo6e+XgYOgJNkzzV1dOzx/Y6hxt
	 BhlUK69oOfQhagv9owmLCT2Si/syKFtN38yD+uOD/IojdQR4q9eySLqoUMqzncUrOL
	 cZf0HikrZIVmA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Bradley Morgan <include@grrlz.net>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3.y 1/8] kprobes: use DEFINE_DEBUGFS_ATTRIBUTE for the enabled knob
Date: Wed, 16 Dec 2026 07:11:50 -0500
Message-ID: <20261216030904.1672893-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121509-shopper-crazed-3ea8@gregkh>
References: <2026121509-shopper-crazed-3ea8@gregkh>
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

From: Bradley Morgan <include@grrlz.net>

[ Upstream commit 0d4cbc5e83baccd73ebcb0ac975980d66347d5a8 ]

This enabled knob is a disgusting terrible hack. It has rolled its
own read/write pair since 2007, writing '1' or '0' into a three byte
buffer by hand just to print a single character, with an XXX comment
begging debugfs for write callbacks on bool files.
DEFINE_DEBUGFS_ATTRIBUTE showed up in 2016 and does exactly that, so
the disgusting terrible hack has outlived its excuse for nine years.
Kill it, and the stale comment with it.

The behavior does not change, except the write only accepts 0/1 now
instead of y/n/on/off, and nothing uses anything else.

Link: https://lore.kernel.org/all/20260818015318.24103-1-include@grrlz.net/

Signed-off-by: Bradley Morgan <include@grrlz.net>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: 4fa83c0b9e5f ("kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/kprobes.c | 43 +++++++++----------------------------------
 1 file changed, 9 insertions(+), 34 deletions(-)

diff --git a/kernel/kprobes.c b/kernel/kprobes.c
index 0fd0d40a71ee2..20dd055a041e5 100644
--- a/kernel/kprobes.c
+++ b/kernel/kprobes.c
@@ -3076,47 +3076,22 @@ static int disarm_all_kprobes(void)
 	return ret;
 }
 
-/*
- * XXX: The debugfs bool file interface doesn't allow for callbacks
- * when the bool state is switched. We can reuse that facility when
- * available
- */
-static ssize_t read_enabled_file_bool(struct file *file,
-	       char __user *user_buf, size_t count, loff_t *ppos)
+static int kprobes_enabled_set(void *data, u64 val)
 {
-	char buf[3];
+	if (val)
+		return arm_all_kprobes();
 
-	if (!kprobes_all_disarmed)
-		buf[0] = '1';
-	else
-		buf[0] = '0';
-	buf[1] = '\n';
-	buf[2] = 0x00;
-	return simple_read_from_buffer(user_buf, count, ppos, buf, 2);
+	return disarm_all_kprobes();
 }
 
-static ssize_t write_enabled_file_bool(struct file *file,
-	       const char __user *user_buf, size_t count, loff_t *ppos)
+static int kprobes_enabled_get(void *data, u64 *val)
 {
-	bool enable;
-	int ret;
-
-	ret = kstrtobool_from_user(user_buf, count, &enable);
-	if (ret)
-		return ret;
-
-	ret = enable ? arm_all_kprobes() : disarm_all_kprobes();
-	if (ret)
-		return ret;
-
-	return count;
+	*val = !kprobes_all_disarmed;
+	return 0;
 }
 
-static const struct file_operations fops_kp = {
-	.read =         read_enabled_file_bool,
-	.write =        write_enabled_file_bool,
-	.llseek =	default_llseek,
-};
+DEFINE_DEBUGFS_ATTRIBUTE(fops_kp, kprobes_enabled_get,
+			 kprobes_enabled_set, "%llu\n");
 
 static int __init debugfs_kprobe_init(void)
 {
-- 
2.53.0

