Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.198.224.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797490991;
	b=xbuotovHpRj8mNrBh5GyECinFeoxkwjKHD0GZv3CRvrLOqeD+5VP0TA43Yn44bMipUq0
	 uoKeIdMloTkaLDATE9gfKRghAoNUyKGzQbnGkLyRoC82R+bwQiqaqz7ZAbB/w5TYByeob
	 X8RDHp3xlpqmkvkrIt5AxHNfdoUO2/wV84SmOZJ/pm7i+gv6LmL597AagAzdtdMi3Yt83
	 HnEC8/dESWICbDfVBkYQdyCxWtzjAZn+shEUkO1dr3OZ7ljI0NJjQaTdG58mCEoUldjuj
	 Cco/5w6ADg6a+Fno57BBW92Az0+RnZkA3EON5IS41bUUTn6Ce5yTfyD4+Dss2VSdnfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797490991;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Received:Received:
	 Received:From:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Spam-Status:
	 X-Spam-Checker-Version:X-purgate-type:X-purgate:X-purgate-ID;
	bh=Xys2OfJuEirmggzQ1lLxThdYThpxgyBgB3yCJwXkcz8=;
	b=EzaIWhvzNMSyeA92/Ude+kdbhbgWureHYWm8Id5hsXVTl1bfZKGzA/Htnd7p6VXYkJsQ
	 Tm2g6OlNPeDliZ8rucIL5gMbmVDIhDP1Lf1resuP9fyS3M/Z5bZDZTreQCXWE8qo2hzu2
	 8M36rFga4OzEn3b8TIU59p7255k6ih0qBLijukcMbch5hHBmqCHqHAV9B/dItbvZ47xUK
	 B3ABoTxryRcYZix29VVDaY4de6A3pPKmIT6so98Y5UN7+QH/w89fiwYhg2nvC+w+VlHaH
	 rGTKw2Uofkm5YeYNXqHnV55BA9qavTZfo9wvruw8PWRuX/x/exFdCdn0KNdvWcFFh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dev.tdt.de;
	spf=pass smtp.mailfrom=dev.tdt.de;
	dkim=pass header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b="my9T/1Li";
	arc=none smtp.remote-ip=91.198.224.70
Received: from mxout70.expurgate.net (mxout70.expurgate.net [91.198.224.70])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFE0B606A32C;
	Thu, 17 Dec 2026 07:03:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFE0B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dev.tdt.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dev.tdt.de header.i=@dev.tdt.de header.a=rsa-sha256 header.s=z1-selector1 header.b=my9T/1Li
Received: from [194.37.255.9] (helo=mxout.expurgate.net)
	by relay.expurgate.net with smtp (Exim 4.100.2)
	(envelope-from <prvs=782564dcb6=ms@dev.tdt.de>)
	id 1xe5W3-0000000Dmoj-0UkF;
	Thu, 17 Dec 2026 08:03:03 +0100
Received: from [195.243.126.94] (helo=securemail.tdt.de)
	by relay.expurgate.net with esmtps (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:SECP256R1)
	(Exim 4.100.2)
	(envelope-from <ms@dev.tdt.de>)
	id 1xe5W2-0000000BOhT-1kUI;
	Thu, 17 Dec 2026 08:03:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dev.tdt.de;
	s=z1-selector1; t=1797490981;
	bh=Xys2OfJuEirmggzQ1lLxThdYThpxgyBgB3yCJwXkcz8=;
	h=From:Subject:Date:To:Cc:From;
	b=my9T/1LiQQ78cpbDquEyrVtMh7njZQ9VBsclTvSH9Tu8BmoIiAFURU4xw32vUyQfo
	 eObptRfdj/ZAnHzO6les73GEIh0mzK+9k+8v49GEEwJKg/+uodm/Z2vR2JGBJe4cn4
	 zDSTTH+Awxidr9wgpAoVpmrPrQPXeVfRu33ZrCwJEQDMYfB/JAZW4PcULqyHxkqgYS
	 ZKY9typqNMTQHW3ijMs+bPdT3hhregPig8V8i4iAqk2kM864f7RMfK2NNDL6qBct2b
	 Fhllxt0T53NT7ht6eGuEW8wI/h5rG57epSklyKw6g3ysqnFOlo2zipApo6RwNWJb2N
	 AvmIve2ioPxsA==
Received: from securemail.tdt.de (localhost [127.0.0.1])
	by securemail.tdt.de (Postfix) with ESMTP id C3D70240042;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
Received: from mail.dev.tdt.de (unknown [10.2.4.42])
	by securemail.tdt.de (Postfix) with ESMTP id AD010240040;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
Received: from [127.0.1.1] (unknown [10.2.3.19])
	by mail.dev.tdt.de (Postfix) with ESMTPSA id 845F72BC3E;
	Thu, 17 Dec 2026 08:03:01 +0100 (CET)
From: Martin Schiller <ms@dev.tdt.de>
Subject: [PATCH net 0/2] net: dsa: two fixes for the fastest ageing time
Date: Thu, 17 Dec 2026 08:02:48 +0100 (CET)
Message-ID: <20261217-dsa-ageing-v1-0-d6f460b1b42f@dev.tdt.de>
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
X-B4-Tracking: v=1; b=H4sIABiJI2sC/x3MQQqAIBBA0avIrBtIDYmuEi0GnWw2FhoRiHdPW
 r7F/xUKZ+ECi6qQ+ZEiZ+rQgwJ/UIqMErrBjMZpox2GQkiRJUX0wc6kzUQ2WOjBlXmX95+tkPi
 GrbUPXrlt82EAAAA=
X-Change-ID: 20261216-dsa-ageing-cd38a124a3d3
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797490981; l=2708;
 i=ms@dev.tdt.de; s=20260220; h=from:subject:message-id;
 bh=pKGLaMS+gwug2H/DgmqOco9tlBNPzDsEpwfVzP8efLo=;
 b=6gH5uDhTSr0aj78IHMwwWb/PFxIzM+13Z/GgZ6y+y+qh9Qpfz4SGHKTt77zJw3tWMTbnMU8cO
 t/ZfXTimYnkBTeqruzDJS/kaO1ycLpXEAlFrmCo14E6U+wLP6lTL0Tw
X-Developer-Key: i=ms@dev.tdt.de; a=ed25519;
 pk=MAojd7D5IafMnqCYSFC7hY/u/jppX58CLIEhsEsSOYE=
X-purgate-type: clean
X-purgate: clean
X-purgate-ID: 151534::1797490982-08E0DEF4-C29B5640/0/0

DSA programs the shortest ageing time of all ports of a switch, as
computed by dsa_switch_fastest_ageing_time(), because the ageing time of
most switches is one for all their bridges. Two things go wrong there:

- The port whose ageing time changes is still counted with its old
  value, since dsa_port_ageing_time() stores the new one only after the
  notification. A switch therefore lowers its ageing time at once, but
  raises it only with the next change; with kernel STP, it keeps the
  fast ageing of a topology change after the topology change has ended.

- Ports keep their ageing time when they leave their bridge, and the
  switch keeps counting them. A port that once was in a bridge with a
  short ageing time caps every later bridge for as long as that port
  stays out of a bridge.

The first showed up while testing the ageing time with a DSA driver for
the GSWIP 3.2 switch of the MaxLinear LGM SoCs, which is not in mainline
yet; the second turned up while looking into the first. Both fixes were
tested on that hardware with Linux 6.12, where this code is the same,
and both problems are reproduced on net with dsa_loop under User-Mode
Linux, which got a set_ageing_time() that logs the value it gets for
that test only; the results are in the patches. On net, both patches
also build without warnings (x86_64 allmodconfig and allyesconfig, W=1).

One limitation remains: when the port with the shortest ageing time
leaves its bridge, DSA does not program the switch again, as
dsa_port_switchdev_unsync_attrs() explains, so the switch keeps ageing
faster until the next change. With the second patch, the fastest ageing
time of the remaining bridge ports would be a sensible value to program
at that point. That changes what happens on every bridge leave, though:
sja1105, for one, reloads its static config whenever its ageing time
changes, and a switch whose last bridge port leaves needs a value as
well. So I would rather send that to net-next once these fixes are in,
unless you prefer to have it in this series.

An AI coding assistant helped with the analysis, in which the second
problem was found, and with writing the patches and the dsa_loop
reproducer; I reviewed them and ran the tests described in them.

---
Martin Schiller (2):
      net: dsa: let a longer ageing time take effect
      net: dsa: ignore the ageing time of ports outside of a bridge

 net/dsa/port.c   | 13 +++++++++----
 net/dsa/switch.c |  4 +++-
 2 files changed, 12 insertions(+), 5 deletions(-)
---
base-commit: 57f37cc793dcbf3dc40dd35493c128e2577eadd2
change-id: 20261216-dsa-ageing-cd38a124a3d3

Best regards,
-- 
Martin Schiller <ms@dev.tdt.de>

