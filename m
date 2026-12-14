Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797266197;
	b=bRLBTOx3oqdmht61U9l93ykvGwH6XpFLf7Q+fDKEOuuK3hMi/Z5xM/4zRIf2l3zINle7
	 K95GuH6pNqteP9UT1kfAyBejbZYYQPIXA624EfCpNVBdXwLwO2QB2WGti89Mj4S4y4Rox
	 zgiHmh2QvWpOYqZftuElHy4Sl4sc9cd9hugwk69Ncsv3R0CeT9MAAe9wEqLT4odGn+Yd2
	 /KGLI95NNbniGaHOWWB17d4Ti8qM/5nkOsK6wEgzfKdu7r2UQkbWBCHGQ4VTB+wZa/SPW
	 jp8LMSk96IJ7zbYAx6JCqTcj1nfIPOpYb+EhCjUPENuw1oz34QoFDN5eHaCXqo7vSRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266197;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2B+9iYRqoKJv1aJGAnoqllpBDAy02C0urNCrVJppJts=;
	b=rb3LXI8HSKt3kQ0xvyWYYrdxTJ4f4e1ccoQtIXE2vPPkIflaE0rI+hEHtPA70JPslFsV
	 j9LPIxvWS4EeARvKtBAe+kYaNyPrblx7YWenbvtUaKmMliX8HRzg9opUcdB82GFq4kjOV
	 4DWCJJwnW/8SWAuy+SnugBLh99IaD79mU2MYkBD1Q7qtHvJHi8aaEA7qDl97uxn0RwiCm
	 ffCT4UIJuKZGaYnVdkbts/vbMWBSk5vtyiPVBeIAaIUeASWWzjcDqxlrJt6MYhuATD4hk
	 eVWcwBiOR90xiSQfd0dE0KkYXa6ohs4h5U0nFUiJlQQMk0XT2rXzYfoR2fpDGs/JrVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqvQheZt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09760606A682
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 16:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqvQheZt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2EA1F01566;
	Mon, 14 Dec 2026 16:36:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797266196;
	bh=2B+9iYRqoKJv1aJGAnoqllpBDAy02C0urNCrVJppJts=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=WqvQheZt+c2h3RWnPLAbD9P4z3Ic3w7isDUfOluGYYcmKaMsmp8gvxGsYQ5sOmTgK
	 HJ0gphB5ZqosDk9relOo/aLmIgJjN/ygJoTXLdVuS6dJBZfH+IqBXhoLFEN7iOsbX2
	 0BfxmiHGpKCUKR9g0wR/E94rJt8Utn12gLb4FvLw2Q5BPbazd6RO+FnucmVql/BTHC
	 3BF1esjRo/kQGNTXASfymVfy2ouiKECmiaqqHgADHjs9TzyjHzz/JdhYlFdC/eFqqv
	 BPYarTTRZklmBVojDBQDIyKD9OxOhi61Gw43yGypEXQ04wyZhRXcEOIvIGipk1jJF4
	 SxttH65O+3hbQ==
Date: Mon, 14 Dec 2026 22:02:30 +0530
From: Naveen N Rao <naveen@kernel.org>
To: Xiaoyao Li <xiaoyao.li@intel.com>
Cc: Nikolay Borisov <nik.borisov@suse.com>, 
	"Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, "x86@kernel.org" <x86@kernel.org>, 
	"mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org" <kees@kernel.org>, 
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>, 
	"kas@kernel.org" <kas@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>, 
	"suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "arnd@arndb.de" <arnd@arndb.de>, 
	"mpe@ellerman.id.au" <mpe@ellerman.id.au>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	Tom Lendacky <thomas.lendacky@amd.com>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Message-ID: <ayAW9OtRvSBM5gxp@blrnaveerao1>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
 <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
 <ccd1d7e6-7a8f-4be0-8e54-48e3717cd0d2@suse.com>
 <ax_B_vvAyFyVFHab@blrnaveerao1>
 <d8959aaa-5567-483f-9127-2b7bd04314e5@intel.com>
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
Content-Disposition: inline
In-Reply-To: <d8959aaa-5567-483f-9127-2b7bd04314e5@intel.com>

On Mon, Dec 14, 2026 at 10:33:11PM +0800, Xiaoyao Li wrote:
> On 12/14/2026 6:28 PM, Naveen N Rao wrote:
> >>>> Additionally SEV-SNP also suffers from crashes when the first megabyte
> >>>> of memory is accessed via /dev/mem. In summary, it is fraught to allow
> >>>> uncoordinated userspace mapping of confidential memory.
> >>> But that was fixed? Is it the same private/shared conflict as TDX or something
> >>> BIOS specific that is now fixed?
> >> I don't think it's being affected, Naveen can you confirm that without this
> >> patch reading the first 1 mb of memory still causes problems on SEV-SNP?
> > Yes, I did mention that in my reply to the v3 patch. Since commit 
> > 81256a50aa0f, read of a non-RAM page below 1 MB now results in guest 
> > termination. Access via mmap() still results in a SIGBUS to the guest 
> > userspace process.
> 
> For TDX, the low 1MB addresses are just memory, and BIOS/OVMF accepts them as
> private memory. When they latter accessed via /dev/mem, they are mapped as
> private. So the access doesn't cause any problem. I want to understand the
> differences between TDX and SNP. Can you elaborate why SNP guest terminates?

On SNP, those pages are not accepted/validated by OVMF and Linux. They 
used to be validated by Linux, but commit 0f4a1e80989a ("x86/sev: Skip 
ROM range scans and validation for SEV-SNP guests") changed that.

- Naveen

