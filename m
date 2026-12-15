Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376108;
	b=4ewL9ZxPSGqcnkQKj46zfpchOEM84PIpLaGLKyPPpYyB6ceva7H4YijckD5v3FitOmbl
	 hwcX3jp+t98MCNWHoV7NSWqWH8NdB9yzkFDc9hjpPtWFsC2qEAj8Bq5SOKTxneKd6z6yb
	 w1l7RIbvyS/EjN62ThS96cWRDya6zk8ZYWKUMU1/5e0o9jgW4UUNpcYTPn+Ou4URaSySo
	 BV04MevQlI7kcG96Rq5Y+tvCdEhJ5VYtOEJnvfeATIVVdp6QjuQwUzCTVIS3IlJkd4Wch
	 x1+lpqylRMhfjTVDoo+GjXBQqJNDCWvlSceMFG4Xj+z1x0Fq8Hv/VaPyc9UzjYYxBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=131jAhLBfk1I4ropnhXJQMsqWWYqBH6LsJN5dB61Tqc=;
	b=lKigA60emDqkhnjS4dgc+Kx83rt1veihoOn1XjEmaR5yDZprDzL0AIy6no5wD8U/QyjP
	 +dOGR3OXCStzfZsR3NvV65KhS9K4SBXFy84a8720t5bkIWyVCvobXftfZNo3j6nSUA3hv
	 txcMS8JQ8AYRmkZdTrfFNoMJ/vuG9DUxSaJQv4wOw4WzDYIXA9t2ULTjieAVKs5Zkwcuk
	 AyYJO1Nj+ejM1TpJilBpC86yVfpqkzCFQ8VEdZ15Wxa1Ez46vgZ8CZhpu5nEnekr/P39H
	 xyFFt+2e0lOfOh9QHCAyU6S+n+KKKtwWLqzM118+1FflX1jWh60qLeLW0DtXlBu6d1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrRPAj4v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41546606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:08:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TrRPAj4v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F3AA1F01564;
	Tue, 15 Dec 2026 23:08:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797376108;
	bh=131jAhLBfk1I4ropnhXJQMsqWWYqBH6LsJN5dB61Tqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TrRPAj4vDiPITA+Y+CHuiHALiKCqiU5kUi7HCipswSPHt4zfKEI9aq2XA+ddkJ7tD
	 Qq4OKat0JpqWWWaDHtdYsEcF6TZo6AoJzRqd5zrUkpduVlpbS594dpw7qsc8KW+7oR
	 0bUCsmr2e2nlKJItLAxnoBfkvcvxqZGXABjulgml52mf5e/uuuQM0RWpkVIH9KPWK4
	 dKhjND70SKKgBmu9quxGSLC4f2pbx7Sxl5LQckKc8yLJ9HgWk4y3lo3ippQZ678pWl
	 Qs1F1ygh1Umbt6MJK/nirlBjdBE8fpQVxOcmFFfhIjRsrns4No3ijziKgC38LRI6jU
	 Nr8GlGPWOwGpg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y 1/4] amdkfd: enlarge the hashtable of kfd_process
Date: Tue, 15 Dec 2026 18:08:23 -0500
Message-ID: <20261215230715.4005127-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-knelt-subdued-3d2b@gregkh>
References: <2026121544-knelt-subdued-3d2b@gregkh>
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

From: Zhu Lingshan <lingshan.zhu@amd.com>

[ Upstream commit 5ba69099b66cc6dd63a3035c825c875871e88089 ]

This commit enlarges the hashtable size of
kfd_process to 256, because of the multiple
contexts feature allowing each application
create multiple kfd_processes

Signed-off-by: Zhu Lingshan <lingshan.zhu@amd.com>
Reviewed-by: Felix Kuehling <felix.kuehling@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Stable-dep-of: 389ce3e5088d ("drm/amdkfd: fix use-after-free in create_process() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
index ab13a73960d96..18f57d6625a90 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1033,7 +1033,7 @@ struct kfd_process {
 	bool gpu_page_fault;
 };
 
-#define KFD_PROCESS_TABLE_SIZE 5 /* bits: 32 entries */
+#define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 
-- 
2.53.0

