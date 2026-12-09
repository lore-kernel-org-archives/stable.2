Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852368;
	b=FHxaOlg5K4cPRDyjNvk/wICMKL73WMDrNNcq1J95PiI+4XtCpblAy1Opxa+Kgw4mnUBP
	 HOVul8/rSSaNWYg0ltJSXEa4LRLJiWA+aG7nT0g7lTPoIrPHGYecSU24TBF4jDcXs2m+f
	 EZOyNYW15A+dbgoj8Nrc95riceFIzm0oBxQEKghbThh3DKFjd7YNz709l2HnEWW2MjGet
	 eDoW1uDangxQWwUULJ4Zyg+qHcAXjosH1XJMv/wjIc7lvmZxo1GdyyDxfEYxDOxgmWIPe
	 q8Jh4sI2H4ceQqFnGGwKbOGGEOLXVKz8FtJXkShlVUyFJ6h+V1SARRB8ay+41YRlfAQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852368;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=40gJbPK2ceJcDM3lxX3LY6TB6gwKtjImBfglcE+4rtA68wtCnLCRLcIJvifmB5lRACeR
	 73INgPZx8t3PZX+/i2aPRIOn00/KPqFtpcSjzVtfmQRgBNHI5FCMCRf+mVi8ZMYavYyP2
	 HsqyaHFwZ2AWxj2m/2gZw1s/hYzjrgeBcOwTvwoWUegaaVEbRf3/QLuwz377Vsod+WfMl
	 6VrTHyR908CpKtZQF87YrwRrE5z0g1NXwBaLeTenzkag/7uEu2brEOyUPrqjUro1+xQcl
	 Kzm5M2KImURmzAOiTg1kj3A6j3+j3FYnj1UUn2mIK67A1xkfpdJsgaoFsc0P+Ak+fHA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b="Q/UK4Acr";
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.168
Received: from mail-200168.simplelogin.co (mail-200168.simplelogin.co [176.119.200.168])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB64606A31A
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BB64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=Q/UK4Acr
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852359;
	cv=none; b=H5xELtzuWNXBlgoJ86qvRQE8psha6yJEdfSXujyjZB6Fzz0ShELNwB496FCoY7PPL4aN6heV1g8AJmcb8KR5tu7s16Y2vqgxSm1MdV+5DVypxAAcwX/KPX4+QBC9cJ1s0bRekUF2tx5grlFZNS2SlFebi996l/OJhHXf1R0iyUWw6n6QCiN8+vkkNRvKVi/eXr6Jux00wA5MvgscqyParTg+OpPiiRNNpN+dZ9VcF5XloK550px0ZeD1xJMPc/+jGjKCME31uKd44K1WJYW6yp4MeQI/7UmbARjTx+0xKBFOp/hgNq5r6DalU1p4rLUUVjARUidB1Ck6l36l6yCdMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852359; c=relaxed/simple;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=2PFsUCWrbgH1g3keOsmW6N5APy2SO96tJPayP5RPiHr7cYywUYf8mbEGlg+GEJCYbpOze9BSlVWLVtRy4P8Y7boePMJ74vr1WJ/8WVlE/kSsDsedCESczG66G5s+7bKBOKg6gmWtuE2TqqDmiqGmqVoAIfb5JERwUt58hqQvAgX/0WJwr/YVnHj61CED2LjcjOMje8qIEjSiqMfmldgavLwr863uX9YZFYZ0BOzj+ZQkCaf3XnL4kcuOfXkJHqMztOwHfEfizQUISHd0MXn/mX2uNAfLPqABiIeIpzGt5SrrkpNERA4LL4O3pSIQIi7BKWxlQl/fo9eiwkjpjh3Z8Q==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852359;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=br8QxVcrpDH3XPMCKcEpYuLYbYMEe7Jv6IN1MsI/IkE=;
	b=Q/UK4Acr+FuGk1QrLRQzL5BHMxT+9WiU1OUT5XpeYTSTDCcwf3nJJPjzOKrVuhESoq9mvv
	/6tBldD4bvQSlJODzA6RWEV7aL5C42HMxjLxqOM8BJmSmHz83KIL0DyudvoV5CNjHbUEVx
	5JALTgS3z4CcG3X0c1Pe24VlGrtBwQo=
Date: Wed, 09 Dec 2026 21:39:14 +0000
Subject: [PATCH RESEND 6.12.y 1/2] x86/ioremap: Sign-extend PAGE_MASK when
 aligning the physical address
In-Reply-To: <179685226611.7.829265824136840032.1847888462@8alias.com>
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
Message-ID: <179685235968.7.2957432771086903781.1847891231@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847891233
X-SimpleLogin-Want-Signing: yes

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

[ Stable-only fix: mainline is not affected since v6.13, see below. ]

On x86-32 with PAE, resource_size_t is 64-bit but PAGE_MASK is an
unsigned long, so in __ioremap_caller()

=09phys_addr &=3D PAGE_MASK;

clears bits 32-63 and ioremap() of anything above 4 GiB maps the alias
at the low 32 bits instead. The RAM check runs earlier on the original
address, so the alias is mapped even when it is system RAM, and the
caller's MMIO writes land there.

Commit ffa71f33a820 ("x86, ioremap: Fix incorrect physical address
handling in PAE mode") fixed this by masking with PHYSICAL_PAGE_MASK,
which casts PAGE_MASK to signed long. Commit 4dbd6a3e90e0 ("x86/ioremap:
Fix page aligned size calculation in __ioremap_caller()") reintroduced
the plain PAGE_MASK to compute the size before the high bits are masked
off. Cast it the same way here.

Mainline lost the bug when commit efe8419ae78d ("vdso: Introduce
vdso/page.h") and commit d4a65302dd84 ("vdso: Change PAGE_MASK to
signed on all 32-bit architectures") made PAGE_MASK signed on 32-bit.
Those rework PAGE_MASK for every architecture, so they are not
backported.

Fixes: 4dbd6a3e90e0 ("x86/ioremap: Fix page aligned size calculation in __i=
oremap_caller()")
Assisted-by: LLM
Signed-off-by: Radek Marci=C5=88a <github.unusual340@8alias.com>
---
 arch/x86/mm/ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/mm/ioremap.c b/arch/x86/mm/ioremap.c
index 8d29163568a7..14529884671e 100644
--- a/arch/x86/mm/ioremap.c
+++ b/arch/x86/mm/ioremap.c
@@ -223,7 +223,7 @@ __ioremap_caller(resource_size_t phys_addr, unsigned lo=
ng size,
 =09 * Mappings have to be page-aligned
 =09 */
 =09offset =3D phys_addr & ~PAGE_MASK;
-=09phys_addr &=3D PAGE_MASK;
+=09phys_addr &=3D (signed long)PAGE_MASK;
 =09size =3D PAGE_ALIGN(last_addr+1) - phys_addr;
=20
 =09/*
--=20
2.56.1



