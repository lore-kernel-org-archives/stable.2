Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.189
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014097;
	b=UHY2ZRxBTeg7lNyXc7sIgJn7WmlTX8zw8lt/13NSOdbHDhoZdIxPuPX8l4h/+17iiOM1
	 BjdruDTkjYi2i65NHDknXuWUR+SDOuO2rx2Se2IPz18abHCMXo4l7NrjOvOekFGbGKXAV
	 b5brqGISybe0PSJpzAElOSUG6m1x6w8GTuT0RVCv7yayxA0PBqK9KsPUNZEVWxueyCkbs
	 hZUROTMznJomUhnEEPveYertLs89t2zE63Yk9jvQeh3irbvajcziQ5+b82gaRPcAzaSqB
	 /zK5CSM5mpgRPrl1hCQ2YPfY6/udqHHHM+kfSYlUbrAHuHSAYNtP3cDY3E93dxF2Igg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014097;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wFT3O5SZtKauO+WPMz0idpbMD6Zb6wm2bkGMy7MdAKc=;
	b=hEmosEDnbbIanrJE0W/aTi3WTu3tYpCoXj7TJ4KuTg/WFaL7vtlYCh7krdWvQQFBh8R6
	 WzxFWMojioI0v5egRVO+LTMpCLjjPdWBwJIbkPmsbJDyOu8kW4hJfshXx89+vzwOxlwQQ
	 rvVX0H3rHxSKXxx0EI0PD0OhK45AydJvRGnivRuQcvfjdx+bJ99+jMoNwAthbNrMc6HHO
	 1L0YpJduxI9S/QpEU0L6gCeKqM9CXZNAcy+d07+rAyPWXwmA7upMYKSQ5pwy19+Fz1LH2
	 SlH5AmJiiFWKJ9VKfrwRJuAaWeOS6hlfSJEupdnReVRJtvZobDGJzisxG3OkSro2GfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rv52Q4sX;
	arc=none smtp.remote-ip=91.218.175.189
Received: from mta0.migadu.com (out-189.mta0.migadu.com [91.218.175.189])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0B58606A336
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 08:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0B58606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rv52Q4sX
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=R45nAKN2kl9GZGCkcmSk5oO5zmVkm1XRnPsb5STtEH4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798014094; v=1; x=1798618894;
 b=rv52Q4sXmagJZamuknhevMI2qkvdlkCH5fp52OziNIcCentmTV3+rmWgvg2fBlIo9gWBNQb9
 2i4yAjAFj2W+C0an1OGvGACzy3EDiTEy2qtWoYDwF1fgeDtoAo9UKKO6aWnQuKKi4KRw1fjPxNm
 E2ajR40jsDW2G4AKo/e5FdQg=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4a57ed75d2a715e6;
	Wed, 23 Dec 2026 08:21:34 +0000
X-Mizu-Trace-ID: 4a57ed75d2a715e6
X-Migadu-Flow: FLOW_OUT
From: Tao Cui <cui.tao@linux.dev>
To: zhaotianrui@loongson.cn,
	maobibo@loongson.cn,
	chenhuacai@kernel.org
Cc: kvm@vger.kernel.org,
	loongarch@lists.linux.dev,
	kernel@xen0n.name,
	cui.tao@linux.dev,
	Tao Cui <cuitao@kylinos.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2] LoongArch: KVM: Reject ONE_REG access to GSTAT and GINTC
Date: Wed, 23 Dec 2026 16:21:26 +0800
Message-ID: <20261223082126.1083046-1-cui.tao@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222131947.1014513-1-cui.tao@linux.dev>
References: <20261222131947.1014513-1-cui.tao@linux.dev>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Tao Cui <cuitao@kylinos.cn>

KVM reuses the guest CSR slots for GSTAT and GINTC to save and
restore Root.GSTAT and Root.GINTC during vCPU context switches.

Neither CSR is registered in kvm_init_gcsr_flag(), so their flags
default to zero.  Since _kvm_getcsr() and _kvm_setcsr() only reject
CSRs marked with INVALID_GCSR, userspace can read and overwrite
both slots through KVM_GET_ONE_REG and KVM_SET_ONE_REG.

On the next vCPU load, KVM writes the userspace-supplied values to
the corresponding Root CSRs.

For GSTAT, this can leave the hardware GID inconsistent with the
VPID assigned by KVM, since __kvm_check_vpid() only updates the
GID when assigning a new VPID.  For GINTC, direct writes bypass
the masking applied when setting ESTAT, which only updates the
virtual interrupt pending bits in GINTC.

Mark both slots with INVALID_GCSR to reject direct userspace
access.  KVM's internal accesses to these slots do not consult the
flag table, and guest CSR emulation only checks SW_GCSR.

Fixes: 1f4c39b9892e ("LoongArch: KVM: Implement vcpu load and vcpu put operations")
Fixes: aac656857e9f ("LoongArch: KVM: Move host CSR_GSTAT save and restore in context switch")
Cc: stable@vger.kernel.org
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
---

Changes in v2:
- Leave the existing comment above kvm_init_gcsr_flag() unchanged
  to ease stable backports (Bibo Mao).

Tested on a Loongson 3A6000 running next-20261221.

Verified that KVM_GET_ONE_REG and KVM_SET_ONE_REG succeed for
GSTAT and GINTC before the fix and fail with EINVAL afterwards.
Access to GCFG and CRMD is unchanged.  A KVM guest also booted
with identical serial output before and after the fix.

 arch/loongarch/kvm/main.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/loongarch/kvm/main.c b/arch/loongarch/kvm/main.c
index fb3dc8237499..ab3710a63939 100644
--- a/arch/loongarch/kvm/main.c
+++ b/arch/loongarch/kvm/main.c
@@ -39,6 +39,12 @@ static inline void set_gcsr_hw_flag(int csr)
 		gcsr_flag[csr] |= HW_GCSR;
 }
 
+static inline void set_gcsr_invalid_flag(int csr)
+{
+	if (csr < CSR_MAX_NUMS)
+		gcsr_flag[csr] |= INVALID_GCSR;
+}
+
 /*
  * The default value of gcsr_flag[CSR] is 0, and we use this
  * function to set the flag to 1 (SW_GCSR) or 2 (HW_GCSR) if the
@@ -48,6 +54,14 @@ static inline void set_gcsr_hw_flag(int csr)
  */
 static void kvm_init_gcsr_flag(void)
 {
+	/*
+	 * KVM uses these slots to save and restore Root.GSTAT and
+	 * Root.GINTC during vCPU context switches.  Keep them
+	 * inaccessible through ONE_REG.
+	 */
+	set_gcsr_invalid_flag(LOONGARCH_CSR_GSTAT);
+	set_gcsr_invalid_flag(LOONGARCH_CSR_GINTC);
+
 	set_gcsr_hw_flag(LOONGARCH_CSR_CRMD);
 	set_gcsr_hw_flag(LOONGARCH_CSR_PRMD);
 	set_gcsr_hw_flag(LOONGARCH_CSR_EUEN);
-- 
2.53.0

