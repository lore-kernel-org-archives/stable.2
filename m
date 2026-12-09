Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796852378;
	b=svG7t6Y3Vveu/Ep1sm7GzxqJb3maZ4FNMocqkKK6o0TrROJ0UGvaso6th9+pXEm4Gt/H
	 q0FCqm6DijqMCW8hfjOJmjHV+I0/yDCs9YCPed/31ACXxtxp9NY7mheXWP+JXu09Kjq0y
	 4bs9xhr4OoeuqFdekUR+itdvOTC+zv6KfKGrwK/sRoLUXafoeUMvhzQ3Lbue34nBEV9P1
	 vvyj27d5fJtRO38/j56fpHy6IqrRP0/xOamG0q2/mDsDgbVc8PTqv7/9kkFnsRGvbXSZo
	 +Eefy0eFwCzfstb20rGbS4r2iiXZwcibcq0riADJIszdgH908150XtmWQhhkdSeakvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852378;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Cc:Message-ID:
	 References:X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	b=AN6iG3UxQt2U9IXIKrSU2ad2/O0e1AUmf7gzsyRiPetGg13Ec4MpmitXb3Qsxx7l95AY
	 VOO6IpWFCvo8mfQeqBHhO0REWOeBZjHtFUZw1NrbOW1Gh0WDrU2vNYyOBZ1jf+4HHr6Jc
	 imE5PLgsqs00xTKqJTB2waMUaHHKCtdFBvm/SlZXcfJjdJoQ3o5zR9nwi5UW0Oty3lT2Q
	 8+XSSeDAEp9vMIwlI1LV/GDN68EJPXMPS3I9X3TM1favJYrNgxS71qIOV3WHNhMk8sUa4
	 hW3dLJ38E9c+g59JlFMmboBKrdbZWXgkimhvhnFgzV/Wyk8/nqDsExLVadnbnnR2EVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=8alias.com;
	spf=pass smtp.mailfrom=8alias.com;
	dkim=pass header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=jqdf4Ucz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.171
Received: from mail-200171.simplelogin.co (mail-200171.simplelogin.co [176.119.200.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6DCE606A323
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 21:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6DCE606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=8alias.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=8alias.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=8alias.com header.i=@8alias.com header.a=rsa-sha256 header.s=dkim header.b=jqdf4Ucz
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796852376;
	cv=none; b=DFYvbQ6+1wx7TwASYa0reBYTrXayUK4xpveLu08blEGXg6+N7g7W92rY7zZ45Gh8/YRh3EuixpLexGJ316Wq0xPKOxDbwd/lmR2XT6X+nohocnv5gVy+zCx/sgYrofoySyOaUZQ9uTZb9XbBNMGSrapaFuxbsfEXXYvIhwjOH6BzgiHASQcaGVEXCqiVz6kwbLcwIX3UqWUBoGXvZ+G0HLqorUop0qfYqWOUgRtKxR3faw0N8KY76Vs/8lBBm9QZ5CzVP49dZvpLSUrXXq39aJS3OvhDH13pSbgd+2V5MKZpG/7JwXSybI+A4rOZg71RGBph9QzRmJsum25y/rcLaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796852376; c=relaxed/simple;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	h=Date:Subject:In-Reply-To:From:To:Cc:References; b=AGdoQ2C1MSNxR5URBR2tp4h3W7goPuhikdQO3Zmx+yuM98s7uu3aL3kQGA/1WdFd4UNzn8Qs5exO6BNzy6VWTnl6BujLLV7vZ9aCFRNT3tWCNHmc7bRBFQoJnfqKYsSUJjP3e8YlaAkgivX/9yLK0qtD2MqGDVkb/Th5wVvl/wLyUel/yVmyKNrajMvLuR0BnVd3gwi6ql73L3LslAhB4d7T151xB0MMeEqrkQHLS0nHzrdoZOs96eFBFGbWyVneZyPB4RXHKPZvW+K04Bgmn+gLPtS1ieX9cQW7PIoY39dc88qQdoKZluBXlP61k126DUa9gwamLHz5yo0JxWX34Q==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=8alias.com; s=dkim;
	t=1796852376;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DXrA8SrJJttKGxkNQuielQPNbGqXVo7P9WtHnEkTPOQ=;
	b=jqdf4Ucz0LbcjlTfQMF4/FH0Li0pts9wMSMaZ8Vl7vs/IeL5qlSIXY9GtlBvKg5c5RrCBk
	YQzOerDephbDBS20bRHmyXVrCIeZKFnQPYDniy/3b+EeoOs3DWuZe4VEPEjv0qtcMR7DrG
	yOAYJPFaYM/1WYIQx6TLLIWhwADA7JU=
Date: Wed, 09 Dec 2026 21:39:25 +0000
Subject: [PATCH RESEND 6.12.y 2/2] mm/early_ioremap: Sign-extend PAGE_MASK
 when aligning the physical address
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
Message-ID: <179685237532.6.643451226334241850.1847891663@8alias.com>
References: <179685226611.7.829265824136840032.1847888462@8alias.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1847891693
X-SimpleLogin-Want-Signing: yes

From: Radek Marci=C5=88a <github.unusual340@8alias.com>

[ Stable-only fix: mainline is not affected since v6.13, see below. ]

On 32-bit kernels with a 64-bit phys_addr_t and an unsigned long
PAGE_MASK, which in this tree is x86-32 with PAE, __early_ioremap()

=09phys_addr &=3D PAGE_MASK;

clears bits 32-63, so early_ioremap() and early_memremap() of anything
above 4 GiB map the alias at the low 32 bits instead. Cast PAGE_MASK
to signed long so it sign-extends.

Mainline lost the bug when commit efe8419ae78d ("vdso: Introduce
vdso/page.h") and commit d4a65302dd84 ("vdso: Change PAGE_MASK to
signed on all 32-bit architectures") made PAGE_MASK signed on 32-bit.
Those rework PAGE_MASK for every architecture, so they are not
backported.

Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
Assisted-by: LLM
Signed-off-by: Radek Marci=C5=88a <github.unusual340@8alias.com>
---
 mm/early_ioremap.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index ce06b2884789..ba0acdb72396 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -129,7 +129,7 @@ __early_ioremap(resource_size_t phys_addr, unsigned lon=
g size, pgprot_t prot)
 =09 * Mappings have to be page-aligned
 =09 */
 =09offset =3D offset_in_page(phys_addr);
-=09phys_addr &=3D PAGE_MASK;
+=09phys_addr &=3D (signed long)PAGE_MASK;
 =09size =3D PAGE_ALIGN(last_addr + 1) - phys_addr;
=20
 =09/*
--=20
2.56.1



