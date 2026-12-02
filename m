Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=193.142.43.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179917;
	b=pFtfAoePc2PQtr5wzqwTlcqjioy4bRWQ/8wzyw7eRkoKvKUkKUVvmD7IjNq435DmG1Zc
	 JT4C1lSh6SUDsDsYog/jCNgaTWNVkOg6ZMwlI1D7XWBCs7JYjz+w9irpnquejRr88b/VQ
	 2wUP9FjVU3ktI1PqzsTWYZQKdJOZUh1TD7LhiD9JD8cEfbi/B9HuhmcOWd10zbMggs4se
	 1t0s/R/Pbu6sPqPTOfKvy6EWSum0ZitzjwR6w2ZqnN2uEPNe6FTAfZKdMqRbYC5gBjhz6
	 E1FlyAkUBvMEHVJNgPeWuBAHUAGtANXF+BgEzmL/AImMcYEDz78uX8mfn1EqxvR+c7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179917;
	h=DMARC-Filter:Date:DKIM-Signature:DKIM-Signature:From:Sender:Reply-to:
	 To:Subject:Cc:In-Reply-To:References:MIME-Version:Message-ID:Robot-ID:
	 Robot-Unsubscribe:Precedence:Content-Type:Content-Transfer-Encoding;
	bh=3RXDkUqMS2Rn6rg39wpl0jmfxx4CvuVn1QgAoIgCHAQ=;
	b=guIFM8o5uzUBC5lw19g3teBC3T88K+nwawCTOpeAN4CkW1XrBH6k1IX/QieoqFgT28RJ
	 i3KiEDitE2+YfSe2fdPG98iakFXMgZeNOjVZI6Idg6k2iaQZ6UosFrfq9O9NiO9T7NOJx
	 uQVUswLzF2R4KGzrRh+jnN9J70FkKi7zKO2NOE3wMXkAVL6qPB6AFt6ucb6JQxX8oOq+Z
	 t6SuP07woAn7s1ueR+hZ42+SPMESdvAGdA/BNhX988M1a8tjqQNsgDX5KGLrjrn8AFsdl
	 NtPdow2M/0vqSR2UYVa/tw9zB3MDJvIQboIhePIucdSBq/KreAEvIwNa5nomMgvWRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linutronix.de;
	spf=pass smtp.mailfrom=linutronix.de;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3xFeaDEf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u4uqQyW6;
	arc=none smtp.remote-ip=193.142.43.55
Received: from galois.linutronix.de (Galois.linutronix.de [193.142.43.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C787F606A31A;
	Wed,  2 Dec 2026 02:51:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C787F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linutronix.de header.i=@linutronix.de header.a=rsa-sha256 header.s=2020 header.b=3xFeaDEf;
	dkim=pass header.d=linutronix.de header.i=@linutronix.de header.a=ed25519-sha256 header.s=2020e header.b=u4uqQyW6
Date: Wed, 02 Dec 2026 02:51:52 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020; t=1796179914;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3RXDkUqMS2Rn6rg39wpl0jmfxx4CvuVn1QgAoIgCHAQ=;
	b=3xFeaDEfr9ZqjoRdkGGLHIJbuoY7tIAMsFvrVxFrOy06R4FhdqdgqVZrkfPjDs/JVxfpqE
	D2SSwJ2A+gwXsKPSujJbjc1TOjBUK9Q4ylO4TppoM8A6J1oAcJXAzYY7dIZRtswRDxAGVF
	Tmi9JB6cR0XETqi0dNaZMAAClr4ii3VFitpjBSrVFzom4aHgqftcPSFud4pHDSdm9UaCFp
	P7HI3qANVZDiNmmozxkYyyEDZfS1SXw/uM32j1ruW4oYoXsFs8p9f91NJ5aWEmt1lTXzbX
	XS2jId9eTj7OS7H5bV06vpXEOaUpKW8lSCbwyJhsaPI5B0sJMpfCmaD+cK8mgw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=linutronix.de;
	s=2020e; t=1796179914;
	h=from:from:sender:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3RXDkUqMS2Rn6rg39wpl0jmfxx4CvuVn1QgAoIgCHAQ=;
	b=u4uqQyW68ZK6HhY3MM+WEAjdjyhpk4+7tII1OOHYonu1dRBBwBNMdOGwiIZtELAZJLKDr4
	lQdgxY8W39p42/BQ==
From: "tip-bot2 for Ashish Kalra" <tip-bot2@linutronix.de>
Sender: tip-bot2@linutronix.de
Reply-to: linux-kernel@vger.kernel.org
To: linux-tip-commits@vger.kernel.org
Subject: [tip: x86/urgent] x86/sev: Handle DR7 accesses in the #VC handler
 after GHCB teardown
Cc: Ashish Kalra <ashish.kalra@amd.com>,
 "Borislav Petkov (AMD)" <bp@alien8.de>, stable@vger.kernel.org,
 x86@kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: =?utf-8?q?=3C4f8dc645aafd49c65dfa5456f097b4d3122862e4=2E1796158?=
 =?utf-8?q?168=2Egit=2Eashish=2Ekalra=40amd=2Ecom=3E?=
References: =?utf-8?q?=3C4f8dc645aafd49c65dfa5456f097b4d3122862e4=2E17961581?=
 =?utf-8?q?68=2Egit=2Eashish=2Ekalra=40amd=2Ecom=3E?=
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <179617991269.1190409.14893577214317178051.tip-bot2@tip-bot2>
Robot-ID: <tip-bot2@linutronix.de>
Robot-Unsubscribe:
 Contact <mailto:tglx@kernel.org> to get blacklisted from these emails
Precedence: bulk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

The following commit has been merged into the x86/urgent branch of tip:

Commit-ID:     a7505e93b280feef120376e17e0c7fd2839c2f42
Gitweb:        https://git.kernel.org/tip/a7505e93b280feef120376e17e0c7fd2839=
c2f42
Author:        Ashish Kalra <ashish.kalra@amd.com>
AuthorDate:    Tue, 01 Dec 2026 21:00:30=20
Committer:     Borislav Petkov (AMD) <bp@alien8.de>
CommitterDate: Tue, 01 Dec 2026 18:37:50 -08:00

x86/sev: Handle DR7 accesses in the #VC handler after GHCB teardown

machine_kexec() calls hw_breakpoint_disable(), which writes DR7. On
SEV-ES/SNP guests that do not have DebugSwap enabled, DR7 accesses are
intercepted and delivered to the guest as a #VC exception, which is
normally serviced using a GHCB.

By the time machine_kexec() runs, snp_kexec_finish() (called from
native_machine_shutdown()) has already converted the per-CPU GHCBs and
the boot GHCB back to private, set boot_ghcb to NULL and cleared
sev_cfg.ghcbs_initialized. The DR7 write therefore raises a #VC that
dereferences a NULL GHCB pointer and kexec fails.

Before

  3645eb7e3915 ("x86/fred: Fix early boot failures on SEV-ES/SNP guests"),

__sev_get_ghcb() returned the per-CPU GHCB in this window. That page had
already been converted back to private, so the hypervisor could not read
the request nor write a response, and the guest treated its own stale
GHCB contents as a successful reply. The DR7 write was silently dropped
and the kexec only worked by accident. Since that commit, __sev_get_ghcb()
returns the now NULL boot_ghcb instead.

The GHCB MSR protocol cannot help here: apart from CPUID, it has no
request that corresponds to an intercepted instruction, so a DR7 access
cannot be forwarded to the hypervisor without a GHCB.

So, handle the #VC without a GHCB: verify that it is a genuine DR7
access and complete it locally, returning the reset value for reads and
dropping writes.

This is safe because, without DebugSwap, the hypervisor only tracks the
DR7 value and cannot load it into the encrypted VMSA, and the kexec'ed
kernel writes DR7 again in cpu_init(). Only DR7 accesses are currently
handled this way; any other #VC in that window terminates the guest with
a new, specific reason code instead of dereferencing a NULL GHCB.

  [ bp: Massage commit message. ]

Fixes: 3074152e56c9 ("x86/sev: Convert shared memory back to private on kexec=
")
Signed-off-by: Ashish Kalra <ashish.kalra@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/4f8dc645aafd49c65dfa5456f097b4d3122862e4.17961=
58168.git.ashish.kalra@amd.com
---
 arch/x86/coco/sev/vc-handle.c     | 35 ++++++++++++++++++++++++++++++-
 arch/x86/include/asm/sev-common.h |  1 +-
 2 files changed, 36 insertions(+)

diff --git a/arch/x86/coco/sev/vc-handle.c b/arch/x86/coco/sev/vc-handle.c
index f25d302..0daba06 100644
--- a/arch/x86/coco/sev/vc-handle.c
+++ b/arch/x86/coco/sev/vc-handle.c
@@ -872,6 +872,39 @@ static __always_inline bool vc_from_invalid_context(stru=
ct pt_regs *regs)
 	return is_vc2_stack(sp) && !is_vc2_stack(prev_sp);
 }
=20
+static bool vc_handle_no_ghcb(struct pt_regs *regs, unsigned long exit_code)
+{
+	struct es_em_ctxt ctxt;
+	long *reg;
+
+	/* Without a GHCB, only DR7 accesses are currently handled */
+	if (exit_code !=3D SVM_EXIT_READ_DR7 && exit_code !=3D SVM_EXIT_WRITE_DR7)
+		goto fail;
+
+	if (sev_status & MSR_AMD64_SNP_DEBUG_SWAP)
+		goto fail;
+
+	if (vc_init_em_ctxt(&ctxt, regs, exit_code) !=3D ES_OK)
+		goto fail;
+
+	if (vc_check_opcode_bytes(&ctxt, exit_code) !=3D ES_OK)
+		goto fail;
+
+	reg =3D vc_insn_get_rm(&ctxt);
+	if (!reg)
+		goto fail;
+
+	if (exit_code =3D=3D SVM_EXIT_READ_DR7)
+		*reg =3D DR7_RESET_VALUE;
+
+	vc_finish_insn(&ctxt);
+
+	return true;
+
+fail:
+	sev_es_terminate(SEV_TERM_SET_LINUX, GHCB_TERM_VC_NO_GHCB);
+}
+
 static bool vc_raw_handle_exception(struct pt_regs *regs, unsigned long erro=
r_code)
 {
 	struct ghcb_state state;
@@ -881,6 +914,8 @@ static bool vc_raw_handle_exception(struct pt_regs *regs,=
 unsigned long error_co
 	bool ret =3D true;
=20
 	ghcb =3D __sev_get_ghcb(&state);
+	if (!ghcb)
+		return vc_handle_no_ghcb(regs, error_code);
=20
 	vc_ghcb_invalidate(ghcb);
 	result =3D vc_init_em_ctxt(&ctxt, regs, error_code);
diff --git a/arch/x86/include/asm/sev-common.h b/arch/x86/include/asm/sev-com=
mon.h
index 01a6e4d..b0a64a4 100644
--- a/arch/x86/include/asm/sev-common.h
+++ b/arch/x86/include/asm/sev-common.h
@@ -209,6 +209,7 @@ struct snp_psc_desc {
 #define GHCB_TERM_SECURE_TSC		10	/* Secure TSC initialization failed */
 #define GHCB_TERM_SVSM_CA_REMAP_FAIL	11	/* SVSM is present but CA could not =
be remapped */
 #define GHCB_TERM_SAVIC_FAIL		12	/* Secure AVIC-specific failure */
+#define GHCB_TERM_VC_NO_GHCB		13	/* #VC that can't be handled without a GHCB=
 */
=20
 #define GHCB_RESP_CODE(v)		((v) & GHCB_MSR_INFO_MASK)
=20
