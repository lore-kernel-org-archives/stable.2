Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=79.135.107.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797026941;
	b=Y+wHOgZvk7XZDhWUHDhLhEkkje4cq4vqkIXWPviMmirQMwrBTjkIAglNRtYe0DUCtQdw
	 OvZf/prfFPd2f4RYMBumRGR7URT9kxB8bzLaQSOFLTa+JzvmQI59mjl901B2EG46ov1n0
	 8zrFqUDRA9fDRf/N1u5D0Kn3238mVXtI1ahJgBWeJSUppmACeB3xr4xQHkS/vn4bo+3j9
	 p/yD5GTN4SrkeP6OM1slRIufNjyXiUUpTa9XVkp0WExTNTVdnpqWPbIBuPl1MZqBztYmf
	 ohTdw4YLq/zHZES0RZpPE33ND/JAaXSaZpimzUhM333y5gQMkNWAoZFwxdmpcjMbnUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797026941;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	b=2LMlPFJgtW3TNGD0rE7+AYfKuKnakXQO8uh06EiQ8kipv4ZMDgxrINskwZ9x2CqtxJNM
	 RilH5DaUadWl/optxOfEfNmktUpTJewF060Kz2RTNDWu7usStmRKwcgz2gOWPNY0W+KTJ
	 lXXLJYqD9SCRFDfreZEwu9/trRV+G970V6RgeNc0ot7bp1ArhZY4RaWJmHvq7COVkzrI5
	 q/62DIWS2+ckaVGEo7OTP1meYW4O57B4Sx4jRmwlYkqMR+aud7r6EvElEnXsxMarKJ5nn
	 me84AL8O8KKGvW1jDQKaSveIMuXnQtfgPNI21D/zmUqDB/HDDAWfzkJBlekxRhWXlnA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=wDYTCvFu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=79.135.107.171
Received: from mail-107171.simplelogin.co (mail-107171.simplelogin.co [79.135.107.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F33606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 22:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F33606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=wDYTCvFu
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797026939;
	cv=none; b=f7dj4MuH4nIhUwGUqCmcpuovEOyjY0RvPM0J6JIiI7bpasHKV0lX9UtPXdlzgIRzgK0JOEPQxoaiX2LBHWEB/UPJ03dOSrC79WqIyud448rjzSYMjk2jbcx/yOn5RifHNupO5ntFeJK725vLsNiwLKrkoTS3xg9z1P6WzrOb7GS41nznK2bkzXZ00TssWvxJbI7haDSENhqXnTLY7EzkojoaEPuqanufbysOS0MlPqK4m9aEP5TpR7wOP7QIrDBjazkoUuWLxxnlod9ZU68xynM8gnXU9p3t2D1nIhnsDJJGpWM/86+9gzcP9ceUbQSUvrl8NGmuyPKKE++P9CTMsw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797026939; c=relaxed/simple;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=u31+Lja7tZSdSF6QShcnYqPS8PQyUrRTJmVn5wxqFDeP/toFxc6I8zIGR/EULU5jg7oGzj13l4Y/f6l3HJD6LUTDm79tjIyNLVnxaxpza/opYrdVs+z7QhvyKKnlZr2Yp1hMstIfbr1c8U8WwHQ3f3EVur2CSnSDAf2SNiwzU7gHsWoDackYlTz2P8qcR5vny/47bCoU3C0ABFyRcqpYZ2Nie8ZLD9eevLXaeWxDI5mOrBhJvPhRYTs7szrWC4jzAxCk32DdJyr7miIdlAaDaEXcLeh55sVK/CJJ5+Q6voGOVrWTgS4woKnId2JoAlomDHMkxPCw3StBQr2iwCP/Dg==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797026939;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0byPACD8eB8+OTpoZmggNx+ohsoZuY8Sa04I3qzWT1s=;
	b=wDYTCvFulg4lu/93/ioNpq8Dn3g1ZJnJYYFEhI643/9yW93M0kNjTXgCgG2r87JUvJikmf
	f+WHIqnz2WIREOLEYu7SY2uit0aHa4XnxB/LppG52LY67cZryIGd54aMibBGMiFhQD13vv
	oiocEJ5NYMmDjR7Niu8gXg/GE0K7WtA=
Date: Fri, 11 Dec 2026 22:08:48 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: =?utf-8?q?Radek_Marci=C5=88a?= <github.unusual340@8alias.com>
To: Dave Hansen <dave.hansen@intel.com>,Sasha Levin
 <sashal@kernel.org>,stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,"David Hildenbrand (Red Hat)"
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179702693895.7.17627505963965946384.1854226271@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1854226282
X-SimpleLogin-Want-Signing: yes

> There's _something_ else in that setup causing this whole mess. I
> have run 32-bit kernels under qemu with >=3D4GB of RAM all the time
> without issues.

Incus adds a bunch of virtio devices like virtio_net and virtio_scsi,
which got mapped above the 4GB range causing them to fail, and the disk
device not being present on the first boot after install.

By the way, the installer worked fine since it boots the non-PAE kernel
(but installs the PAE one).

> We can nitpick what they mean, but "i386 (32bit) is no longer
> supported as a regular architecture" is a bit telling:
>=20
> =C2=A0https://www.debian.org/ports/i386/index.en.html

I meant Debian 12 which is still supported until 2028, "The LTS is
limited to i386, amd64, ..."

https://www.debian.org/releases/bookworm/

But yes, Debian 13 dropped that from the official list.

> There should be nothing stopping you from running 32-bit userspace on
> a 64-bit kernel, btw.

Right, I probably could have used a container instead of a VM, or just
used less memory, there's probably a lot of workarounds.

But the bug was pretty mysterious and hard to debug, and I traced it to
this address cast, so I thought I would submit a patch in case anyone
else hits it (even if rare).


