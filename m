Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798118908;
	b=t69J3VBE6MPZ+edVxGpCG29fVk7v0f7x8hYGQtxbsJMex4wS0w8fVLNaPzEe/a8rjEI6
	 60m2URTj/d0z5d7QnpBoNtmtqSBbuoQqlDUS3qs1d9pSXIZSIqzJsZpxVPg1FvNbOuQWk
	 QzXaPE/KaqBZg2KB16h6V8+Wg8jWKupaCgS6y78iVPIxur9jh3g1IOO+i4d0CK6snwcrg
	 CP4HNLpQhBWlO6F9yAqAPvXB0cxJjbsSktBuf+LR8dpXoQgr8OWuf4P7hOfDmSPRNBM5k
	 hsPUMLOFkMqV0JXQzWxeLVx6piG3pitXWRuB6k0+D5L9keTsNfD0iXSMaxT29ylLi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798118908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
	b=JlbPC0UpgYOZwO599CP5x6aZ1fByw9qXvPKdgCBcseQbiZ9BLb88cr5DwNoCgr6AFoSk
	 o58We5I59gM62laX7N0QdzkxdUQ4dT6TBAXjGw+VS8jpcZ1Vy3kTo990M98GtEAloYQLJ
	 MSUVkg+jddHSSVkVnZuvy78sClmmr/wkQidCiJkwWwZ4/pp2Hit8nz2ojcw76fIhc3oZE
	 LTZKYdhwloVeykQxBZdjCoCSzejncYe+l3eiszufJw/2Xg/KBHkiMcxgumANOUD0SHIyw
	 x8UvRrnM76bOfU7LfRcOyEw0EhvAx4wLST5hMxq/h5O4pcx7MOF4Fk5Za3uqrX73Dhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ce6KOH90;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2EF606A31F
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 13:28:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2EF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ce6KOH90
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38ab8092b33so4540619eec.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 05:28:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798118907; x=1798723707; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
        b=ce6KOH90AkDexrWiWhJuFcGbaMjKpQUA31FchZzNvNNoKuzihmCCZ4XzlppTxQBW6h
         59WgDMfNbncGbaoMMLUcHuQ0BDK+Pydvqai9yGNsrQfbGmWKj/m6bu6UwI5LTEd7I4mF
         ZcCffEFdAX1GwmdY5oMTYzE6ShtmAejIxyTMtHiX6vMLfln8R57YjtR9UHkUkyOnHsPS
         fS6dWV7S0xrdTY0ddXEvJWkj9zvoXL925aAGDu4fAQRzl+tHrfim82oqpB+G0gaVXPXc
         XKzMv0vRQkzpBl4WHDlrz/1OcTuZLwea7HMTMUeZ0azGhogFkOinSSYgazZjsTmAriNu
         j0OQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798118907; x=1798723707;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x17Pvy3o2dnJL550QG/cGmo5FQN6CxibC72dK0IW8Xg=;
        b=eQEXgqMAZNmRF+eBCj0BCYd9MHczdhO6k4fJ1f2xncwJyZSL1ma4Rt0UzpHztpCqpi
         1nf+fi2kddhLcWRYnJeCrmzZrFevSY/52yZKM8bb/dvqiorqzjnQaOKvM3lftvftU04a
         lv1EKbt7pYv4GqVtniToIjTUKfPsJ2+gZUP4Czonk0Shs+V25KSekDP5eOIvlnflFr2o
         uvi/q/LlLHD8CreNVbsu+TWP/mFPUaSdDZTvUtEIOxFXni1gl5V/IIDznWcy1DczNX8m
         gAFZ9TKlSyQbaNWgBIt06vru2HM00KUKQEpMN1F9dZAwjs0NFGSSXA7VklkW3Jf+j43V
         5REA==
X-Gm-Message-State: AB4q+uF+e1yTshrvElRU7k4sNpbQ6XN5iiOI8YmwdgnVTaD+a7ZqaCVk
	f0GxNoGP4QeuB5hY4fQxjJ2Wilu3O05IiBZpQdQFcu9dIFcwr9IEOlkp/gCtmj6RJ9k=
X-Gm-Gg: AZFdTZertxua7ifXsUsp5pjupvxleROsEqpyI8qhQ81ZaTg35gx39Ak5z971ntbnKur
	K52PrFtf5DmrLWazgtze3gR2U/U4PNBGi9s/PgVx79hbS1WOHIDr/4MgrPE6YWck//TPe6xsRgH
	OopxP3G/25ZPQOR8NgyOC0krN/jbLzg0pHSOlh2MYzqozF9GnVIuCIfHZk9frseZRml7syicHrw
	Icyz7Bp+63lB2Y03R/g8/ArAzNuJYZIReTHmfNxfBY4z5R+IuEINelzP4gwf++BgmlcSWEMvVjP
	/3O5BUldLh2S/CZhjgo/Ro/o+POiB85tWscVH33hlpdesYOeV4ohOaWVYCzyFGUyTzmN0mTWMI1
	rJAW8+hPTkgVoqLiDmG2OR1nwyYp0x0XKcUtaJKeI1g2cOqfANdQTPA8FuiqKYm6BTpDgErynRd
	Y+DNbZPcm7ul1OSJXpvIrsSp7nYfarquxBM4PAs226TXKLFuCsrtuXx+D5WRn+Thljp32zK+bOI
	OPMClrSmxvlYkQmr7Jp5RKt4ugeRO9R3GDz//yCQV4XSvueJgP4V/TfVH8e/0kkHd3PdUz4p1U3
	ZMhpy4+thQNMPrjP/AzEhtmSiSPVuxTuZ412Nqp4cqD7ZiwwQuE4aSo7FW92WEEY0zsNNblQOWB
	eEFSY8gnF7iDcR+3IoNMwmpmG9yPF2MPdw5IA83Kb0RjIH2eXaYQ3ZsZIoVsY49Mn0G5RpifQqP
	hKhUbluDhc4HkaC4bUAVnZcz4=
X-Received: by 2002:a05:7301:688a:b0:38d:2379:77c8 with SMTP id 5a478bee46e88-38d2379a3bbmr1341309eec.30.1798118907013;
        Thu, 24 Dec 2026 05:28:27 -0800 (PST)
Received: from localhost.localdomain ([2406:7400:12b:de86:906b:b622:a527:448d])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm63650258eec.24.2026.12.24.05.28.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 24 Dec 2026 05:28:26 -0800 (PST)
From: Anirudh Pupneja <apupneja2002@gmail.com>
To: stable@vger.kernel.org,
	gregkh@linuxfoundation.org,
	sashal@kernel.org
Cc: seanjc@google.com,
	pbonzini@redhat.com,
	x86@kernel.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1.y] KVM: x86/mmu: Move misplaced TLB flush to kvm_unmap_gfn_range()
Date: Thu, 24 Dec 2026 18:42:15 +0530
Message-Id: <20261224131215.76364-1-apupneja2002@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Move the TLB flush added by commit 304310043df3 ("KVM: x86/mmu: Flush TLBs
in kvm_unmap_gfn_range() if the unmap may block/yield") from
kvm_set_spte_gfn() to kvm_unmap_gfn_range(), where upstream has it.

In kvm_set_spte_gfn(), the flush is dead code: the function is only called
for .change_pte() notifications, for which may_block is always false.
Meanwhile, kvm_unmap_gfn_range() still returns with a flush pending, and so
the bug described in that commit is still present in 6.1.y.  If an unmap
straddles multiple memslots, KVM can drop mmu_lock before flushing TLBs, in
which case a concurrent MMU notifier event can complete, and its page can
be freed, while vCPUs can still access the page.

The backport was posted on top of a backport of commit 0a8a5f2c8c26 ("KVM:
x86: Use standard mmu_notifier invalidate hooks for APIC access page"),
which is not in 6.1.y.  Without that commit, the context of the hunk
doesn't match the end of kvm_unmap_gfn_range(), and patch(1) instead
applies the hunk, with fuzz, at the end of kvm_set_spte_gfn().

This fix is specific to 6.1.y.  Mainline and the other maintained stable
branches have the flush in the correct function.

Fixes: 304310043df3 ("KVM: x86/mmu: Flush TLBs in kvm_unmap_gfn_range() if the unmap may block/yield")
Cc: stable@vger.kernel.org # 6.1.y
Link: https://lore.kernel.org/r/20261204180423.2168641-14-pbonzini@redhat.com
Signed-off-by: Anirudh Pupneja <apupneja2002@gmail.com>
---
Tested on 6.1.196, on Intel with nested virtualization:

 - A reproducer fails in 20 of 20 boots without this patch, and passes in
   20 of 20 with it.  I am sending it to the maintainers privately.
 - KVM selftests and KVM-unit-tests give the same results with and without
   this patch.  Some tests fail or time out on both kernels in this nested
   setup.
 - No lockdep or KASAN reports from the reproducer or the selftests.

Builds cleanly with KVM_WERROR=y, with KVM_INTEL=m and KVM_AMD=m.  Not
tested on AMD or on bare metal.

 arch/x86/kvm/mmu/mmu.c | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/arch/x86/kvm/mmu/mmu.c b/arch/x86/kvm/mmu/mmu.c
index e3edbbf9cfb1..90a4dd6925df 100644
--- a/arch/x86/kvm/mmu/mmu.c
+++ b/arch/x86/kvm/mmu/mmu.c
@@ -1541,6 +1541,21 @@ bool kvm_unmap_gfn_range(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (is_tdp_mmu_enabled(kvm))
 		flush = kvm_tdp_mmu_unmap_gfn_range(kvm, range, flush);
 
+	/*
+	 * Immediately flush TLBs if a *future* invocation of the current unmap
+	 * operation may block, in which case the pending flush will be dropped
+	 * due to starting with "flush = false" above.
+	 *
+	 * TODO: Plumb @flush around common KVM so that pending flushes can be
+	 *       processed if and only if KVM actually yields, and so that this
+	 *       code doesn't rely on may_block being constant for the entirety
+	 *       of an unmap operation.
+	 */
+	if (flush && range->may_block) {
+		kvm_flush_remote_tlbs(kvm);
+		return false;
+	}
+
 	return flush;
 }
 
@@ -1554,21 +1569,6 @@ bool kvm_set_spte_gfn(struct kvm *kvm, struct kvm_gfn_range *range)
 	if (is_tdp_mmu_enabled(kvm))
 		flush |= kvm_tdp_mmu_set_spte_gfn(kvm, range);
 
-	/*
-	 * Immediately flush TLBs if a *future* invocation of the current unmap
-	 * operation may block, in which case the pending flush will be dropped
-	 * due to starting with "flush = false" above.
-	 *
-	 * TODO: Plumb @flush around common KVM so that pending flushes can be
-	 *       processed if and only if KVM actually yields, and so that this
-	 *       code doesn't rely on may_block being constant for the entirety
-	 *       of an unmap operation.
-	 */
-	if (flush && range->may_block) {
-		kvm_flush_remote_tlbs(kvm);
-		return false;
-	}
-
 	return flush;
 }
 

base-commit: bba45698ca6fbf59c8640ade52f99d6085ef2b71
-- 
2.43.0
