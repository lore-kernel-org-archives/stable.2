Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852275;
	b=0vTNrJ31k1f+Y7CF8pnIJgIm4IVhBwKeqJlb5HlFqKpuikHn+GNMvNzkHFEhH8tFuUEp
	 Wp6yODFKzaWHtzbsn94/cva6Hj/Q/P7QmPCY71Bwjm168GWM1g3JJcU+JON4ruAX+g1Zm
	 sc1fQBetOYFqBjQzKhUncj9RSOrpJJ3YtZ3Uk/UEfA56Kc9PbSMZdwnv/ksUJjAcmba15
	 GH/FdJWDoA4T4EA/FocDA2z94j7FjgTd7QkLpmyZkGz80stfvx5kgWcTdyfABi5qhNmPJ
	 WSXKLoMG78Nsk8CBTWnaCjwTi8SJN4DgCOMSWzeNXTgexipRSoia7fYeYftvyiaIs+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852275;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:From:To:Cc:Message-ID:X-SimpleLogin-Type:
	 X-SimpleLogin-EmailLog-ID:X-SimpleLogin-Want-Signing;
	bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=QvzJKNGa1Kxk6w+O2bw0QfdHvpEPYYfAfUExXQyKiIL/+dGx+vIv35dJEd3WcP/noib9
	 Oih1HkEsnlamJstUYgwNmsDPUJvSzAPTexETsvDJVejNQjXQc16TzEHJ1TiXs+9X9W60l
	 dEs1xPqGbEvvqOT9gNIqpkmp7mFMgjdbXbaBlTl3TcyagkWvZ+xDN+700LMK887jqtpbo
	 pxFkKRPtOfMHRTM41eETWyWV6OlhrBTP+Hq6q573NuW8muBMKamDblgLtwTcPWuNax74f
	 FkIlLMDnBlPfjDMWA+epPNPr0k85Qb7PHLw51ZYIx2piQ07BioUO+gyeCeioOE8cniQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=F7dVFZcT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.171
Received: from mail-200171.simplelogin.co (mail-200171.simplelogin.co [176.119.200.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C9E606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=F7dVFZcT
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852266;
	cv=none; b=KxaMaEupsO7j7Qux0q1orqyUQwt+J1BTbFxSDsNgY2tTQxrR3FrYMX4yk4s5n5LikJt5noj3oaC3duwg/1oe6WqgTkw5SxX2eLp0OUXsk3jB5HOt4ukd5cIP8aAe3xxAZk7Vpk2EwhI9PcqOk7owuDe0WWcIx19dBrxYxI2T+i5jJUTTiK9oAcjt/Yp/tSMHUJl5gug9KFkeSgnA3jm3FDtxuqoh8MsQPz0x+UWuqd5nKOcwAknPBW4OL673AMJCY3KmywwAptW/PaBJw5F6B8V5i71mvFwqLEsOtp3YOnJNGIopnID1vELXOqjcXqpyPz1uymENnXbvhzT59FATDw==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852266; c=relaxed/simple;
	bh=Ln0I21MBVHz7XnSYP1jpG0OvHu2w5iVGTepbs+CygAU=;
	h=Date:Subject:From:To:Cc; b=V95MrZ+OxvO6aSnpf6ECxzNabwCPN6u2Xf6o2H8VWFJjtiP56Sk/xxDBQjPhs/J/lPKLDN3JYmREoRVvZwCxrW6rsqyPI4HuuoEbkuWoYsgmK17jbwxiRDBeqr49cQQwscwzer84wuIo+69mT+IOxS7sd7FFQS+SqxRDMdb+o9H3JIhTOIXv7Xlij/81kdqaiN9xfa85fVQz2S76pWntep8wIa/ndZ3FM3QIxkdLkUF8nDgqVzVYjYFsSbL9dWChXlnLvn1aoznPju1z3GoG7yjyQADyw+Qwetypsp1vlx/YNlVskQPOtSZUhGDOkvXUQKdtrqQgoMydlErn0AFHQA==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852266;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=XWiPB9Tm8O2JfnIRrXNcU08og2Xj+xOpfhD5Na2/VkA=;
	b=F7dVFZcTLXRJgawmMf19ueilskQlnRmCUbCQMgLNMhfNow58lofPv/US0n3+bEcpQCX/Qk
	i0yhVTvy6gKmiTFU9k21EFobbZPj68xZ6TNsobVDmyieizrStnhZSJZOgF3M0iWcYn3vmk
	rxcq8ZZs1gqGb10+kedRS5Kwgu8P0zM=
Date: Wed, 09 Dec 2026 21:37:40 +0000
Subject: [PATCH RESEND 6.12.y 0/2] Fix ioremap of addresses above 4 GiB on
 x86-32 PAE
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
To: stable@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>,Ingo Molnar <mingo@redhat.com>,Borislav
 Petkov <bp@alien8.de>,Dave Hansen
 <dave.hansen@linux.intel.com>,x86@kernel.org,Andrew Morton
 <akpm@linux-foundation.org>,David Hildenbrand
 <david@kernel.org>,linux-mm@kvack.org,Arnd Bergmann <arnd@arndb.de>,Michael
 Kelley <mhkelley58@gmail.com>,linux-kernel@vger.kernel.org
Message-ID: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847888471
X-SimpleLogin-Want-Signing: yes

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

Both patches are stable-only. In these trees the x86 PAGE_MASK is an
unsigned long, so "phys_addr &=3D PAGE_MASK" on a 64-bit physical address
clears bits 32-63. __ioremap_caller() and __early_ioremap() both do
this and map the low 32-bit alias of anything above 4 GiB.

Mainline is not affected since v6.13, where commit efe8419ae78d ("vdso:
Introduce vdso/page.h") and commit d4a65302dd84 ("vdso: Change
PAGE_MASK to signed on all 32-bit architectures") made PAGE_MASK signed
on 32-bit. Neither was marked for stable. They cannot go to 6.6.y and
older, which lack CONFIG_PAGE_SHIFT (added in v6.9). They do apply to
6.12.y, but together with the i915 build fix in commit 8fd236b00fc1
("drm: i915: Change fault type to unsigned long") they change PAGE_MASK
on every 32-bit architecture, the kind of change that caused the arm32
regression d4a65302dd84 itself fixes. So these patches cast at the two
affected sites instead.

Please apply to 6.12.y, 6.6.y, 6.1.y, 5.15.y and 5.10.y; the series
applies unchanged to all five. 6.18.y and later have the upstream
change.

Reproducer for 1/2: i386_defconfig plus CONFIG_HIGHMEM64G=3Dy,
CONFIG_VIRTIO_PCI=3Dy and CONFIG_HW_RANDOM_VIRTIO=3Dy, booted with

  qemu-system-x86_64 -M q35 -accel kvm -cpu host,host-phys-bits-limit=3D44 =
\
    -m 5G -object memory-backend-ram,id=3Dbig,size=3D4G,share=3Don \
    -device ivshmem-plain,memdev=3Dbig -device virtio-rng-pci \
    -nic none -nographic -no-reboot \
    -kernel arch/x86/boot/bzImage -append "console=3DttyS0 panic=3D-1"

The extra options get the virtio BARs above 4 GiB with SeaBIOS 1.16.2,
1.16.3 and 1.17.0. Since 1.16.3 SeaBIOS places 64-bit BARs high when
the guest has RAM above 4 GiB, which on q35 starts at -m 2816M; before
that only when the 32-bit window overflows, which the 4 GiB ivshmem BAR
forces. host-phys-bits-limit=3D44 keeps SeaBIOS 1.16.3 from placing them
beyond the 44 bits a PAE kernel can address.

On 6.12.121 the virtio BAR 4 at 0xe0100000000 gets mapped at physical
0x0-0x3fff (per /proc/vmallocinfo), the device ends up FAILED and the
log shows

  virtio_rng virtio0: probe with driver virtio_rng failed with error -2

With 1/2 applied the mapping is at 0xe0100000000, the device reaches
DRIVER_OK and /dev/hwrng returns data.

Nothing in a QEMU boot early-maps memory above 4 GiB on i386, so 2/2
was tested with a throwaway late_initcall that calls
early_memremap(0x100000123, 16) and prints slow_virt_to_phys() of the
result: 0x123 on 6.12.121, 0x100000123 with 2/2 applied.

Unmodified v7.3 in the same setup (CONFIG_X86_PAE=3Dy in place of
CONFIG_HIGHMEM64G=3Dy, which no longer exists) gets both mappings right.

Built with GCC 16.2, run on QEMU 11.1 with KVM.

To preempt DCO concerns, this really is my public GitHub identity.
Latest merged PR (2026, commit has this email): https://github.com/lxc/incu=
s/pull/4590
Oldest merged PR (2020, commit has my name): https://github.com/ChargeTimeE=
U/Java-OCA-OCPP/pull/120

Radek Marci=C5=88a (2):
  x86/ioremap: Sign-extend PAGE_MASK when aligning the physical address
  mm/early_ioremap: Sign-extend PAGE_MASK when aligning the physical
    address

 arch/x86/mm/ioremap.c | 2 +-
 mm/early_ioremap.c    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--=20
2.56.1



