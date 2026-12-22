Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974809;
	b=jf/5qCbo6XpjeI8bnOH6lgyUJWUTjmHZUOACSwguZfQ93P96T81LhWzWayH6DUOhe/Cb
	 bG2FgDPTQZprUNQjB0e8TmydDRkKeAGCJ8M4i7RNMxJyM2FkLlNon1mjQ/13Qus/Nkh8V
	 dJqipa7oYxw7DUKxEhq1sSpxpueiHSR8cesNXVxomLRxfYD4MehPnC9WvArXhJUmxErNX
	 i+QQUP/QSCq3/oKi+EEUs2ognT4eFaR01wQBj2SPFmmm2cpleaG8jNWUXUcPfJ12ztUJw
	 5RlIXjFiVzL0S+6jodHDs519zdj0iEAQ9AoCINDD8dTDq3/yEHEVbWPngqI+Lg59lIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
	b=RMc4k5kQWDISDw20p7IXUXCfyXJlV4qvQPyTBVl3F+Vzz4329VYq4L/Uf+Ckebp2olln
	 kgNwRPJU8PYNgyUdwVp/H9plyGjnt3CGmIAnBFiAAc4PIHFdZDOZtSbap1enFBAj+uaqh
	 0xEv8Z2ZvEUYTwWvN3VpK6nVgDYf3k/13IpGdcCdLpw6qtj+JoRRdudn74SeMAR3Ayjb+
	 pbAT6I3DGpk99kEG+i/UJz0U1s0I6lbG+85+V6oJAPZgSf5IMI1oh+dhKjqn3s99ZGZBv
	 zhH1lp7eoSpt27omxCV1FdTnaEfcJTE8NikTy/5gK7lfvfPFxlx2fFzjmeW+TjSmZdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="FxyNag+/";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A05EA606A31A
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 21:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A05EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FxyNag+/
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efc9afdbe8so804708f8f.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 13:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797974807; x=1798579607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
        b=FxyNag+/ytro/zRSdkcKpMWB3JSlWoDhsupQvNMO7QsotIM3o4pWfhDEFm+HXiwvoM
         yi8/hbZp8T5WWmz2/Zx7EJm/ifsKeftOlHJf9l/CQ/SmU6MuoI8hk93JBldLMLCKwENG
         mSQ/h1pofQw8IEJfMgftU0Ua3esTLZv30s1/Z0Gr4burRyp8ZDoUD+AgCwHWUfz6lE4p
         zY4jHleOV4ICH45n0uySI/m1mXwUyxzmurN3dXOc0p4DVRxDpPj1YDwlM0ZbdsnpBbL6
         +gx49QrOi3f3+Y588VBBtRuS0UKidkNgnkfyhApYen4qEvGKrHbySy3M5pKlEhLGR0rH
         9yVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797974807; x=1798579607;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dNC0P94aaHbI2SsYTFEGVlNfa0PYMVIzKuBpE5BudKY=;
        b=Dfo1qqI3wHIP5KVZ2h4Y3SVR8Z1Ur4UnJPMEC78F46sCtewXBtFLNdYJ6SDcJG85q8
         60oQDJ4WB9iYUZFeGEFL7jEGbAPETYcEc6whSYl2p5Wt3HNWfSOqSQp3Y/V51DdIkPR0
         pYDvt46mNnr0roLu7mDrmB/k7bXrGQeymoIFuN/hBCkwj5liOA6g6suMgBJjrBjVmqLk
         +RCFzrqF7Qih8qBYJWaOrSBMLc5qaZdoKJxwDVCmDEFZhMJrJQ6wYFYUDIAnTAob1tnl
         3+5hl2IoiB/Y2xcclVQ9+fEDZGlgyVXBbkPUgHbniAag4i9DDgP3fXRZ5Bq09Oob1dPp
         gQ5Q==
X-Forwarded-Encrypted: i=1; AL+hErF7PFm2a6DJzeHkbmu38AzetWtBNu+MWJ55gV1czMoqBPgnsO5uLsrgnQ3bGExDgvel5l0jni8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFR/ewtTL+oZalYDAVX1LQ/3fcxNoK4/g8TJ2t+UNyhZMa4KuH
	yXnBp7qOckWheD0lsU252o0SRrzhl2KpZ+9tJEAeYhhzsn6IGLwAPJEND3gdH4Vx
X-Gm-Gg: AZFdTZff58+TRVbJ0k86lwfObO/dQn6xOnE9ae6kZLStXveVCIJsnpYW+PRGMvDoY8z
	mXK/cxxRXFDealPkodVxLKnuqhWszDWFVuGXAHZdI9RU/1B0FsKVglYs+/GZDu4JrtIXYI4Codi
	qydQlpX+5dGWaJY+o2jBoobzuXvBtiMTjaz6Xx+BFzDzB+x3rzi6pusk4qMDfi940OfF7/0NLLs
	OG7ZsUGYAE9AaDi7MLzckcemDwldiIjsqiVi6VFBMMm5P6W3vDRFyJikoBHFh9vBr9zpO2xPXpS
	zfFEOmuDjut3pE2ZhV4e7M7mILZD9TLvL1NfN8QkS7rEKvwtVEF+F6cyAJWFhDkA/gmO9Li8OQT
	pr+PkxRTALoOwgV27VflV/oWtGYQ/w5YAvpo9W3ucl51enlJ7kNVVDjfe6IkDGiXYBoAXdy0DCk
	q2551rIFoxcQeTagZPDOiSm5p3HCGVBwRkZew6Hd95Q9xP+yt7Do4FIGtA/VeOTtN1wkOcf0QhY
	/Ow/BMsC/BF6B99GDIbx8PoK1EoFVruN8ZzoLtbf8dg/Wpyco2z6MY291RGZyWY+QaedGKFaE8O
	E3Szy0vMSk6OsKRCUfc84GNVH0ycgfq+1/uafTu6j2QUlU5j3UHvG6e7VbMsqIrBN4+I+Km5y/8
	qsIHbvxdkXxj2Dgb6ao3icL2c9cakSquy1dq8tR1CktxW3DWMe/ikriLUoPn4U357TPpv9mnWzy
	VsHgps9I9ADFheEY0VvQw7du64pMAYf56zP52RWSQ2TInYozD9zEjDSSiz04rl7j/oOe9E2iYkK
	nI=
X-Received: by 2002:a05:6000:2485:b0:4e9:36a7:f96a with SMTP id ffacd0b85a97d-4effb7712f8mr6684142f8f.4.1797974806800;
        Tue, 22 Dec 2026 13:26:46 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-6db8-f33c-adf2-fedb.ipv6.o2.cz. [2a00:1028:8388:a84e:6db8:f33c:adf2:fedb])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef56b43259sm25008278f8f.30.2026.12.22.13.26.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 13:26:46 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH ath-next] wifi: ath6kl: report AP clients in get_station
Date: Tue, 22 Dec 2026 22:26:45 +0100
Message-ID: <20261222212645.3295-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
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

ath6kl_get_station() only knows the BSSID of a station interface. For a
client of an AP it returns -ENOENT.

hostapd asks the driver about a client when its inactivity timer runs
out, after 300 seconds by default. It runs that timer unless the firmware
has the INACTIVITY_TIMEOUT capability. hostapd 2.12 takes -ENOENT for a
lost station and disconnects the client, even a busy one.

Report a client of a running AP as known, without statistics. No inactive
time is given, because hostapd would use it to poll an idle client.
Without probe_client that is a null data frame, which cfg80211 rejects,
and the client would be dropped.

A client that leaves is still removed by the disconnect event of the
firmware. One that vanishes without a word is now only removed when the
firmware reports it.

ath6kl_find_sta() takes a const address now, as get_station passes one.

Fixes: 6a7c9badab15 ("ath6kl: Add functionality for starting AP mode")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
---
Tested on an AR6006 over USB with OpenWrt 25.12.6 (backports 6.18.55),
together with the AR6006 series that I sent earlier. A busy client was
disconnected at the limit before and stayed connected past it with this
patch.

This does not depend on the series below. They touch neighbouring lines in
core.h, so whichever lands second needs git am -3:
https://lore.kernel.org/r/20261222184941.63865-1-pepe.schlehofer@gmail.com

 drivers/net/wireless/ath/ath6kl/cfg80211.c | 15 +++++++++++++++
 drivers/net/wireless/ath/ath6kl/core.h     |  2 +-
 drivers/net/wireless/ath/ath6kl/main.c     |  2 +-
 3 files changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath6kl/cfg80211.c b/drivers/net/wireless/ath/ath6kl/cfg80211.c
index c91560d55..f45ef79a2 100644
--- a/drivers/net/wireless/ath/ath6kl/cfg80211.c
+++ b/drivers/net/wireless/ath/ath6kl/cfg80211.c
@@ -1795,6 +1795,21 @@ static int ath6kl_get_station(struct wiphy *wiphy, struct wireless_dev *wdev,
 	int ret;
 	u8 mcs;
 
+	/*
+	 * The statistics of an AP client are not read here. Report a client
+	 * of a running AP without them, so user space does not take it for
+	 * a station that the driver has lost. No inactive time is given,
+	 * because user space has no way to poll a client of this driver
+	 * once that time is up. The station table belongs to the device,
+	 * as everywhere else in the driver.
+	 */
+	if (vif->nw_type == AP_NETWORK) {
+		if (!test_bit(CONNECTED, &vif->flags))
+			return -ENOENT;
+
+		return ath6kl_find_sta(vif, mac) ? 0 : -ENOENT;
+	}
+
 	if (memcmp(mac, vif->bssid, ETH_ALEN) != 0)
 		return -ENOENT;
 
diff --git a/drivers/net/wireless/ath/ath6kl/core.h b/drivers/net/wireless/ath/ath6kl/core.h
index a0b236eee..545cc74b4 100644
--- a/drivers/net/wireless/ath/ath6kl/core.h
+++ b/drivers/net/wireless/ath/ath6kl/core.h
@@ -929,7 +929,7 @@ struct htc_packet *ath6kl_alloc_amsdu_rxbuf(struct htc_target *target,
 void aggr_module_destroy(struct aggr_info *aggr_info);
 void aggr_reset_state(struct aggr_info_conn *aggr_conn);
 
-struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, u8 *node_addr);
+struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, const u8 *node_addr);
 struct ath6kl_sta *ath6kl_find_sta_by_aid(struct ath6kl *ar, u8 aid);
 
 void ath6kl_ready_event(void *devt, u8 *datap, u32 sw_ver, u32 abi_ver,
diff --git a/drivers/net/wireless/ath/ath6kl/main.c b/drivers/net/wireless/ath/ath6kl/main.c
index 9c023d7ce..21d4229dd 100644
--- a/drivers/net/wireless/ath/ath6kl/main.c
+++ b/drivers/net/wireless/ath/ath6kl/main.c
@@ -23,7 +23,7 @@
 #include "target.h"
 #include "debug.h"
 
-struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, u8 *node_addr)
+struct ath6kl_sta *ath6kl_find_sta(struct ath6kl_vif *vif, const u8 *node_addr)
 {
 	struct ath6kl *ar = vif->ar;
 	struct ath6kl_sta *conn = NULL;

base-commit: 3b39391ba07d70fe9ad7143d6fd42ccc40e95325
-- 
2.54.0 (Apple Git-157)

