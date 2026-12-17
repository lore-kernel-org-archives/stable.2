Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533767;
	b=dcQJ8GJlaLnMy3FW11ehGSc4pIIsv/APtIaHbSYvcWd0w9v1/FGDx1deIpROqw9AEGdl
	 GSQM3fDP1tXqPH4J0Dl30bR9dNxUclvLG0Whx6xr+a9fyulO1hcJ5holrhkedwKBVP9hy
	 cFC8wHxhoAEuhrFCQvappXTz/jHpnNGctahvpsDX0MIlOcS9F12GXunZB/6c5jrq/2CGI
	 pxRn5WpSBDkrjW0BGsgMg6gRAvptX4GI2N1SlwJMJDcdoy2MO2qoysNRK0T/C7cGI1ife
	 gGD3XUe7MnGp+YwCwejzNFxvyaGfemIQ4ESMjOKfNi/PtjG60JW3TVvmRkz0xaDYkRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=enjs2PaHUs1VT/OJLCgk5lSb3hiDLG/TIa4EVNmYTrU=;
	b=0wpXqzdtQAfb2+41GSG95p4chL7ijq/5a+tKPmvEh/LcRlVugq/7ChQpr3Vry3t9aucF
	 e8tAYzM25ADsiRvDmqa/IhsPFk+XnGxYScZW67614dzzoLxDazddqR4T6mgaEjBJNjniV
	 JujM6slE6dHfZ5RKhlWLrnT7IScZechd4LQ4U0qKqX5L/Zp0dK6x+wPVhwjK+XQEjeewo
	 h4UkaTX2O3M4dQ9t6a/cWsSmhZ4B1L+yu8A+X3WPqI5dMNkMohntvrfKPOsB2PYAdqiI6
	 7vnX/it59zIByUAqQDprvpjMrQnzlkv/tcnIjDALtSSwWB1Czpw07whfWm4iJM1py2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjN8i1Ne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F82E606A32D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NjN8i1Ne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA7581F000DA;
	Thu, 17 Dec 2026 18:56:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797533767;
	bh=enjs2PaHUs1VT/OJLCgk5lSb3hiDLG/TIa4EVNmYTrU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NjN8i1NeeHBYKJUSIMoI4PJe0iP21Qkjifzi6hM7/fJoEvKzEBfDj3+TTdNYyVB+4
	 xoY1wt5npG5Hxypnl6opQUMctZtGGXhVwH6Pg2+nh6LCyB03DOVMyB6vPB0vN4TDjb
	 ErGKujSi8a1r2b56XlH/4S8UDcsMNPVdJvEQIr/bEUcqjREYUNMSvGiM0tIwinDaej
	 SIuMX67lbMsA29pK5HWkRCBZNOSPkmJAXFinu0Mbw67Oe7rCc3iw6d1Rf4cas0+fwj
	 0LV9KpFLJUn5BHeqYXuyHoUkXiyHVzhvm5qHCTmqFBK5ytPsMmgi4pmoiYQ5vJlW8m
	 B1uVJGd0z/WDg==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1.y] pmdomain: core: clear states after freeing them
Date: Thu, 17 Dec 2026 13:56:05 -0500
Message-ID: <20261217185553.3655521-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121601-surfer-closure-5d54@gregkh>
References: <2026121601-surfer-closure-5d54@gregkh>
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
index 51fa0bb24936c..4e7aac3af46e3 100644
--- a/drivers/base/power/domain.c
+++ b/drivers/base/power/domain.c
@@ -2015,8 +2015,11 @@ static void genpd_free_data(struct generic_pm_domain *genpd)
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

