Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796049887;
	b=kk9CpASQvfgsWTj2sIruxAl5Tx9lmI1jAHCqo4x38Hc85xo4l/NhyN+5/UQmfb9blGR4
	 OJDZeCo1/BQUaV6Me4hdjLW7nKHk4Vjp3UC5ysF/3paYibR5ws4KC7mE/VOP5Ote7baCs
	 gt3L5kFKXU+03d2x3t0xNFW8+iI2lt0ayHzsiVpcTpKTAPUkQX5RTryyE7lvRMmpFlAKK
	 vwsoKWkbKzQ5eNj0NVar0h7uMrphSIqIvcZz2giPRbqP+waniRzNjsgrEI0l2shH48RQq
	 SkRjEnxlzG01XpsdoyTaRLI9HZCU1lo4ptC3ISLCRZNg5WKwLrBzCcWuxDRR42gogVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796049887;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N34TyMVQ4+NFG+asyH1r2e4trilIwAwYJKVF6T6ciPQ=;
	b=brtEUofOIz0Lqq/rT5fGhw7jNEuHv23cxSCvlxdqvGcCXgELNAZ23GBv13Ea/EpS8heh
	 ZmQ4n7V14F0b1TmLRWdg9qHZJEfteoCu6W6KCbNNmnC+TEjjx0PQQeakJDjR2A2e9y4rT
	 2RblfKFU8rxoRXiKHNlXVam5YU40RwMl8Jl4rQg4QQ2xaH1IL2pIl7h/ldJ90VMcgQmy2
	 EHU3fZ5ovGVEufGYsaPY6RMmiFydGBKKsXOVKKOX81xReFqmqXGMlp0Nr6CuhOVC5MPlk
	 enYmm7WvXkEtkkjh3snrnMKvFgj3GQJFWukfH39UdfOrOR3izLmZw37pzadgVQUZtNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="o/hPJ7M2";
	arc=none smtp.remote-ip=91.218.175.165
Received: from mta0.migadu.com (out-165.mta0.migadu.com [91.218.175.165])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAA9606A32C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 14:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FAA9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=o/hPJ7M2
X-Envelope-To: stable@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=SEuT4jzaw2dUWdPTmH9JlJ1U++evdLaqpiXyct8gxXM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796049884; v=1; x=1796654684;
 b=o/hPJ7M2/+D/NoB9hxEg2U5jWI6sK7oeIYBCVF/t5/ELf2ATYP7koutdbvy1WGTj1qCFsATO
 Z+Y4ZXhKRIlIsb4KAmFbMSOmogEjTZkWmM+NVMJixaqkpvPKi2iJkpI+UBZfpLPtT1SFxh6jqnk
 /GvK+xm0JXJTL2SGAT1xtdgk=
X-Envelope-To: stable@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 53241e14f4c36f8e;
	Mon, 30 Nov 2026 14:44:44 +0000
X-Mizu-Trace-ID: 53241e14f4c36f8e
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>
Cc: Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Vincent Donnefort <vdonnefort@google.com>,
	Fuad Tabba <tabba@google.com>,
	linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 1/3] KVM: arm64: Don't call kvm_setup_vcpu() again once a vCPU has run
Date: Mon, 30 Nov 2026 14:44:36 +0000
Message-ID: <20261130144438.3176276-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130144438.3176276-1-fuad.tabba@linux.dev>
References: <20261130144438.3176276-1-fuad.tabba@linux.dev>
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

KVM clears VCPU_INITIALIZED on a vCPU whose guest enters a disallowed
AArch32 mode, and the VMM can initialize it again. However, with the
flag clear, KVM_ARM_VCPU_INIT sets the vCPU up a second time with
kvm_setup_vcpu(), as if it never ran.

For a nested vCPU, if growing the nested MMU array fails in the second
setup, the error path frees the VNCR page. The virtual timer's offset,
CNTVOFF_EL2, is in that page, and the timer reads it from the freed
page the next time the vCPU is loaded:

  BUG: KASAN: use-after-free in timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
  [...]
  Call trace:
   timer_restore_state (arch/arm64/kvm/arch_timer.c:642)
   kvm_timer_vcpu_load (arch/arm64/kvm/arch_timer.c:910)
   vhe_vcpu_load (arch/arm64/kvm/arm.c:764)
   kvm_arch_vcpu_load (arch/arm64/kvm/arm.c:814)
   vcpu_load (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:179)
   kvm_arch_vcpu_ioctl_run (arch/arm64/kvm/arm.c:1426)
   kvm_vcpu_ioctl (arch/arm64/kvm/../../../virt/kvm/kvm_main.c:4575)

When the second setup succeeds, the vCPU is reset with the flag still
clear, and that reset overwrites what the VMM wrote to MPIDR_EL1 and
CLIDR_EL1, which KVM must reset only once.

Only set up an uninitialized vCPU that hasn't run. Reset one that has,
as for an initialized vCPU, and set VCPU_INITIALIZED before the reset
so that the two registers are kept.

Fixes: 469c4713d4802 ("KVM: arm64: nv: Allocate VNCR page when required")
Fixes: e016333745c70 ("KVM: arm64: Only reset vCPU-scoped feature ID regs once")
Cc: stable@vger.kernel.org
Signed-off-by: Fuad Tabba <fuad.tabba@linux.dev>
---
 arch/arm64/kvm/arm.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/kvm/arm.c b/arch/arm64/kvm/arm.c
index 157bf4b812020..cfaaadd97233f 100644
--- a/arch/arm64/kvm/arm.c
+++ b/arch/arm64/kvm/arm.c
@@ -1883,12 +1883,15 @@ static int kvm_vcpu_set_target(struct kvm_vcpu *vcpu,
 	if (ret)
 		return ret;
 
-	if (!kvm_vcpu_initialized(vcpu))
+	/* A vCPU that has run is only reset even if it is no longer initialized. */
+	if (!kvm_vcpu_initialized(vcpu) && !vcpu_has_run_once(vcpu))
 		return __kvm_vcpu_set_target(vcpu, init);
 
 	if (kvm_vcpu_init_changed(vcpu, init))
 		return -EINVAL;
 
+	/* The reset keeps the vCPU-scoped ID registers only with the flag set. */
+	vcpu_set_flag(vcpu, VCPU_INITIALIZED);
 	kvm_reset_vcpu(vcpu);
 	return 0;
 }
-- 
2.47.3

