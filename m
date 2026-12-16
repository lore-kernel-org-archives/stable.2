Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420743;
	b=Dzr1r43JlsiVzL3A52jwwCaKOEyP7cvgBYT/mhI7tWzKz5BpEvEMCeTt2G20Eng/MVcz
	 PAd3h3JJkQvam4Dn4sPmis7nQjZEJFHfYHLmZ6at+drfE+s6V2UygZV6pRNZ2KEApXvrU
	 DLJkI1FVZSZK66rGsjWzTA92ubTHCA6hwk8KOHsmkrII27josL2QuaWrUUD0sQaIXiJXJ
	 rqYTg54VGlGNS0MxNpmaNm+mD/Aq547gxn068UY2j2v3QJRsRadeBkG/gLy9cRr0TLwXS
	 2SC6AWZ/tv0pQy3p6PIpvcwEbhNrLu0xZ/eKTdqPOG0ofY6p9tRDvGhT/j1hsiEWryA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420743;
	h=Received:DKIM-Signature:Subject:To:Cc:From:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lkVgDAMXLnydmFCB/XBFdODrYs4E8c8b+q+FYSsiPo8=;
	b=WRth8Ps+UELIofhE4I2jBPjF8L0Q3+oFc0UegDgzwGrR7y9qtxEIg8SUf1PM4RrpmOmt
	 Gg5ewNVlisYXQ7gVI3c2A+R+pP8coMhCdB/LRgvVSk1qfDDmkEwnR72oCNnsQu+5yNhFx
	 9oCJvKJxw+B5voLJHihNb1ZNATzMY8n4Zp4OvH6JAIgXrA/xQbavjddVGHHwQE0RbLeQn
	 9S07R5Nz8P2s080Ev3cBgDEU4tBXf2ZR/OFJ6R7M+5SV0jSzJTIw4PkBbL/8RInTj4+6I
	 aE8q7eaIeRFMAN/mYtjOEHjVmkz5FE/cpWPmmogKcqftTTJQEiEunJxMIt3HxFW38zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cGXgL76/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A53606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 11:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cGXgL76/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CACD1F00936;
	Wed, 16 Dec 2026 11:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797420743;
	bh=lkVgDAMXLnydmFCB/XBFdODrYs4E8c8b+q+FYSsiPo8=;
	h=Subject:To:Cc:From:Date;
	b=cGXgL76/N6rBU30MxsK+4XAm8FWr82dLx1utdl6X/IBkvAa0yimOmBzyp7lU/iVPZ
	 35cfza2imHYpCFXjtJLALvQEqe5uI0gEtjsv5Oh1Vz60g+m1LuMcCnoc0s7xCJPnYo
	 8ohRaRPcXZCVA0RDEKCzYVdGvoGzlpf8+qwcyDgY=
Subject: FAILED: patch "[PATCH] pmdomain: mediatek: Don't power off default-off domains in" failed to apply to 7.3-stable tree
To: nils@buechner.me,ulfh@kernel.org
Cc: <stable@vger.kernel.org>
From: <gregkh@linuxfoundation.org>
Date: Wed, 16 Dec 2026 10:56:16 +0100
Message-ID: <2026121616-unlisted-overblown-5912@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


The patch below does not apply to the 7.3-stable tree.
If someone wants it applied there, or to any other stable or longterm
tree, then please email the backport, including the original git commit
id to <stable@vger.kernel.org>.

To reproduce the conflict and resubmit, you may use the following commands:

git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git/ linux-7.3.y
git checkout FETCH_HEAD
git cherry-pick -x 18aa3ee4772f621c77d049c7650092dd51e219dd
# <resolve conflicts, build, test, etc.>
git commit -s
git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121616-unlisted-overblown-5912@gregkh' --subject-prefix 'PATCH 7.3.y' 'HEAD^..'

Possible dependencies:



thanks,

greg k-h

------------------ original commit in Linus's tree ------------------

From 18aa3ee4772f621c77d049c7650092dd51e219dd Mon Sep 17 00:00:00 2001
From: =?UTF-8?q?Nils=20B=C3=BCchner?= <nils@buechner.me>
Date: Tue, 6 Oct 2026 04:53:18 +0200
Subject: [PATCH] pmdomain: mediatek: Don't power off default-off domains in
 probe cleanup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

scpsys_remove_one_domain() runs the power-off sequence for every domain
that reads back as on. Domains with MTK_SCPD_KEEP_DEFAULT_OFF are
registered with genpd as off and are never powered on by the driver
before the provider is added, so their clocks are not enabled. When the
bootloader left such a domain on and scpsys_probe() fails (typically
-EPROBE_DEFER) after it was added, the cleanup disables those clocks
anyway, triggering "already disabled"/"already unprepared" warnings from
the clock core.

Seen on MT8183 Juniper once the audio domain is KEEP_DEFAULT_OFF: six
clk_core_disable/unprepare WARNs with backtraces on every boot.

Skip the power-off sequence for these domains; only drop the clock
references.

Runtime-tested on an Acer Chromebook Spin 311 (MT8183, juniper) with a
7.0-based kernel (the hardware is not set up to boot mainline);
build-tested on mainline with W=1. On the device with the audio
domain marked MTK_SCPD_KEEP_DEFAULT_OFF: the six clk core warnings on
the deferred first probe are gone and audio still works.

The change and this changelog were drafted with an AI coding assistant
during a debugging session on the hardware; they were reviewed and
tested by the submitter.

Fixes: c1f3163d8ff3 ("soc: mediatek: pm-domains: Add default power off flag")
Cc: stable@vger.kernel.org
Signed-off-by: Nils Büchner <nils@buechner.me>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>

diff --git a/drivers/pmdomain/mediatek/mtk-pm-domains.c b/drivers/pmdomain/mediatek/mtk-pm-domains.c
index 5f85db3fc539..1b5cc9eb920a 100644
--- a/drivers/pmdomain/mediatek/mtk-pm-domains.c
+++ b/drivers/pmdomain/mediatek/mtk-pm-domains.c
@@ -1102,6 +1102,16 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
 			"failed to remove domain '%s' : %d - state may be inconsistent\n",
 			pd->genpd.name, ret);
 
+	/*
+	 * Domains with MTK_SCPD_KEEP_DEFAULT_OFF are registered as off and were
+	 * never powered on by this driver (nothing can use them before the
+	 * provider is added), so their clocks were never enabled. If the
+	 * bootloader left one on, running the power-off sequence here would
+	 * disable clocks that are not enabled.
+	 */
+	if (MTK_SCPD_CAPS(pd, MTK_SCPD_KEEP_DEFAULT_OFF))
+		goto put_clocks;
+
 	if (scpsys->soc_data->type == SCPSYS_MTCMOS_TYPE_HW_VOTER) {
 		if (scpsys_hwv_domain_is_enable_done(pd))
 			scpsys_hwv_power_off_internal(pd);
@@ -1110,6 +1120,7 @@ static void scpsys_remove_one_domain(struct scpsys_domain *pd)
 			scpsys_power_off_internal(pd);
 	}
 
+put_clocks:
 	clk_bulk_put(pd->num_clks, pd->clks);
 	clk_bulk_put(pd->num_subsys_clks, pd->subsys_clks);
 }

