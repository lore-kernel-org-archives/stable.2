Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798807433;
	b=BTJXnz4KDA0QM6df5IZgp4TQ1saeBp93+yxp35IYB4yzAdsYxlVlFQomFc2BIpWIMZ0f
	 8JyjllIEa+x7HiU124yTsPvc4RvjQWQzTFlHXgm48vtSqwWD3pOtQgGlHau2ER73Nz9Yn
	 TASoPMeyLdDFCsixtmm1kk9mUQeOt2PRdeIvbIu8FrpYDwdrsOOHGna1BE10zO8+eoqIV
	 wnVCAlZvhtxrf/cKOIhDeDgSDwDKgKEPAi34rNXNZE8wxHW2D/ZK8ItLCWFC971kEg/7P
	 5qqOHdAttjlWCHwr4Jabv/9z2Sr+OxkoZS/Tx+30EV3Mqgsc7LuG2DF61mXh11m+HFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798807433;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=ertA+iIiIiv+Oa70a07nuHTHGfqdzwavpYpt8Tfafnw=;
	b=gR83j3fw0Fi73dSRWAUB2MdCtsLRz7dGeZWB9SFU5Uwo94OG4MSZj2yFNy0jKEwQFDfS
	 4Gzocokgu8jS1XilNVwwuhw1zP9qn4bD5eDSdGdJagL02Ykb0wPeTwRZoZd4AbDih6m0A
	 Rprj3EuQz8Y7VQkkLDLGbZeZOiMP6+1DVAcsuu5VB7fFl7TG0pIdbua8hGu4WkyvOkuaz
	 FLTlWZAyQH4Cr0jcos0QhO7LcaZ7fSAWU7KPUUjD1tqdEP0EO7+gbIhA/JQbBHHJS2dKc
	 0kkz+/HSClg2Va9TREDebmUOozagMnQov2FfCVsWxUopu7hvoFFgdSH4t8QE8/alcEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="G6/tP39A";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA2B606A31F;
	Fri,  1 Jan 2027 12:43:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G6/tP39A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8009F1F000D1;
	Fri,  1 Jan 2027 12:43:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798807433;
	bh=ertA+iIiIiv+Oa70a07nuHTHGfqdzwavpYpt8Tfafnw=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=G6/tP39ABZoCVE6eHa7QZxWaHIlubpRXzqjXpYYV7xKobg17bSCQhMbjHu5fZ0zrg
	 vR7XZJG+c9unvGYOTjSshbTofi8NQy+AIoFtW/12h1QZzXvP8zVn2buHjNKZdRQr1J
	 S39voA8jeaG9FUqm80IdBn9L8BCsOZFRphhmOn9twMgV8/x19I2wRZEBs3LTpxI6yz
	 3X7ZAiIrSkN+c1LKivX13wu2NJGEt8u2fo0EXW/ORUPAd+P1QT7PLg+uLkd/Bz1iOF
	 MAGADQT68KkFRJU7UzAozWV8T9hSGIzz70syge/YvU7fAItbFfRidEphax6mnBU9TS
	 8Z5vrLn2GfX+g==
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfauth.ams.internal (Postfix) with ESMTP id AD5F0198003A;
	Fri,  1 Jan 2027 07:43:50 -0500 (EST)
Received: from ams-imap-19 ([10.64.2.39])
  by ams-compute-01.internal (MEProxy); Fri, 01 Jan 2027 07:43:50 -0500
X-ME-Sender: <xms:hJ83a7OLMX4yi2_m1JusUqDTDIMNsHfSASj6yHz4umlHas2FDT0JPQ>
    <xme:hJ83awwhLh22_fqQA_oiBTMtyuiJv_SZXIZyg3PXLdTJYSULuOf1K_t7iuTUSIRTj
    XdBcq6PVajJbws2heFW_5e0Y9m_KY1_orCzGMrn9KTg2X9JDMpE8deB>
X-ME-Proxy-Cause: dmFkZTFloOWzFWsTenvkoDsxJQPuZ5f3lERYqd7mbtrVjB0V1yybFm3mUdJxHkibrf/3QQ
    VjUdM3a4+5LR5OCCKLbW4J5SF65ZyUJZ1mLvHsxBnCBmw0ohCLoUCtBd71hFLym6SgLQWn
    efLVB3F/Gys7ecgkw9z5n9f10nKfGmPBuhgCQuYlkkxbsl6IXBV2woerh6Ekgxrel9+QD8
    EdMTdNxN/5oECEMSiC8P9Ma/ohSwOKuV9ciDViI0JpO/VRyC/W5iRLgEGj3RTIKzX0xSMC
    4TLlFMDDhWH4KBviE4S3FqmJIrLeneXXXBA5RGJT1pwMAe2ZGhompdsumA0qxk+cMEPZB9
    l9fdP941PqPfrVoEWkIJmskM1MXsqUIqJydHHur/1FFwWJ5QlelnXfQInrr2PXxE91fIHK
    n28FPZvaimLFng1izBviiHLqo48ZuOMnjMlQHe4k8WuxyZ0h0FrLjShyDyALy8dExZDiva
    GmH6lUSIanrUUWxlhsOl8uWDUljkV9BprA9CGvTuxXrmj7gLM94Iyzurj68e698qewOwWI
    +SGFJ21KSBBlTqvJd05+5vmINmOyJleFjwvsLFJTHDNkCyg+ucqxMMFbDkS7aapVtrf+CS
    G3VQUBtWVuhvB0UY1e7SkFbBYWV//cqI3hgD99pd8n0aiVV4LTaavbNS1h4Q
X-ME-Proxy: <xmx:hp83a_-XUFBcsK0sgqdxiH6xxItXfmwbOceK-SbeUWfRN-o0Pr--aw>
    <xmx:hp83a-Sxpw7mWIp2YO8Qhu3YNm_qA3gl2RKNb4VD8wT9YjoUGJ4DrQ>
    <xmx:hp83awprhyTJ6DmntMX8sWqdB_y-DlIwb5k2Tvo1DNUVlIEnjzH5OA>
    <xmx:hp83a7lEmJ4Q0O7DJpR42lu_1JqyqTTilxpqyy_1-xKMZV8YucT4Mg>
    <xmx:hp83a5eon57XXxyFYTEv5gBduG4h-8EDfskArqhvjEkv72HMwn5Iz0lk>
Feedback-ID: ia3204a8f:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B90402F8005A; Fri,  1 Jan 2027 07:43:48 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 17:43:28 +0500
From: "Imre Kaloz" <kaloz@kernel.org>
To: "Arnd Bergmann" <arnd@arndb.de>,
 "Thomas Bogendoerfer" <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org,
 "Dominik Brodowski" <linux@dominikbrodowski.net>,
 "Manuel Lauss" <manuel.lauss@gmail.com>, "Linus Walleij" <linusw@kernel.org>,
 stable@vger.kernel.org, "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Message-Id: <5a349970-735f-43f9-a960-6d3ea3824265@app.fastmail.com>
In-Reply-To: <c0bfcab4-3b1b-44e2-b14a-a460f365349a@app.fastmail.com>
References: <20261231174531.31814-1-kaloz@kernel.org>
 <c0bfcab4-3b1b-44e2-b14a-a460f365349a@app.fastmail.com>
Subject: Re: [PATCH] pcmcia: db1xxx_ss: fix the Pb1100, Pb1500 and Pb1550 card detect
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi,

On Fri, Jan 1, 2027, at 17:11, Arnd Bergmann wrote:
> On Thu, Dec 31, 2026, at 18:45, Imre Kaloz wrote:
>> Commit e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
>> made the boards pass their card detect GPIO instead of its interrupt,
>> but the driver takes it as a GPIO only on BOARD_TYPE_DEFAULT. Pb1100
>> and Pb1500 are BOARD_TYPE_PB1100, so the GPIO number is requested as
>> an interrupt and GPIO 0 is read, and Pb1500's GPIO 201 became 1.
>> Pb1550 still passes interrupt numbers, so gpio_to_irq() fails and it
>> does not probe.
>>
>> Pass Pb1500 GPIO 201 and Pb1550 GPIO 0 and 1, and take the GPIO branch
>> on BOARD_TYPE_PB1100 too.
>>
>> Fixes: e34b6fcf9b09 ("pcmcia: db1xxx_ss: fix last irq_to_gpio user")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Imre Kaloz <kaloz@kernel.org>
>
> This looks correct as a hotfix, but the way the legacy GPIO number
> gets passed in an IORESOURCE_IRQ resource structure does seem truly
> awful in 2027 (not your fault).
>
> It would be great if you could follow this up with a patch
> to convert it to a device property as Dmitry did in dc26a10ef98f
> ("MIPS: alchemy: db1000: use nodes attached to GPIO chips in
> properties") and 02c76df921ae ("MIPS: Alchemy: switch to use
> software nodes for GPIOs"). 

That was the plan all along, and the series is already written. I found
this bug while working on the conversion, and wanted it fixed on its own
first, so that stable gets it too.

The conversion moves db1xxx_ss and xxs1500_ss to GPIO properties that
point to Dmitry's alchemy-gpio1 and alchemy-gpio2 nodes, so the GPIO
number in the IRQ resource is gone.

> Out of the remaining GPIOLIB_LEGACY users (alchemy, bcm47xx,
> bcm63xx, lantiq, rb532, orion5x, pxa, s3c, coldfire, geode,
> sh77xx), this one seems fairly easy to convert, but it does
> help a lot if you are able to test it along the way.

I'm holding it back for two reasons: I'm waiting for v7.5-rc1, and I'd
like to run it on as many of the platforms as possible first, as it is
only build-tested so far. A DBAu1500 is already on its way to me.
Manuel, if you still have one of the other boards, a test would be very
welcome.

The series also covers bcm63xx and rb532. After it, bcm47xx is the only
MIPS platform that still selects GPIOLIB_LEGACY, and that one is next on
my list: Dmitry already converted the buttons, so only the LEDs and the
USB power workaround are left there.

> There are a few direct legacy calls in the board files
> that I think you can just do with direct calls into the
> low-level alchemy_gpio_*() calls in order to remove the
> gpio/legacy.h inclusions:

Yes, that is how the series does it, for these and for the NAND chip
select on the Pb1550.

I'll put you on CC when I send it.


Thanks,
Imre

P.S.: Thanks for picking up the math-emu _FP_FRAC_CLZ_4 fix
