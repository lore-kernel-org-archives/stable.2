Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238727;
	b=l9dRkcz9AuDhtypAbVZF10Ou+o5cpfICPIG+vc21e0RfwnJngTuwghT8jNuWA6ofLKhx
	 YntoSnQGa1p3yeegPivTpJTbp6tsmDvdS206s/K0uRVIhy6YY9u04c6OLO+MnGUJmBdCW
	 T2PlxUT/19r8sWWOMSwxYTt6EUEq4lwoxFYoNQtkDqbYMXO3JXPyeBCA4fS0/dRt0yGEg
	 eKDZ8knMWOOqR1GJGyD4xXBx6sKfrno3S/8oG40cpginOmi/pnb18KMz4SdVfXNBXLsqs
	 SLMlZ/OA/54hRKfTHBLISVrwBvA3Y6sElj5q5RPXclLaXdg5mhmVMb4eV87dfxUmmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238727;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=9ggRmcA2ToauXU43GUNq81VreCZP9JE8Yh2RFzyhegM=;
	b=bGht224VPMaSMWAFTz7GVXCZnKjtdXUCrVm2FFnfSQWPXEbQrL7Tqbl9/0UfbVesclrd
	 gm+Nj/fNWpiwkymnb3+4L7Djp5Fg0ylPCbI+PuET6ZbRdpT29DeiyYCPxIV1049sMRfKl
	 iHaeZ57wEt6oHcxpZhkzxasd9hAqCDanb1xb9B5LRBLlJUDxCyybPBdau13hV7OE9700G
	 a7fpoJIcC0KZGIUGzoYG6ABsQWZj/w8LpXmpTDdI4NOKeez7eAN4pttIiMQjn1qeV6rFf
	 sOXTYFTF2qABC2lC8AFT4Q/MGJT/ILnSLnj+yYIdtggIC1VcRbICUceQuseeB31CelQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HGyU4QG2;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44247606A31F;
	Fri, 25 Dec 2026 22:45:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44247606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=HGyU4QG2
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id C854A4C14F521F;
	Fri, 25 Dec 2026 23:45:07 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	"John W. Linville" <linville@tuxdriver.com>,
	Reinette Chatre <reinette.chatre@intel.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: dvm: Stop the thermal timers in the right order
Date: Fri, 25 Dec 2026 23:44:58 +0100
Message-ID: <20261225224459.344258-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.55.0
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
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798238708; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=9ggRmcA2ToauXU43GUNq81VreCZP9JE8Yh2RFzyhegM=; 
	b=HGyU4QG2z/a2hL1Wq9FHYWnziiN5YBhRotfV+Sp3E7M+dxo1nG81w/oIo9crRv1KZUpmsn/cyVYG
	IiiGhIohhAdM0xtwveHrQ5ULCiiddOLJgBev98fk8T/tTrfxVArL7TJMx/S5JoTBUmwM5sJ1C3Jocw
	Z/s/cW18BzM/WVqX3i+7hQUdD4a4Y+V5JGXROd0JVWiMbcZMO36hnjPIR7+mB1AGBDpFRWrRIhmxa3
	rWtw6519DBJrUnnoBY41Bmjq4X0tHSYOgsWkuAb5ar7p3o+FlTWoXYeoK+asd0QkYQx/OLzmviTI/z
	YT5fZwSDWzeVMnMwVZOtDt/JMKbqVL7w==

iwl_tt_exit() stops ct_kill_exit_tm before ct_kill_waiting_tm. But when
ct_kill_waiting_tm expires, it starts ct_kill_exit_tm. If that happens
between the two calls, ct_kill_exit_tm is still running when the driver
frees its data, and expires five seconds later in freed memory.

For this, the device has to report a critical temperature less than
300 ms before the driver is unloaded, and the timer has to expire in the
short time between the two calls. This has not been observed.

Stop ct_kill_waiting_tm first. Cancel the work items before both timers,
because they can start them, too.

Tested on Lenovo ThinkPad SL300 with Intel WiFi Link 5100 on a kernel with
KASAN and lockdep: 20 module reloads, connecting, iperf3, power save and
group key changes work without kernel reports. The problem itself was not
reproduced on hardware. iwl_tt_exit() and the handler of
ct_kill_waiting_tm, extracted from the source, were also run in userspace,
with the timer expiring before each step. Without the patch,
ct_kill_exit_tm is left running in one of the cases, and with it in none.

Fixes: 7812b16730cc ("iwlwifi: reliable entering of critical temperature state")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    This patch and its message were written with an LLM (claude-opus-5-6,
    Claude Code), which also found the problem in a review of the driver.
    
    Built with W=1 on x86_64. The hardware test was done together with other
    fixes for this driver.
    
    By the time iwl_tt_exit() runs on unload, mac80211 has stopped the
    device and the workqueue is flushed, so I found no way for the work items
    to be a problem today. Their order is only changed to be safe.

 drivers/net/wireless/intel/iwlwifi/dvm/tt.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/tt.c b/drivers/net/wireless/intel/iwlwifi/dvm/tt.c
index a414eb7c24460..c16d2b4009bcd 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/tt.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/tt.c
@@ -636,13 +636,13 @@ void iwl_tt_exit(struct iwl_priv *priv)
 {
 	struct iwl_tt_mgmt *tt = &priv->thermal_throttle;
 
-	/* stop ct_kill_exit_tm timer if activated */
-	timer_delete_sync(&priv->thermal_throttle.ct_kill_exit_tm);
-	/* stop ct_kill_waiting_tm timer if activated */
-	timer_delete_sync(&priv->thermal_throttle.ct_kill_waiting_tm);
+	/* the work items can start both timers */
 	cancel_work_sync(&priv->tt_work);
 	cancel_work_sync(&priv->ct_enter);
 	cancel_work_sync(&priv->ct_exit);
+	/* ct_kill_waiting_tm can start ct_kill_exit_tm, so stop it first */
+	timer_delete_sync(&priv->thermal_throttle.ct_kill_waiting_tm);
+	timer_delete_sync(&priv->thermal_throttle.ct_kill_exit_tm);
 
 	if (priv->thermal_throttle.advanced_tt) {
 		/* free advance thermal throttling memory */

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

