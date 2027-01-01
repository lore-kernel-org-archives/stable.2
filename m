Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807602;
	b=ymSPfUyxT21kYdLhpii9XeZne5bnCZoeuhXkoHoajNFPjBWBPZeBr8031J3IEphL4iVz
	 m8DU3Tzosd33rREUPvlYpgVfmRU5kSX+OjG17RUJSLWlQu3is0ebIBK9rdXoQDjlVazPF
	 y23wxbCOfYzv/Ik5dePa8H72BAMDlnnfGJoicBw5vQVwXt5znGm3LzDpiAb28Dnw3V3Bb
	 2vsDDLh+LA56fhPxKAqwMPa9sUc95BUz9hyBRxEdmBGn501X2LZNe4wQ0XWSr5JzI9nFX
	 hqJ2BUdCm0dWOAO/TQW+2xVdmq1iC0U5Z2DY5QyWUstDPGmOlruF3Zmfgv377V4SnVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding;
	bh=IvOxpOwYZCG4+SRv7ftZAUX3Wb9g+N/CtFeNMZMPwzg=;
	b=dB5CtOPURfYLQM4lZHZUEuwqZ6XRoNrIJy1sTKCcAh5WD7PBUhiDFqwwGO4fv1i25zRI
	 0p5nF4Szjs1V0cYGTu6Q0jruJc+AjwgJbos6bAvQbgpMm2PBDXwgZ44kpdhpmJ4ofxqVH
	 u8af1Y3fgeCzuq191ST45m40XxE83+dIjgP/ns2Cy5AVmprvAbsoFlEK39pfoa4FajV13
	 BZPyFkWs5fAPPfIcOF/YfODxSFVIK/Mj+dCHxI7+ZmVMJxhPCL1t4Fl4ATQnvVSB/nlRs
	 87Ues3qmLfBjUDLYPyl+ZmfmsFBKTjwNiy4khb3sW1x4LYv2M3UHOE0piPT8Svl8jKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=QYHwr0AO;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1C43606A684
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 12:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1C43606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=QYHwr0AO
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 3422C240101
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 13:46:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1798807600;
	bh=IvOxpOwYZCG4+SRv7ftZAUX3Wb9g+N/CtFeNMZMPwzg=;
	h=From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding:From;
	b=QYHwr0AO6wJURQ3Qo1qFvZ5FkS/mKv4gSpAnbkKvPOIXi27LhmQKZFblopJBcot9c
	 xTNbPyP+ceUzq6/35JKNua2gmABXKgPWWMXRMZpOE2npQO7f2QnNuBTSdWseT75n5u
	 xil3VxCJFfTt9NXpoPRJjFYmm25qPNXIIf2710KL/3vOm+YG2Xzhaahr068zoyz4eu
	 0pFPeWyKdMYQkW+oel9/u1DUvQJ5247f/wFVgtdhMDn72QoxqvZwuSoi79FGDFGxU7
	 CSuU84KPeK6OPwMgWtKDH4oMl4pY8DgWA5ruP72Hpw3U1SaSJsBRWpkHSq25BX7WAr
	 ohJfBQlryzWSw==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4k13Tm56n3z6txs;
	Fri,  1 Jan 2027 13:46:36 +0100 (CET)
From: Nick Hainke <nick.hainke@posteo.de>
To: linux-wireless@vger.kernel.org
Cc: =?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Simon Wunderlich <sw@simonwunderlich.de>,
	Sven Eckelmann <se@simonwunderlich.de>,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath9k: fix use-after-free of the spectral relay channel
Date: Fri, 01 Jan 2027 12:46:37 +0000
Message-ID: <20270101124629.218606-1-nick.hainke@posteo.de>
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

ath9k_deinit_device() closes the relay channel of the spectral scan
before it unregisters the hardware, because that removes the debugfs
directory the channel is in. The interface can still be up then, and
the RX tasklet keeps passing FFT reports to ath_cmn_process_fft(),
which writes to the channel while relay_close() frees it.

Take the channel away under sc_pcu_lock, which the RX path holds, and
close it afterwards.

On an AR9280 AP on wireless-next with KASAN and a background spectral
scan, unbinding the PCI device gave "BUG: KASAN: vmalloc-out-of-bounds
in relay_write" or "slab-use-after-free in relay_write" in 9 of 11
attempts. With the patch 45 unbinds gave no report.

An AI coding assistant (Claude) helped to find the cause and to write
the patch.

Fixes: af690092ce91 ("ath9k: Fix crash on module unload")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Hainke <nick.hainke@posteo.de>
---
ath9k_htc closes its relay channel in the same order (before
ieee80211_unregister_hw()). It is not changed here, I cannot test it.

Tested on a kernel with KASAN and lockdep; the reports need root and a
running spectral scan. The test steps are available on request.

 drivers/net/wireless/ath/ath9k/debug.c | 16 +++++++++++++++-
 1 file changed, 15 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath9k/debug.c b/drivers/net/wireless/ath/ath9k/debug.c
index 042a4f542a94..0655e6b74812 100644
--- a/drivers/net/wireless/ath/ath9k/debug.c
+++ b/drivers/net/wireless/ath/ath9k/debug.c
@@ -17,6 +17,7 @@
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 #include <linux/export.h>
+#include <linux/relay.h>
 #include <linux/unaligned.h>
 
 #include "ath9k.h"
@@ -1371,7 +1372,20 @@ void ath9k_get_et_stats(struct ieee80211_hw *hw,
 
 void ath9k_deinit_debug(struct ath_softc *sc)
 {
-	ath9k_cmn_spectral_deinit_debug(&sc->spec_priv);
+	struct ath_spec_scan_priv *spec_priv = &sc->spec_priv;
+	struct rchan *rc;
+
+	if (!IS_ENABLED(CONFIG_ATH9K_COMMON_SPECTRAL))
+		return;
+
+	/* The RX path writes samples to the channel under sc_pcu_lock. */
+	spin_lock_bh(&sc->sc_pcu_lock);
+	rc = spec_priv->rfs_chan_spec_scan;
+	spec_priv->rfs_chan_spec_scan = NULL;
+	spin_unlock_bh(&sc->sc_pcu_lock);
+
+	if (rc)
+		relay_close(rc);
 }
 
 int ath9k_init_debug(struct ath_hw *ah)

base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.98.0

