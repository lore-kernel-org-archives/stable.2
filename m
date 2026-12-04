Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407295;
	b=hE2oxSSOuciMKevVoklbtpMd1E4cpoLzUiW89FdIeAz8gmZiXC7TewELkENooDVlKgVY
	 qHbP7zxvkEozUaKuyIU6nqqNuEIsIUU+W3Ude+m1L0OXWVdSCXH/ytMPNIfo+Dg0XRZVq
	 SRgrMMAegCXY4967VF/TcsMcIOSQzJFIJwbwC/TZM+km8YVVsW4q1QfGLpkER0pH8cYv4
	 VlC03GkrFCd3KZOLIFD2nb9Z8RnhOISdrRgFKJBnh/3aZ3dLmVxE7iy1jsRo5zizI+Tqc
	 mR+hXTZMD9zg0zWktDF6bSUD6kLqIm9Wq2Alj+K1O+r0lUZIPF2flhcrVegwiDir5zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407295;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=ZU8YxsYFp7fQHn+f6CcpoJLhX0D2khBObG0ztD4IDTk=;
	b=QBBSm8Uc1vc3cPOhn852daApFbcZMb0EqWvkBm572Q6BXpnrlUKBPn2qjQt11BcR45Ud
	 NHWbNvyjytC8Kfwd6JkrYVPzrDOMwLtVbZPdCWb8IdlS3sedA+IuRh8VNumpW8wR5RiRT
	 nq3X9i2LvDr8B+XZznbZ1VkuMN0MOxzpFY8Kr0lBO8p254LxuQnh2LIJBs9wxGlvVsuDa
	 IBCPvqvS8o5ouvSqFPaommn1bnw+ljDl3ls6rgJRWjR87vYfae3sizWs802XRP0EoFNX/
	 tPG2gAlMLmsAWaK3FyHaHgbSlf/H6JsKLRAnS8NjaB8qAOueuArb+mNuEgbF+RVM76A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EiQRpgXd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B6C960A6F4A
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:01:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B6C960A6F4A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=EiQRpgXd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796407295;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZU8YxsYFp7fQHn+f6CcpoJLhX0D2khBObG0ztD4IDTk=;
	b=EiQRpgXdtcgd0C0IBiH+K4tK/nMT1zB2839hA1FWA2D9YD046WNN4p0Fky2sQFiD4QG35X
	pADwaAmzpfdnOsFC/5Q+mbf+NROTDrjTUxdFLAT2oBJxYC+mh1vmEE7m3sOfQApE88ISVk
	k/3JpyAdpIk7D9d/ygP/sbpMqnJio2Q=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-138-nDvPLdAJNGyaGsi5gZc3Xw-1; Fri,
 4 Dec 2026 18:01:30 +0000
X-MC-Unique: nDvPLdAJNGyaGsi5gZc3Xw-1
X-Mimecast-MFC-AGG-ID: nDvPLdAJNGyaGsi5gZc3Xw_1796407288
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D029518F52C1;
	Fri,  4 Dec 2026 18:01:28 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5778F1955E80;
	Fri,  4 Dec 2026 18:01:27 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: linux-kernel@vger.kernel.org,
	kvm@vger.kernel.org
Cc: Sean Christopherson <seanjc@google.com>,
	stable@vger.kernel.org,
	Jim Mattson <jmattson@google.com>
Subject: [PATCH 6.18.y 14/17] x86/fpu: Bail early from guest XFD update if XFD isn't supported
Date: Fri,  4 Dec 2026 19:00:56 +0100
Message-ID: <20261204180059.2165490-15-pbonzini@redhat.com>
In-Reply-To: <20261204180059.2165490-1-pbonzini@redhat.com>
References: <20261204180059.2165490-1-pbonzini@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

From: Sean Christopherson <seanjc@google.com>

[ Upstream commit 389bafa29e91827ee95127c40893e64295e4499f ]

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
Signed-off-by: Paolo Bonzini <pbonzini@redhat.com>
---
 arch/x86/kernel/fpu/core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/kernel/fpu/core.c b/arch/x86/kernel/fpu/core.c
index 9badb21e5a5b..023f0f8da527 100644
--- a/arch/x86/kernel/fpu/core.c
+++ b/arch/x86/kernel/fpu/core.c
@@ -320,6 +320,11 @@ void fpu_update_guest_xfd(struct fpu_guest *guest_fpu, u64 xfd)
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


