Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407444;
	b=Tn3gM71XbjINY9ZL+uyWuzhB5d/G//1/mkJW/On/kdQ3EKOJq4dDqDnlT4fARJgDTy15
	 quak9VcAr3TtEWIu6hdyfL0VNAX5SQS900R44Qs/JsiY54UPSswPmTQhgGIp805rAdhCj
	 znz8IlOZfgJzom7ALx/2a+yf+eI/rwMZ+h25aqXQVklMa/mdm3v8til73B7ah+NoBRSPT
	 Qyp9IXdMpzIkWKi3fdzpUd20+xVsal8snQQRnqV0ybO77Rxtfnu5kon9AaJlmbwHbHGvc
	 qMG1GsEeIknAfrFND8M08V4ByK7Bzu4olt62fhzSqv0MMuFGmFNYISJGyk9SI2/LpCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407444;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=0wamVYjAg6kex+Wcl4+INeV7o50cL0qhwXp4ybamsnU=;
	b=hyAFvY6TrVqD5SKQCD1P9tuaEez6GwN3n3P1p4JjGW+9LUfDkzA6YpNZYLL/58OaXzBA
	 ZS7Q8gyaF5AgRyZ+62dsdjB9gYxSosNEx6vBmsPqoM7/SAa8zPpzg0tFbThrkRdqw4Gtz
	 wmX1XjZoogmvoTKJxUrNF+Q6bMzGWJw6pamW1oSO/B6/Yn+asjfSfqJIZ+1PYdrINaHon
	 gYMt2+gyhklDr3HO1hM7aalb7y1L18AnD0dnj/Eaocaaau2HLRVqBUEG2R1dhw1tWdUHs
	 SL2CE8x0zclfDjyCgPNrLW79RrESDSj4g5x2ydWwXc8+s0KWKoO9KeRw8apOyXQwoqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="efTsEw/h";
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A74606D80B
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:04:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A74606D80B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=efTsEw/h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407444;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=0wamVYjAg6kex+Wcl4+INeV7o50cL0qhwXp4ybamsnU=;
	b=efTsEw/hF9KQT69BxNTvT3kyTeuikafqpT2AJBAf3Gj34OWNJ4SGrIM9AoSx5bo5H+8GLg
	lcXROAJ9Ew+WKJlS1Ktx7iT5cUfVbipJeciRhailt6i1NhXNRjtO8lx50xAHoiJEhz8elF
	SEMJsA+h7L+bsaemLwVXWZzhBRthQ0Q=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-460-YiAVXnv1POihoiu2z5dGvw-1; Fri,
 4 Dec 2026 18:03:58 +0000
X-MC-Unique: YiAVXnv1POihoiu2z5dGvw-1
X-Mimecast-MFC-AGG-ID: YiAVXnv1POihoiu2z5dGvw_1796407437
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id B2E87193A3C2;
	Fri,  4 Dec 2026 18:03:57 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 597D118019CB;
	Fri,  4 Dec 2026 18:03:56 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org
Subject: [PATCH 6.6.y 09/17] KVM: Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release()
Date: Fri,  4 Dec 2026 19:03:29 +0100
Message-ID: <20261204180337.2168031-10-pbonzini@redhat.com>
In-Reply-To: <20261204180337.2168031-1-pbonzini@redhat.com>
References: <20261204180337.2168031-1-pbonzini@redhat.com>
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

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit c9c6a91ce0371a7f951c3d2f2bad7bcead6a4840 ]

Fold kvm_flush_shadow_all() into kvm_mmu_notifier_release() now that all
all architectures use the generic mmu_notifier, i.e. all flow through
.release() when the VM and/or process is dying.  This will allow setting
mn_active_invalidate_count and _leaving_ it set when all SPTEs are zapped,
without having to worry about hypothetical scenarios where future KVM could
invoke kvm_flush_shadow_all() prior to the VM/process dying.

No functional change intended.

Cc: stable@vger.kernel.org
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261120195742.55768-3-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 virt/kvm/kvm_main.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/virt/kvm/kvm_main.c b/virt/kvm/kvm_main.c
index abbba4f8bf8a..f8f530859eca 100644
--- a/virt/kvm/kvm_main.c
+++ b/virt/kvm/kvm_main.c
@@ -393,11 +393,13 @@ void kvm_flush_remote_tlbs_memslot(struct kvm *kvm,
 	kvm_flush_remote_tlbs_range(kvm, memslot->base_gfn, memslot->npages);
 }
 
+#if !defined CONFIG_MMU_NOTIFIER || !defined KVM_ARCH_WANT_MMU_NOTIFIER
 static void kvm_flush_shadow_all(struct kvm *kvm)
 {
 	kvm_arch_flush_shadow_all(kvm);
 	kvm_arch_guest_memory_reclaimed(kvm);
 }
+#endif
 
 #ifdef KVM_ARCH_NR_OBJS_PER_MEMORY_CACHE
 static inline void *mmu_memory_cache_alloc_obj(struct kvm_mmu_memory_cache *mc,
@@ -914,7 +916,8 @@ static void kvm_mmu_notifier_release(struct mmu_notifier *mn,
 	int idx;
 
 	idx = srcu_read_lock(&kvm->srcu);
-	kvm_flush_shadow_all(kvm);
+	kvm_arch_flush_shadow_all(kvm);
+	kvm_arch_guest_memory_reclaimed(kvm);
 	srcu_read_unlock(&kvm->srcu, idx);
 }
 
-- 
2.56.1


