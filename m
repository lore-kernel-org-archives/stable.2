Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798234169;
	b=jIQHnq3PeXvOxGCTjAJf2I/9+IVJYsmLK4RTgZHel+eEZUDA2hUdnU605kp4gUlareBQ
	 0JiVwkShowF86Da0ugkaW5zmOfmgMjLI23ql7rL164X+z96AsyjI6M0KJHrRunIiC0k1p
	 q3KpHwpO5oGolsdyBRmseY1ucqQdWsf5+nBGBEosRIinFguRoFAYgRl2x6y/ouBr4t8BO
	 0A4yqBWyLtitz8gfB9zrpoCuOdeDpIvbfsy4WMk/wY0xWCWvrIzp9lvkf5jTASY2ksCka
	 Whtb4hngXE/KIelov/5VBHqbMCGZiLELbLyd+KoCU4dQtTqbugIacwOTi4/6Jz8xzsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798234169;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:DKIM-Signature;
	bh=S8IyGo8Khxy/KZVVvgyDt9Mxx+auR21DU/EJyjy8OnQ=;
	b=U+cejyAQQoDfs0mIH3+vu8fxwCaMBt8WMqppkK7OHzu1YmnGSomku0N/BNqhyighzzWR
	 EG9iXkQl/3pdj1twtMlrMm28X6uyoiTljtUoGbGtpDvgS58S7kxqXYFbDN/4ZKBM9nStc
	 SIBIAlSvcTbu2CJTd7ixImAhk72kmuFX4kAVO93O/TwdQKSc6bd2+kBh1uXQ65alnMUtS
	 zbzCGCMh0EB148p4NcRgUWuQEFPky8VVXwzOD6DFZTZr1/xK9ClUvSBLLm8En5HMZ2Cn1
	 /i0+3QiQ7jtxfhYarslhLvm5f8p0+QrCdqnXBcSKJrY6j+aXoz+RN/HrNRrYWu8uxYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=evt3UfpC;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41918606A31A;
	Fri, 25 Dec 2026 21:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41918606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=evt3UfpC
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 76F4E4C14F521F;
	Fri, 25 Dec 2026 22:29:06 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	Wey-Yi Guy <wey-yi.w.guy@intel.com>,
	Jouni Malinen <jouni@qca.qualcomm.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: dvm: Use software crypto for unsupported ciphers
Date: Fri, 25 Dec 2026 22:28:59 +0100
Message-ID: <20261225212900.338891-1-pmenzel@molgen.mpg.de>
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
	t=1798234146; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=S8IyGo8Khxy/KZVVvgyDt9Mxx+auR21DU/EJyjy8OnQ=; 
	b=evt3UfpCXAEEG9cPS+2yvUiUjhLge5qXAXBQxqB6d/9/m90cahKtex7/Zu/7uZlPiWixyfXq6qyd
	53BADSmPih9+wHhi7tby+fpOUWW+yRrUbIDFzf3L5gXmw1+/4b5DsDl9DunukdDnx49MpOQJTHPU6A
	qutTfdOezl/91TVvplO94rYyS01qRBcGx7KIC35f6RGYiwiDRJ04A45VcbZHa9x1QdPB+Lu+AE0JfT
	ONijXFJiKp9a2jEYjrUbNIWt1KVc7uXIiE29mcn4XlSNeP3XatvC30eryO8/R6uDhpiI9D0XHkUg0H
	sbaYSVf42dspzZKcpSvDQa8yuy70BloA==

iwl_set_dynamic_key() supports WEP, TKIP and CCMP, and returns -EINVAL for
any other cipher. iwlagn_mac_set_key() ignores all its errors and returns
0, because a key that could not be added to the device for RX can still be
used for TX, where it is part of the TX command.

That is not true for a cipher the device does not support. mac80211 takes
the 0 as "key is offloaded" and does not encrypt the frames itself, and
iwlagn_tx_cmd_build_hwcrypto() only logs "Unknown encode cipher" and leaves
the security control field of the TX command empty.

As the driver does not restrict the cipher suites, mac80211 advertises
CCMP-256, GCMP and GCMP-256. If one of them is negotiated as the pairwise
cipher, nothing in the driver or in mac80211 encrypts the data frames, so
they go out in the clear, although with the Protected Frame bit set, and
the connection does not work. The same happens with group addressed frames
in AP and IBSS mode, and with an AES-CMAC or other BIP key in AP mode
management frames lack the MIC.

Return -EOPNOTSUPP for these ciphers before anything is done with the key,
so that mac80211 uses its software implementation. WEP, TKIP and CCMP keys
are handled as before, including the case that the key cannot be added for
RX. This also avoids the error message `Unknown cipher` when a station
with management frame protection installs the group key for management
frames, which mac80211 already verified in software.

With a WiFi Link 5100 and an AP that only offers GCMP, the connection is
established, but no data gets through, and the driver logs `Unknown encode
cipher fac08`. A capture shows the plain text IP packets right after the
802.11 header, without a GCMP header. With this change, the header is there
and the connection works.

Fixes: 5a3d9882b84e ("iwlagn: rewrite HW crypto")
Fixes: 00b9cfa3ff38 ("mac80111: Add GCMP and GCMP-256 ciphers")
Fixes: 2b2ba0db1c82 ("mac80111: Add CCMP-256 cipher")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    This patch and its message were written with an LLM (claude-opus-5-6, Claude Code),
    which also found the problem in a review of the driver.
    
    Built with W=1 on x86_64. Tested on
    ThinkPad SL300 with Intel WiFi Link 5100, with GCMP as pairwise and group
    cipher and hostapd on another laptop: 0 of 8 pings are answered without the
    patch, and 8 of 8 with it. Not tested with management frame protection, in
    AP or IBSS mode, or with the other ciphers.
    The driver functions, extracted from the source and run in userspace with stubs
    for the rest of the kernel,
    return -EOPNOTSUPP for GCMP, GCMP-256, CCMP-256 and the BIP ciphers, and still
    return 0 for WEP, TKIP and CCMP, also with a full key table. Without the patch
    they return 0 for all of them.
    
    Open question: The alternative is to set wiphy->cipher_suites and not advertise
    the ciphers the device does not support. The driver does not enable management
    frame protection with the module parameter swcrypto, as the firmware interprets
    some management frames without validation. A pairwise key in software with
    management frame protection might have the same problem. The device does not
    have the key without the patch either, so this is not made worse.

 drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c b/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
index e83bf615c1617..debfac46ba40b 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/mac80211.c
@@ -609,8 +609,12 @@ static int iwlagn_mac_set_key(struct ieee80211_hw *hw, enum set_key_cmd cmd,
 	case WLAN_CIPHER_SUITE_CCMP:
 		key->flags |= IEEE80211_KEY_FLAG_GENERATE_IV;
 		break;
-	default:
+	case WLAN_CIPHER_SUITE_WEP40:
+	case WLAN_CIPHER_SUITE_WEP104:
 		break;
+	default:
+		/* not supported by the device, let mac80211 handle it */
+		return -EOPNOTSUPP;
 	}
 
 	/*

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

