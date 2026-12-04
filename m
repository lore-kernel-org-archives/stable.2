Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796375420;
	b=NVHfFSEzIemDVl22tf953UM+FERpeqsvq9qrWi7rnwvSXPWSX8IZAjEf70oQ/+xFmsTC
	 27VGhT6ukTrOzGRDEzu5cPPK4yrhub3TdwglZBDyp8wSVFzSZGoo/TGe5aY1uqJiKogbI
	 GqUzqLq8ab8Bxd1jQ+S21fIoXXMkvODMC2TTrikNShk9Ryh2aKgXTPXC73Ei35cygOf43
	 tGvb500q5WFKKVYsKjLBxIi7yPIv9LlFWqcYVVAdGIKPoL/vhRw1VkPBcTx7KXI2LHllQ
	 tX3UlVtkGfUOwqL7KtO8xvYcAExb37eFAySNlVmXRNdzXOCbH39LojeYZ6iuZeMc9bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375420;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3IQDWjawnKQk4pOm4xrTUEnpIDU4+G/2lJbV93ZkpMA=;
	b=sAnGqmH/2DYTm5s4YF9S58mA8xLh4IHPIOW4n2x4M6Ewie5rZCuf8lZaGj6iWZGWzbkH
	 kskOs0a+gl/O8GITs8XJU39+CMviECgovjAlGx01DyAJSsE5Ri6ZLCHk/QarHyJZmANYe
	 8T2GttKIWNGzIottvSwQNAz4EPw5RqNpAORo86K4Iq9tA+dSLYtQQwPN+8mO31kmwKECz
	 yyidQ0k4SbrszlWxHyvlmJMtiJ5TGGV+IDVwodXfB508vtWercZ56iCNo3J5/Eq8RqDrS
	 oZ6wcZ6fpsmynbmfdidTIyIOpjvxzvKc5kG4/1bkAvwtfSUTADrX2wBtW43OIwyseaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b="J1jlMQ/q";
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=89rhfbW6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2006606A688;
	Fri,  4 Dec 2026 09:10:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2006606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=J1jlMQ/q;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=89rhfbW6
Date: Fri, 04 Dec 2026 09:10:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796375418;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3IQDWjawnKQk4pOm4xrTUEnpIDU4+G/2lJbV93ZkpMA=;
	b=J1jlMQ/qvhIDUex0+uMAk4XR9LiZwdYe4kWr5dqSVwpyUK0xqspRA5jIdtLhwN9klhaSqH
	/nK1jKKfksQNxCVfjpJLct+QLO4cXMVjbzvewpH+2THNFrqK/FdBeQkdKcO3nVI8D63Gk8
	JRQBIC8pj5VxmeAJRrTa22/vvek1KTgsLD9veUOOIK18BKto6YOR1qc6+HDQ/K2NBXnt97
	oDqaQmEnW15MbVilykMDzFvV1OA2zx+Lo0rjGafwB6XEL2Q0x1oW5JrioqCen1/NpE5q/E
	SQhM+/mzBn/pt/WeRolhP6yAAHg5tum05drm+xEgmrZae1oI6PhODxkryE9CAg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796375418;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3IQDWjawnKQk4pOm4xrTUEnpIDU4+G/2lJbV93ZkpMA=;
	b=89rhfbW6IwytxKwIu1rvglLjwUJg5w7eOSlEF3/IxrIkPU/xSsDDAz5ENBzIMzO4vCE6u6
	8KtFTsQb1WbtK/CA==
From: "tip-bot2 for wangqing" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: perf/urgent] perf/core: Drop css refcount on
 perf_cgroup_ensure_storage() failure
Cc: wangqing <wangqing7171@gmail.com>,
 "Peter Zijlstra (Intel)" <peterz@infradead.org>,
 Ingo Molnar <mingo@kernel.org>,  <stable@vger.kernel.org>, x86@kernel.org,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202085312.3185133-1-wangqing7171@gmail.com>
References: <20261202085312.3185133-1-wangqing7171@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179637541651.2082270.3009362673163849181.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the perf/urgent branch of tip:

Commit-ID:     5637dd68129a35e0935eda7e7989a86e6d17ff52
Gitweb:        https://git.kernel.org/tip/5637dd68129a35e0935eda7e7989a86e6d1=
7ff52
Author:        wangqing <wangqing7171@gmail.com>
AuthorDate:    Wed, 02 Dec 2026 16:53:12 +08:00
Committer:     Ingo Molnar <mingo@kernel.org>
CommitterDate: Fri, 04 Dec 2026 09:58:38 +01:00

perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure

perf_cgroup_connect() takes a css refcount with
css_tryget_online_from_dir().  If perf_cgroup_ensure_storage() fails,
the function returns without dropping the refcount, so the css is
never freed and the cgroup cannot be released after rmdir.

Fixes: c2283c9368d4 ("perf/cgroup: Grow per perf_cpu_context heap storage")
Signed-off-by: wangqing <wangqing7171@gmail.com>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Signed-off-by: Ingo Molnar <mingo@kernel.org>
Cc: <stable@vger.kernel.org>
Link: https://patch.msgid.link/20261202085312.3185133-1-wangqing7171@gmail.com
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 4ab3919..f8bf014 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -1148,8 +1148,10 @@ static inline int perf_cgroup_connect(int fd, struct p=
erf_event *event,
 		return PTR_ERR(css);
=20
 	ret =3D perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		return ret;
+	}
=20
 	cgrp =3D container_of(css, struct perf_cgroup, css);
 	event->cgrp =3D cgrp;
