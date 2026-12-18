Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575594;
	b=cC95NhXBkbxmLM68XY0vNxSP+S/ZJB6dcZ/0oIsgnyqK7n857D4wkAAEeMnVsXVXtXLT
	 sFk29SOSvhrBvtJEJkATjG9NLLB9OLXLF1vyuHrck4D2BuX7gDs1SWqYqM3QUWg6Tmzib
	 vBiMO2YzDze1u/mNbQkYQOcp9/gCwlcT80oeAC+QHrO5rZdyU3WWdxs5OzPFrK/ELfop4
	 X/GFMtg0Wmv04EEWlT+5n6uf04eYr//sijExG2vF+ZLyevYlWe28XY1seEBo5z/57fyPu
	 LKciAEbg27K7WMyT6UAUA+s0RIUuHyP5lkDt1N3fAhDLapJ3WxqwZdgU/Nt2BHiphiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575594;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
	b=Xh5JT18/3e+95aAqST6i4IofWJUaJ6Vyob58lNJs9TUY46Ra3NabJlzM90fPhJh+Bt/t
	 T8lTCc9pznzqjLIVBnOqJZLQdafAaSpT6Ok4BB1fmgMOJwqeUbmsLJbwZgpDZh9i2Z9u+
	 E+s+J2yY/0fT2NrGlwZwzp5zPWRAQgNdkFL7x6wNnDdGWEd1Jg2AkuCp0MSJZfcodc/1N
	 GUXuZ7SZtnEzHJuo7KkfptclPMrZWpXBRXiZEJBLSBR/LV6I+TBsNTGiP4MXvU25OaZ/P
	 uSuYvEXNkjaoYLK6Z/Oz29bs1NICRy04aNqIxoe2jK5g0K1fndmsMdL/QzXkXt2SJiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fIJ3TJCQ;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3E2B606A332
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:33:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3E2B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=fIJ3TJCQ
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a3a7cb097so2653089eec.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797575593; x=1798180393; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=fIJ3TJCQKmdtDvnmqEKIPLV8xWv7zJM+zGLKO3W4w5Mk67av19JmpMRTS8dHvyaeYT
         yUL5bLZ6Q24NaOfYJmoWxum848C9DqnR+qhIRZ8f2ZpfI/Q3zIcb67SWAWvmEhYpwFTF
         zh/bC3FtzWGGx7+uHYKBFi8AUvjV3xeld7Ru/VCcnvvuZNbrCYSrKBYe3i264QkRbWAZ
         O+VhScg9FThJMv99+nu/io2oF6sBtFMzYlv+I0GZkF9I7s/c3w7Ock14FRH8GLoTMPh5
         hM6ZQ7PXvicfYteABKZPqldvpq2BwY98DbR2EGGLuEeCp8soCCx5g9EHIzjAcowt/7IB
         o8qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797575593; x=1798180393;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jdD6hiMa1kVC72yG7U1pPqEvqbqd4dIsOEwUmmtptaM=;
        b=UhEQeVheX+zoeJZ2OQIUiYa66RHRVnYdcaFwBzSNemZjihXA6V3fhHmDjwEPGbf8gF
         ni+QSugfwgu38kKrGvtff6uXm13MWxG8tIJ0WikJsKbTdua4yqHikdSxm1sHIi/awk57
         oPkxHrEVJHb0Mgb7ZIxtACOutOrgEU7mlo1MketF2QZ06gIjjmdAU8FlXgZuyNmu2gBV
         PqqBuuaOTOW/w9socsr9X3nD0KH7OjkGxRmXsRky/AX6PJKVaU+9ue4qDDLXKUNv4J/H
         4qTBNzZ4TyaEeTUIrdLHJaLptqh4JDRax0S0abXyVVC+1bTvgAJW6qozty5D7gq5q717
         V8Hg==
X-Forwarded-Encrypted: i=1; AL+hErG3U87Vodgh3iQ0EEMtrkZrjQY4qlDL2EE1g1a6+Fl7ojCm2p4sgVUakNWzi6NKVKKiI4nGw1c=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZjCjhsaiZItg9azw6xt5NX7rmKZfqa22NNnyVE9/c5mc5clYQ
	cwyf/ITOL/kMGpznT2InSD/Li9idgzlyH0VDh7hNyOpJqoE1SADq6enZjf4Cl7KwchI=
X-Gm-Gg: AZFdTZcTSGvbG2JXyu9UgnNovI822OuCjw5VPOuPuzqzaQkPReBxnzg7Pf7LWRXUh78
	RRNjSryAqP3tANv9pH3SZm8wxGsj+2ZNqhvIlI2681L4ut/Tp9YX5nmLem2Q6hrbTEHf/8eL/T7
	rs36yrXVkMMkvo2I+TD3Ie0JHdbTCi5lwjna5EpoTAY842pFTh9O+0mDn6nE9wpj2lx7tRdEZzK
	4TspX7JJLUY/diWzLbw0/+HAOP6s2VfWrtEzzknaTMhvAcNXDSGNf7Tnab9/I20eXOfYmzlbOxO
	NzvVenW4PpOILMxygqtTxnS8O5KXzt4uo1NiEOcdskkPbnpwvpKKISMzcNJ9HWvyTyoiFmzr/ki
	DgWfRY05lWKcD3qckGPX+7HfmSrvjzAfXMq90KkjE3+iJVH9C89kvDBovJuRVTIKkBEjHnvwIEQ
	trosDmWc+Ap1nCvcJDO4PBMTyaY+pbVuTZgd8RWr9YR2Xxe3gr9Lb4Ar/28f08a9DUZw9ICyZlW
	x0UNzqKY2IU9j8ujTsXp5EWULUDI8yEcqPfuj69PCOHexMzC7lrPIQYwPTyE2lxowiFRqLZ6sDi
	My5fG4g6sQwbbPgTuHwy2Z6ieQjh6vLNDQWr6+osAb4p4d7T7PPQbPP7fgH7WVcAot/VSvlUVnT
	fOmCypzKXoD3Zp6XoVEAxT1MAlsNyy4mmuWMnsCrvn+iuV+2oE46YhL+pnJV6ktAXGWq/XrwymI
	0qqkv+ehaFWvr7V9PP
X-Received: by 2002:a05:7300:8c14:b0:386:548e:e533 with SMTP id 5a478bee46e88-38a7266bfcemr5555851eec.18.1797575592702;
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e193-61f7-97ff-4985.sta.dodo.net.au. [2403:4800:34cf:9200:e193:61f7:97ff:4985])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a30a7csm24857304eec.17.2026.12.17.22.33.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:33:12 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: linuxppc-dev@lists.ozlabs.org
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] powerpc/swsusp: Load restore_pblist through the right register
Date: Fri, 18 Dec 2026 17:33:01 +1100
Message-ID: <20261218063301.42146-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

swsusp_arch_resume() loads the address of restore_pblist into r11 and
then reads the list head through r12:

	LOAD_REG_ADDR(r11, restore_pblist)
	ld	r12,0(r12)

r12 is not set at that point. It holds whatever its last user left in
it, and what happens next depends on the build.

In a little-endian kernel with a distribution configuration it held the
address of fw_suspend(), the last function called through a pointer
before swsusp_arch_resume(). The start of that function's code is taken
for the list head and the copy loop faults on it:

  BUG: Unable to handle kernel data access at 0x3842f4d03c4c0119
  NIP [c000000000153870] copyloop+0x0/0x10
  LR [c00000000033d690] resume_target_kernel+0x190/0x230

0x3c4c0119 and 0x3842f4d0 are the addis/addi pair at fw_suspend()'s
global entry point.

In a big-endian ELFv2 kernel built from pseries_defconfig it was zero,
and the load itself faults:

  BUG: Kernel NULL pointer dereference on read at 0x00000000
  NIP [c000000000144540] swsusp_arch_resume+0x10/0x20
  LR [c00000000033d568] hibernation_restore+0x1b8/0x280

In the same kernel built for ELFv1 it pointed at a zero word. The list
was taken to be empty and nothing was copied back at all.

Before the commit below both lines used r12. Read through r11.

Tested in a QEMU pseries guest (TCG, POWER9, radix, XICS) on
powerpc/next, v7.4-rc4 based, in those three builds: hibernate, power
off, boot and resume. With this patch the copy loop runs to completion
in all three. Resume as a whole still does not work on that
configuration: it then stops at a tlbie that a radix guest may not
execute, which is a separate, older problem.

Fixes: dab3b8f4fd09 ("powerpc/64: asm use consistent global variable declaration and access")
Cc: stable@vger.kernel.org # v6.1+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 arch/powerpc/kernel/swsusp_asm64.S | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/powerpc/kernel/swsusp_asm64.S b/arch/powerpc/kernel/swsusp_asm64.S
index f645652c2654..d977cc44a6ce 100644
--- a/arch/powerpc/kernel/swsusp_asm64.S
+++ b/arch/powerpc/kernel/swsusp_asm64.S
@@ -140,7 +140,7 @@ END_FTR_SECTION_IFSET(CPU_FTR_ALTIVEC)
 	sync
 
 	LOAD_REG_ADDR(r11, restore_pblist)
-	ld	r12,0(r12)
+	ld	r12,0(r11)
 
 	cmpdi	r12,0
 	beq-	nothing_to_copy

base-commit: 18aa406c518c80e1665c73b7295b7c7a4e296a17
-- 
2.56.1

