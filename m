Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420718;
	b=NbIbq0tccNs70PaW74llWlJfye8Hrf9YsbvNoQzPtjBm8AOB6OQGXpv6Ymg1FXH8Zvl+
	 8Z05fSCDCjB0Z78jbe216ojjHkzye7jLSFj2po28l9ZlCH7hktTHUFkGZChOuDTPPFAGr
	 l1R1TEtGKxT36RGbexi+g568ZkJD59VS0zF90SCWOSCWDXv4qd7oceiFOr42/tJsitDxU
	 oU8wi4olD4pG8Bbnv6QQno2+RZ4ehMXwuTWf4jzuVb8GWQ8Vh5/YPWjdxylqFDHBNxJid
	 lu0rvOYb2cRcKd4prh1z55touF6rlYMtSs25IaDSDIphTdnivpXo2YN0O3gtq81h1Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420718;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wA0EM23vGBtSMUJUjKGrpgpEkeMOEbYiidqXCLbw2GU=;
	b=YZXL6cnrTON3YjblesKeR4LwmgfUg6qERK3X5L2n5ja1iHdIgZOyiABiNcrx76TagR2C
	 RGJb9t4b4bgNWn1z26+kSm9phNRLmZfvKY8742iRIIUQyodYIdu/hMAJGtZaZ998paKHm
	 6H+2PXh1eLEmE5aZCYhJs/ARxzaigZOCb7HMcLUawxmwRmMRfFYVTa7n1URb8t41MdnZT
	 6uhta5VNDaLd4si8vKmC8CzkKidrxbJ0Gtd6Rhh1ZRFPeqM0SIhrexOaSa6qxJplwMRCt
	 n3xHITsCQTVAJwq7G4NHNvmHzbSBadm9yJRKM5ERfUsX0TYCG745IzAKPs36bGDxeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="CW/CPP+t";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E36C4606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:31:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CW/CPP+t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 440D21F01562;
	Wed, 16 Dec 2026 11:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420717;
	bh=wA0EM23vGBtSMUJUjKGrpgpEkeMOEbYiidqXCLbw2GU=;
	h=Subject:To:Cc:From:Date;
	b=CW/CPP+tqm/zCgYkLFKsXYM1fKq4PuRBSEqE/DmVn+rwehRQ14Ap8fLwETeMkPgIB
	 LYsppypZVjW3sC+vprgDYigbxSbJtvjKQ8yi3l2s4ICC/TYpCDaR5sMzkDhCuJ/L17
	 6JESeuwjTbO54/qNYNuqFSuYZyKqKVEsL/ELZjk4=
Subject: FAILED: patch "[PATCH] pmdomain: core: clear states after freeing them" failed to apply to 6.6-stable tree
To: anferneemelokc5@gmail.com,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:55:00 +0100
Message-ID: <2026121600-parabola-zoom-0818@gregkh>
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


The patch below does not apply to the 6.6-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-6.6.y
git checkout FETCH_HEAD
git cherry-pick -x 831f98ccaebdb71649519eea75094f16a633fc89
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121600-parabola-zoom-0818@gregkh' --subject-prefix 'PATCH 6.6.y' 'HEAD^..'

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
 

