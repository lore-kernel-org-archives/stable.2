Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797072563;
	b=yN6jYx4JbfeHucf+HV/qQnxAo8sXw+HGLB4ynDEIwcJaGpEynFW5+x423X2u6mFMmg9r
	 HqEvKjRITm0XPFzI5MJo1d43fIHyIXSe3oZyRZu32x2PbQ8tWWksCgfi9yY95LUwEPm6n
	 RqnQavjEuJ4ccBdKPdUVZYe+TyhAF0+ztAQ338QDVmVpqu61GUDmub/sIylC4zexNnSpm
	 nTtF4701j3Ln4hPeWqVu0MGz2jHXT+PMzkxDcnwMwcV/7jNYQDqS0kytSVT/avFkcVfNM
	 BC1TLrnoNYk9sPDs/hz1Itcn/ny+AJNHXfb69M3+GIydUSVA1CLZ18INZr/Ppyqsevg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797072563;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=CpJjFdL/glcVp9EVMaGw1B7ie16VOUw0rDRfx64XsbQ6uixSdddSRAQqavBqPpXSMmpg
	 6/I6FxSu3cbBYBhLyvNfy28jAGLkksiakyNB9SJHIzDNfSlnm4q0MtMwD50fYtxQQz+Bn
	 hflJtDpXfMBQjRtr9NmpOtSYBCXnkAjgs2kA+UT3BHXnXu0yEQjNod2kk9pURqdiXIGZS
	 +86Ac+saMK9R8ZRwbzrCun8Lz3R+U+fvrzrCPqfyBYeqlLjwGU1KvFkjtv7/Sg9nJ3uIE
	 AlMVriF3vTesC0RkBxSwRm0ugszLx6A0VwQ8JM+OZEq5yS4soObvn4ci+Q1OsaQjiPw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=eJiMIaDn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.160
Received: from mail-200160.simplelogin.co (mail-200160.simplelogin.co [176.119.200.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C283C606A325
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 10:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C283C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=eJiMIaDn
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1797072554;
	cv=none; b=UL53UQilBHatPoCq9M850wem7MdtuQeySRPZZNoa2UtiSz9QXOOUeUW9d+UfSUx+L9lgMbHIsXbWwl591rLIY7b5QQItuuI1c7e4mH0XKzEobaExtOHTuFPw4ZSaULNVQwc8ObZoDLTihgvewBNz8hderV7tX8uF0Uk0GtonP+wo4gqXplEzNBxTyBTAAhErcgv3P95pl+nU1PLWo2OfSW3CXdeuKrP127h2l6974l591bVy3FTbRQBcFy+LAXREGwjTt60F2Q380n9BRremfPC1526/EO+yOfyv8AESdurgqHM/0ujHPFSnPb9VmrWewhvv6W5xmrT1pUkFQ0pHGw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1797072554; c=relaxed/simple;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=JG0g/crHkQCwy3NtTV05wwLkrdIjwibpGpDEo/NUxFMEXSItTX6cDPyBd38LTZAm92k0c0BthLgJRTUwXUWk+TyMtgIPj9T22E3s/b/qh456PxCOE65/cMNvUVx8+viHpTmHHIDSlCXb4f/v/Zc+HfKs2UnmWWWOnuWdK+hPruCSe/lW8J+d/JHKYjKjaHAXnOVabea5pToBoA6pxKMYh1+y8uEZ47okZ8QTeWDCK7SguVdfbZuEI6XcU6vnI+BqfReFqqbFNci0+pv+SHbohTy8g3bLeSRgoX1x+fU1bsFTu6tenM6KiTOL4lLRE1XiKiicldY7jgaAcKHhIA+qVA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1797072554;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4fiCjUqnYYkSAZMhfA6DH8R3Ld5SflQUcBLCp0Azf/Q=;
	b=eJiMIaDnP62rKy7BVGF5XIDv04ftvySRXrXFjMrMC1vU0HXpis946YIC/RadQ1SmbnnvN+
	qFhf6oSp+qujLf81e+KQVn1x235fnn0zIWh4uGd6UAEDZHkD6Wu/nZH0UXUNUlFh1WfpSA
	ykKIGImwpeiN1TZHoj1QFxaGw3kmxE8=
Date: Sat, 12 Dec 2026 10:49:03 +0000
Subject: Re: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
In-Reply-To: <179702693895.7.17627505963965946384.1854226271@8alias.com>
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
Message-ID: <179707255288.7.15968784572853284861.1855267367@8alias.com>
References: <179693390501.7.3488757405834672446.1850839084@8alias.com>
 <2026-12-11-1-daily-reply-0022@kernel.org>
 <b264c510-1bdb-4b1c-a5e3-43b6b30a4d19@intel.com>
 <179701735704.6.3040549551865701971.1853860078@8alias.com>
 <a32fffb6-795b-40b2-a819-0da4f70281df@intel.com>
 <179701966063.7.4608772741601792994.1853951449@8alias.com>
 <6b20fa0d-997d-44c9-925c-dfcc1e1e0188@intel.com>
 <179702693895.7.17627505963965946384.1854226271@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1855267413
X-SimpleLogin-Want-Signing: yes

> > There's _something_ else in that setup causing this whole mess. I
> > have run 32-bit kernels under qemu with >=3D4GB of RAM all the time
> > without issues.
>=20
> Incus adds a bunch of virtio devices like virtio_net and virtio_scsi,
> which got mapped above the 4GB range causing them to fail, and the
> disk device not being present on the first boot after install.
>=20
> By the way, the installer worked fine since it boots the non-PAE
> kernel (but installs the PAE one).

I double-checked this to make sure I remember it correctly. Here's the
reproduction for Incus if anyone is interested (presumably works for
LXD too); versions tested are Incus 7.7, QEMU 11.1, SeaBIOS 1.17 (this
version probably the most important).

This assumes the daemon is already set up via incus admin init. The
Bookworm image can be found here:
https://cdimage.debian.org/cdimage/archive/12.15.0/i386/iso-cd/

incus create deb32 --vm --empty
incus config set deb32 security.csm=3Dtrue security.secureboot=3Dfalse limi=
ts.memory=3D4GiB
incus storage volume import default debian-12.15.0-i386-netinst.iso deb32is=
o --type=3Diso
incus config device add deb32 deb32iso disk pool=3Ddefault source=3Ddeb32is=
o boot.priority=3D10
incus start deb32 --console=3Dvga

After the installation finishes, it will fail to reboot into the
installed system due to the bug. If you want network working in the
installer, set limits.memory=3D2GiB and raise it to 4GiB once it's
installed (the installer is non-PAE and some devices will be disabled
otherwise, that's not this bug).


