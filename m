Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543844;
	b=YHQljla4OBkV2vqN1AogPF1+AsGazoeMIQk2vxoL33WW4o4ZCPs/Zc3/i9ia9WMn4NJr
	 qJyiSP6T5UkUuohwDuRZxbtNu/T1c9cC5DK9blgdwapveFFG2Lc9qvnalBJzDgx3CdyXp
	 c+7dMYhqwW+mOQZdOR327bO/O2LMrpAF2kEkG1FT7BRybj01nsiuxCQ4+rNl0JSZp/4FY
	 i9Uvh3wQIg8AcCjpYc6DVsQOZhfqIi0rBBGth9fC97+D3+2MDCsqHcfyB8KTQsTiQYmOA
	 qfZ7lcJquTaf8xNl8qf1QXfPRDFoHpQGXDsfUi+Vo71H300ggTDxMR4jgyEnl+eQcCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-ME-Sender:
	 X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Date:
	 From:To:cc:Subject:In-Reply-To:Message-ID:References:MIME-Version:
	 Content-Type;
	bh=ibCli3IYb7y4tTYkWrCdQYNRj46GWD4g0eLciIQbd18=;
	b=elaOnT5wCKHoijkNT+1aoQSxSHHEoEFUzz3yl5Rl21GEyytiHEVviXjodgEH0+Dw3rf7
	 9oR9MGWX6h376SiWghQl61G3IfAr147668aHagSiucBnkuGIadmjiUmP+uMRwiSIeS7jf
	 B/MN48w6BwGESKvUk7sRoRANR3E7omjA0Jg1nexHVML1OvxR0z6Splo2zMzy31efxhis/
	 BrxsAMGpb03b9QX2LX3CGAwB83tH4VfqW6N9s9LvLVLP6y4WvIjA2hkMOxy0rKjDGlcN/
	 6hzCGrVNduOiPloA8jhmR1uCqheRQF7g1Cw5DitZ98dnqeXO4rfQ+QXOwQWLASRKoHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=none smtp.mailfrom=linux-m68k.org;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0JdaB1Ed;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5E9606A31D;
	Thu, 17 Dec 2026 21:44:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB5E9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0JdaB1Ed
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 18EBD7A00E4;
	Thu, 17 Dec 2026 16:44:03 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 17 Dec 2026 16:44:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797543842; x=1797630242; bh=ibCli3IYb7y4tTYkWrCdQYNRj46GWD4g0eL
	ciIQbd18=; b=0JdaB1EdAAAwBPLX8pg1/vDbUsAIzfBWsGL/RXsjQArnY6B/V5p
	/o5VosEdfOiwdN8Cuht+8MjDbM8/JY6DrUGXlIIiuOhwg6SLt29F//p2ekIAd17m
	03SfHfBBEUvx3Pzwq/xy7Cq2VA4A6S5LWntj+mScHGo0m5ednKNZoE6vQTYiqn3J
	l5Urok+vsjov8yupsJh6IfbPpoj4doCMZXFLbU+0N5VaKGYm+7GuCAVNr1V8vto9
	mk3zjhEgr96ooWEqYa7JdNaDuyo7Hx0/dMkTIFRQc0YxWPYZVMBHw1zKukcxAktj
	PnqdhqTxcnWjeEXIbh4TezZpuDXf2ljkTWQ==
X-ME-Sender: <xms:olcka_tWPyHdeolgAouHZpnzXyTM-Gj2qYeBu2HT6xxIbxqCPZjKOg>
    <xme:olcka7apsXji06ozXxC2US97ll01y7Sy762mziwPmD4gaDfFjyiGzDb0TdocYSIkO
    KhPydI6BurMPjYUJhxRTbRJx2cQmtzcGqQqErm8cuj58SkoD3CUpMMo>
X-ME-Received: <xmr:olckaxw971cPJtTfQIvHiKAr-EKiS8jT60ZLG26n3GO3W4cdlk_ypw-XJHlKhrCUKgK5b9GdxLnLZgqgPRxNzQmwI9JMxpCNCjY>
X-ME-Proxy-Cause: dmFkZTGBBOwtkmuwQf4BMAO0UhdxnffcE18yMt8kyQYO3x303GTx/4db0hjWH4P6ge+V2Y
    d2xH+plQea/CGoZQlQbpQsSY9PC5X6cWSyt2Df8Bor4QKSxqzBVGzNSX3q8aXvKlOS/8zy
    toaaZTkDSOb0bV66aIzwIs2FbU5cXTpf0+Zu/+k8UQJj4yTjfW56v9bHvKjCCsALKHmfJo
    wgtFYA7MOR1Re0mVukRX4Je/fT3Dy+wPnfhn732yHq5aAG5nc5XOsKk+lsCuyD+q8lTCXg
    EVu7vlBlJIugPQ2nGtdgNe3J9SemrwbJdux8kg62q4F28/2BLETUS6aXj4/qx0uRuWbXiA
    PhCQHsb2N7hr0nKMA8agXj8NuljTgUAW8uHVE0wWnQJFHIeVBHPFZ/5OrmVEZtdfJoppNn
    STzcZmw+d2RHCgfkemkgfuOP3YCXCFj6jdpFULr6pyqMM+I5MPdX2gmHpD9U4utqkewW/m
    A2LImJVlL/vFC9Pu6R6xi6E+SJmaHQUy/WHP/ijd4qZkoyRHinMtnuDuHU8fUYJMUoHBQ+
    +eTmW4Ep44lA6LtMAVbAZbo58PhA9poJCEyRG+UnmM/y9CX30eoL2dtKWSjAXY4kC4tJ+j
    spTy8NlSjQu8x7xeHeVTuneInHxv/IyLHTlvtN4LPD8bm5KUR6qMtBsE4eVQ
X-ME-Proxy: <xmx:olckazgxYv4FemWRgGjZ2_EDYNwugTvxDh9aDEybhQBhM8aJQ4JU9A>
    <xmx:olcka9kg62L1c4pV6ADJyak_WAMr-Uiw8oP7_4EtgmczB0Bdkqf-jA>
    <xmx:olcka5hgW2LyGh2P2asjExKu1k46rEK6bUkqI1lQlYLrdC07FRB4_w>
    <xmx:olckax2FhR0fpokR40wWKIFiNFjBCx7tlkpdlROHwDr2KLaw1RGOiQ>
    <xmx:olcka4zpNIg0L6R1_WoUld0uXiAaMcejgRMbZnms_tjz9da0WiLI33zj>
Feedback-ID: i58a146ae:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 16:43:59 -0500 (EST)
Date: Fri, 18 Dec 2026 08:43:55 +1100 (AEDT)
From: Finn Thain <fthain@linux-m68k.org>
To: "Steffen A. Mork" <linux-dev@morknet.de>, Daniel Palmer <daniel@0x0f.com>
cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org, 
    linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
In-Reply-To: <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
Message-ID: <d715c034-ac23-7b23-694b-02122c3196e1@linux-m68k.org>
References: <20261217122518.1587192-1-linux-dev@morknet.de> <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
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


On Thu, 17 Dec 2026, Daniel Palmer wrote:

> On Thu, 17 Dec 2026 at 21:25, Steffen A. Mork <linux-dev@morknet.de> wrote:
> >
> > On Debian/Sid, systemd is the preferred init system.
> 
> Not strictly about the patch but is that usable? I gave up on debian
> on these older machines because even just running apt update was
> painful.
> My amigas, sparc stations etc are all on buildroot.
> 

Also, the defconfigs are not there to support any particular preference. 
User preferences change over time, and tend to conflict, so such patches 
would amount to churn.

I'm having a hard time understanding why people who eschew Debian's actual 
kernel binaries would want to build their own using some sort of Debian 
"preferred" .config... seems contrived and unrealistic to me.

The patch description doesn't mention the effect upon existing uses of 
defconfigs. Nor does it explain why systemd users shouldn't have to enable 
what they require, whereas others should have to disable what they don't 
want (e.g. because it is "consuming too many resources").

So the patch description doesn't meet the basic requirements discussed in 
Documention/process/. Also, why was the stable mailing list Cc'd on this? 
Where is the regression?
