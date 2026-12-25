Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178022;
	b=zb6317VsDfo/z+TVKJ8N1E3X7GDyIzdJkxKA6XYRK6+SoRPGzstCDSSIym0v4dJxWR0N
	 2o+rK/BXHxnIWRpbcE0kPpsW3ogeGFeGd0v0mFU1KbM0zfqLqqEfodOAUIGGbLkowP//R
	 SpWo+yS68xLSevfm4vtJR0eTilBx23er0F1MM2fvnJeEE8t+M1mKvAxPPo9P9VvtdA5R1
	 C2QYUZp6KTavn+lb36RUGrRWuvLlBpeIGiPo7p/pWiEdeGbX4WcqnJSeD8RDFF97G6A6g
	 2itfyc8zJvkIbmoBrjwvRHU8iOtYaffG2d1rJwFjWp8KfVoi6oQ97IDlyTc9r+x65Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178022;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=U5crDf5Z64rqScVz6KKvzneCFotUr9L1zgZuIVXqTgo=;
	b=dBx3nK/MY50v8WApCADowD/frAInLk5Yn/lHUugEKdMdMZHqE14lZ0bLQwj90pl5k4/m
	 b7yWuFdJt+Bxyzt7bbJuq4dOSo+TFSRKSeS3iQE6VEGoPaNbL56WXIIerhM3uUYr2wEBP
	 +WYHB9eURcutuBd+pfKRykRkGNDvbzfqV5VvYZyuaKjdeEVQ9RWTPjuNMbbONmE34LAYi
	 vmHNqmWKn+tXe7Q1SlEFNPHzuJAGACTQm8MvdE7GEpeuWIm8K5qVrVcwqV9MQU3PT13lH
	 P86rHXq0cnuT7eIRoQJKHugJyBQTiziIP+7XGh2YjpP0n1xTxOUabOoOAoUS0VXeo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=e62gR1pC;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E5BF606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 05:53:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E5BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=e62gR1pC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1798177983;
	bh=U5crDf5Z64rqScVz6KKvzneCFotUr9L1zgZuIVXqTgo=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=e62gR1pCL8PwDN4zK6fNFXcu7AJYOUDoE0G5mhZYVFN0TpjKBKudKEYXY8GRNp2UV
	 3TwloMsSr2odqoAHSayQXNaJXWNLKG5gmjItQxBoq+217BG7Oy2kAHn9DC2/uLlZIT
	 3m6xbB+APnMS2lNdQ2NgRTEI3I7I5FLcoK6Ut8bU=
X-QQ-mid: esmtpsz21t1798177966tc6718ade
X-QQ-Originating-IP: FkYLuzM0Hfaz/MZ8b4+drBiF3ZAP2K3lhXlyXOpE91k=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 25 Dec 2026 13:52:38 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 16459666411817670566
EX-QQ-RecipientCnt: 7
From: Wentao Guan <guanwentao@uniontech.com>
To: sashal@kernel.org
Cc: gregkh@linuxfoundation.org,
	mhiramat@kernel.org,
	raushan.jhon@gmail.com,
	stable@vger.kernel.org,
	wutengda@huaweicloud.com,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6.y] trace/probes: Fix memory leak in traceprobe_expand_meta_args() on $arg0 error path
Date: Fri, 25 Dec 2026 13:51:50 +0800
Message-ID: <8A7116BF3C9E294C+20261225055149.2625635-2-guanwentao@uniontech.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260902-daily-reply-0018-traceprobe-arg0-leak-6-6-ack@kernel.org>
References: <20260902-daily-reply-0018-traceprobe-arg0-leak-6-6-ack@kernel.org>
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
X-QQ-SENDSIZE: 520
Feedback-ID: esmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: Nr6K8VkBV13D5RUt4xAmzWZ3lw1kyomTLCAAcTiCMZyWtFXznGfSH3js
	tm2TvL81SnRJAATZAPW8xeVK7AMIzkKpuqfcsbnLIKJE+gys1UesHSiStAcIsWBaYAUbGvZ
	mYO5hKSTqetwGi8IZ5XIzufabRyg89Ua53gKF6qy0UaFC/NgZMTJOMW4icHLvYq7Vz87z4l
	Qqz8mlUNG/cYEJXAcHIP7zoLnrERTSdiRACAQ5RQIdrIXQeijnp86+QHNf+cFnopehCH4vs
	92dyE/crlM5qZ6kYA6VBInFMvtG0/l9MTTVr1OkhllaGzac51sdw8BoNyKus+EBz6pq89tX
	YQy2fAPN/W7j/ucaccBhofklCGKWWpr/8L+iJZAkjc/UY/mB50TpM4d6jT0hndbdyexnI+x
	xwUdx7+O9kiu6526Z/STxXxaFcx8/4fu+d3tDyIyES/a+2T4ANsfRTY+4gVgsxvWzw4nQP4
	y8e+pruf5gcolVUIq0xFmoVcL6vzq+sC+cCDQrh1YeF4IJW0g5AYkXjIW3mQC/vT3XMs5w4
	Mnl9sVIvPSXy9tr1yY6m1z5JI7cEYoZwNai6mQXT9Kg7CpSi7mhlVwm7Ll65FiQmuwd4j6q
	NQ5Kp9xBM7RaAcf2UZEo7NVJRnyA+Rm5uS+8MXABqbC+iNhOz1k0RbP0RR3p9deY6ZXhDek
	IcHww2vbuOpvICwa8ehsihdnCy/5a8FYCggAGk4N3Qs5NsnjfclUxjpr2PK59z+cPogZaSC
	tN+aHrRBm3moV02GGZYZdJTwYdPwpXpDzJ9Mz1lq0v9i5A4FqbUz/OvHYlVwWO58VLGSIrl
	XQrQhGLJYSuEAULdj74VwXKl4rplHSIv4d3K9ZwjSw9uBqOU9p3Bbvw200JObqxltk5Kphj
	2peFiruRAmXPaagq9YVHxM/Xmki8k2IvxbiN6XGOyhlYu1jmZIvJQfRpGzT5bBSW/UvMCNr
	cGCqXGTJvFA5XPEwI/qFKY0I6qjUASzz13oQodEXhi/C+bV3YYtGWuJ58bmXsGtxEHjbB4H
	mKMR4wst7e5Ekd5ogQEtWjVWVx9GYFU7d2nQMFSkOh+Qu9QMflCK7MhQrfhm8Kfc1LbxZ4h
	syaJYIaj+pm
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0

From: Tengda Wu <wutengda@huaweicloud.com>

The backport of upstream commit 00a8ce2a2a9f introduced a memory leak
for new_argv.

The upstream kernel uses __free(kfree) to automatically release new_argv
on function exit. However, this stable backport does not include that
mechanism, so the $arg0 error path incorrectly returns ERR_PTR(-EINVAL)
without manually freeing new_argv, leading to a memory leak.

Fix this by jumping to the existing error label instead of returning
directly.

Fixes: 451ee0f9ca1e ("tracing/probes: Reject $arg0 in meta argument expansion") # v6.6.151 stable only
Link: https://lore.kernel.org/all/20260902094215.1515011-1-wutengda@huaweicloud.com/
Signed-off-by: Tengda Wu <wutengda@huaweicloud.com>
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
6.12.y link:
https://lore.kernel.org/stable/45CB58E26CF78B41+20261225054602.2623703-2-guanwentao@uniontech.com/

 kernel/trace/trace_probe.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index 1dcde990f557c..2bd83158b6c5a 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -1772,7 +1772,8 @@ const char **traceprobe_expand_meta_args(int argc, const char *argv[],
 			/* Note: $argN starts from $arg1, so $arg0 is invalid. */
 			if (n == 0) {
 				trace_probe_log_err(0, BAD_ARG_NUM);
-				return ERR_PTR(-EINVAL);
+				ret = -EINVAL;
+				goto error;
 			}
 			ret = sprint_nth_btf_arg(n - 1, type, buf + used,
 						 bufsize - used, ctx);
-- 
2.47.3

