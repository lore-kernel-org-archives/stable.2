Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=141.14.17.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237638;
	b=IZrgNuDMiAPrU9Z4E4sYtggIyEr83/gfz5VPwuEqL/jfLDWb5AYJHjvjS7/QwCSW2OQ1
	 ImwPtY4LF31T/cgAlIduDLAilGUD14TEqNIo2UCgupWS4jepLK3ZUPXWgPPqDTHIurR0J
	 82vEbyrMMEeYjJyL6sO0urraAiBCcshEw9EvX0S/vldd+4en/BxTCwvvFsOIjnOisWzJE
	 JwHEH7oGTQuSkK6lmlpJBbOGONsRnIqfNVavggpEACy6VUdBwDFu6NwTzYuLU7c1CIdfV
	 8qGU75mnmhBTRnPxnaUKVzBKWQF6hNwhz8Khm7qCaA/Hemr3tZH73OiwS5pVyjb6k9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237638;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:DKIM-Signature;
	bh=DL6FL1tEQrsyBV0JLj4Ra6gUs5ew83W1iYBdX1Hk/g0=;
	b=10EglsaFayFYHJvrkPu3PMLVsbo5Hxmy73gX3Nlnf2x/t2ztiw5uS6oA7xVdL5JmQJQ8
	 xYkJE9abeZvFqrVDDBts1Wmb8syfhXO5Kl5F/pM0pxu3o2KXTnmPslnpF+71c2jQdum9S
	 opxqhYNrZzhsr62DX0SIEqA5kkkRCG5Cb6pvsI2Ac6kt0fb+pvfojnjxzNUsUTjvFT5t8
	 4qzS7FEvvT6L8W/l8Gz3H76RLcleNwpcqdfrne2MFbxdaOsL/npp3+58Mk1UHIJwYF1Mq
	 8MppoxLfkw+0nXNAeWjqJPpO7SNZqVCizsFM0w7nq4GrjjoqmaMMrF4qmwljjGhcFUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=molgen.mpg.de;
	spf=pass smtp.mailfrom=molgen.mpg.de;
	dkim=pass header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=mDZ2Hk7c;
	arc=none smtp.remote-ip=141.14.17.11
Received: from mx3.molgen.mpg.de (mx3.molgen.mpg.de [141.14.17.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B5D8606A31A;
	Fri, 25 Dec 2026 22:27:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B5D8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=molgen.mpg.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=molgen.mpg.de header.i=@molgen.mpg.de header.a=rsa-sha256 header.s=20260906 header.b=mDZ2Hk7c
Received: from abreu.localdomain (dynamic-077-011-039-177.77.11.pool.telefonica.de [77.11.39.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: pmenzel)
	by mx.molgen.mpg.de (Postfix) with ESMTPSA id 35FC14C14F521F;
	Fri, 25 Dec 2026 23:26:56 +0100 (CET)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: Miri Korenblit <miriam.rachel.korenblit@intel.com>,
	"John W. Linville" <linville@tuxdriver.com>
Cc: Paul Menzel <pmenzel@molgen.mpg.de>,
	stable@vger.kernel.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH] wifi: iwlwifi: dvm: Clear link quality pointer of removed AP station
Date: Fri, 25 Dec 2026 23:26:22 +0100
Message-ID: <20261225222624.343106-2-pmenzel@molgen.mpg.de>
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
	t=1798237616; 
	h=from:from:subject:date:message-id:mime-version:content-type:content-transfer-encoding; 
	bh=DL6FL1tEQrsyBV0JLj4Ra6gUs5ew83W1iYBdX1Hk/g0=; 
	b=mDZ2Hk7ckZzOqH0lhppSBBTJJEw+JGVFICxYDyVa7i7BJkRgH+ToPgI1NWlmRtkcHPiDvXKXLF2a
	wyVa1iJ5Oeg+hZj0fxjBY6cqE+hYs375+a3/46Fk5M4ZArRlFMZ7CC6DGF3d5fGQn4syZlj/5ht+CP
	/bgYkMGOkxqHEG0wHMh3fUEHX4CkGhl7Nxz3zXVEWTFKiLt2fu48GAsPUQZQwXA06TOqxhcE9SQr8v
	t3QACpaeg+TkskfWfgKp+ocGSVqfrEX502Or9ZEeqSDI1dNibOjCUHo7+5RTNQFNJ1GavEZJLzRoFd
	30aVXM/qEGYJn33qvFCpaF8FcOUzMixw==

After rate scaling is initialized, the lq pointer in the driver’s
station table points into the driver data of the mac80211 station. In
station mode, iwl_deactivate_station() only marks the table entry as
unused when mac80211 removes the station and frees it afterwards. The
pointer stays, and iwl_prep_station() does not reset it, when the entry
is used again for the next access point.

If an unassociated RXON is then sent before the rate scaling of the new
station is initialized, iwl_restore_stations() copies the link quality
command from the freed memory and sends it to the device. This needs a
configuration change between adding the station and the association, for
example if mac80211 changes the connection mode or the bandwidth limit
between authentication and association.

iwl_remove_station(), which was used before, clears the whole entry once
the device has removed the station.

Clear the pointer in iwl_deactivate_station(). iwl_restore_stations()
handles a station without link quality command, as this is the normal
state of a station before the association.

KASAN confirms it on a WiFi Link 5100 when connecting to the same AP
twice, the second time with disable_ht=1 in wpa_supplicant:

    BUG: KASAN: slab-use-after-free in iwl_restore_stations+0x510/0xba0 [iwldvm]
    Read of size 88 at addr ffff8880248b51be by task wpa_supplicant/1316
    Call Trace:
     __asan_memcpy+0x23/0x60
     iwl_restore_stations+0x510/0xba0 [iwldvm]
     iwlagn_commit_rxon+0x1de4/0x3fc0 [iwldvm]
     iwlagn_bss_info_changed+0x736/0x1e30 [iwldvm]
     ieee80211_vif_cfg_change_notify+0x482/0x6e0 [mac80211]
     ieee80211_assign_link_chanctx+0x8e2/0xcf0 [mac80211]
     __ieee80211_link_release_channel+0x3dc/0x7a0 [mac80211]
     _ieee80211_link_use_channel+0x536/0x980 [mac80211]
     ieee80211_prep_channel+0x11e/0x2a0 [mac80211]
     ieee80211_prep_connection+0xa28/0x17d0 [mac80211]
     ieee80211_mgd_assoc+0x341a/0x5400 [mac80211]
    Allocated by task 1278:
     __sta_info_alloc+0xb1/0x20a0 [mac80211]
     ieee80211_prep_connection+0x3be/0x17d0 [mac80211]
     ieee80211_mgd_auth+0x963/0x1700 [mac80211]
    Freed by task 1278:
     kfree+0x25f/0x6e0
     __sta_info_flush+0x46b/0x6b0 [mac80211]
     ieee80211_set_disassoc+0xd98/0x1770 [mac80211]

Tested on Lenovo ThinkPad SL300 with Intel WiFi Link 5100.

Fixes: 974205153be8 ("iwlwifi: don't delete AP station directly")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---

Notes:
    This patch and its message were written with an LLM
    (claude-opus-5-6, Claude Code), which also found the problem in a
    review of the driver. I reviewed it.
    
    Built with W=1 on x86_64. Tested on ThinkPad SL300 with
    Intel WiFi Link 5100, on a kernel with KASAN, with five connections that
    alternate between the default, disable_ht=1 and disable_ht40=1: 13 reports
    without the patch in each of two runs, none with it.
    The driver functions, extracted from the source and run in userspace with stubs
    for the rest of the kernel,
    send a link quality command with the content of the removed station if it is
    overwritten to simulate the free, and send none with the patch.

 drivers/net/wireless/intel/iwlwifi/dvm/sta.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/intel/iwlwifi/dvm/sta.c b/drivers/net/wireless/intel/iwlwifi/dvm/sta.c
index b6e3824fcda83..e4e284d577476 100644
--- a/drivers/net/wireless/intel/iwlwifi/dvm/sta.c
+++ b/drivers/net/wireless/intel/iwlwifi/dvm/sta.c
@@ -537,6 +537,8 @@ void iwl_deactivate_station(struct iwl_priv *priv, const u8 sta_id,
 
 	priv->stations[sta_id].used &= ~IWL_STA_DRIVER_ACTIVE;
 	priv->stations[sta_id].used &= ~IWL_STA_UCODE_INPROGRESS;
+	/* points into the mac80211 station, which is about to be freed */
+	priv->stations[sta_id].lq = NULL;
 
 	priv->num_stations--;
 

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.56.1

