Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440472;
	b=qSk99rLsxJeVA8mX0YmL4e+wLv0UcF6P0MT1k5LiyLjD7qq8+O4Akzg1Tqb4WTXehDrC
	 1tKBBxjmRnh0df4BRHQ+M77s5Vyqhco0lO47yvBppJNKYu0Wwa2NaKaS5TUs/F7qmFc3o
	 qu0Cl3Vw+rwd693tbxIk2kFqjJ5w/PD2w4jscGrZUwhswCQ5KM6u/QSMNyXsC6vmkGwR/
	 O3REUUI8I77jy0zPbNjt7psjSZGOHZyw3ECm1l4xihhOCvZexJ94RkDdpfBcknsOEkjgB
	 l0YwOCJReOvQHVNvEz+tqOH8h6pr6MQiBVxhShLY3yypDrTehepB1TKWjUFPULAXSPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440472;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Virus-Scanned:
	 X-Spam-Flag:X-Spam-Score:X-Spam-Level:X-Spam-Status:Received:Received:
	 Received-SPF:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-PPP-Message-ID:X-Rspamd-Queue-Id:
	 X-Rspamd-Server:X-Rspamd-Action:X-NC-CID;
	bh=6qCunmTOVqjGMi9CbPGgM/8H5KIIRYvPGb1aYBcofrc=;
	b=kr+eVkaPe7Br8RVVu6AskOCQm85RF6EPmy0CYDl3whTwcrDGVwVNu0L6nge2x6TuFhV+
	 +E04XEWsSVLNb5/BAeWTy85DXANWpzhmBuCswwuqydGCMRNuYEARfwa6KYuNpnoJXV0mK
	 s0wM93cPKVPizQzXC4984mUtomPWUC+EeWgpq06zeMHpLdMjF+Ne09G0W9XsDSznIe7Ab
	 DC/V60qey++IikSto85FoAGsrrOUy2DjBYKnS+Kypqnes4MNXmqRx2E8idA1LeslfYvx7
	 BOTby7mnUSWwy4yi1xxfRv4b86MXp9GMVpgn4GpFjUbY6KdIbCLP2V3lc+8AvY8pzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=leemhuis.info;
	spf=pass smtp.mailfrom=leemhuis.info;
	dkim=pass header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=HPTY0Fw6;
	arc=none smtp.remote-ip=188.68.63.174
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 982B3606A31F;
	Mon, 28 Dec 2026 06:47:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 982B3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=leemhuis.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=leemhuis.info header.i=@leemhuis.info header.a=rsa-sha256 header.s=key2 header.b=HPTY0Fw6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=leemhuis.info;
	s=key2; t=1798438891;
	bh=rCYw+32VduZ2GdgyGPu6JI1bT2/pePob/4O0n1DcP2M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=HPTY0Fw67IKjTmXsBftyQrMKiTMjn5kEYI/+cclfAiOpj5aZriY7JRfKvhypTPeA2
	 /HdXrSPQVnFhEKNNKiu/two3pBND4qtGvZ6q9ftKkBVn6YRuo2uLNUrG87HS4PphYP
	 jL+FkdA/vOnCSB0TUlEQMvZoHf/Unzxt9L2UD62ifMuvAgkratxpS0S7P4ymzbIBi7
	 5v/yz0YaKbv+0QCcl3AJwEOwzopbJ0dZru/9bFRha0Cbf5vgJGytxpbQUhgFebu4LB
	 rgQ/4vgckTv0NJHaX5BTei3xJXgey+ct4ZPwsIvIhrVCRkpKqBSuCum1aMpl8QeD1Z
	 kXqlC+JsetAlQ==
Received: from mors-relay8204.netcup.net (localhost [127.0.0.1])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jyR7H5mklz92fZ;
	Mon, 28 Dec 2026 06:21:31 +0000 (UTC)
Received: from policy01-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay8204.netcup.net (Postfix) with ESMTPS id 4jxqWP2rY8zCbKK;
	Sun, 27 Dec 2026 06:36:49 +0000 (UTC)
X-Virus-Scanned: Debian amavis at policy01-mors.netcup.net
X-Spam-Flag: NO
X-Spam-Score: -2.901
X-Spam-Level: 
Received: from mxe9fb.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy01-mors.netcup.net (Postfix) with ESMTPS id 4jxqWM5MFSz8t7v;
	Sun, 27 Dec 2026 07:36:47 +0100 (CET)
Received: from [IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f] (unknown [IPv6:2a02:8108:8984:1d00:a0cf:1912:4be:477f])
	by mxe9fb.netcup.net (Postfix) with ESMTPSA id E3A165F792;
	Sun, 27 Dec 2026 07:36:41 +0100 (CET)
Authentication-Results: mxe9fb;
        spf=pass (sender IP is 2a02:8108:8984:1d00:a0cf:1912:4be:477f) smtp.mailfrom=regressions@leemhuis.info smtp.helo=[IPV6:2a02:8108:8984:1d00:a0cf:1912:4be:477f]
Received-SPF: pass (mxe9fb: connection is authenticated)
Message-ID: <7ece0d9e-c442-4d30-9993-133c3c4793df@leemhuis.info>
Date: Sun, 27 Dec 2026 07:36:41 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] arm64: dts: broadcom: bcm2712-d-rpi-5-b: add
 compatible
To: =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 Gregor Herburger <gregor.herburger@linutronix.de>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Florian Fainelli <florian.fainelli@broadcom.com>,
 Broadcom internal kernel review list
 <bcm-kernel-feedback-list@broadcom.com>, Ray Jui <rjui@broadcom.com>,
 Scott Branden <sbranden@broadcom.com>, Eric Anholt <eric@anholt.net>,
 Stefan Wahren <wahrenst@gmx.net>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>, devicetree@vger.kernel.org,
 linux-rpi-kernel@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org,
 regressions@lists.linux.dev
References: 
 <20260810-bcm2712-d-stepping-compatible-v4-0-73f74479539c@linutronix.de>
 <20260810-bcm2712-d-stepping-compatible-v4-2-73f74479539c@linutronix.de>
 <ay5oircIf0RCLGqV@monoceros>
From: Thorsten Leemhuis <regressions@leemhuis.info>
Content-Language: de-DE, en-US
In-Reply-To: <ay5oircIf0RCLGqV@monoceros>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: 
 <179835340274.1798130.18018658172079055531@mxe9fb.netcup.net>
X-Rspamd-Queue-Id: E3A165F792
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: lQSRTacoSGK73AulJgDjeJur480YDH7R1U5mgu+U7bsae74S7xs=

On 25.12.26 14:06, Uwe Kleine-König wrote:
> On Mon, Aug 10, 2026 at 01:46:34PM +0200, Gregor Herburger wrote:
>> The bcm2712 found on the Raspberry Pi 5 is available in the d Stepping
>> and in a c Stepping. There are two separate dts files. The
>> bcm2712-rpi-5-b.dts for the c Stepping and the bcm2712-d-rpi-5-b.dts for
>> the d Stepping. The d stepping does not set its own compatible/model
>> string but uses "raspberrypi,5-model-b" through its include.
>> [...]
>
> This patch became v7.4-rc1~162^2~19^2~7 = ef76568f5191 ("arm64: dts:
> broadcom: bcm2712-d-rpi-5-b: add compatible"). It was also backported to
> 7.3.x (as v7.3.6~2456 = e5038c8f5007 ("arm64: dts: broadcom:
> bcm2712-d-rpi-5-b: add compatible"))
>
> With the new compatible string my rpi5 fails to boot, the bootrom emits:
> [...]
>
> #regzbot introduced: ef76568f5191
> 
> (Not sure if I'm supposed to also tell regzbot about e5038c8f5007??)
Thx for the report. FWIW, to answer the implicit question: No need to.
Don't have numbers to back this up, but backports from what I see almost
always cause the same problems as the original change does in mainline
(obviously the other way around that's not always the case). The idea is
to make regzbot show that in the UI by default -- and maybe(!) add a
flag for the rare cases where that's not the case.

Ciao, Thorsten


