Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512674;
	b=qTAghnQHDLYQxFnT3fszlWx+BsJkn+ApHbRuCokovHisB/a4zuXpLRBm/YBR8fV2ENSB
	 +z+svKoWKbwJko/fa+4VpdkZ06lGPoQubSKNFMxU83TdbPBwLKNH7crmTgoEQ8kBdB+XK
	 biqvmnfcoFYNKZueYpGw7L9nr6xrGbQRCufkM0wtDoa/gxMxvbeKQJdxhso3xHvBms5vb
	 jRwUKFh+k7deS7Ps9HheUnNKPFCRl27FXLeNDgRXk2chytdMEZdjdaKF3nC+fqPUlDYMR
	 YxSmpH2YFOfrhSsBSkYCMNRGOfbsGIqguPfzr7mHPA/A+L2S6t2VsoJTpuFZ1wba1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512674;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:Autocrypt:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version:X-Virus-Scanned:X-Virus-Status:
	 X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=1aKv4bDpbeZgMbzWWKbGxbWskmeXKG3kC48kxQBRR/I=;
	b=2m3m1jPQPQPMxdPMu4/Q+uHwBHdyKDVWJjZT+9V/HQJxNXEK7W3MKjib0XeEFZmREjIl
	 5sqkn1IkYG13YJg3bjjeddyR4dMdfjt42uRCng3yImlVZvbCR03b82GmuYwMliu94wiQt
	 St9QjREkOumGV6WDLqjMh9dHgDIXzn1SWt65bUwRP0DLYRVg1hrOgDD2dSjL+fsGg7/wv
	 2acs9V9yzyjxHssU53Uffz5xnrrWSWt4VUeY66Y5i3/2aSxm4EDilbzzyWleIUwBoFj/r
	 eHnPwfHzf0oSfufqGK6+qZFXUZY3A7pMgZywWsoPveHs3GaHkwi9O6mPg/wMutE0NWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=morknet.de;
	spf=pass smtp.mailfrom=morknet.de;
	dkim=pass header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=ibkdwctO;
	arc=none smtp.remote-ip=212.227.17.24
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C80D606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 13:04:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C80D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=morknet.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=morknet.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=morknet.de header.i=linux-dev@morknet.de header.a=rsa-sha256 header.s=s1-ionos header.b=ibkdwctO
DKIM2-Signature:  i=1; m=1; t=1797512671;
 mf=PGxpbnV4LWRldkBtb3JrbmV0LmRlPg==;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=morknet.de;
 s=s1-ionos:rsa-sha256:PGuw1OenFrVpU1HCoKsWFWl9AEax
   wO0aScOEdCvThvuhjpQZ/LM/sZJtgUR11yJlp5N0U85XBgokFASyDN+vq2Wu/51B4hOvO2mtweW
   sv1daKh5S50aSLwR/NJ4F1BrXTAm+vgo5HUhKoS5Vo4bdyOOvj4ug2EGnsFPnLAnAm2IhnU31Pq
   t6uDj3Xh4le+aBahD1Z4vU9CuyNEQ5Ifi+pPUxIPGDmp7mxPz73ocYJH/RSyAC9J1aRUc8xzvKG
   GNah7r0G89llWYs7V5hvCE/pvV5W5vMvNnGJa++etmK1zs3y9vZn7cAhALGHFc3cxxMtUbeueJj
   izccbKoVfq4l7g==;
Message-Instance:  m=1;
 h=sha256:
   NU7+L4NZzWIaj4wZKJ+TlWvxdA/7UgMaA/3e4x3GGaM=:
   1aKv4bDpbeZgMbzWWKbGxbWskmeXKG3kC48kxQBRR/I=,
  sha512:
   /51Pm3nxWQMyR3YQiPb9kxV/S0LyQmb8Fb0BP3QxVbIV8Ev1RMEjaAx3dlks9/miDZ/4FRUbQM+BmpBK4lTsDA==:
   YroRy9ZwKLNxmGNNpTpJ7yrrFmH0fDNenPB2+s44SY2Uyrjnh9uhqYuEBTfN4Xk3eHZtNEcD5xpp5/H3zc+MjQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=morknet.de;
	s=s1-ionos; t=1797512657; x=1798117457; i=linux-dev@morknet.de;
	bh=1aKv4bDpbeZgMbzWWKbGxbWskmeXKG3kC48kxQBRR/I=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ibkdwctOeI9mFesKJa4L5YOuQPyskHu9OU/moxrXgh5HZ5UQCzrXBmh6xCuE6mM2
	 Lgo82iHWJGNw3eETBfRWsOodh2IAtvnp01ioxHlrMIcXgZsn87ltpGmwAH5HAi0Fr
	 biTA4d8ry5vmKn8XanjDKFyIQRQYXeG1TuxqX6qsjisUXuO7yWkXS0r6wE8SGuFC9
	 2dcpEr7qHFeaNEGdzXDpgLL0iBAaksTliyDBJuyFGOQ2KZTcyOhFCJijPUwcBU+4M
	 9OfikNA8nHa4D0laLW2LloMJZLT5OYwGQ1jj1MuQ58taTsWzUi1xkthElJsLFT7SW
	 HupXWKa5TQY3d0+cOg==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue108
 [212.227.15.183]) with ESMTPSA (Nemesis) id 1MGQf5-1xco7I2V7V-00EXWq; Thu, 17
 Dec 2026 14:04:17 +0100
Received: from sagittarius.morknet.de (sagittarius.morknet.de [192.168.19.11])
	by mail.morknet.de (8.18.1/8.18.1) with ESMTPS id 6BHD4GGi310963
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 17 Dec 2026 14:04:16 +0100
Received: from [127.0.0.1] (localhost [127.0.0.1])
	by sagittarius.morknet.de (8.18.1/8.18.1) with ESMTPS id 6BHD4G6e1633683
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NO);
	Thu, 17 Dec 2026 14:04:16 +0100
Message-ID: <887d029a-64e0-4b97-8a64-b3b6dabfe5d6@morknet.de>
Date: Thu, 17 Dec 2026 14:04:15 +0100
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
Subject: Re: [PATCH] m68k: defconfig: Enable CGROUPS on Amiga
To: Daniel Palmer <daniel@0x0f.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261217122518.1587192-1-linux-dev@morknet.de>
 <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
From: "Steffen A. Mork" <linux-dev@morknet.de>
Autocrypt: addr=linux-dev@morknet.de; keydata=
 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
Content-Language: en-US
In-Reply-To: <CAFr9PXmFag0S02kRssZyejamCKD8G8UWtsD2OoXbqERPw82jeg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: clamav-milter 1.5.5 at scorpius
X-Virus-Status: Clean
X-Provags-ID: V03:K1:zSqDUzzms7LOk9fRixubcaBWwtsda196cjtiYivtbiZvTLAW/sx
 IHGxtCOqr73PV5ggKqWrqaRb0umNKWqi5TzTuSdhzu664ZkIl47FiHLOuVVJF0wZ6Uq/BH2
 gw8cgmAFO5hY/AwX7GgLpyO7KbZdGadScchh0hn37UiD0IXEZuFS0EQe39ISBlrXZK8sBkF
 Vau7cpOJwIYtqjrWlBIHQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:9mWTFaztBKE=;v5JGOG2m9LXydN8gUYwuB4LBZ7/
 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
 cJrSsMM3Hw==

Am 17.12.26 um 13:36 schrieb Daniel Palmer:
> Hi Steffen,
Hi Daniel,
> On Thu, 17 Dec 2026 at 21:25, Steffen A. Mork <linux-dev@morknet.de> wro=
te:
>>
>> On Debian/Sid, systemd is the preferred init system.
>=20
> Not strictly about the patch but is that usable? I gave up on debian
> on these older machines because even just running apt update was
> painful.

with ZuluSCSI I install directly onto SD-Card using a combination of
debootstrap --arch=3Dm68k, qemu-m68k-static and chroot. It's the same way
I use to install a Raspberry Pi with a dedicated /boot partition for the
kernel image. For the Amiga /boot is a FFS partition with a very short
Startup-Sequence having the SetPatch foo and starting Linux with
amiboot-5.6.

I agree using apt natively is a pain but possible. So I prefer the
chroot solution which is quiet useful to update/upgrade/install software.

> My amigas, sparc stations etc are all on buildroot.

I avoid using Yocto and buildroot because they consume too many resources.

> Cheers,

Cheers



> Daniel
=2D-=20
Steffen

