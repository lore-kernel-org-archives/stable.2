Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798776910;
	b=kL5p6FdpVRdXH/MifgvlQg3BsiuTibkkpHNBiu10IZeFDr2YL9YR3WusuGKRvi5BJvh7
	 7MwdhR2PbVDvp3emW+IBBLs5EvNln/wWKscnsTFRjSa+ievVkK4vLiPTqhpKaCFiMkl55
	 X0tq6CpvBj/is7n67cCyDFcI1xoXGUtaU7P6i2KDrNbBg4TYHs6OERSl0Cc6+kVZfjmjA
	 ugIleGmAMiMksln8BIP45MJ/y1T6rxEZboDSX7zuZ/9WWfuO5/bbY0bptw7w37LuN1kyX
	 fl2UHCVl3oEsk9BGztZoSkzoXGP/AedgDGNh9gx04uH0C5OwLlKUn/hAWYKSUPygszA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798776910;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=YeWDLlROuK3C7zQSO4xoXOcSsrfqvqFREKpZiqLutdA=;
	b=pg1mah7z9XHdkNpMX+YDZMFwaD4IG6JsGLQUE0DagCA3M6E9JXy4pkXRaH1f6RTOe6pI
	 m2RvzNER/kqtDzU2Lw+XyHyoS9ROxhjyhjGvV+0tO0dxJMgzAVP0hp4KvGD7idtQzTThz
	 LD6dFI3gJk1sPvWeOUbH+aDiYGAj8tSTSpL4ZhXYfNVMWiTp2uPrSmLBW4NMLFlaVNzT2
	 8AjzBVkCpd2eqv8LfJPIfDg/v21s5P9uGxtgPLluTs0T1xcGix/rCWiZ1NK277JJRbP7y
	 8sCNQ8d85rTwpBe9ZssyULsRdMIsD2tJRnRYKJ92przwXFS49+Qmi4tptoG8cw04n1w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6WOcj2g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9DE606A31F;
	Fri,  1 Jan 2027 04:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W6WOcj2g
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798776910;
	b=wrE1R9pLl0QqTElhAL5lteelR2mOU14o5Thz1wUETtQjOI2oyzDSrXJucLUQRg4qABPB
	 XbzVUoSEzt+tvNldcGiT1VoV+7LtLBFMS8Q5S5LcP/SWiu8h1JSf8jNWoOLmtnx8zOBXU
	 jh+/VkeG3NT2bzhhiL98ThlJnvVp2KKJJqw1rYpETLy41kOb3L8bWbXzDG3MvLDn9JflS
	 AiPBxYEnYy9sZl1ARvWKJ8cuIcjDXm1MSaE9/3PkNnwb4nTAvGc9etuJnKx0n5i+Ly8oF
	 Db1WqiEnvHcKgjXXe4Qh6VnKDv4nxJWtYUrJwt+6m52KYjQMvwDb+W8zKpdIBmidlkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798776910;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=YeWDLlROuK3C7zQSO4xoXOcSsrfqvqFREKpZiqLutdA=;
	b=yEuYjaabub+r5p+JpiCejiLSuQVmfsx0k9KueSCiZhOkaZYj9Nml+pqTAyaR5hsx0X3G
	 j9huXicvtuJSl4aJvz/SS1M3e24sArv4Jrf94dcj1yMjaCZqQ02143HIKhoGa7wOXSuzs
	 RiUZuXbe/bmV+707ByKJmQHUIvgkcYN3dqnYbPy5RTBvC0iDklS/AD5UpiP5W0ZqKDwkV
	 sfh+9Zou4FwGK57qYZAnXyHqGwFnFRYZ6rxA8kz3QuRRaM6idUj+zxWy/wrH70YPCA2Bz
	 GUMZV5/1AHPekNDQwNfqr5rtQwfHJhNui2KOhsf9Lgn9xD7I0FO+a+HBxLV0owBMZkA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 882C21F000C4;
	Fri,  1 Jan 2027 04:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798776910;
	bh=YeWDLlROuK3C7zQSO4xoXOcSsrfqvqFREKpZiqLutdA=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=W6WOcj2g6ycq5Jk6eX9Km9GnPDJ5/6uKaZ0VXE2t8m9WnxyNBb9rPSs+p84er1shw
	 We2JQE2VyHAJoxfWfxc/d31i2EUQBWtbqLOXXRYPeRZVVJuNMPxOu9oM5nSGs5NqHz
	 GSWFIbvCLcxqCiNuxqjpn67NniGVl0SkT55iHhMHnyeCaEFUsuvwYtLUFTwH3yJdAU
	 2Fkd4+TZkMsmugZLu5D0fnhfxsAIWYPLcPOHwLLQBMgFCYJFgFnQaFNXbThIRirWYG
	 9UaRAm+KUxiOwUneGEq78njHvVfx8VpgLlArIAEgzJ+pVbvCXnmuysemBC9a/k1v1h
	 ra01xkEIfCzCw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D891954FB6;
	Fri,  1 Jan 2027 04:15:08 +0000 (UTC)
From: Lewis Lakerink via B4 Relay <devnull+lewis.retsim.com@kernel.org>
Subject: [PATCH 0/3] ASoC: codecs: rt5682s: Fix the codec after the card is
 rebound
Date: Fri, 01 Jan 2027 15:14:55 +1100
Message-Id: <20270101-upstream-rt5682s-card-rebind-v1-0-795f0f015a4a@retsim.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQrCMAwA4FcZORto6/yprzI8dGnUCNaRdCKMv
 btVj9/lW8BYhQ1O3QLKLzF5lga/6YBuqVwZJTdDcOHgvPM4T1aV0wO17vbHYEhJMyqPUjJyjH2
 kbch9ImjFpHyR968fzn/bPN6Z6veEdf0Aamvom4AAAAA=
X-Change-ID: 20270101-upstream-rt5682s-card-rebind-e9949c32d4ac
To: Oder Chiou <oder_chiou@realtek.com>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Derek Fang <derek.fang@realtek.com>, linux-sound@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Lewis Lakerink <lewis@retsim.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798776907; l=3031;
 i=lewis@retsim.com; s=default; h=from:subject:message-id;
 bh=Xj1jih5cUzkdq5vr8yjkJYlXMY9onrkIwUninHcY7j4=;
 b=UgqADoAf7HGmKbLiItLLy7AcSl7J+kafzl1DTgE9IDGlqJPEGYEfsh7WsoYc8IKygWM3jxiTz
 vBLa3RTY+uCDKsORWWsQAwSe5CdxrqG5JBkQ6w5f+9lN+QWXF0bEyiN
X-Developer-Key: i=lewis@retsim.com; a=ed25519;
 pk=CexlkDNYh7/WrDMRbcGAlwteGmxj/CqQNuMsW1iGNOs=
X-Endpoint-Received: by B4 Relay for lewis@retsim.com/default with
 auth_id=2048
X-Original-From: Lewis Lakerink <lewis@retsim.com>
Reply-To: lewis@retsim.com

Hi all,

I ran into this on a Lenovo Chromebook Plus 14 (MT8196) while unloading
and loading the sound card driver. The card didn't come back, because
the codec driver registers its DAI clocks on each bind but doesn't
unregister them when the card goes away. After I unloaded the codec
driver too, reading clk_summary crashed the kernel. Patch 1 fixes both.

With that fixed the card binds again, but the codec has lost some of its
setup, since it's reset when the card goes away. On my laptop the
headphone jack was then reported as plugged in with nothing in it. Patch
2 fixes that.

Patch 3 isn't related to rebinding. It's a NULL dereference I noticed in
the calibration code while looking at the other two.

rt5668 and rt5659 had a problem like the one in patch 2, and were fixed
in November by syncing the register cache when a card binds. I tried
that first and it fixed the jack detection, but it can't restore the
volatile registers in the patch list, so I went with not resetting the
codec. I'm happy to change it if you'd rather have them all work the
same way.

To test patch 2 I unbound and bound the card, and compared the codec's
registers before and after with the cache bypassed. This is how many of
its 366 registers changed:

                                  nothing      headphones
                                  plugged in   plugged in
  patch 1                         40           47
  patch 1 and a cache sync        2            5
  all three patches               0            3

The 3 that still changed with all three patches were SAR_IL_CMD_2,
SAR_IL_CMD_4 and SAR_IL_CMD_10. They only changed by one, and the first
two also changed between two reads without rebinding the card.

There's no device tree for this laptop in mainline yet, so all of this
was on v7.4 with the cabochon/linux rauru-7.3 patches and some local
ones. The clk_summary and calibration crashes were both with the plain
v7.4 version of the codec driver. On the sound tree I've only compile
tested the series.

From reading the code, rt5682 looks like it has the problems that
patches 2 and 3 fix. I don't have one to test on, so I've left it alone.

I used an AI coding assistant to find the bugs, write the patches and
the test scripts, and draft the commit messages and this cover letter
(see Documentation/process/generated-content.rst). I've reviewed it all
myself.

Signed-off-by: Lewis Lakerink <lewis@retsim.com>
---
Lewis Lakerink (3):
      ASoC: codecs: rt5682s: Register the DAI clocks in the i2c probe
      ASoC: codecs: rt5682s: Don't reset the codec when the card goes away
      ASoC: codecs: rt5682s: Fix a NULL dereference if calibration fails

 sound/soc/codecs/rt5682s.c | 38 +++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 13 deletions(-)
---
base-commit: d496a20e49f7b4fe3c376e9364d70e107600b9a4
change-id: 20270101-upstream-rt5682s-card-rebind-e9949c32d4ac

Best regards,
--  
Lewis Lakerink <lewis@retsim.com>


