Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797377192;
	b=y41a4UyzEWIxu5ilR+C3zP3uGQspZYnwMm8D1IOq45ygTHspNBbsf0EnD7xvhlj50xVe
	 +d8KlZ7FrdqGQRD9KmMYNVcsYZMsxyuSFheciBATuhgc48R0PzFfNwtboau2w53n1NH9W
	 nj3S6dfj5HdsQXAkemGrOumel/KvzbRlLrHixS1t4XL/9ooGFFNXlDWi4NAsCPP374ULc
	 WFYoLKpewtWikYs7hqdNkN/aJyqF09b2ca8XdkZuiEiy/hwFyHO4tUgmvBFA62WWu3e11
	 6nt55GrRo93i5D0GER/udmB5D5NO6XQadoda3fMcQ0iwBtmdbZ8B42jc6n0RCM5q1sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377192;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=XianvDtxUZctyeC5OVaYaY6mon+ZHtgeXtINEqaDlj0=;
	b=hIpDtWokxq5AZBwMwaIHFqDKiqKSmQpcRkjncndpXIElJ/8vhhESKDf/kJekgfXRbMCR
	 /+ybQeXtK96/FRLbYYsp1BJ1CDoUgWNBBqQG7/j4jr8ugoID1KFSm55z0aJ0FZ9yNH9bW
	 P3T2fH/a9BDZHFoJLliccWjldhRHVJvmx8fSBBvBdh0d/Si1ETqvoz48+lOwGsf5gDLeS
	 dUyn7pD7s5s2v5I5/POL9U1DIv7QXJeeUsTZvjBa07eAh//zCz3fuYWNaZKG9kB0qWvlf
	 M19oSQ2c45eVSrOaz7W4AZXKwegYnwt4UYVmvhNeA1Pb0Ku3Le+tQ+3EGckJ5WGEBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVLKZvAP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365EB606A32E
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVLKZvAP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AED21F01564;
	Tue, 15 Dec 2026 23:26:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797377192;
	bh=XianvDtxUZctyeC5OVaYaY6mon+ZHtgeXtINEqaDlj0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MVLKZvAPm6haP99phRkn3CB+2RWxMqzJWbjTgA9upvqbT8xDukI5Avmwx9KV048tA
	 yCa+94F0/UrgdNrNakTicvcAGSx1wDO7NaiZF4KzvKVJAH9nlWsCH1tg4zjlfmrD/A
	 eZz59fedLgdMuHsfdobpyxtgxkepVuF/F9ZAydOSs+kIqY61Y320wE8W+v4E4yG43i
	 glaGcIHWizAg6dQ1Z+77Tfsf+hd/e5/p6NXINEvKkyfK7VnPMkJOeSjN3vyMkFF2ab
	 rvFyL6ksdqLu/iknnnrHTxUn0e4EMz83/ixA+xbfTSfwu36/4/QmX8TganYxefa/jG
	 InTXqxYWOCXEQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Zhu Lingshan <lingshan.zhu@amd.com>,
	Felix Kuehling <felix.kuehling@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12.y 1/4] amdkfd: enlarge the hashtable of kfd_process
Date: Tue, 15 Dec 2026 18:26:27 -0500
Message-ID: <20261215232614.1043-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121544-smile-thursday-efa2@gregkh>
References: <2026121544-smile-thursday-efa2@gregkh>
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
index 8aae6b730506d..e7c752aa936c9 100644
--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1027,7 +1027,7 @@ struct kfd_process {
 	struct kfd_runtime_info runtime_info;
 };
 
-#define KFD_PROCESS_TABLE_SIZE 5 /* bits: 32 entries */
+#define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
 
-- 
2.53.0

