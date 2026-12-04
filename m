Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796409397;
	b=Brb5t7BTGVTDGPk8cXw4DktjmkNumbu1aZb4QrogCyxco9uO/IJOtiSzeNq8FwU7w4sM
	 glwIGq6EFqAvJcGsCV1z+Oleb3PKQqt9jl9xSa0QRRjyuK85H3OZra31WrxNK5f6ZeeTr
	 OI1A/q2kLmDzpJh30iXQ7uVPwFIFCJ2btpV/FJ7GUQYzdZ+MDFTtRbV2bIIeyAMBuy54h
	 vB4fL6go0XYFjWlCcEgRUWTbj/ia7hKNmP0cuy5E1VlXy2Ml/PiuaCVsQXsx/5209w3/C
	 TJyko00roaRcdlP75GliZ3myMokFUdB5j5FXrsmMaaejD4CTtEWrMyChF9Dsv1v0vJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796409397;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=FlnjFrxMkYDXdUIMc0EsXMlcu8FLWnZGMYXzhPQHqwI=;
	b=itTfLiTOzwV1r7SVyQnkDSPY8DA2MeAgElf65UFZKepOBAYmitzkqmd1HQhAf8twOrkT
	 VDMvbTiGgos0/NujtL9qGLzOthwDsBMHOHDUMElNBMFf6Djc9B1VuDnCvxFEJET8Db8pW
	 vel+23FFCPDPqXILk4W/Ufg+pYoYAHYkQTzliLXxuHs4R4VSRYv9scjhGGLVVzia7j1VS
	 lsi6/yzYJwawVsIRyeO4Kx5uekFmlXlrjAex43FMdlJ2tX2GfEwt4XkWpSFN5Pl0mNS2M
	 msxfogu3vIGzchigTBKqAeEqUovXyA6GiTgPcyHcyRdh5dwz22FPmYc1TQB9MBSzGdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=df+9D26i;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17539606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:36:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17539606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=df+9D26i
DKIM2-Signature:  i=1; m=1; t=1796409394;
 mf=PGRlbGxlckBnbXguZGU+;
 rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:Xms1BW08eoY8jamq8yVdqEsGZui5
   DMpPHGHPZk1Va08saSOYhHY0iDtKF8WO2uOzHoBp6faWJZldlheGIPSKQwmOikBX6N6PritKgmO
   Iur3G8ko9DxgfhKuolSOC5M/Zl7HjB0YvKtPgVAT/rRAHDZk0nmUnmjAjt9tdIKkSQITx5X+vgA
   bNeCvusa8Er0T27grrxXDQ/PQJgkG2Y+41Fz+2dhBhnqfmGpj1X9qyFgIydK9QbM4eczGE6hEvm
   VcTPWX5bZh2TR/M7iTmxBKs6TOkyyslyzN6sFZXh6RRr/jigDCzGXqWTss1AJtbEIM/zGEDFh69
   4J9sYo/wWERjEg==;
Message-Instance:  m=1;
 h=sha256:
   uH85pfGn3YYGyfcWAaymTLXxJzkzRmFEALgG1Q3y5LI=:
   ju7XT9sf1/AyNWhhwBrRbbaXLjJh0tYn/DkLzGQ6v6I=,
  sha512:
   hoTjjDtZeaHEb08O7zG6IuKxUsipWSPyG2w0xTguHuN125AQr2BI1SkWMCYZtNAPqQzJuMz7tjCK4UkfOFSfsA==:
   Dyso0VwQKdhuHrH0VHRzMs2JDRFxogcusCkG7fSFNOYgCqPicgJIvCaD7bQm41XQ31qi1L9HX+ypOlwirLNwkA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1796409390; x=1797014190; i=deller@gmx.de;
	bh=FlnjFrxMkYDXdUIMc0EsXMlcu8FLWnZGMYXzhPQHqwI=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=df+9D26itC4AzOHHOAWmcyolLWOVpJ8hytbsUmmXlZvnUTRyNkd1mPqCjKWEMIYe
	 qdsfIs74MTkenKnfXH/rU47Ek7taNWfBA+XLy28+teZmXmiptMMIHWAzhNH+0F0if
	 v7bkfhR4pnV9q6NlHovE5SN2X6EiGS8AYZgGPDKK5k62Q3VzW7I6HtmF4ROw6yYcW
	 1uIsTZyHSa8DnnqeqqPwgYvHooYWcXD5zTUnWP8hVPfekURhdYLhL6+6yWVqdma3c
	 A85x8+0OGEEYd2q4NuK946wYwU7XwsApGNGAjPR7rpPmrCDW6O6h1nba/LddSrVre
	 jPNwjvOgpUrTlrsGPA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MbAcs-1yB4oo0uuO-00jIQZ; Fri, 04
 Dec 2026 19:36:30 +0100
Message-ID: <6045b5d3-e82c-4acb-836e-13080cf251a4@gmx.de>
Date: Fri, 4 Dec 2026 19:36:26 +0100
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
Subject: Re: [PATCH 0/6] parisc: fix the TOC and HPMC handlers on 64-bit SMP
To: Matt Turner <mattst88@gmail.com>,
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Sven Schnelle <svens@stackframe.org>
Cc: linux-parisc@vger.kernel.org, stable@vger.kernel.org
References: <20261126-parisc-hpmc-fixes-v1-0-80fb55336ac6@gmail.com>
Content-Language: en-US
From: Helge Deller <deller@gmx.de>
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261126-parisc-hpmc-fixes-v1-0-80fb55336ac6@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:73CxQr1BIAftpVgnh5TUiuIO2LkE6NVOivXKLN5UB6qBga5uVMM
 /DpaAi0t20yO2wWRm/T1t+Ch/Gq6bbqRp3izjLh9Dhwb6Q0axff0pQacE3cwGIxgPEFgmwh
 Io5VoTii9ljgbauVUsLX06raauzNZR6n3Fk8SyhNXE/mFY2gAUhXvn7Lb11T8HUSY6OozjQ
 YSHcnw+tQ3SeaDOyLKOZQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:s4Up8OIXQDc=;xW332mJkPg2NSGKCSFKTAPnREut
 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

On 11/27/26 04:27, Matt Turner wrote:
> On a C8000 (two PA-8900 sockets, PDC 2.13) an HPMC never produced a
> report: the machine either reset or took a second HPMC before Linux
> printed anything. These patches fix what stood in the way, in the order
> the handler runs into them.
>=20
> Patch 1 fixes the TOC handler's CPU number load (an unaligned ldd of a
> 32-bit field), and patch 2 gives os_hpmc a per-CPU stack. os_hpmc has
> used the per-cpu template of toc_stack since commit e486288d116a, and
> that template is freed init memory on SMP kernels. Both are Cc'd to
> stable.
>=20
> Patch 3 lets only the first CPU through os_hpmc; any other spins. The
> C8000 delivers an HPMC to both cores of a socket, and two CPUs running
> PDC_PIM and PDC_IO at once ended in a bus timeout inside PDC.
>=20
> Patches 4 and 5 deal with the wide PDC calling convention: the fifth
> argument of PDC_PIM and PDC_IO now also goes in %r22, and the IODC
> console init, which passes arguments 4 and up only on the stack and
> which the C8000 rejects, is skipped on 64-bit kernels. The report goes
> out through the kernel's own console driver anyway.
>=20
> Patch 6 makes parisc_terminate() enter the nbcon emergency state, so the
> report reaches an 8250 console even though interrupts are off.
>=20
> With all six, an HPMC on the C8000 prints the register dump and panics.
> The firmware side (monarch selection, what PDC expects of the other
> CPUs) was checked against a static analysis of the PDC 2.13 image: it
> does no rendezvous after branching to the OS, so spinning the other CPUs
> in os_hpmc is all it needs.
>=20
> ---
> Matt Turner (6):
>        parisc: Load the CPU number with ldw in the TOC handler
>        parisc: Fix the HPMC handler stack on SMP kernels
>        parisc: Let only one CPU run the HPMC handler
>        parisc: Pass the fifth PDC argument in a register in the HPMC han=
dler
>        parisc: Skip the IODC console init in the HPMC handler on 64-bit
>        parisc: Print the parisc_terminate() report on nbcon consoles
>=20
>   arch/parisc/kernel/hpmc.S    | 56 ++++++++++++++++++++++++++++++++++++=
+-------
>   arch/parisc/kernel/toc_asm.S |  2 +-
>   arch/parisc/kernel/traps.c   |  6 +++++
>   3 files changed, 54 insertions(+), 10 deletions(-)
series applied.

Thanks!
Helge
