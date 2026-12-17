Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536100;
	b=JHG++YJpnxHB1zfqXoXGp/UmAvOWYZ4xo1Zuxs+NxeomufB+3ENzr4fU5ss9KnPwJdIN
	 P2JyZcvcWYQXUTPUFiw0hDa8TxgxK5cqSghmNlnDcLyacZWWc24bWs/+4tvXCpfcCn7Gq
	 6uL2jqu7vjbKCa7kCNikKpMnLXf/03y0ZVa1e5fz2Zlpd7C54DkdhcUluEbgLOzAcwleY
	 JcZv4fci77ZWMKPCEtugBZ17oPMKuxZlbV1yJa8dHiSLAgiyFsr242E0OzOznOOy2cFjU
	 qxC7p3+/F5GJHgryfUw3BNVqrTuAg5qtlxzxZ95jK4P9t7nNnG9Nz6atYYtoLeeGKeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536100;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=05f3VgSmLzXwZf90Lz3fcnAHOrwARhcXoynmV2dR1sI=;
	b=0bjIRZzxjjZYkr934La8cjJ5YcQFMW2RKEdcwDoXNX32+WC5V8/tKxhRJf+SvMXfzArV
	 TpV4OVx5fCAasAp6iBK0F0RPKh7IDqMGppnntDFlS7irae9yw6SKv+ehgbMWSY4oaksRn
	 dPufFiDPm5YZEXoPZo2v1kQU8JFJ7NJD6yBmQGlqJAOtoCPUZ6oU6b0b1ugJp9/FEY21y
	 HuimHPur4SP3C54x4HMNuKBxMmn3gR8tN1x4sX9djcgqKswgPrqzPprgZsoNu6ajny9lp
	 k/ttFK70zWcRcGZWN+/jeFnnMsWnTNxIzh3alIlPkEL6c6uhC3gJ9c4WcTMAzPx6v2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxuDYtVu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8055606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cxuDYtVu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8A2E1F000D9;
	Thu, 17 Dec 2026 19:34:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797536099;
	bh=05f3VgSmLzXwZf90Lz3fcnAHOrwARhcXoynmV2dR1sI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxuDYtVuyXDjS+d7TaxXUAgTOHXeVVNJXYi0A3voEiKN/jM39VCnB0aQQxvZH/Cxj
	 zKZccEcrRfB5s8rY47eqEhJl19xRkRZZdQE2y1KuGY2YapJgjg6AYFR1SpGsMuoXG/
	 ZUVnxHUuprVc3oiEdpm5hnTDLzgLuffuci3buOWOLsulooBFvhe+R0zgcYxeZphUCW
	 yWV7X8QdtD2ZUZE9tSIRLL4HtJRfvTvimZw5TJ8mjAiTNBLU2y1w/fnBZGuDoVhQ57
	 MLNCoFwpaAhcZVbG6XwBYG69EyOBkQEXd9iPjho2O+B4kdbbiXEApdMQ9ZuddsdhtC
	 QVrPseA1FFk5A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: wangqing <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Thu, 17 Dec 2026 14:34:57 -0500
Message-ID: <20261217193348.3853073-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121601-richness-edgy-37d0@gregkh>
References: <2026121601-richness-edgy-37d0@gregkh>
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

From: wangqing <wangqing7171@gmail.com>

[ Upstream commit 5637dd68129a35e0935eda7e7989a86e6d17ff52 ]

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
[ sashal: Used the existing goto out cleanup path instead of returning ret directly. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 3ccc9b2110f09..b478f543e05fd 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -939,8 +939,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
 	}
 
 	ret = perf_cgroup_ensure_storage(event, css);
-	if (ret)
+	if (ret) {
+		css_put(css);
 		goto out;
+	}
 
 	cgrp = container_of(css, struct perf_cgroup, css);
 	event->cgrp = cgrp;
-- 
2.53.0

