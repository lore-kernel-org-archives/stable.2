Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353988;
	b=Je7ZlyGAG1Tvwb0gcbEJqujgMl7wqw8rcqZxmlBveaWVd/DYR46FgyPZcfsJmpPAhKgW
	 L0IVnui/mmJdV3ULUXmJfRSwzG2iphkW4I6aqOF5YZ9JHt91XfOvG4DzNwNjed25YPqKQ
	 oTpn41nsCRl0D1VewQkfqW1YQlEUhAPPOKxiVjg+SOKQtOkDx3sa9XS5YbvE2kCEysfeA
	 LYifsEzs2n5ZtMIGmmbkvoGiUq6Clk+4LZAjDcru4lAdHtbqyKUVJSpYGtvzok3M42uyV
	 Kyz1VII/q1ObcvmQOQp+jMpoMujPb2V4BpLibk/N29L1Rbmm6fd2XEN+orJdLTVJZ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
	b=IL+BAGEqhaWstwIUVBHN/v8UqClB0a+xQn0WO1PQ6QW2URBG7HhA8HyoabmzHhZdCfCS
	 IdtLev485mvWub7IpPcjLIjeX7lY81cigNzpaRZ5mZjKSFYTYW38jLfB0uiw5CUDaqxpp
	 56lZlHvGvkbEset1U4tLXWRhFRfZRflm/R8a2PoKnG+UooSImNclk57LHdVDPydE1CMsu
	 Z6qQJc4c/fMEv/+g3r0zTqN1yvnnygHim05Aeb4/0KD7Q93ZYvFgpHaqD2bXd5EU5SBfw
	 sYA1DC76qQ+VPJEYWB3X7QUYV9+kU7blPCpsvDxUhRoj7TYg+LpjjMpYMx7/xJLbAkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36F8A606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:59:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36F8A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eJ4YMbt+
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-389abda70cbso1588559eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 08:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353987; x=1797958787; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=eJ4YMbt+yZD7aI7HjFXHHK/QZUo+Nfay/cor1iU+Bwr/mZoH2XXfjOQtSpRe78Ovr/
         gVGp+8UfOtqkJHXRmEFdwWLQmqXllssuam1sqHBzwhRWlJNSvqAh3V0RxEbHBCymdskd
         7j05r5yC5mezSh5t6wiEXNUZeKHiwtJZay7UreZaIy1aFEORHr90t54/j+iX3QVYZAgI
         DcM2vXuqVXxOUP2v1a1WV+LOXKF6TovLuKIZhAsc7wMWvc0BbJIm6GHYZvZLs0aBs7c3
         EoYpChFDPf62OGl6hOQGL0ZhyapCWBc1WroY2htMrdwDW2p5bCB8PHtAd7tUhoMf0ere
         gNXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353987; x=1797958787;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JX7DXv5jEXR6MHIowBMImRbrbMCdEQT7T86zHInxoOw=;
        b=EoMFM0jBs66qTKOYodYETw1YYtQjo2pndIqMT7jTKais3+/qFRMzaR6NCliX67ZihA
         FFIm93atvbOSPDRaLPBeqIj5t5JA3L3EDkLORzENEfNg6rvmbwTwKkNBJKq0LdvHqHuT
         L7+KdRydoYLqTwQDi2s5cqVz/x9vYcx7ONLE/UQv0Jamn4cVc8JEqtKIN6YJPIG/N6AU
         lDi449kAQf9nivg5KfM2ke3zhWrMQy09azl38Tc8PJLw2zc/MIw7DS10RDoJJQNqcnPx
         ytMk2jSh4RTJOe8Ww+nJu82cELGBCQI5p15BzmKfvAxfkFET/8msQXU5uyfuiDpmnFWQ
         quCw==
X-Forwarded-Encrypted: i=1; AL+hErEWxo6MvBe4O3+Z8rit5cFYzC1SWzpW2VNG85qyeBSCKTAFgI0ULoXuD6ZR719/QOfgDBhrGbg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2XZvz5ZnAR50DlssQAhaJ/68z8v7KqDmQXXv/6F3sQUI3xtB6
	C6/kHVOr5jeoCxHi4q+q4qrQfV0jySYj8lsWzC3NkVS4/YpdQIS+wISb
X-Gm-Gg: AZFdTZfdt38H955HNZ+GZ8ZgcdeX9xAFQDFohaQT/bxYlBdRDH/WiICQ+6nGD4hAPOu
	PMl+UjCU0BIqm5Vg25rqBiNyynvrEAtG6zTVmZ5uCmcbvNTHAXiNbkxNkrztPJN2kJVihbLb0tg
	bAl3rUrRME2zD54OyzIiVJ9Y0pyyI03fm3uEPaZ5lKrmO4HZ1LFMbKztbmWuZQt4XB1kBwcIOx/
	mbpA7UEU/FDjy2z+1NEw8V9wv1T69km6GupQnunR98lORmcjRg0wC7miCXIq005GYdTZqetK8d3
	RylOYszIsCN/A3Z1sFmTPYowqn6aAFCT66yOLeHCPBleh+T8BLRNI25t7fm5a5r2hUO8Sp0YC+u
	MBm1SMEiiLqCU+RumUwAj4+IU8re95RyCzzjvzhwV+eWKXkanrOCBTMzrVxntLawWCMK5tUbOJ+
	lnplCnFnA9MDB7ede4RQA9OinwJ0yL7aH6G4PYcNRxZ5Qu1EuPHo9+DLC3BQ8IbWg5BZCLndgrL
	M5oR8XUfExheo9y0MkC+Qul1wdD7yodSzIjSjVe8rDhKQgh0PlgnrAyHlg5vNI1zBZKe8cz4zQ3
	4gVjheMzX3oBvrOu8AYl6HGz9wxGBkQPO3zop5AMwBFqeL5aYoLsxxF0v517qHIY34rEja+v017
	0csqe2xLPoRu/H2t0gg+ruMw=
X-Received: by 2002:a05:7300:8c14:b0:38a:654:a30d with SMTP id 5a478bee46e88-38a40a8cd38mr3312736eec.6.1797353986181;
        Tue, 15 Dec 2026 08:59:46 -0800 (PST)
Received: from Terra.tail0ac356.ts.net ([198.176.50.208])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm6028412eec.1.2026.12.15.08.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:59:45 -0800 (PST)
From: Weiming Shi <bestswngs@gmail.com>
To: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Nicholas Piggin <npiggin@gmail.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>
Cc: linuxppc-dev@lists.ozlabs.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Benjamin Herrenschmidt <benh@kernel.crashing.org>,
	Alexander Graf <agraf@suse.de>,
	Xiang Mei <xmei5@asu.edu>,
	Weiming Shi <bestswngs@gmail.com>,
	co+4b8e7267f77ad4b4@bugs.sh,
	stable@vger.kernel.org
Subject: [PATCH] KVM: PPC: Book3S PR: Fix off-by-one SLB index bounds checks
Date: Tue, 15 Dec 2026 08:57:32 -0800
Message-ID: <20261215165729.2509040-4-bestswngs@gmail.com>
X-Mailer: git-send-email 2.56.1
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

kvmppc_core_vcpu_create_pr() sets vcpu->arch.slb_nr to 64 while
vcpu->arch.slb[] has 64 entries, but kvmppc_mmu_book3s_64_slbmte(),
kvmppc_mmu_book3s_64_slbmfee(), and kvmppc_mmu_book3s_64_slbmfev() check
slb_nr with '>' instead of '>='.

With slb_nr == 64, vcpu->arch.slb[64] indexes one element past slb[],
overlapping slb_max, slb_nr, and the start of vcpu->arch.mmu in struct
kvm_vcpu_arch. A supervisor-mode guest executing slbmfee or slbmfev with
RB = 64 reads the host mmu.slbmfee or mmu.slbmfev function pointer into
a guest GPR, while guest slbmte or KVM_SET_SREGS with index 64
overwrites those fields.

Reject slb_nr >= vcpu->arch.slb_nr in all three helpers.

This change was developed with assistance from an LLM.

Fixes: e71b2a39afff ("Add book3s_64 guest MMU")
Reported-by: <co+4b8e7267f77ad4b4@bugs.sh>
Signed-off-by: Weiming Shi <bestswngs@gmail.com>
Cc: stable@vger.kernel.org
---
 arch/powerpc/kvm/book3s_64_mmu.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/powerpc/kvm/book3s_64_mmu.c b/arch/powerpc/kvm/book3s_64_mmu.c
index 61290282fd9e..b897064a0cb4 100644
--- a/arch/powerpc/kvm/book3s_64_mmu.c
+++ b/arch/powerpc/kvm/book3s_64_mmu.c
@@ -372,7 +372,7 @@ static void kvmppc_mmu_book3s_64_slbmte(struct kvm_vcpu *vcpu, u64 rs, u64 rb)
 	esid_1t = GET_ESID_1T(rb);
 	slb_nr = rb & 0xfff;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -426,7 +426,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfee(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];
@@ -438,7 +438,7 @@ static u64 kvmppc_mmu_book3s_64_slbmfev(struct kvm_vcpu *vcpu, u64 slb_nr)
 {
 	struct kvmppc_slb *slbe;
 
-	if (slb_nr > vcpu->arch.slb_nr)
+	if (slb_nr >= vcpu->arch.slb_nr)
 		return 0;
 
 	slbe = &vcpu->arch.slb[slb_nr];

base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.56.1

