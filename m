Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795892703;
	b=BcJjkZDwB0LeNLJ8Urd+iIoi6lIEr66rsj824T2VZEgVG8RdZbRWGp1AyGNw4r0AcZuf
	 Z0SPFOx6YfpnISeR3IvwvdkE0/ZSkkoVkfAiPIAeSs5GAvmhhCLHlEd3L6NvxlUA9Jcj4
	 Z/4PPiqATA3CodrsIt3Acg/kAIOljtmwv/9mOzvvkgNviapjiVZ+M96bTdQhDBB6rUk/M
	 Ps/93n8OJArMNqu5/INt1xhk36LtHC7APkAdTy6/IOyROKpAC7Qdsngf17s64C0w9iHhu
	 xOJ4EknEYibNbgGbExQVLh4GZ+m4tFfhWom7WaivHmIpkmWgxTlH0dPVhkim+kDmKqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795892703;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=6aU8bdIkRLhN4Mk3LFsKiiQA2cnZ7XGo34MPM4h3Mx0=;
	b=VcX1ANV0ZAFafdsEoby7QwPEsGO7+FNOAcnNqfQcz0hGCw/rMHsvOw0n/QNcfR1TJ/br
	 wbnUBzwlSv+fYxcHgDf8zUtlyuxq+dVowkquIIDsfTX6/Va9iICvJPDcINnXNLJfWR9Sd
	 QcxRBH0QArLsbgX8iyUQxV6pAeTUfg0tl0NszIZiI1VTiHnL4MFujQRElI/dITMoHYPEX
	 RrDSlTuXjbqTbG/dhypmRJZ1N0TDFdZ4Q48NabEcE2Pi4U2flC6yspdkXVBBXxyKK6kg2
	 +2nOYn8Omk/t8OxDZGsJNCiSpF9WX5xOW2qRZSY4rt1lamWVy5U/onJgOiRjlukaaRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B26E606A31C;
	Sat, 28 Nov 2026 19:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B26E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xXNjF-000000004fS-1013;
	Sat, 28 Nov 2026 19:04:57 +0000
Date: Sat, 28 Nov 2026 19:04:54 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Hauke Mehrtens <hauke@hauke-m.de>, Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <f.fainelli@gmail.com>, netdev@vger.kernel.org
Cc: petzah@znik.co.uk, stable@vger.kernel.org, petzah@znik.co.uk
Subject: [PATCH net] net: dsa: lantiq_gswip: enable assisted learning on CPU
 port
Message-ID: <10fd8e9784811ecfde8b31f59b8f1c6a94184342.1795890781.git.daniel@makrotopia.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

From: Peter Zahradnik <petzah@znik.co.uk>

The switch learns no source addresses from frames sent by the CPU, so a
station behind a foreign bridge port such as a Wi-Fi interface stays
unknown to it. When that station was last seen behind a user port, for
example the uplink to another access point, the learned entry keeps
pointing there, and frames for the station arriving on that same port
are dropped until the entry ages out. A client roaming onto a local
Wi-Fi interface loses its DHCP replies this way.

Set ds->assisted_learning_on_cpu_port so that DSA installs the addresses
the bridge learns on foreign ports as static entries on the CPU port,
which replace a learned entry for the same address and FID. This relies
on commit e29bbd73ad71 ("net: dsa: lantiq_gswip: support bridge FDB
entries on the CPU port").

Fixes: 8206e0ce96b3 ("net: dsa: lantiq: Add VLAN unaware bridge offloading")
Cc: <stable@vger.kernel.org> # 6.12.x: e29bbd73ad71: net: dsa: lantiq_gswip: support bridge FDB entries on the CPU port
Link: https://github.com/openwrt/openwrt/issues/11650
Link: https://github.com/openwrt/openwrt/pull/26988
Signed-off-by: Peter Zahradnik <petzah@znik.co.uk>
[Daniel: rewrote the commit message, dropped the code comment]
Signed-off-by: Daniel Golle <daniel@makrotopia.org>
---
Tested by Peter on a BT Home Hub 5A (xRX200, GSWIP 2.1) used as a wired
access point with a VLAN-aware bridge, on OpenWrt kernels 6.18.64 and
6.12.112 with commit e29bbd73ad71 backported. Without the change a
client roaming onto the access point gets no downlink traffic and roams
away again; with it the stale uplink entry is replaced at association,
and in 4 hours per kernel 25 roams left every DHCP request answered. On
net the change is not built or tested.

Use of generated content, as Documentation/process/generated-content.rst
asks: Peter wrote the change with an LLM coding assistant, as disclosed
in the OpenWrt pull request. The analysis of the bridge and DSA FDB
paths behind it and this commit message were written with an LLM coding
assistant (Claude Code), asked whether the OpenWrt issue is still
present upstream and how to fix it without regressing other cases.

---
 drivers/net/dsa/lantiq/lantiq_gswip_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/lantiq/lantiq_gswip_common.c b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
index 861d9df4ff80b..d605b2e1c3153 100644
--- a/drivers/net/dsa/lantiq/lantiq_gswip_common.c
+++ b/drivers/net/dsa/lantiq/lantiq_gswip_common.c
@@ -745,6 +745,7 @@ static int gswip_setup(struct dsa_switch *ds)
 	}
 
 	ds->mtu_enforcement_ingress = true;
+	ds->assisted_learning_on_cpu_port = true;
 
 	return 0;
 }

base-commit: 28a371228d4eb4857cc31eeb1a0d7d01e9c3ea2f
-- 
2.56.1
