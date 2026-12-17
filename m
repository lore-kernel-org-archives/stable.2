Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533596;
	b=3UMY/3VSo1iqqpj59prRQzXQ86qy8O91oti6a7f/1wI8+OZTniuCcNqF1np8mVeQp8Qv
	 QLnRa0WkToDRWryIBG4ANynAlBL5hcyLo92eJ1aN63vDRv6u0ckOVWgfm2fbR6SChrts1
	 b8OpixMnTdnROIRCPojqPFmjAME+V7mx++ZF5xTVLZ9mjvnCTp6BNh7sBKUIKbF6B9Rf1
	 gp663UsApq+Rl9ozlnelbcUrPdAvji0UMfwwDJno4y7RMG1c5tv4p1UtS+SCz4q52mJIl
	 MX5gCPxpu0zPtc+Z2W/V1tQeV3ryA6I3GkMwPpwCINIzTLR2qIuVFAg/rBz6BPHYOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vlgUgXb+2beMuGX56+8XtET6XJ6VGeljMjBW3XsJDqA=;
	b=y8l5buYrbQqNlJ4Fs9M1s/IfUDkMQcGby4+hGXjG6cyn7W9aWM5P13BCorPJxYxk3qeY
	 qtEU/nrJiu9agek1gY0zaD5bO4evRC2EwzN0Hfa7NvCDQd6iPVsdRdn5/t6+2HPQl4vUz
	 vbikGS4JWoXGe2tvF0zzY+8jHgUnUmolJidvKKor9f3Rx2WvA/pq9Gj7dBPDS1sg8/xmd
	 oLGKic9CI2mMEmj3xwmaYbO8cBaggIdSHPHr03KbdzIfnpUvlNaXdg15RcIv1ibdIk9wp
	 gHKM/Fy3YDXDoOYdUIHWPL2nJ/SMtjxgmDMMBcRwqOkItlZUM6kEJDQvL+Z+j9ulKOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RLVr/ns2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54376606BBBD
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RLVr/ns2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 695DD1F00AE8;
	Thu, 17 Dec 2026 18:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533595;
	bh=vlgUgXb+2beMuGX56+8XtET6XJ6VGeljMjBW3XsJDqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RLVr/ns2rdBBkUb7RPPK5ze1VglGNYl+KluNS5aW13g9mGp/cgz0mPcRT+p6FkDM7
	 5xp3RTF+HALzDs1XtFVi0m7Q+tXW98V7X8Uz8P6h6Yi/k5ZArtlWJgsELl/09YrruE
	 /q0g+xPA5BeK1jyqHHzv0d1FFgdMOKLeuLcc4oEFsCHOHes0tySWDOvpb02CxUNoor
	 4u+hj0lILsuIOrMPBzkYVgIt6ehAcmij8+cBoeicau48gsfRsPMonDx4dDhsR4F23p
	 ylUqrHNx73t6vz03VsiNBsvoaUX7RioMBWKT7xrSXTGzbktH+2L+Us+Ld58UPd8fDb
	 9jpf81+P3gIRw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y] pmdomain: core: clear states after freeing them
Date: Thu, 17 Dec 2026 13:53:14 -0500
Message-ID: <20261217185301.3652762-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121600-parabola-zoom-0818@gregkh>
References: <2026121600-parabola-zoom-0818@gregkh>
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

From: Anfernee Cao <anferneemelokc5@gmail.com>

[ Upstream commit 831f98ccaebdb71649519eea75094f16a633fc89 ]

genpd_free_data() frees the genpd power states through the ->free_states()
callback, but leaves genpd->states and genpd->state_count pointing at the
freed memory.

Providers that allocate the states themselves hand them over to genpd by
setting ->free_states().  When they fail after genpd has taken over, they
still run their own free helper, as psci_pd_init() and the RISC-V SBI idle
driver do:

    remove_pd:
            pm_genpd_remove(pd);  /* frees states via ->free_states() */
    ...
            dt_idle_pd_free(pd);  /* frees them again */

The second call dereferences the freed states array and frees it again,
causing a use-after-free and a double free.

Clear genpd->states and genpd->state_count once the states have been
freed, so that a later free helper becomes a no-op.

This issue was found by manual code inspection.

Fixes: 9d976d6721df ("cpuidle: Factor-out power domain related code from PSCI domain driver")
Cc: stable@vger.kernel.org # v5.18+
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/base/power/domain.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/base/power/domain.c b/drivers/base/power/domain.c
index 5bee0a8975003..28b4343fdc043 100644
--- a/drivers/base/power/domain.c
+++ b/drivers/base/power/domain.c
@@ -2024,8 +2024,11 @@ static void genpd_free_data(struct generic_pm_domain *genpd)
 	put_device(&genpd->dev);
 	if (genpd_is_cpu_domain(genpd))
 		free_cpumask_var(genpd->cpus);
-	if (genpd->free_states)
+	if (genpd->free_states) {
 		genpd->free_states(genpd->states, genpd->state_count);
+		genpd->states = NULL;
+		genpd->state_count = 0;
+	}
 	kfree(genpd->gd);
 }
 
-- 
2.53.0

