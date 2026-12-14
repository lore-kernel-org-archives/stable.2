Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271973;
	b=DKuIL4ivdh3BXxqjvjVlutQv3OMrBs43s9iZgVViq4yI/szNkm21CYhN4UgrMdOISP4G
	 4jk0fAmjuDZ3CXawwBM0y+gTt6CnIZwJsA7lirZOLA4PeTHPvGrlLIrsTC2WuDRWxyZ8S
	 VPvCFBABsuBGWb12pANAbHOAv7ygcR/+SR/Z9aVVyxxB47K7NolSSg4DACEWKDgc6+m34
	 CIPoEJyJUvwyHPJLx5LdC4ogFOqKek+IHGjUeMGPYN7MLX+UnbuJJi0JFBzORiw0/wn+t
	 LGKUqeX+UmeydfS2Ru0vsfkLzFSMpcowXzXqONnfM+zuUTOok/JEdEfrN+tVlKvrxag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=ypxEU7q3N+llZNGEkIo2jSk1jL7jNl8304m857mCeH0=;
	b=egLg9N2iNJhcT+yqEAbHiE2ctRHTHoD5Z0GZeiBdmtO4C7OzcBvxefCwaS9d5Z1fdhoS
	 Rq94ia7W4iUFoEOPEF3aJOfLvg57vi/85/uYUe3UIObnHZVvjqVGzNlGWM0W31hRQFIlm
	 ulA0dm7hjycJIe1gV/1LmKMw4a5KZj7h5GQXhZSyYnvYAL97ypKA1gDmJmUHSVqQo/uGv
	 AZz7xbTwPSys2atODE5pYgghi8lGkBpnx/CX3EKpTpz4INKVah/pSn9xjhwH2bTI3qCEs
	 +AiX96ITAncmAz8B9KEs/6YdQbyaTu6RGiedIYLvdacC9tmgzQDUGyGiobvDvGBbqow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmo1C91z;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30381606A321
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:12:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30381606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=dmo1C91z
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-38355b03cb8so4602212eec.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:12:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797271972; x=1797876772; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ypxEU7q3N+llZNGEkIo2jSk1jL7jNl8304m857mCeH0=;
        b=dmo1C91zmITYh9JQ3CxAzJl21b9VCS15pT+PABAxrUEMITyBPjlM9zbgWJqhz60M+g
         st5aA1QrYjjr0lE0Up8IZOB+24eoJUxcBD++CQn9Kkvg2YTTCQ6WMbpt7KDRvR0d1o4d
         sJPZice4RSWqQo3kzGUPLI6J5xDkdLlvBalut8AkWzhfQIfJ36f+oKazTOmcBd7zF2nv
         Ebem2maZbnYWUhW7pz0nCjI367Z9dKh3m7vC6WGICH6BZw89VGodQU9Va4nCgc0zgXrR
         GpqsbHaLqx5BfL1UX88Ulu8hy03XPWvlKUURrSfHPydJonCHXPdkPQVSR2ja0PAtzkur
         OSQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271972; x=1797876772;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ypxEU7q3N+llZNGEkIo2jSk1jL7jNl8304m857mCeH0=;
        b=vII74JmzDgyMx+r/wr4UC9g/bndRiUuB910k2QFafKK3lOqwkTqEq1/Ttu7QX+q0AU
         DUf0vdEH6Sda2/Mw5zo/sZSZy2LsFUYjw+aMlCG7dVdwjYV6tViZPxVwVEcLgywsw6bv
         ZkZgU6U/Z9fhGjsQHFvQss+L5fmGeNVp9M+BKTq8k1FGiz2pjKzNycKflF3xJvhbZ9mN
         lU4cwByYGAlAPRURpotJ3PGvyvk2nCH3ajAc4rbrIMlETNRgmz8R8D3GmejwWM2rgz+y
         M1jTIFaGmhpKZOhrcZ/H4YfiwWk/One/CC415/KbeTWBsb6SVenxbB3Rxp91bBoDQXe3
         QMbg==
X-Forwarded-Encrypted: i=1; AL+hErG4aImvptnH9SDk+yUzk+mmjsPDUmnj+NrYaHlfbkb58IKGSdcDt5C3J78dXcctmdKA/rf1WvA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBF4AGuqB4RpG3gYwSBhctnLuBsQPpB96QlVREhNinxVhMgHCI
	tS1pQO8eJ8Q52AwpB5Xunv9cSOywYVp4eiZ31wJgh0noVtRroOyX/UTMKCJL6qQCV0j3yRhuC2T
	GMex97DZmqA==
X-Received: from dyrp13.prod.google.com ([2002:a05:693c:69cd:b0:389:ae47:750b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:6115:b0:389:aca9:1cb8
 with SMTP id 5a478bee46e88-389fc96b18emr8052978eec.28.1797271971657; Mon, 14
 Dec 2026 10:12:51 -0800 (PST)
Date: Mon, 14 Dec 2026 10:12:45 -0800
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214181245.527551-1-irogers@google.com>
Subject: [PATCH net] hinic: Fix out-of-bounds read in hinic_get_link_ksettings()
From: Ian Rogers <irogers@google.com>
To: Cai Huoqing <cai.huoqing@linux.dev>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hinic_get_link_ksettings() builds link mode bitmasks in the 8-byte `u64`
fields `settings.supported` and `settings.advertising` of `struct
cmd_link_settings`, and then passes them to linkmode_copy():

    linkmode_copy(link_ksettings->link_modes.supported,
                  (unsigned long *)&settings.supported);
    linkmode_copy(link_ksettings->link_modes.advertising,
                  (unsigned long *)&settings.advertising);

Because `__ETHTOOL_LINK_MODE_MASK_NBITS` exceeds 64 bits (currently 125
bits = 16 bytes), linkmode_copy() reads 8 bytes out of bounds past each
`u64`:
- `supported[64..124]` is populated from `settings.advertising`,
- `advertising[64..124]` is populated from `settings.speed`,
  `settings.duplex`, `settings.port`, `settings.autoneg`, and struct
  tail padding, reporting bogus high link-mode bits to userspace, and
- copying `settings.advertising` overwrites the `Autoneg` bit that
  hinic_get_link_ksettings() set earlier directly in
  `link_ksettings->link_modes.advertising`.

In addition, the `ETHTOOL_ADD_*_SPEED_LINK_MODE` macros shifted `1UL` by
link mode bits such as `ETHTOOL_LINK_MODE_100000baseKR4_Full_BIT` (36),
which overflows `unsigned long` on 32-bit architectures.

Remove the intermediate `struct cmd_link_settings` and legacy bitmask
macros and populate `link_ksettings->link_modes.{supported,advertising}`
and `link_ksettings->base.port` directly using linkmode_set_bit() and
ethtool_link_ksettings_add_link_mode(). Also fix the exposed `Autoneg`
link mode reporting so `Autoneg` is set in `supported` when
`port_cap.autoneg_cap & HINIC_AUTONEG_SUPPORTED` and in `advertising`
when `port_cap.autoneg_state == HINIC_AUTONEG_ACTIVE` (matching
hinic3_get_link_settings() and the ethtool link-mode contract).

This issue was discovered by GCC 15.2's -Warray-bounds=2 warning on an
x86_64 allyesconfig build (audited with AI assistance). Huawei HiNIC
hardware is not available, so it was reproduced and tested in QEMU
(x86_64 + KASAN/UBSAN) via a temporary KUnit harness with mocked
firmware getters calling hinic_get_link_ksettings(): before the patch,
linkmode_copy() populated bogus bits (e.g. bits 74, 77, 83) in
supported/advertising[64..124] from adjacent struct fields and clobbered
Autoneg; after the patch, bits 64..124 are all zero and Autoneg is set
in supported when autoneg_cap is supported and in advertising only when
autoneg_state is active, with zero KASAN/UBSAN errors (no kernel
selftests cover this driver path).

Fixes: 01f2b3dac8c4 ("hinic: add link_ksettings ethtool_ops support")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Gemini helped audit the warning and draft the patch.

 .../net/ethernet/huawei/hinic/hinic_ethtool.c | 112 ++++++++----------
 1 file changed, 52 insertions(+), 60 deletions(-)

diff --git a/drivers/net/ethernet/huawei/hinic/hinic_ethtool.c b/drivers/net/ethernet/huawei/hinic/hinic_ethtool.c
index f75e8563f23a..995f823309c5 100644
--- a/drivers/net/ethernet/huawei/hinic/hinic_ethtool.c
+++ b/drivers/net/ethernet/huawei/hinic/hinic_ethtool.c
@@ -39,17 +39,6 @@
 #define GET_SUPPORTED_MODE	0
 #define GET_ADVERTISED_MODE	1
 
-#define ETHTOOL_ADD_SUPPORTED_SPEED_LINK_MODE(ecmd, mode)	\
-		((ecmd)->supported |=	\
-		(1UL << hw_to_ethtool_link_mode_table[mode].link_mode_bit))
-#define ETHTOOL_ADD_ADVERTISED_SPEED_LINK_MODE(ecmd, mode)	\
-		((ecmd)->advertising |=	\
-		(1UL << hw_to_ethtool_link_mode_table[mode].link_mode_bit))
-#define ETHTOOL_ADD_SUPPORTED_LINK_MODE(ecmd, mode)	\
-				((ecmd)->supported |= SUPPORTED_##mode)
-#define ETHTOOL_ADD_ADVERTISED_LINK_MODE(ecmd, mode)	\
-				((ecmd)->advertising |= ADVERTISED_##mode)
-
 #define COALESCE_PENDING_LIMIT_UNIT	8
 #define	COALESCE_TIMER_CFG_UNIT		9
 #define COALESCE_ALL_QUEUE		0xFFFF
@@ -62,16 +51,6 @@ struct hw2ethtool_link_mode {
 	enum hinic_link_mode hw_link_mode;
 };
 
-struct cmd_link_settings {
-	u64	supported;
-	u64	advertising;
-
-	u32	speed;
-	u8	duplex;
-	u8	port;
-	u8	autoneg;
-};
-
 static u32 hw_to_ethtool_speed[LINK_SPEED_LEVELS] = {
 	SPEED_10, SPEED_100,
 	SPEED_1000, SPEED_10000,
@@ -193,61 +172,69 @@ static int hinic_get_link_mode_index(enum hinic_link_mode link_mode)
 	return i;
 }
 
-static void hinic_add_ethtool_link_mode(struct cmd_link_settings *link_settings,
+static void hinic_add_ethtool_link_mode(struct ethtool_link_ksettings *ksettings,
 					enum hinic_link_mode hw_link_mode,
 					u32 name)
 {
 	enum hinic_link_mode link_mode;
+	unsigned long *dst;
 	int idx = 0;
 
+	dst = (name == GET_SUPPORTED_MODE) ? ksettings->link_modes.supported :
+					     ksettings->link_modes.advertising;
+
 	for (link_mode = 0; link_mode < HINIC_LINK_MODE_NUMBERS; link_mode++) {
 		if (hw_link_mode & ((u32)1 << link_mode)) {
 			idx = hinic_get_link_mode_index(link_mode);
 			if (idx >= HINIC_LINK_MODE_NUMBERS)
 				continue;
 
-			if (name == GET_SUPPORTED_MODE)
-				ETHTOOL_ADD_SUPPORTED_SPEED_LINK_MODE
-					(link_settings, idx);
-			else
-				ETHTOOL_ADD_ADVERTISED_SPEED_LINK_MODE
-					(link_settings, idx);
+			linkmode_set_bit(hw_to_ethtool_link_mode_table[idx].link_mode_bit,
+					 dst);
 		}
 	}
 }
 
-static void hinic_link_port_type(struct cmd_link_settings *link_settings,
+static void hinic_link_port_type(struct ethtool_link_ksettings *link_ksettings,
 				 enum hinic_port_type port_type)
 {
 	switch (port_type) {
 	case HINIC_PORT_ELEC:
 	case HINIC_PORT_TP:
-		ETHTOOL_ADD_SUPPORTED_LINK_MODE(link_settings, TP);
-		ETHTOOL_ADD_ADVERTISED_LINK_MODE(link_settings, TP);
-		link_settings->port = PORT_TP;
+		ethtool_link_ksettings_add_link_mode(link_ksettings, supported,
+						     TP);
+		ethtool_link_ksettings_add_link_mode(link_ksettings,
+						     advertising, TP);
+		link_ksettings->base.port = PORT_TP;
 		break;
 
 	case HINIC_PORT_AOC:
 	case HINIC_PORT_FIBRE:
-		ETHTOOL_ADD_SUPPORTED_LINK_MODE(link_settings, FIBRE);
-		ETHTOOL_ADD_ADVERTISED_LINK_MODE(link_settings, FIBRE);
-		link_settings->port = PORT_FIBRE;
+		ethtool_link_ksettings_add_link_mode(link_ksettings, supported,
+						     FIBRE);
+		ethtool_link_ksettings_add_link_mode(link_ksettings,
+						     advertising, FIBRE);
+		link_ksettings->base.port = PORT_FIBRE;
 		break;
 
 	case HINIC_PORT_COPPER:
-		ETHTOOL_ADD_SUPPORTED_LINK_MODE(link_settings, FIBRE);
-		ETHTOOL_ADD_ADVERTISED_LINK_MODE(link_settings, FIBRE);
-		link_settings->port = PORT_DA;
+		ethtool_link_ksettings_add_link_mode(link_ksettings, supported,
+						     FIBRE);
+		ethtool_link_ksettings_add_link_mode(link_ksettings,
+						     advertising, FIBRE);
+		link_ksettings->base.port = PORT_DA;
 		break;
 
 	case HINIC_PORT_BACKPLANE:
-		ETHTOOL_ADD_SUPPORTED_LINK_MODE(link_settings, Backplane);
-		ETHTOOL_ADD_ADVERTISED_LINK_MODE(link_settings, Backplane);
-		link_settings->port = PORT_NONE;
+		ethtool_link_ksettings_add_link_mode(link_ksettings, supported,
+						     Backplane);
+		ethtool_link_ksettings_add_link_mode(link_ksettings,
+						     advertising, Backplane);
+		link_ksettings->base.port = PORT_NONE;
 		break;
 
 	default:
-		link_settings->port = PORT_OTHER;
+		link_ksettings->base.port = PORT_OTHER;
 		break;
 	}
 }
@@ -259,7 +246,6 @@ static int hinic_get_link_ksettings(struct net_device *netdev,
 	struct hinic_dev *nic_dev = netdev_priv(netdev);
 	struct hinic_link_mode_cmd link_mode = { 0 };
 	struct hinic_pause_config pause_info = { 0 };
-	struct cmd_link_settings settings = { 0 };
 	enum hinic_port_link_state link_state;
 	struct hinic_port_cap port_cap;
 	int err;
@@ -275,8 +261,7 @@ static int hinic_get_link_ksettings(struct net_device *netdev,
 	if (err)
 		return err;
 
-	hinic_link_port_type(&settings, port_cap.port_type);
-	link_ksettings->base.port = settings.port;
+	hinic_link_port_type(link_ksettings, port_cap.port_type);
 
 	err = hinic_port_link_state(nic_dev, &link_state);
 	if (err)
@@ -289,43 +274,50 @@ static int hinic_get_link_ksettings(struct net_device *netdev,
 			DUPLEX_FULL : DUPLEX_HALF;
 	}
 
-	if (!!(port_cap.autoneg_cap & HINIC_AUTONEG_SUPPORTED))
+	if (port_cap.autoneg_cap & HINIC_AUTONEG_SUPPORTED)
 		ethtool_link_ksettings_add_link_mode(link_ksettings,
-						     advertising, Autoneg);
+						     supported, Autoneg);
 
-	if (port_cap.autoneg_state == HINIC_AUTONEG_ACTIVE)
+	if (port_cap.autoneg_state == HINIC_AUTONEG_ACTIVE) {
 		link_ksettings->base.autoneg = AUTONEG_ENABLE;
+		ethtool_link_ksettings_add_link_mode(link_ksettings,
+						     advertising, Autoneg);
+	}
 
 	err = hinic_get_link_mode(nic_dev->hwdev, &link_mode);
 	if (err || link_mode.supported == HINIC_SUPPORTED_UNKNOWN ||
 	    link_mode.advertised == HINIC_SUPPORTED_UNKNOWN)
 		return -EIO;
 
-	hinic_add_ethtool_link_mode(&settings, link_mode.supported,
+	hinic_add_ethtool_link_mode(link_ksettings, link_mode.supported,
 				    GET_SUPPORTED_MODE);
-	hinic_add_ethtool_link_mode(&settings, link_mode.advertised,
+	hinic_add_ethtool_link_mode(link_ksettings, link_mode.advertised,
 				    GET_ADVERTISED_MODE);
 
 	if (!HINIC_IS_VF(nic_dev->hwdev->hwif)) {
 		err = hinic_get_hw_pause_info(nic_dev->hwdev, &pause_info);
 		if (err)
 			return err;
-		ETHTOOL_ADD_SUPPORTED_LINK_MODE(&settings, Pause);
+		ethtool_link_ksettings_add_link_mode(link_ksettings, supported,
+						     Pause);
 		if (pause_info.rx_pause && pause_info.tx_pause) {
-			ETHTOOL_ADD_ADVERTISED_LINK_MODE(&settings, Pause);
+			ethtool_link_ksettings_add_link_mode(link_ksettings,
+							     advertising,
+							     Pause);
 		} else if (pause_info.tx_pause) {
-			ETHTOOL_ADD_ADVERTISED_LINK_MODE(&settings, Asym_Pause);
+			ethtool_link_ksettings_add_link_mode(link_ksettings,
+							     advertising,
+							     Asym_Pause);
 		} else if (pause_info.rx_pause) {
-			ETHTOOL_ADD_ADVERTISED_LINK_MODE(&settings, Pause);
-			ETHTOOL_ADD_ADVERTISED_LINK_MODE(&settings, Asym_Pause);
+			ethtool_link_ksettings_add_link_mode(link_ksettings,
+							     advertising,
+							     Pause);
+			ethtool_link_ksettings_add_link_mode(link_ksettings,
+							     advertising,
+							     Asym_Pause);
 		}
 	}
 
-	linkmode_copy(link_ksettings->link_modes.supported,
-		      (unsigned long *)&settings.supported);
-	linkmode_copy(link_ksettings->link_modes.advertising,
-		      (unsigned long *)&settings.advertising);
-
 	return 0;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

