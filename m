Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319979;
	b=P/OFygrf8SiCb3vXASfAhxOrdXlFF5G7B6YLekCU5mTG0T3SBiZrTI7QGJsh/cZYvX/y
	 xbFxKicxP21lw+rYO7tGuKRMLVv4YUirf8a4sd2ad5B+Oz4XYV0DOhqkRl+VGUUYZejVk
	 nsfwuUaMTroUkX47CfZhatJcVrzFJHXbBBAcdK2MRdmqPsDDpyxo1SPVSLTSZe9kQvH+d
	 ZBNFU9Z59UByKpvqaPrg3b89SNfSO/vRomuKCA4OUZjFx6MDE7/TFvwcgZAE8VLW4TQcU
	 M5mhBn/AvP8sUqaiZ+Xz09EQGhFbGUoSBVVYyq0c7x+mMHEtTdJKQ1VCP2cE6Mt+9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
	b=uX5w7sYVvJW2VhzPponikDBM+wYwvz2vvIQf4sVybA9sKt8PfzhzL6U7vRUMcAXNqF9z
	 gblX8umZxVsbeqyrWriUtPYDImGsZmoBYgRfxVTsQv5jYMblzoOMeOAjD/iu9zKUpjGk7
	 flOF76mv4pxtB9t/qLS2WnDSt7211UoU7qt6zfLaGBn4knarWkWWlfJ4G99CPYoXPD36M
	 IstaTZ0T0cRI0UjqYlgQUtcd6KkgwWABPrQLEJoJth+80St2ETqSMfpuqQ+DTaYhA4LQh
	 2cQBL2jXD9tf0zjZDKh8WvEpjQuYBsA/SirqmJlKDqMruWTSzABy2oriIO5e4QgQPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651F6606A31A
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 21:19:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 651F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ppzH7TXF
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2382415f8f.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319977; x=1798924777; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=ppzH7TXFDkpIcnF3PUIh/Pd9JNg3gFe8i+oeJG+LbmzHweatKuVlGNVoy2psOwNIQr
         DYlMz1IBgJ8DPN38RiAI0vrW7BUFKoBJWwuPFlniJBsYh5kcXwC1Ias3tq9+vImRmArx
         EHRe7zRJCsPPF3ijhMHLWoOwlPZ+AZIhcDpctNrBQZ1zmuuzdJ2eLQYGCin6GKM6F7cR
         86Ao6RDKjJiddGGYt9ZuNw9rZutewwziiD1Hs6OzgMRDxy6ahasPasc9dLeBsBGn6dcq
         9zbDj3ZLlH1f8hjfIJvxp23Sg4GihZRiGQUEeJzPNqPf1EwvR06pDH2+kToIY0l22JmL
         h+/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319977; x=1798924777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ib1TJUzIYXzjhIQDm64K42M5bSrtR60728ojfLOdI3o=;
        b=FR2tva7iyiwOZHE8+TldvY/A7FCAnMT9VFuadh55aZN3T1EkdAZYCVENQKHVQtYmJg
         qXaSqRMa2siZGxD5qHVWQsM+SquSGMz7ODGfsZjV0biUCBJjAHDzoyiKwkB7KERKxpi2
         /r33owv0bk8Y10ZsJxy5e8sNfIirAHVAe+IkgfML1OQ711msew5qPn+6K5cU9eWh0aQ1
         TEkaHGUYWn0ONkGGaRDnBOFQVzFnMODDSRSOluWKNHHQoHGt1DMq818KfWFpr77zrWjN
         xfUyabzXISaKkM7Kiy01VnEed/3UQczlHIwjf9GSRiIC6VueSkbGiuvvsol7pA99K3zl
         UMxQ==
X-Forwarded-Encrypted: i=1; AL+hErFUtsKP1j+tBUALeU1IX3ZKJwBeHK0sHWmmKIMjHF8TtmWB61EsKcxF3N4KxQCOjlteWb2xIfk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGZ7JANVt7RgLv3N0JF+DMEst+/jCutLQezGV8dCXCE98VkHXV5
	rFgkV8QVNG2BDlzfmtYbUx5cwrTOrTrehQFHiZ9i0qt20Tc2AZSJAkmI
X-Gm-Gg: AZFdTZdXpoN9WZUz48jYZH/Tu8G+ZY6O7c4vrwAWPKJ6l4/kx4u8kw9aC3IXSJSv+Gl
	4sWtlSHUvWDDzWQH8lZf72eQDglyUzVNyM/gHsIote6+TZmAoAFWurpA3GG5FRz+Iu2dWkiwf/7
	8W5JmeCSj6XuJ6XQf+kL5quJGAJbDH61RBjXJePNjHBEn4qVq6ovjePhxUsnVb+nvnVLjqdLVut
	hdxGBoW26itLN14VeHPhjrTTXWTC2hcec7Y35WyGCagYSy7/tCQDaZuyhZbOH07SrQoef7wB7Q0
	4URdek8MWlO8NQBbV6fO/erm/aI7QOXHATr8QU8DzpZ3DJIG7LsLT7zoDXkrYoH1eSGtQ6xaYvK
	ROUK+7hpih3Kf7xTEmJ728N7z3bcCbakQdKVU4LYCrhhJnMF8CG+er6B5S3yEXahIhnUtuln/Q+
	hKwvkesGpBQDo8/07hR2KRs97qKxzjcLlaLLArMigiJbx6k5VAYF01rfq2YZSsIJckCf3D0G6cS
	t5sPrG1uP+ygFsJavSIU75LcU/SIY0l/hyBOZYiy1W8dCn7xfVz6onvN8zexhnB+kQm6t3yMUV+
	TwlbRV+4vt2VQxpTvNzLiKpCxZAMAzbVocueVMfCluLCKBU7xJsKD95ml5hCExmkMgdrWbD0vE8
	SHZw/7sAp738hunw9KZouglA9zRWQaJM=
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id ffacd0b85a97d-4f14fa66314mr12676135f8f.29.1798319976698;
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:36 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] KVM: x86/mmu: Fault on reserved bits in nested NPT PAE PDPTEs
Date: Sat, 26 Dec 2026 22:19:23 +0100
Message-ID: <20261226211924.49393-2-guido.iaquinti@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226211924.49393-1-guido.iaquinti@gmail.com>
References: <20261226211924.49393-1-guido.iaquinti@gmail.com>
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

If L1's nested page tables use PAE paging, KVM reads the nested PDPTEs
from guest memory, via nested_svm_get_tdp_pdptr(), both when it allocates
the PAE roots and when it walks L1's NPT.  Unlike a PAE guest's PDPTEs,
which load_pdptrs() checks, nothing checks the nested PDPTEs for reserved
bits: FNAME(walk_addr_generic) only checks the present bit, and
mmu_alloc_shadow_roots() shadows any present PDPTE with a visible gfn.

KVM thus translates L2 GPAs through a nested PDPTE with reserved bits set
instead of synthesizing a #NPF with PFERR_RSVD_MASK.  If one of bits 63:52
is set, the root and the walk also disagree: mmu_alloc_shadow_roots() sees
a !visible gfn and leaves the PAE root invalid, whereas the walker drops
those bits from the gfn and completes the walk.  FNAME(fetch) then can't
reach the target level and hits KVM_BUG_ON(it.level != fault->goal_level),
killing the VM (older kernels WARN).

Check nested PDPTEs for reserved bits in the walker, and don't shadow
PDPTEs with reserved bits, so that L1 consistently gets a #NPF with
PFERR_RSVD_MASK.  Fill in the reserved bits mask for PAE PDPTEs with bit 7
set, rsvd_bits_mask[1][2], which was zero, i.e. setting bit 7 hid all
other reserved bits.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: 0e3223d8d00a ("KVM: x86/mmu: Use dummy root, backed by zero page, for !visible guest roots")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/mmu.c         | 11 ++++++++++-
 arch/x86/kvm/mmu/paging_tmpl.h |  5 +++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index d2939eb4f50d..14fc9a55d27c 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -4231,7 +4231,14 @@ static int mmu_alloc_shadow_roots(struct kvm_vcpu *vcpu)
 			if (!(pdptrs[i] & PT_PRESENT_MASK))
 				continue;
 
-			if (!kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
+			/*
+			 * Don't shadow PDPTEs that can't be used to translate
+			 * addresses, accesses through such PDPTEs must fault so
+			 * that KVM walks the guest's page tables and injects
+			 * the appropriate fault.
+			 */
+			if (__is_rsvd_bits_set(&w->fmt, pdptrs[i], PT32E_ROOT_LEVEL) ||
+			    !kvm_vcpu_is_visible_gfn(vcpu, pdptrs[i] >> PAGE_SHIFT))
 				pdptrs[i] = 0;
 		}
 	}
@@ -5577,6 +5584,8 @@ static void __reset_rsvds_bits_mask(struct kvm_page_format *fmt,
 						   high_bits_rsvd |
 						   rsvd_bits(5, 8) |
 						   rsvd_bits(1, 2);	/* PDPTE */
+		fmt->rsvd_bits_mask[1][2] =
+			fmt->rsvd_bits_mask[0][2];
 		fmt->rsvd_bits_mask[0][1] = high_bits_rsvd;	/* PDE */
 		fmt->rsvd_bits_mask[0][0] = high_bits_rsvd;	/* PTE */
 		fmt->rsvd_bits_mask[1][1] = high_bits_rsvd |
diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 939a10fc1110..53cc1720b405 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -359,6 +359,11 @@ static int FNAME(walk_addr_generic)(struct guest_walker *walker,
 		trace_kvm_mmu_paging_element(pte, walker->level);
 		if (!FNAME(is_present_gpte)(w, pte))
 			goto error;
+
+		if (unlikely(FNAME(is_rsvd_bits_set)(&w->fmt, pte, walker->level))) {
+			errcode = PFERR_RSVD_MASK | PFERR_PRESENT_MASK;
+			goto error;
+		}
 		--walker->level;
 	}
 #endif
-- 
2.98.0

