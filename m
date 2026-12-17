Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797535213;
	b=r3mU1xmFeHoP/FYvj5Z1butcBwqs3iZrn80XfK8lsUSP1lWuBdOmXt6Rv/zjx2YXYafk
	 EpEH47O3iSsSl5IKSLDh1dza73D5Z2wAwe+Vc3TGsClOE7ncc3dVNJOh3d0A4TgwrVP5M
	 MwPIv/dT2aNjWhxztVP1ULl7onOD6kDQanARN/1YPzlzvnOHsKToI0fWUZpAwIhZyrIHL
	 ww6fH7NK/lOGWNj2LFOBhFsptRlQ4tPT678BClobraT3hThV1cY7ouc2OPw8C4mDkdi+2
	 VrOAMfma0ycHqA7wNlA5eHEfK0DhZ3xf+m0oBW8Yj7GTW9jz2Z4Hpg9JuBzm6J9MI6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535213;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=BZYfrC4jHSwep/bKrppSbSh1LowRcRR6urx9Ye8WlfY=;
	b=A6dL0i+Je+tzj0ZJWYe2VOMrBePLcZ704vb95D/dRXtcAype9bU7w0hzRKLeMRbfsY5G
	 JOmGFwSN12BklaXEA+rk5Pdmu1uCbJyFfFDBRPqo4hRsg/O5VpRv5GsO3W4fm6wuLvluM
	 Ofu2dNJMIB8vzika7fEtSF4N5nokK078kapPewJmLmYcb974WtoBmVY3Tfg9lxTL1y/D9
	 NAssi3+P1qj5jJl84phfngg5NN5Y03xblttzABiI2oNqvFrRMdThOlvPtyny6GBglEtRI
	 XztYurjKOU3A6nKMWQFu7lp/NcyJfKew7eDoFEHBAld00SAOOclMuWTJwB3WryOffMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtRWZRZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93DE6606A68D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TtRWZRZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAF641F000D9;
	Thu, 17 Dec 2026 19:20:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797535213;
	bh=BZYfrC4jHSwep/bKrppSbSh1LowRcRR6urx9Ye8WlfY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TtRWZRZtoWovzMVpZj4rmVEUYZPToVjorPmvZ0veXaCUgkf5ls1aLnDKeZbOGWW9h
	 4vodYvq7lgEYlLKRT04M6FPdASTIlrm/lTJE5tROfB42iUb0XB7MaNTHdftpYHFfxF
	 rWZ9XXtOcRBK8SvKA1MPNdTSRXTiXFpm9Q+UcjVaCuC6hUqJLCJMgtFzvJI87/s0N1
	 H1US1yJqj5LAScq3XLh1JpXDMT6sEunnxSALDXPEIym4zLm/exLQP6QSGFbMx6AElf
	 BFvyixj9q+tZac03gJCzenxttuI410zTgcuib1vs154/lDDe4XLoAnkG5hVZJrrUTi
	 p0cA2Jn1cM0aw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: wangqing <wangqing7171@gmail.com>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Ingo Molnar <mingo@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] perf/core: Drop css refcount on perf_cgroup_ensure_storage() failure
Date: Thu, 17 Dec 2026 14:20:11 -0500
Message-ID: <20261217191859.3615407-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121601-splicing-keenly-7cc4@gregkh>
References: <2026121601-splicing-keenly-7cc4@gregkh>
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
[ sashal: Replaced the early return with goto out to preserve explicit fdput() cleanup. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/events/core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/events/core.c b/kernel/events/core.c
index 2e4842d8eac66..edd7cb8211398 100644
--- a/kernel/events/core.c
+++ b/kernel/events/core.c
@@ -975,8 +975,10 @@ static inline int perf_cgroup_connect(int fd, struct perf_event *event,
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

