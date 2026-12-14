Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290239;
	b=wVn+QAXoCoqEUWgP8fyhik/o3+akkJ86LAK53qeCeAyTskCS52cRa6gM7ELQezFZSTYJ
	 tM7txBI/vSR0BoJiFcJTJu1uOqqVg/1KJeVgf6WdMohpx7DEOSF2CjPvZAWjZOLgli8NA
	 9TOkbUp5WhCXK5AJdInHZOrLShTHDMhy34jZELgxv4VxDA9qfBqI1VQwzmWVI4T1lZ6hg
	 tujjMrM/ZeZg/C4XnB+69ZxZIGwpK5+tkq+R48FwmD50+AXXKiKVC7HYA7Logz/prqSne
	 wGtRtq8Cghj1zjuWvvs8ombT4osXmYjtw0VBEgLVTv2nFzVTfiK1R0/lNwlIYSYEjBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
	b=ZLAzZm9UuqF5rhaDxFN6jA79VMFcwoz1tw/aNDHkaovvNf5BG209TCb37owgRDC4NwuI
	 tL/BDiq55WBhScQwYt84XPd2ql70Bh/WuvTfZf6pOqHVvpzNXd9H7R16uQNeHXJETo8yK
	 1t7Ap3gS/sMRrQRluRCBvxxwx6yy58x1PhQr2efDK1R76jRpfacl4BH+aGIuP0L3Xn74P
	 yyCLUqlaw7bHlGUwBBSvfiAB9cZ6GpEklmJ2LtAlrvZ2vaXm0OJjVnv3uumL++DMJqIGj
	 SfoYgcJbt3ntCEqn4tqJSkGdbF4o8GeKCo7bJaqR6DqewuoCTdoM2s4idqsL/BGIbCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeZQfqDB;
	arc=none smtp.remote-ip=209.85.160.69
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8E8D606A322
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 23:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8E8D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--coltonlewis.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FeZQfqDB
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-46617932071so51668fac.0
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 15:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797290237; x=1797895037; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=FeZQfqDB6nFk3XuEzwqYi24ATut21bvK74CQeyvNW3zUv6zWEUjVe8HJ21GKuXUS98
         KOnY/QYraY6WiPZ8r1ujgd2u8nP+pKzS0YlxuQwAnrqxuaRLX0Vfr9okeJJgLXHe8NhU
         X56ZeG5oGXfBdoK67cso5R1h0za84XQSQ8EH/J++4F3Briw5gDN88ujsvQfpLseRxaum
         H+49RrwV5DsHUm2aclKnrXOtup974BTFogRpNdZXmLVib61YyPkB9+YtWqJ8LZZRDgd4
         Yladc3QayIxDJe7KP+tIKTghPpgdHjvSczBhunLk+5LZPhR62jihXD4Dfj/iKo/EOjkW
         OpZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797290237; x=1797895037;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XCW5yfjHjkqqh/PZ6Od6oWXiSWWb5Wg/Q/vafxowDuQ=;
        b=2BIi1mUkscoy9qRPZJqpnWmVij/jo/sMMr3d9j0zb536fs8rb7d7ghnwdF7kKvC0a+
         b82CZT7+kHFTdZVO5xDHsCNrTqOJGQf3yOkLr23UahcYpoDCql623F1KvUIAAsfqqI6q
         XW+u8dydcvzl88Y4u16vq0wu2T+3GFXXZZBi64SVG+sCupEHsdFWW0D0t+/atcxo2q2c
         Kl87d6+IdIDeZgrMAfzRjVwsAJ3bsZnKRtzVkjcIfkUQvnbwLOqSbB/IJwJk4B8s19ao
         S4ADMvhForiteP5SkyZ5BMcjwca+hRnS2LnMVeEihFzf1ln5JBFT/8Az2H5/gm8TM4IB
         bUiA==
X-Forwarded-Encrypted: i=1; AL+hErFUzMq2PKvIAYGT/l1H8pR6SCA5gQR3oFGQUhuwCYVNa3/4vIbi2Eo7DbGDXk2gJLBNrxbUGZY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/DvdWzQMSW0mXYW1g1wOLbc8vCekk76zpgRJlbPikOXwgL7hJ3
	E/GB2vf4Pd0ts237pYm2etuvn9zo++LZ/IfoGajzbzmSM2aAzxPNKvK2Feaxq/vysf8B+l/ozmR
	QGaqoOBXLdB2omlO4sddKjYYZ2w==
X-Received: from jabha51.prod.google.com ([2002:a05:6638:6bb3:b0:624:483d:4bf1])
 (user=coltonlewis job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:e00f:b0:71a:f0b8:5dc7 with SMTP id 006d021491bc7-71df9e9ac26mr208358eaf.8.1797290237426;
 Mon, 14 Dec 2026 15:17:17 -0800 (PST)
Date: Mon, 14 Dec 2026 23:17:16 +0000
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214231716.2552730-1-coltonlewis@google.com>
Subject: [PATCH] KVM: arm64: nv: Use FEAT_PAuth2 XOR semantics in kvm_auth_eretax()
From: Colton Lewis <coltonlewis@google.com>
To: Marc Zyngier <maz@kernel.org>, Oliver Upton <oupton@kernel.org>
Cc: Fuad Tabba <fuad.tabba@linux.dev>, Joey Gouly <joey.gouly@arm.com>, 
	Steffen Eiden <seiden@linux.ibm.com>, Suzuki K Poulose <suzuki.poulose@arm.com>, 
	Zenghui Yu <yuzenghui@huawei.com>, Catalin Marinas <catalin.marinas@arm.com>, 
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, kvmarm@lists.linux.dev, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Colton Lewis <coltonlewis@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With FEAT_PAuth2, pointer authentication signs and authenticates
pointers by XORing the PAC into the upper bits rather than replacing
them. For kernel addresses (bit 55 == 1), a valid signed pointer has
the bitwise inverse of the PAC in the masked bits, while a canonical
address has all ones.

kvm_auth_eretax() checks (pac & mask) == (ptr & mask) unconditionally
before checking for FEAT_PAuth2. On FEAT_PAuth2 hosts, this rejects
legitimate kernel ERETAA/ERETAB returns with an authentication failure
and accepts a forged bitwise-inverted PAC.

When kvm_has_pauth(vcpu->kvm, PAuth2) is true, compute
*elr = ptr ^ (pac & mask) and succeed only if the result matches the
canonical address cptr.

Fixes: 6ccc971ee2c6 ("KVM: arm64: nv: Add emulation for ERETAx instructions")
Cc: stable@vger.kernel.org
Signed-off-by: Colton Lewis <coltonlewis@google.com>
---
Tool-generated content:
- Initial bug discovery: automated LLM-assisted audit of arm64 nested
  virtualization code.
- Patch, commit message, and QEMU verification test drafted with Gemini.

Testing:
- Verified under QEMU 11.1.3 TCG (arm64 VHE+NV2, FEAT_PAuth2/FPACCOMBINE,
  CONFIG_PROVE_LOCKING=y, kvm-arm.mode=nested) with KVM selftests
  (hello_el2, nv_vncr_abort, at) and a targeted ERETAA/ERETAB test
  covering valid and forged inverted PACs on bit55=1, bit55=0, TBI1=1
  tagged VAs, and VHE vEL2->vEL2 fast path. Fix not yet tested on
  bare-metal arm64 hardware.

 arch/arm64/kvm/pauth.c | 17 +++++++----------
 1 file changed, 7 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/kvm/pauth.c b/arch/arm64/kvm/pauth.c
index bb6c42e780583..299f44deaab12 100644
--- a/arch/arm64/kvm/pauth.c
+++ b/arch/arm64/kvm/pauth.c
@@ -182,6 +182,11 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 
 	pac = compute_pac(vcpu, cptr, ikey);
 
+	if (kvm_has_pauth(vcpu->kvm, PAuth2)) {
+		*elr = ptr ^ (pac & mask);
+		return *elr == cptr;
+	}
+
 	/*
 	 * Slightly deviate from the pseudocode: if we have a PAC
 	 * match with the signed pointer, then it must be good.
@@ -192,15 +197,7 @@ bool kvm_auth_eretax(struct kvm_vcpu *vcpu, u64 *elr)
 		return true;
 	}
 
-	/*
-	 * Authentication failed, corrupt the canonical address if
-	 * PAuth2 isn't implemented, or some XORing if it is.
-	 */
-	if (!kvm_has_pauth(vcpu->kvm, PAuth2))
-		cptr = corrupt_addr(vcpu, cptr);
-	else
-		cptr = ptr ^ (pac & mask);
-
-	*elr = cptr;
+	/* Authentication failed, corrupt the canonical address. */
+	*elr = corrupt_addr(vcpu, cptr);
 	return false;
 }

base-commit: 7cf596e390fba9539a7473e2e2caaf35a1c1cfcc
-- 
2.56.1.987.g2ec0ab4260-goog

