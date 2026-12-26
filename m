Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798319981;
	b=n3yuw/YXdCu6hSnvrsHYzieFuodjL4psZ5ypbSXPz9VgtRbOeyOfGbmYuMuRW9E2q7wV
	 jX6Q2+tE2TtLXgKO86XmduynHwbPL3DrJ4djT00pdQqVzZESunY/qnDL3mKV0Ma6QdeQA
	 IwmpOWzK5eKUJj0qp7r1z+0kgyY1lesQMjw0xI6xgdQQGekXTMFho/N+iWxU9Lg1yZ2uB
	 agxC1qDGnl/lrY7fJZSXfuHPKyT8i13h/nX0NQ3JHLeaOyqRVuFWeCdLZOrLtNJShLblb
	 2ExTn1nEDuDJIRQJ7FNuAakSPl58NSfVzYCNvzKnVGKXQAQsrACZcp3mgy/rvykHKrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798319981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
	b=K4a/TUIRFlZRdrw0qC94VOPcQJDbzfJZ4n4IQxXFo9n+cUvexxg1Ofs6bYCIoMU4wYoF
	 pzkJ+oeAbPfceeC4T/Uo0B16w/vS7hACT5b64/2kCliIRtLiw9CApRfmxqfPch4f6Kz2r
	 Guf4pkTzVVxV4wUFXpqP4wj5kq0/1zgZ09p6wjyACoYT+l1iRZq1KdpY6eQIvn9/cU7KY
	 6DOqtcU5iPgbYv4PqVfNZMSa/G+YqiFOmeEZLybK53pLI79qBl5aefmZ6xSMd5moXcppv
	 20DNfI/OBnPMFo77T6ULD44NU2XmI0Y+h8TD3k6sBG92W/lCy+m0sRj/DCUF2RptXlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B86F606A329
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 21:19:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B86F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jsTivITv
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f14dee8137so1374180f8f.0
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 13:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798319979; x=1798924779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=jsTivITv0SECjrt182Zznc2Q/fQjIFFRvPPo/hVv7IneMuM/jfde3jsebmJaVQb9Ke
         N+VZqM2iG3qSnj8f9OTMME7YZya5Ax4YUegHXBdwU6K9TBuxcXetJz9hCxwClP3PBlV/
         o+0Q331P7U9TaBx7yfMkaFb+LzC1CmAm4yTwkPkQbV/i1bRzLU5aJZWeqa8j80X5EmiH
         q8kCtj2DW0vXkkMAf0QP+2J8N+bvdRKHmMLEvOGJLojAeS2V3g25Sox+Gmzpr73NwmVO
         2c+3XKGq4sX5ttziwEZ9X0/WTX45e7qtAGLKVqyRw3SmEnXojBpoKFTbW3COAB6vdAk2
         SWDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798319979; x=1798924779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XXLvFEr2XaI5u/TQFWsjkt1Y4X5e5vy8ypAi6lkcVFQ=;
        b=qUcw7znR8dF2PmD0/uh8G91reOYz/yd3cpa9AnpQz9wo4V4LhdZDLE3AOSN+AYzt/d
         Atbg+zSJGepckQY7kLaqlsN6MS81mq6uPu/1nopzuzXsF5lPaHjDt9MzXQQP4vBduleV
         FdQQNl8XSaRCgzwCyKt5yuDz9JNNwFbR55zhh9LuOzTvBxlAdyJB2l+FPHVq8PIIXCoU
         NqGS7iGJYNFI/DePEunpaXkYNmL3RKVALAGEZmrA5U40YQi5Exr5NLmB2tB51qDC/hxZ
         lRhoVYrSabdqVrdGZwbADnFnZl78uv83taYGr4JRPkqhvMTEMQkF32oobUKbLgRBA86d
         AMyg==
X-Forwarded-Encrypted: i=1; AL+hErGIDQpMic0U/VXF25NZdt0mNu8rEjWmF9S9BEhE4L2FxEQBe7ffw3rQjeQedwO9BPTbb6ayCuo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfGXBc9S3oMrxy/SQR1U35euqCLuaTwlRIBhCvtynhYNryr4uF
	I30tes5FfVqxBdOBu92ewneDWWPCfUL6sunzFhGj2+k0dnUd70XJcLRBHNYUTtUjYzs=
X-Gm-Gg: AZFdTZeXPs3YD2kyu1l1GEyGoBpYa65XJGaBg58kLczpbUXzr0aQk+CHL2tSjHUU/Gd
	CgzYo/0sgO3hEMDn3nBAb+GXNVaQd94HwiVR+hhRQRYBa5DRYrzE33YIZh6z4Qn7co5zbwC9YpG
	u6fs3Pgdl0wRYvNjAxMhvg16rsZYmuv6GKqr+2vY4/MQlwpcFcKGftAnNS+OhQKtnJRWb/vZRcT
	047cA5BUhPlOUg0mcS41FYC3Hsumz+3CWissOMitYMVGmohjwTTht3aXoltfoqqanJ0uWqZSBue
	J9N8K7nirlrcUdOqDBMRXvsGlmW2DzYveWb2h4EWxhtrqnxafrDr74Tm2k6jWQeTgVkVm6wA5wL
	hs7jBO53ORXQWR4bDbUwU9mvjeklTvQ3GXguz7fF8DgHn8woGyhc+ZC5RwiwqrJ1CYrdInLKOIl
	qeR4NF5fpVodcoq1JfacDngs9Hjat5I85aIDS+NOoVBUpWhpql5Ghj1zxBywWp+YVwhUykiImK1
	aqfzSbQwj6Y6YwXowN4lKluZXb4AY2cQJ62HPKKKfa1vvjmSf/nJ/rZcmUJJ66Cl41Cifk6Ddpy
	ohXGoBbWTGvrsHSRgZ87ZeZWgsVU9jdKqFp0gtYLxagKsxKfu+Wr/2EVqpU7uDis6PGfM40nnNa
	HN7l4rnn2TSlROqPulXWdJQWwXQGaziA=
X-Received: by 2002:a05:6000:2f89:b0:4ef:e174:88e2 with SMTP id ffacd0b85a97d-4f00dee9eb6mr24415274f8f.23.1798319979451;
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
Received: from localhost.localdomain (93-38-67-64.ip69.fastwebnet.it. [93.38.67.64])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm50850549f8f.17.2026.12.26.13.19.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 13:19:39 -0800 (PST)
From: Guido Iaquinti <guido.iaquinti@gmail.com>
To: seanjc@google.com,
	pbonzini@redhat.com
Cc: kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Guido Iaquinti <guido.iaquinti@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] KVM: x86/mmu: Reload PAE roots if a nested NPT PDPTE has changed
Date: Sat, 26 Dec 2026 22:19:24 +0100
Message-ID: <20261226211924.49393-3-guido.iaquinti@gmail.com>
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

KVM doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
memory on every walk, i.e. a nested PDPTE can change after KVM loads the
PAE roots.  FNAME(fetch) assumes that the PAE root for the faulting
address shadows the page directory that the walk went through, but never
checks it:

 - If the PDPTE wasn't present when the roots were loaded, the PAE root is
   invalid, the shadow walk can't reach the target level, and KVM hits
   KVM_BUG_ON(it.level != fault->goal_level), killing the VM.

 - If the PDPTE now points at a different page directory, KVM installs
   SPTEs derived from that page directory in the shadow page of the old
   one, which other PAE roots may also use, i.e. the shadow page no longer
   reflects the page directory it shadows.

Free the roots and retry the fault if the PAE root for the faulting
address isn't valid or doesn't shadow the page directory used by the walk,
as is already done for dummy roots.  Note, this relies on the walker
rejecting PDPTEs with reserved bits, as KVM never shadows such PDPTEs and
would otherwise retry the fault indefinitely.

Found with property-based testing; fix written with an AI coding assistant.

Fixes: e4e517b4be01 ("KVM: MMU: Do not unconditionally read PDPTE from guest memory")
Cc: stable@vger.kernel.org
Signed-off-by: Guido Iaquinti <guido.iaquinti@gmail.com>
---
 arch/x86/kvm/mmu/paging_tmpl.h | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/arch/x86/kvm/mmu/paging_tmpl.h b/arch/x86/kvm/mmu/paging_tmpl.h
index 53cc1720b405..0cf0d97dacaa 100644
--- a/arch/x86/kvm/mmu/paging_tmpl.h
+++ b/arch/x86/kvm/mmu/paging_tmpl.h
@@ -704,6 +704,25 @@ static int FNAME(fetch)(struct kvm_vcpu *vcpu, struct kvm_page_fault *fault,
 		return RET_PF_RETRY;
 	}
 
+#if PTTYPE == 64
+	/*
+	 * Similarly, load new roots and retry if the PAE root for the faulting
+	 * address doesn't shadow the page directory used by the walk.  KVM
+	 * doesn't write-protect PDPTs, and reads nested NPT PDPTEs from guest
+	 * memory on every walk, i.e. a PDPTE can change after KVM loads the
+	 * roots.
+	 */
+	if (vcpu->arch.mmu->w->cpu_role.base.level == PT32E_ROOT_LEVEL) {
+		hpa_t pae_root = vcpu->arch.mmu->pae_root[(fault->addr >> 30) & 3];
+
+		if (!IS_VALID_PAE_ROOT(pae_root) ||
+		    spte_to_child_sp(pae_root)->gfn != gw->table_gfn[PT32_ROOT_LEVEL - 1]) {
+			kvm_make_request(KVM_REQ_MMU_FREE_OBSOLETE_ROOTS, vcpu);
+			return RET_PF_RETRY;
+		}
+	}
+#endif
+
 	for_each_shadow_entry(vcpu, fault->addr, it) {
 		gfn_t table_gfn;
 
-- 
2.98.0

