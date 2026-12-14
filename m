Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244661;
	b=XjtD7LYxRwOHT7eaVd3kiHgvJEjvjsYRJSnm0tYZGeOuhooLQagfV5BIJAvTj5VsCAA5
	 8sQYrgCoyB3zl4WuDI9lfh7fi+sH/KzxoZ5EFrrDNpl7YEuN8Mp3HfQsE3eD6DiwKOK2a
	 V1K4s1n36aYEOQnCp7aElZ1/WQgJcydUOZCxyqJGzOKg0wttS6p0UvNdywgSNE4xSFsbH
	 9jI3IEtOyLgqwCgurCLOXnb7dqXRz3ErDKxmz4IQQEMK3ZyhWgtEaqtkBsfdDdpsyav2o
	 dL/5/1AiutMRcmTVWOYRc4N1tTsX6LWZ+Y/8BM/9vGimjowEGTI4WgYjZiCQvC/SZ8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244661;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=mO1B68IX7LQE5vBwqqtMUZhkBsT8yrStqmLJ1Vp2mNM=;
	b=Ww590CYY3Yoc4DksbtVaV5GARhTNPkkJTsVMWhvPVk+10xhfw2RR0c9xgv/AuqQkzqpU
	 zwboKKeKFwLVpgil2pAcq8uKWes3iIFS6bKf/M53PQsxxnQdMg534ElrDjbNC+doBT05Q
	 zzW6IYPQUVAiBN86xl15ZPtQP3dHRLuZqXSLSWxCOc1xi7GFO8fs8bMTbFY+px/KMX7b0
	 6eplgEYDyrasJa5117Sc75EMxtBATCyNyeCkwyV4TNv40osZs7XQndVTzWBmM1alEzNQ1
	 CCsPpftjs8dHNrZg0Uies0IgubwLWjyGlsPuntoXxnA80cs5LgZeQ9FRtObXu5TsjOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldgfGemg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51C13606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ldgfGemg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35FE1F01564;
	Mon, 14 Dec 2026 10:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244661;
	bh=mO1B68IX7LQE5vBwqqtMUZhkBsT8yrStqmLJ1Vp2mNM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ldgfGemgZZ0sYeSTLqhyPyV+Hoa5bTOtxf2sG5ldRJLPk+w3ZWwPZpUqYzXVR5Sas
	 VXKUjeePmwdCpkPd1VZ6mOA1vHHWjCfdESjqx8qgs1/VzinIOFbu6+8hZsaM78fBPB
	 9BkHkOvP3ZXFw18f3eSNpO/kNrU6r8qeslRv0s8rs4BnE8N8m1Qrp6EnFzz5BWINch
	 aefsk2uiYAGmISmphdZjXTi03mV7f8G83linlm0/TKMeLgIQUqLrV99Z+oZdwei8Fh
	 Nr0JYcK5F6BBFPbVFD1byySAZlK/uIfSoJhy8kN4iLOVora4KgbyEWUnbCTD8+1Qcz
	 nh8GmfQf9sQ0w==
Date: Mon, 14 Dec 2026 15:58:19 +0530
From: Naveen N Rao <naveen@kernel.org>
To: Nikolay Borisov <nik.borisov@suse.com>
Cc: "Edgecombe, Rick P" <rick.p.edgecombe@intel.com>, 
	"Li, Xiaoyao" <xiaoyao.li@intel.com>, "x86@kernel.org" <x86@kernel.org>, 
	"mingo@kernel.org" <mingo@kernel.org>, "kees@kernel.org" <kees@kernel.org>, 
	"gregkh@linuxfoundation.org" <gregkh@linuxfoundation.org>, "Annapurve, Vishal" <vannapurve@google.com>, 
	"kas@kernel.org" <kas@kernel.org>, "dan.j.williams@intel.com" <dan.j.williams@intel.com>, 
	"suzuki.poulose@arm.com" <suzuki.poulose@arm.com>, "arnd@arndb.de" <arnd@arndb.de>, 
	"mpe@ellerman.id.au" <mpe@ellerman.id.au>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	Tom Lendacky <thomas.lendacky@amd.com>
Subject: Re: [PATCH v3] x86/devmem: Drop /dev/mem access for confidential
 guests
Message-ID: <ax_B_vvAyFyVFHab@blrnaveerao1>
References: <20261130120003.136771-1-nik.borisov@suse.com>
 <aa236d7c-43b8-48f5-9a2c-ebd6b785c3bc@intel.com>
 <a98cf2ebd857de1c5dd95369c4b23379d48ed07a.camel@intel.com>
 <4b945c2a-3d7a-454e-8685-ea3ba2b01aae@suse.com>
 <935c745ef128c732e9965abfcab44696780853d7.camel@intel.com>
 <ccd1d7e6-7a8f-4be0-8e54-48e3717cd0d2@suse.com>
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
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ccd1d7e6-7a8f-4be0-8e54-48e3717cd0d2@suse.com>

[Adding Tom]

On Sat, Dec 12, 2026 at 09:39:30AM +0200, Nikolay Borisov wrote:
> 
> 
> On 12.12.26 г. 3:56 ч., Edgecombe, Rick P wrote:
> > On Fri, 2026-12-11 at 10:56 +0200, Nikolay Borisov wrote:
> > > Nikolay reported that accessing BIOS data (first 1MB of the physical
> > > address space) via /dev/mem results in a "crash" / terminated VM
> > > (unhandled SEPT violation). See report [1] for details. This particular
> > > issue was fixed by 81256a50aa0f (x86/mm: Make memremap(MEMREMAP_WB).
> > 
> > I think it is extra info now.
> > 
> > > 
> > > Unfortunately this is not the end of the story as the following cases
> > > allow for a CoCo guest to cause a violation:
> > 
> > We need to explain what the violation is. I think Xiaoyao was going to propose
> > some verbiage.
> > 
> > > 
> > > - devmem access to "unaccepted" confidential memory,
> > > 
> > > - For *system RAM* above 1MB, it's possible the kernel maps it as shared
> > > which
> > >     will conflict with the access via /dev/mem
> > > 
> > > - Accessing an address without a backing memory, as such access via
> > >     /dev/mem is mapped private, which in turn would cause an
> > >     EPT_VIOLATION, which eventually will be propagated to QEMU as
> > >     KVM_EXIT_MEMORY_FAULT and result in guest termination
> > > 
> > > Additionally SEV-SNP also suffers from crashes when the first megabyte
> > > of memory is accessed via /dev/mem. In summary, it is fraught to allow
> > > uncoordinated userspace mapping of confidential memory.
> > 
> > But that was fixed? Is it the same private/shared conflict as TDX or something
> > BIOS specific that is now fixed?
> 
> I don't think it's being affected, Naveen can you confirm that without this
> patch reading the first 1 mb of memory still causes problems on SEV-SNP?

Yes, I did mention that in my reply to the v3 patch. Since commit 
81256a50aa0f, read of a non-RAM page below 1 MB now results in guest 
termination. Access via mmap() still results in a SIGBUS to the guest 
userspace process.

So, this patch is still very much needed (or at least a way to prevent 
some of these accesses, if not all of /dev/mem).

> > 
> > Like I mentioned before, we should call out that this could affect userspace and
> > why we think it won't.
> 
> Basically that this prevents /dev/mem access but since the world has moved
> on we don't expect legitimate use of the first megabyte of memory and that
> in a high-security environment userspace shouldn't use /dev/mem ?

FWIW, the concern Dan had was if userspace will be able to cope with 
-EPERM on a read() or mmap() (as against failing open()). In my limited 
testing, dmidecode, smbios-sys-info and hwinfo were able to work with 
this patch. Even if some are not able to present data, they don't cause 
a #VC anymore, which IMHO, is an improvement.


- Naveen

