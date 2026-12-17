Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490991;
	b=r45ruhqyz8CuXXigIzOyQbhwBeLJ1do1qsYCf6uXtBETIXxI7ztJDPTRGX/xBThwH6y8
	 VDFSjg9kXjwZGboeov1hABY0VX4qQSw4TkH0VtrObmkit2PUFtDeHpLPazW2RpKOZffyP
	 0ixdaeXSTCnCHXMypbxjgqfc1qs9OUW8E49SubUb0v911ZSPuFwSjH4+3HooJzuYEiixX
	 tM3lqkR/kLoTHli9IvIT2hky/iQXhzzBbMptXOax8AkTZTH7eQ3EhjGSr9yP+ksimduY4
	 Ak+5hDWB5hp+cuPbFWCaS6hsm+M1WLyTnU1dYic/5D9V1BVKV8DtDtyKyC2MB8KuJmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-ID:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate:X-purgate-ID:X-purgate-type;
	bh=yvQ5z8fUe46Of8psnpHYkvrBZPADEW0dFOIb6Od3Ye0=;
	b=xRhAbmVoAvNVFUNcCbzoVhvK83MTQfogIRKc+/dElGMR/5yRyb6nWeWQHQ0ufM2OksA2
	 YBBd6HP8lDhYx895NWJ5dOmDfZwcAL07vdtlpDwBlEFb8zFePJ0UAW0ObfLLlN6Gq4qey
	 ZO3pJn/QugD5m01orI5F/1xu8oPSg6LpvNVeX5DCB5+eqdvk3lHcNYQlw+zorgsB4ZcMu
	 k42JM3jqMUc+uydhF4jPN2n/6mlqDUhI4a1INt6xV4eUHCXVb7eXvMkA2ktrrSSDGs+6i
	 HtVfXI+OXLHjLWu18cwpjjJI4UCLRLjel6a3jVv8IRg61U6BO8XRkV5lIYWdJhdjivQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=bOIVHXLO;
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE2E606A32D;
	Thu, 17 Dec 2026 07:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE2E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=bOIVHXLO
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe5W3-0000000Dmp6-2KCR;
	Thu, 17 Dec 2026 08:03:03 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe5W2-0000000CD9U-449q;
	Thu, 17 Dec 2026 08:03:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797490982;
	bh=yvQ5z8fUe46Of8psnpHYkvrBZPADEW0dFOIb6Od3Ye0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bOIVHXLODRe5+AoXeClHfro9WDFFqaC64WzkDiz5Z49fcrRw5/rhP2YoArOHuGwxp
	 uKrg+rHZIm7fqeDEDCWRP74upPauH61agDdsq4980EgPOzc+zLf4f1N1jGF0Mhbs95
	 tQuGupCSN3FiGlPaFCNhnxJbl20jjkZ4hxLUrSuSnLvjdnUeFpMEUetMISocuxzGj3
	 PJYvIEVCWzNMtRwYEON41bnkpAh1MQB99VE0bj2ePx7vdhjnzUGcWLQMgWxT04Ue6c
	 ouRo0byxEQGumkg9rAkx/Ypzr8OhBAfKLkpCR0D/QmCKAzQJY1E3mt0JXNzpCQ9mxJ
	 3fCxEJHDgOlEg==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id 1725B24004F;
	Thu, 17 Dec 2026 08:03:02 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id 0004F240047;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id CF20B2BC3E;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Date: Thu, 17 Dec 2026 08:02:50 +0100 (CET)
Subject: [PATCH net 2/2] net: dsa: ignore the ageing time of ports outside
 of a bridge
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
Message-ID: <20261217-dsa-ageing-v1-2-d6f460b1b42f@dev.tdt.de>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490981; l=2914;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=jCdjg5zUe4/g/G4wVGGW6KlciIJWtnWtGA3XzLRt84M=;
 b=FvIFjqOf8lzfrbHL/0JkpQSdLkPWnVXPqGBJ5eX3lZGRNI59IjXcvb1ZEQv1u0au8pb16djTJ
 socWSlyzz19Dgz5nLbT3VGL6ELi09bFIl7Gvtc1Sn6H/metW7/MIMli
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate: clean
X-purgate-ID: 151534::1797490983-EACE6EF4-4D9254C0/0/0
X-purgate-type: clean

dsa_port_switchdev_unsync_attrs() deliberately leaves the ageing time
alone when a port leaves its bridge, so dp->ageing_time keeps the value
of that bridge, but dsa_switch_fastest_ageing_time() still counts it. A
port that once was in a bridge with a short ageing time thus caps the
ageing time of every bridge the switch offloads later, for as long as
that port stays out of a bridge.

Count only the ports that are in a bridge, since the stored value of
the others belongs to a bridge they have left. The ports of all bridges
keep counting, not only those of the bridge that changes: the ageing
time of a switch is one for all its bridges, and a bridge that ages fast
after a topology change must keep doing so next to one that ages slowly.

DSA still does not program the switch when a port leaves its bridge, as
the comment in dsa_port_switchdev_unsync_attrs() explains, so the stale
value drops out with the next change of the ageing time or the next time
a port joins a bridge.

Found by code inspection while looking into why a longer ageing time
did not take effect with a DSA driver for the GSWIP 3.2 switch of the
MaxLinear LGM SoCs, which is not in mainline. Reproduced on net with
dsa_loop under User-Mode Linux, after giving dsa_loop, for this test
only, a set_ageing_time() that just logs the value it gets, and with
"net: dsa: let a longer ageing time take effect" applied: lan1 was in a
bridge with an ageing time of 60 s and lan2 in one with 10 s. After lan2
had left its bridge, raising the ageing time of the first bridge to 90 s
programmed 10 s, and kept doing so until lan2 joined a bridge again.
With this patch, the raise programs 90 s.

On Linux 6.12, where this code is the same as in net, the fix was also
tested together with that patch on the GSWIP 3.2 switch: with a port
that had been in a bridge with an ageing time of 10 s and had left it,
raising the ageing time of the remaining bridge to 60 s let a learned
FDB entry age out after about 59 s. The kernel selftests were not run.

Fixes: 34a79f63bbe4 ("net: dsa: support switchdev ageing time attr")
Cc: stable@vger.kernel.org
Signed-off-by: Martin Schiller <ms@dev.tdt.de>
---
 net/dsa/switch.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/dsa/switch.c b/net/dsa/switch.c
index a670a04edb7237a2606bc1959f6f2bb324c832ab..4d2fe55eab930d6b88b9b41af49dc002781f7244 100644
--- a/net/dsa/switch.c
+++ b/net/dsa/switch.c
@@ -25,8 +25,10 @@ static unsigned int dsa_switch_fastest_ageing_time(struct dsa_switch *ds,
 {
 	struct dsa_port *dp;
 
+	/* Ports that left their bridge keep a stale ageing time */
 	dsa_switch_for_each_port(dp, ds)
-		if (dp->ageing_time && dp->ageing_time < ageing_time)
+		if (dp->bridge && dp->ageing_time &&
+		    dp->ageing_time < ageing_time)
 			ageing_time = dp->ageing_time;
 
 	return ageing_time;

-- 
2.47.3

