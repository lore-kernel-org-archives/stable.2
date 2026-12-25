Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798219796;
	b=5bEWmGRgNODMBpYsNpGXq6QKYdkCGn9y5mobeukF6HJ/7de8SnZ4pNltHnuin79wc+sK
	 V9l178Ob822EN3NJd7yPJHm/75YZj+Pkv0saBnoNS1Qe0r0p4jqfS8SvUb+huL90fIRZp
	 xCPCSewM8A4iZuc0hmeHvykqpIr+8d6q5Y4E3LLXjLiJY4TBk43Im1bT628g4U8eUDVIw
	 OYjXD7ZMBExEuuXm8aKeaoCSCGC4OS2kkFJCq+PIrtPUgufAKYUNNerGCXtOo//MHR4Th
	 EId88FpzglqVsOC6Y6ndNQbjBHqkPCpj52oIavtB2h2pDzZ0vlAG04DJyG1DzlQHZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219796;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=zwJTGiYi93Bh5skhc80aeCxBS780v2j2d9dbryb9nvc=;
	b=SdWdq54mw2KTkvWv99rMqOE8KVjCXK/0YFWA2+NXo3MsbjeVFegRdhRn6TvbTzKs+FN4
	 2zvVtCeTJ5I0EUuucv3OKxVCXyHWHp7oQqVHe5xplT7DLd0eC6EzMKhGH1cbyHi0FKIZr
	 DkvpMl0+EDSY55Pn1JaF7pFQ2VMzMpiWk2CET9reqBpebGrtrE3d3mP4nOBh5st/cWXIx
	 VP67rIlvXqGpagXbx/AZKarDy+qzz9ujo54Su6Il2kMdnd6DBMWMMmIfx2TOiWlO2wAGU
	 SpnSPf8/NemnUnq/xZsRba8HKr+BPp2yK4rci0QQCD8mileuM/cnIzfaJgdLwo/B1QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=aCVtuPau;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51573606A31A;
	Fri, 25 Dec 2026 17:29:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51573606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=aCVtuPau
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 5BE424C2F3FFE7;
	Fri, 25 Dec 2026 18:29:32 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: dvm: Allow the highest HT rate for TX again
Date: Fri, 25 Dec 2026 18:29:21 +0100
Message-ID: <20261225172923.334978-1-pmenzel@molgen.mpg.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=molgen.mpg.de; s=20260906; 
	t=1798219772; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=zwJTGiYi93Bh5skhc80aeCxBS780v2j2d9dbryb9nvc=; 
	b=aCVtuPaufmMMg/khfW3XwPc1Fp32r5w4cf+pexPZGsirHBQGTATXo+9Ibubmvm1NkAh0wRxN7xmK
	8eQEGcXxzaZwn5OF+oGMnpq1hNrfCPcf43Bx8rnhV+UTqayhrgpUtriuaGMDYt/5jC8H0uV66QAkBL
	W6B3KTXQfE3DTytlOSYNPrGo9uMOygIXj+BWN/C5Lv7/tU8xV+yfoK6/f9asp+XCzwXGcwdQTP9Vyd
	CweSPj9rsl/aAfcS6wN0r3KY6Xw3PpJZ+IOr1bDJh39E5DboGuroQibaqx29b36Zt63+ZWPdvdIePF
	iruxGEObr652lw3pbxveAtceeg3lUNNg==

Devices using iwldvm never transmit data frames at MCS 7, or MCS 15 with
two streams, regardless of the signal quality. A ThinkPad SL300 with an
Intel WiFi Link 5100 (one TX stream) stays at MCS 6 with short guard
interval, that is, 135 instead of 150 Mbit/s with HT40, and 65 instead of
72.2 Mbit/s with HT20.

rs_get_rate() derives the maximum rate index from the legacy rate mask.
With the default mask, containing all legacy rates, this results in index
11 on both bands, which is 54 Mbit/s for legacy rates and MCS 6 for HT
rates. MCS 7 is index 12 (IWL_RATE_60M_INDEX), so the rate scaling
treats MCS 6 as the maximum set by the user.

mac80211 used to set max_rate_idx to -1 (no limit), if the mask contained
all rates. This special case got lost, when the calculation was moved into
the driver. Restore it.

With the change, the device above transmits at MCS 7 with short guard
interval on both bands, and the TCP upload throughput with HT40 increases
from 108 to 119 Mbit/s. A legacy rate mask set by the user, for example,
up to 24 Mbit/s, still limits the HT rate to MCS 3 as before.

Tested as a module on Debian’s 7.3.11 kernel in station mode, comparing the
original, the patched and again the original driver on the same access point.
Devices with two TX streams were not tested; MCS 15 is derived from the code.
    
Fixes: ce1d834f9d21 ("iwlwifi: dvm: remove usage of txrc->max_rate_idx")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    The problem was found and the patch was written with an LLM (claude-opus-5-6,
    Claude Code).
    
    iwlegacy has the same change (a3f9d596b1ea). il4965 is probably affected too, which
    was not tested and is not changed here.

 drivers/net/wireless/intel/iwlwifi/dvm/rs.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/rs.c b/drivers/net/wireless/intel/iwlwifi/dvm/rs.c
index ed964103281ed..969ce191e26f5 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/rs.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/rs.c
@@ -2672,8 +2672,11 @@ static void rs_get_rate(void *priv_r, struct ieee80211_sta *sta, void *priv_sta,
 
 	IWL_DEBUG_RATE_LIMIT(priv, "rate scale calculate new rate for skb\n");
 
-	/* Get max rate if user set max rate */
-	lq_sta->max_rate_idx = fls(txrc->rate_idx_mask) - 1;
+	/* Get max rate if user set max rate, the full mask is no limit */
+	if (txrc->rate_idx_mask == (1 << sband->n_bitrates) - 1)
+		lq_sta->max_rate_idx = -1;
+	else
+		lq_sta->max_rate_idx = fls(txrc->rate_idx_mask) - 1;
 	if (sband->band == NL80211_BAND_5GHZ && lq_sta->max_rate_idx != -1)
 		lq_sta->max_rate_idx += IWL_FIRST_OFDM_RATE;
 	if (lq_sta->max_rate_idx < 0 || lq_sta->max_rate_idx >= IWL_RATE_COUNT)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

