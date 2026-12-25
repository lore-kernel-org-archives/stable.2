Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798238286;
	b=hHcdjgDc6JS5k6vpHdEeItofurHnC6uSLYqz8BWZti3DGBawjN4BATFK82Q6hMs7nV7V
	 Oygkpd9cfqTsZ1vifb8jA7pSHKDYCPaSX8Tghh54u+DD6w9eXL07cEuZncUZUNq8T37xS
	 LZXwZtinfIShubxZj/nlPnHHQBv8WfeUUllxY7TxnP0ZEx2g/WLQ5AkeWnCHl/u0GlBIC
	 rXgaFrec9z2M3XVgCkKW4wdiPEzl8Gg0kcZvoJWW69D6X6Ye8KTy1DI8Ct3yjKxOkJzh4
	 fa1QoLG/DBxc/LE60TCaJWF31c+TBb2MODpmD3In5NDIGVHZX1cG68bLNeedii4lWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798238286;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=ApNhcM66PnQOHiLyon0A8WR+ZQBf1ZYdumZVXXc7Mog=;
	b=W+n9VBGgwhwiDUdWX2pFBeMWyQ/a8wLvFgBSlrUdbg9dRQ93ZI5LPLjK/EGnCEs957DM
	 UfLRifJdPz9q/HWfqKaXltxtmpKwIkCfP+QkWwhPve/P213wX3iaAhoYro9ExWHZnMXGS
	 /1qRZjN79z4SHxWKrRNaGQ2rkBltO3O9an9MxjzO+DhRGCneDmsi0vJj89uew6jvZ+0Nk
	 RkKCSVMMoEMsJScGwG4/x5JqbhOU7KvKT8rHDaTeXGtcMoKAi7eO6nUwB20WBAuxdEAKU
	 tcBQ8xVsml4uRmjQbbBRJ0Rh8woquBppyZFdKV03ZXi4zQJjDntByVO9+LEtBlKD/2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=TtTCGPSB;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F13C606A31A;
	Fri, 25 Dec 2026 22:38:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F13C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=TtTCGPSB
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 738474C14F521F;
	Fri, 25 Dec 2026 23:37:52 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Reinette Chatre <reinette.chatre@intel.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: dvm: Report channel switches that are not started
Date: Fri, 25 Dec 2026 23:37:37 +0100
Message-ID: <20261225223738.343632-1-pmenzel@molgen.mpg.de>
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
	t=1798238272; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=ApNhcM66PnQOHiLyon0A8WR+ZQBf1ZYdumZVXXc7Mog=; 
	b=TtTCGPSB05URiU0T4Nyi/OrtLoFj0Ks8+99mZ+SfwUbAOqSb0jYtqob7gRCP/dz33UL2rVSSHnBt
	6/hU3vawXZiG2GIw3kvdJxOEaVaO7P0tzsHdLp0bGekddR7Bt6pO6HVFo0DRLJMawoVziufoGVRSMT
	LzBch+MBBUOkKkWsnspZU7PIJzvsoDmA1pfhIIHuo8SOtugG/X9md1sb0e9Oixk0o6kV07Cj5mBoLd
	pB7aj9yVjBh+u0rSaak3N3nDorb2fsgKsdbgnUIsWP2yDvx79fSIhLu5xhg+GVNFj7xBs0+cHHSqav
	K/W2YJ3yxDNgZtqyl2IQGgZo3HS7PszQ==

A driver with a channel_switch operation has to call
ieee80211_chswitch_done() for every channel switch, as mac80211 does not
schedule its own work to finish the switch then.

iwlagn_mac_channel_switch() only does so if the firmware command fails.
It silently returns if the device is scanning, if an earlier switch is
still pending, if the BSS context is not associated, if the primary
channel does not change, and on devices without a set_channel_switch()
operation (100, 105, 135, 1000, 2000 and 2030 series).

mac80211 then considers the switch active. The transmit queues stay
blocked if the access point asked for that in the announcement, and the
beacon and connection monitoring is off, so that the lost connection is
not even detected if the access point moved to the other channel.

Report the failure in all these cases. mac80211 then drops the
connection, and userspace can connect again with the new channel
configuration. Do not report success for an unchanged primary channel:
The announcement was about a new width or about not transmitting, and
the driver did neither. If only the width changes, mac80211 already
disconnected before, but only when it saw the new width in a beacon
(`changed bandwidth in beacon to incompatible one`). Now it does so when
the switch is announced.

Use the interface mac80211 passed in also for the existing report, which
is the one mac80211 started the switch for.

Calling ieee80211_chswitch_done() with the mutex held is fine, as for a
failure it only queues a wiphy work, and the existing call did the same.

If the AP announces a switch to another channel while a WiFi Link 5100
is scanning, no data gets through for at least 40 s, when the test
ended, and the station still counts as connected. With this change, it
is connected on the new channel again after about 8 s.

Tested on ThinkPad SL300 with Intel WiFi Link 5100 and hostapd,
chan_switch from channel 149 to 157 during a scan, three times without
and three times with the patch, with the same result each time. A switch
without a scan still works without a disconnect. The driver functions,
extracted from the source and run in userspace with stubs for the rest
of the kernel, report the failure exactly once in all the cases listed
above, and nothing if the switch is started. Without the patch only the
failing command is reported.

Fixes: 79d07325502e ("iwlwifi: support channel switch offload in driver")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    This patch and its message were written with an LLM (claude-opus-5-6, Claude Code),
    which also found the problem in a review of the driver.
    
    il4965_mac_channel_switch() in iwlegacy has the same early returns, and is not
    changed here.

 drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
index e83bf615c1617..2c09391dd28a3 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
@@ -931,6 +931,7 @@ static void iwlagn_mac_channel_switch(struct ieee80211_hw *hw,
 	 * This needs a lot of work.
 	 */
 	struct iwl_rxon_context *ctx = &priv->contexts[IWL_RXON_CTX_BSS];
+	bool started = false;
 	u16 ch;
 
 	IWL_DEBUG_MAC80211(priv, "enter\n");
@@ -990,10 +991,15 @@ static void iwlagn_mac_channel_switch(struct ieee80211_hw *hw,
 	if (priv->lib->set_channel_switch(priv, ch_switch)) {
 		clear_bit(STATUS_CHANNEL_SWITCH_PENDING, &priv->status);
 		priv->switch_channel = 0;
-		ieee80211_chswitch_done(ctx->vif, false, 0);
+	} else {
+		started = true;
 	}
 
 out:
+	/* mac80211 has no timeout and waits until the switch is completed */
+	if (!started)
+		ieee80211_chswitch_done(vif, false, 0);
+
 	mutex_unlock(&priv->mutex);
 	IWL_DEBUG_MAC80211(priv, "leave\n");
 }

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

