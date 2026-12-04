Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407206;
	b=YkZ8ye7UMG9VgoOa+fAN6Lvq88SNNgh8oHFc5WeKaLkdIG8nCda5kybsnDvDDea4FP/0
	 5q81mBLMAoV8W0OPGcj3PKUGH5txWT8owJzvdkQ2drkZ4/aYVTzhYB7CdGNKdA+Absoa9
	 NhEByTCjVcrO4D+GcOMNTnLRmP35rFq9ryT7Is+oJbbAAogWabZYTvx92rQa3kiMKKDEh
	 xhU0EZwWb5G45ESVlQVeJefOJFv+E2vfvahkBHavgjjyKambXl/lWqgkgnn2y+XrZU72F
	 STm9Fc6yvjct/7pn7iVt3y9L2wiFaKOjgWcvihcEP0K3PPYA7Ad9799TosmrWssjFKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407206;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=WbEM66H59DlZVuqkH3TnwyRJR7dRVMigAS6hJB7+EP0=;
	b=o3JH5rp7SxubMnK3lGu5rCNbzqv75c15hp5Tv+qj1bbX9bIe2hwZFBmkujNGMZWsd+XC
	 ijiJrtDtSN5VxdfKGqyQdZDzYz1dLtmJ+UEDXPhQGHvVrMUL5+NpJtt95fHV4dgZyhQ/P
	 R90mPF++eANkK94h8ojFWohNZgsiDKcjSK45q3GqlXYtxxnBBrsBzTfJ48OpBuOib0Vls
	 UuuTUlhODV7DIjvIf7ueKF2Z/FY2jpx6SFZ76eaJk1ErNVFpCucftHsMb/EUKHVFMLKuc
	 /uR7j9mkfPGjTolF4BN6MaC+I/efa/GJOEBIz7FzSdUrEPe1HfKgoTTjnTllW2cxf5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cnxsIUed;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83AF3606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:00:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83AF3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cnxsIUed
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407205;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=WbEM66H59DlZVuqkH3TnwyRJR7dRVMigAS6hJB7+EP0=;
	b=cnxsIUedVLKa7VjSOxUf588E4ExUBsvgoh9aWcwEsuQXWzSlqgGNxjLrx+nf3fmzcq7zJF
	mUz8lKQF6q0GI5VtFUOMZttgSTWCiQVf+cfVqFHaes6q7N3KZoY7X9zwLV1GSmyympTlIJ
	rvHZURGaMjvHb5XTwSGd26ucErRWUaQ=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-330-YUCY6WTuNS6X4OwhhIoJ9Q-1; Fri,
 4 Dec 2026 18:00:02 +0000
X-MC-Unique: YUCY6WTuNS6X4OwhhIoJ9Q-1
X-Mimecast-MFC-AGG-ID: YUCY6WTuNS6X4OwhhIoJ9Q_1796407201
Received: from mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.95])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F14DF1939013;
	Fri,  4 Dec 2026 18:00:00 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-10.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 7DA39BB9;
	Fri,  4 Dec 2026 17:59:59 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH 14/17] x86/fpu: Bail early from guest XFD update if XFD isn't supported
Date: Fri,  4 Dec 2026 18:59:27 +0100
Message-ID: <20261204175930.2154542-15-pbonzini@redhat.com>
In-Reply-To: <20261204175930.2154542-1-pbonzini@redhat.com>
References: <20261204175930.2154542-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.6 on 10.30.177.95

From: Sean Christopherson <seanjc@google.com>

As is, KVM allows userspace to set guest XFD to 0 even if XFD isn't
supported; KVM unarguably shouldn't try to update guest XFD when the
kernel doesn't support XFD/XSAVE, but fixing that flaw could potentially
impact KVM's uABI.  Thus, ignore KVM-requested guest XFD updates if the
kernel doesn't support XFD.

The current code is subtly fine and does not corrupt guest_fpu->fpstate
by interpreting it as an xstate structure; xsave.header.xfeatures is
modified if and only if xfd != 0, which KVM does reject.  Still, it's
more defensive to return early and WARN if XFD is not set to 0.

Cc: stable@vger.kernel.org
Reported-by: Jim Mattson <jmattson@google.com>
Signed-off-by: Sean Christopherson <seanjc@google.com>
Link: https://patch.msgid.link/20261119001506.64568-2-seanjc@google.com
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 80a7f41cf3ad..2739264b9cf3 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -334,6 +334,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
 {
 	struct fpstate *fpstate = guest_fpu->fpstate;
 
+	if (!cpu_feature_enabled(X86_FEATURE_XFD)) {
+		WARN_ON_ONCE(xfd);
+		return;
+	}
+
 	fpregs_lock();
 
 	/*
-- 
2.56.1


