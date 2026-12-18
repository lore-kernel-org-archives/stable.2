Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797619111;
	b=gY9akOH90JcgNHtw89JYUe+7Xl4bxU0FDiaAZyAGNHG7rt+swAtqBSG+Nbr8I3FuMkr8
	 eKpEwPHDEtbU/Qr4EJ4c8T1zAdNPaVNBkn6wbdCY4frlvkUgPJgx/sP6VhH2xqZYLmXXl
	 6ogKt2caHMJO7bkPt2bzcfUJ4pjRWuaEwVeSxt0C72xDvOTtCHyyZQp1ZyolRk4HKp6A9
	 lqjPTsJek6N252Iylb17ZcOdppBM7R9NaFhVZmTp/9Kv/U4mkP12IKKy3zwltbfdkBpKU
	 wrs43c9L7vFhTikKl+s7pTKazD12q5Gg89I/CuH22eY8LyT9XoRmxMKJFEqeP2Gklrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797619111;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ybYda3UJVrRqcWU2rD70xV26WEhA0NR3i5VooDiu50I=;
	b=2qccVq9GFDvz6bEhWmBftMML4hw4MsWAjd8aGQ+jguYKVMtetGkZqOKD7bUO/YlG98x5
	 fE3ABXx3MzddzmohS5qkGL5ynyEQpM/CFid1YaZKPSHcrp4HxxyZyxfbShsvD4eax0m8n
	 lHodBmlHm3GLy40dWBHDcLEbo72NgMNZRzAgEIoZBkT7tOOdWdQLxOwUgN+5N522hea5n
	 +QNmKssjSRN2gJg7iaMM76a1F+K7ZEMrTMksPr+pk6JyGd0qWnsXB+iG4iEF1nm8rWGvT
	 lVuIKXZsjga/FV9gLaPSLPbs72qFpjOWNH8F2kaswthn5RKr+Uv6Vztrs2b8+/VVZZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiQwL955;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE19E606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 18:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE19E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BiQwL955
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797619109;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ybYda3UJVrRqcWU2rD70xV26WEhA0NR3i5VooDiu50I=;
	b=BiQwL955NhdjmXfP6eI1i8oRiylUu9Bg2ubP3kIE5yfyjiuRuoTXVQyY6B7lF2k1TGTHIe
	3pNnuBD1un+R+9VvbLV2Ygu3vE41gUBJ9fq5nYq771WNSOz00T0Exenb7Mh9X6+r32CfgE
	TS7vQt90UZt0EP66j52EtTO7eAMemO0=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-696-yuyWf3t2PoeGRe_3Ki6ofA-1; Fri,
 18 Dec 2026 18:38:26 +0000
X-MC-Unique: yuyWf3t2PoeGRe_3Ki6ofA-1
X-Mimecast-MFC-AGG-ID: yuyWf3t2PoeGRe_3Ki6ofA_1797619105
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id CC00A1800480;
	Fri, 18 Dec 2026 18:38:25 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id EC127180047A;
	Fri, 18 Dec 2026 18:38:23 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: stable@vger.kernel.org,
	Sean Christopherson <seanjc@google.com>
Subject: [PATCH v3 2/6] KVM: x86: never reflect a vmexit that was handled via fastpath
Date: Fri, 18 Dec 2026 19:38:14 +0100
Message-ID: <20261218183818.345789-3-pbonzini@redhat.com>
In-Reply-To: <20261218183818.345789-1-pbonzini@redhat.com>
References: <20261218183818.345789-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

An exit that has been handled by KVM must never be reflected to L1.  This
could never cause problems, because the only case of a fastpath vmexit
handled while L2 is running is the preemption timer and
nested_vmx_l0_wants_exit() unconditionally returns true for
EXIT_REASON_PREEMPTION_TIMER.

However, asynchronous page fault is actually a case in which a vmexit's
exit code corresponds to something that could be reflected to L1.  In
preparation for handling asynchronous page faults via fastpath vmexits,
block anything other than EXIT_FASTPATH_NONE from being reflected
into a nested hypervisor.

Cc: stable@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kvm/svm/svm.c | 2 +-
 arch/x86/kvm/vmx/vmx.c | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/x86/kvm/svm/svm.c b/arch/x86/kvm/svm/svm.c
index cd4fc9f49857..e457c357f697 100644
--- a/arch/x86/kvm/svm/svm.c
+++ b/arch/x86/kvm/svm/svm.c
@@ -3818,7 +3818,7 @@ static int svm_handle_exit(struct kvm_vcpu *vcpu, fastpath_t exit_fastpath)
 	if (unlikely(exit_fastpath == EXIT_FASTPATH_EXIT_USERSPACE))
 		return 0;
 
-	if (is_guest_mode(vcpu)) {
+	if (is_guest_mode(vcpu) && exit_fastpath == EXIT_FASTPATH_NONE) {
 		int vmexit;
 
 		trace_kvm_nested_vmexit(vcpu, KVM_ISA_SVM);
diff --git a/arch/x86/kvm/vmx/vmx.c b/arch/x86/kvm/vmx/vmx.c
index c38d8e9a9e65..824f1e056306 100644
--- a/arch/x86/kvm/vmx/vmx.c
+++ b/arch/x86/kvm/vmx/vmx.c
@@ -6729,7 +6729,7 @@ int vmx_handle_exit(struct kvm_vcpu *vcpu, fastpath_t exit_fastpath)
 			return 1;
 		}
 
-		if (nested_vmx_reflect_vmexit(vcpu))
+		if (exit_fastpath == EXIT_FASTPATH_NONE && nested_vmx_reflect_vmexit(vcpu))
 			return 1;
 	}
 
-- 
2.56.1


