Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490991;
	b=zhD1fjB4bfauW0UsbVKKFV2uo4D9IGB/Z8x41v7FWpLy2TEeTO2ftfUuEvq1MIn06CC7
	 q8qKM9bvVDdktPOGwIQnGgXnDWZXg0LcBFf/w8b17OE+74tk5OyWHj8mOI322LgJekxG7
	 8BYe6Lm1qbpoL2fKSToFE55H4LRdqQ1oL7PhzgmbTZ8suEvyM9hYfToTlC1q9Z6ul8VYa
	 Zmi7IuVlOcf51jC0bduoofWoY0/KVZTZp0SXDTH/QDTpP0vz0RUVePgjzFTfh+OPV1xNE
	 VlBvmL8hPgfI5Ai2bsX0LhFhXFQmC1cQDc6UhQGrOHdY6MfTBizQGmUeZIrbHgQkDQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate-ID:X-purgate;
	bh=isMFq3IgNB6/wo3qSJyDz/rlW52G5K1aQSbmUT/E6Xw=;
	b=X5jEyKUfb8Wma3pkRis2rZzOg5hUViAY5LQCua83v7d01RlGygjj+jcCfuW9d/i3stkQ
	 CS5LcO6shdwe6nKgr5THTfz1EtUG/IggPftGXc5Z2ekbwANYiFpQ1i/w/xQQsYfe0HGQC
	 A2OLm5rTPFLk2iurQlTVSitA5dTPfca6nhHSneqA0lSKuJBFYI66HJvxjkuZd1ujOZdnE
	 KqaKVf5nOy0d7uIaLq1xGw7xYWgkPdW47tv+QpkTpKYT7T97qe0Mrg9Kdz1/dYWAkekQU
	 D4nJO7feGfkZPK/xS72HQYa7umC3sVk6UJQEqCsA6tbZ4RJWHWPKWkry/gQEvgkeDWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=XvOdwgKU;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD55606A31D;
	Thu, 17 Dec 2026 07:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD55606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=XvOdwgKU
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe5W3-0000000Dmou-0x8h;
	Thu, 17 Dec 2026 08:03:03 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe5W2-0000000ES0l-2aQT;
	Thu, 17 Dec 2026 08:03:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797490982;
	bh=isMFq3IgNB6/wo3qSJyDz/rlW52G5K1aQSbmUT/E6Xw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=XvOdwgKUkqW3LLHubw+HPk3OcKk6/985GXFN2bzgWx/7JqQHy3VsPyJclvi22hNFG
	 /+vdf7cC845uaFSJd9k1k07Ayl++FDfnvxSiRkc43+e3bLMVg7zxF1VjZkeAUuvuqv
	 VmAanuxVjK4iHNRcVMzdYIijNIOUfW3xHjZDyMwkqzhAE84RZBmipoIJ3ksV2B2oJY
	 CBHDVnqxl2AmwXnqyICNGOezim2AApRaWx5VFmBHM2jDnE0mYAZubZ4jFhFHz/DZl+
	 TwwTKzHUfFg2w76WNVw670D6XyUMivOI47UyVtkphVQpJ+HcL6Ja4aKIZRCug7JHQ9
	 B8xq18R74pXXw==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id EFFD3240046;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id D1D93240045;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id A855E2BC49;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Thu, 17 Dec 2026 08:02:49 +0100 (CET)
Subject: [PATCH net 1/2] net: dsa: let a longer ageing time take effect
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261217-dsa-ageing-v1-1-d6f460b1b42f@dev.tdt.de>
References: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>
In-Reply-To: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>
To: Andrew Lunn <andrew@lunn.ch>, Vladimir Oltean <olteanv@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Florian Fainelli <f.fainelli@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Vivien Didelot <vivien.didelot@gmail.com>
Cc: John Crispin <john@phrozen.org>, netdev@vger.kernel.org,
	stable@vger.kernel.org, Martin Schiller <ms@dev.tdt.de>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490981; l=3252;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=fSGI+eDkAPpYCDNm0PSVWvVGf5HrH6D6TYe5EMp/ArI=;
 b=jaFOAQE3d1AyFLBqTWK4oq2gj+O7bS84HuvlK0QovVt2SQSC+ULIwhktu3RXB9n0dqsCliUWS
 7R4udkKKGiaDk0nKNCcMP/gg6PLRY5u4Zj9iwJnuhqfkPeJwNcgGX18
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate-ID: 151534::1797490983-EB4E1EF4-C2FA8E83/0/0
X-purgate: clean

A switch gets the fastest ageing time of all its ports, so that a bridge
which ages fast, as after a topology change, keeps doing so next to a
bridge that ages slowly. Since commit 77b61365ecef ("net: dsa: remove the
transactional logic from ageing time notifiers"), dsa_port_ageing_time()
stores the new ageing time of the port only after the notification, so
dsa_switch_fastest_ageing_time() still sees the old one of the very port
that changes. A shorter ageing time takes effect at once, a longer one
only with the next change of the ageing time or the next time a port
joins a bridge: until then, the old, shorter value of the port wins.
With kernel STP, a bridge thus keeps the fast ageing of a topology
change in hardware after the topology change has ended.

Store the new ageing time before the notification, as before that
commit, and restore the old one when a switch refuses it.

Drivers get raised ageing times right away again. sja1105 reloads its
static config on every change of the ageing time, so it reloads again
when a topology change ends. ksz9477 refuses ageing times above 1785 s,
so a raise beyond that is now logged as an error, where the shorter time
used to stay in place silently.

Found while testing the ageing time with a DSA driver for the GSWIP 3.2
switch of the MaxLinear LGM SoCs, which is not in mainline: on Linux
6.12, where this code is the same as in net, raising the ageing time of
a bridge from 10 s to 60 s left a learned FDB entry ageing out after
about 9 s; with this patch it aged out after about 57 s (checked once
per second).

Also reproduced on net with dsa_loop under User-Mode Linux, after
giving dsa_loop, for this test only, a set_ageing_time() that just logs
the value it gets: with lan1 in a bridge with an ageing time of 10 s,
raising it to 60 s programmed 10 s, and only setting 60 s once more
programmed 60 s. With this patch, the raise programs 60 s at once. The
kernel selftests were not run.

Fixes: 77b61365ecef ("net: dsa: remove the transactional logic from ageing time notifiers")
Cc: stable@vger.kernel.org
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
 net/dsa/port.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/dsa/port.c b/net/dsa/port.c
index 1f5536c0dffc2311db24015697e0c8f5c014ac74..773deaa01083d0178189e8dd31075a5dba63d8b8 100644
--- a/net/dsa/port.c
+++ b/net/dsa/port.c
@@ -877,17 +877,22 @@ int dsa_port_ageing_time(struct dsa_port *dp, clock_t ageing_clock)
 	unsigned long ageing_jiffies = clock_t_to_jiffies(ageing_clock);
 	unsigned int ageing_time = jiffies_to_msecs(ageing_jiffies);
 	struct dsa_notifier_ageing_time_info info;
+	unsigned int old_ageing_time;
 	int err;
 
 	info.ageing_time = ageing_time;
 
+	/* dsa_switch_fastest_ageing_time() also looks at this port, so
+	 * store the new value first.
+	 */
+	old_ageing_time = dp->ageing_time;
+	dp->ageing_time = ageing_time;
+
 	err = dsa_port_notify(dp, DSA_NOTIFIER_AGEING_TIME, &info);
 	if (err)
-		return err;
+		dp->ageing_time = old_ageing_time;
 
-	dp->ageing_time = ageing_time;
-
-	return 0;
+	return err;
 }
 
 int dsa_port_mst_enable(struct dsa_port *dp, bool on,

-- 
2.47.3

