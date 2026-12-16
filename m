Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420720;
	b=ityOUyUk648HEfiQqTwVgSId6s8Kj5YH0/3en4G9LE6zThXnZntNf7SNMhNzcr/GnyrL
	 f10JLjk5akgFdUQpk5nexavgQCN4AVfAx5q6omqqhn62QIy3cOoVcNGyyO+IdwKj3jm6C
	 N53qYOXoF1y6wimaTj2GGexHUkaqFupihC/bvVT+XhDXd31HB2YMAgiOt2n5dEZIxjiE6
	 Pzu2N+2IzpEqlvl4iFLUqOZFv2aPPVA5AOIDQbGgc9PTCpBF9rkwDRxE2RBXeqCWuyVRa
	 NQULzfy7g/SxYtRfDRu4l7dXku7GII6W5ktQfUysBuLJMWQ9s15MtB2xkOOuTiaSZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420720;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=34oJU3nNPG6LGTWP0N/0N7bujW6GhiReRDqM2oeIodI=;
	b=yr5s5yrFlYS0eyI1g2CeVWDUPgEws1a+VXVuO6BrIc93tpvU7Z13JTVbth1Je0eIPPmp
	 CPynJotV/INgf6EtdeM3p2koGMEosmBra5ceLGhWJTnZFQPM52m8j0rF4PjZkHKqqD9oJ
	 UDMBIzqchR2f7uQte103C5iafDq8rPBVgHttlV2QUiBu0yEYL+JRWZPgLkPETCOsjOKGr
	 Fc9GhYpF8xok7l46V46JNdQliPN4QU+Dt2Xg8sTTebp5FnB8HC+TVgqKncmbtTwYO+blP
	 7n9UbKXqa1OvX27DNNJZzbpz74uuJDkHRBlHfcaH1mhd62rUuXp/BtSnboGsFhrW7pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rragi0cO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF4FE606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rragi0cO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02C021F00936;
	Wed, 16 Dec 2026 11:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420720;
	bh=34oJU3nNPG6LGTWP0N/0N7bujW6GhiReRDqM2oeIodI=;
	h=Subject:To:Cc:From:Date;
	b=rragi0cOf/s9AOvsnmy8bd5d3zmbMBR2r2vV0RWJOp0Fc9KWtBiKo3zX/jutkkFIS
	 jwxrPL/qSgOblIf4UlL4IhjYYUrrftW0Nt25U3MwZ9mf/FaGYy+65hKjlxuvnwrUUi
	 dF+QbdYQtpYGR4qBbSsTiKnVA556DlW7zm79Hzc4=
Subject: FAILED: patch "[PATCH] pmdomain: core: clear states after freeing them" failed to apply to 6.1-stable tree
To: anferneemelokc5@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:55:01 +0100
Message-ID: <2026121601-surfer-closure-5d54@gregkh>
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


The patch below does not apply to the 6.1-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.1.y
git checkout FETCH_HEAD
git cherry-pick -x 831f98ccaebdb71649519eea75094f16a633fc89
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121601-surfer-closure-5d54@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 831f98ccaebdb71649519eea75094f16a633fc89 Mon Sep 17 00:00:00 2001
From: Anfernee Cao <anferneemelokc5@gmail.com>
Date: Wed, 21 Oct 2026 21:58:39 +0800
Subject: [PATCH] pmdomain: core: clear states after freeing them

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

diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
index e0bf30c59cce..2f6963fa3cba 100644
--- a/drivers/pmdomain/core.c
+++ b/drivers/pmdomain/core.c
@@ -2471,8 +2471,11 @@ static void genpd_free_data(struct generic_pm_domain *genpd)
 		ida_free(&genpd_ida, genpd->device_id);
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
 

