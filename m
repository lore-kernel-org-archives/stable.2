Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460917;
	b=bN6W2Ilkx3noK3wQLK1bsMHxiSRBeqCPgsdYOjrwZnV01RpXxescmMM6+Y1bkToy2/k8
	 IVXxcfOjTPWauBeANNja9Omiq/FioSwDFNFgGKDW5ul0IrdrrbBjvVjEnSwGy7HNch9uk
	 6wS1QtCHZf3GMeSJCjCWDHQ0lI0Q5nc4lzcUjNtC6U37suzmE0iV5HYhsPPpsqE5SRMOM
	 Xpt73qExoauEuyTnGJEPEyVQQwjFFeKPQ0qavZXz/sJ/6Rn0yJqqgvrCEs1IbAzkqYIst
	 LbpetasNDOmZO8e3Lbs24W25UYQa2TaLryIzeLEn0ItxfmJ9ifMlGLXK4hvRV74HlKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
	b=CBN5zYSNY6T/2m5ur2EGGvs0GlQvVkL3XV/R6Ep9oEm8yyh0DIawNVNfearZPWEfRjes
	 BNRT2zNtwhljD78xmtaqrrH2aKACBYZE02ceMCXVeyEo1oAr3MZBFfeH0eEUJwcZ02ZzK
	 a1mVMCEx12drD9fUuEQwdYpq11qnh0iLglrSLcukSj7z/aZPYhnx1JsqW9ya7aXALVF/H
	 VTMJfD0Qotz/n4ywl7JGP8fPZJPqDMULjS8KmktdEAUNmNsDoM07cHfNTSZk5jWJDFo8E
	 jlMhGN85onlslrlARuMa0W/bE7u3qqqvXIwnzpdKLMfolu6RTZPHuEbUqH4qfWmDQng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WG5PYUlX;
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D557606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 22:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D557606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WG5PYUlX
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b597558c4cso165445b6e.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:41:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797460916; x=1798065716; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
        b=WG5PYUlXE7m3Pg4gCdCe2Ig9QCrnXbfzj1WDKgOI8reORnman9NlE+wgec8Djbxbzv
         8qdIiNcgsIDRb0KIIMCKsF6o/8eC+aZPbwb/7ftEDWS+ig+/WEwTNilDioAy8VVioBHv
         YFmNhWlif58dbLfbEIPmR3zkd19tE5WXNhDC4uB2CNhr9dSHawfzpmJJtdA/aG4arAw9
         XBzvcT8DqehAjAWRijovPdEZzDXTdUHkMb9L5cRHcL4Tn7sCHCGJEdNX/4QXPmShprwM
         WUELi6TK0ZCVKnqu79ixLZYSS0nBqdmQgKPtLQhXT++bcMiDMUat6sTItTnR/Vk65H+A
         rP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797460916; x=1798065716;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+P8mcGPf7ThNowAbmIw+orSdSCPre/3FGTqtFgoba4U=;
        b=iap+K4nXjHaOP3cQAg9+s5ypfN+VQDvX1+/IsBupGhCDZ1vAcR2xpwr3/5kH7SLUJK
         D0p791dnVRTJyp2P2v+yU7YL1bBCKqX5ZT1nVJMXaE6pxx8ZjaNe+ePGEZqNjuHg30KQ
         AYFyZF5oe3yJ3chy10/kqTP/87+/T2+hn1eSl1WL32fDlNc3Jbu5Sz6nWm+XokyKz1s/
         hs1dytXyh5REeyXRcwte7H/gjbjCO9gvxbhE4/QM4m46NVuuxcToFu6y+gfAuLcQHYrj
         57BVCpHwaOfEkXBvWobbHiedZsS8zZqqLm2BZ0t6KEin2rWH9qjolOOhADbExugZrfig
         HwpQ==
X-Forwarded-Encrypted: i=1; AL+hErFkXDaShnIKAnYiQv695/V+JyVkQ7zUiNh2YTL4c6gjp8nK2r3Rg8sZK7D+8vTHopalF8fV31U=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5/LoU2V5xfiMsAJMK6eR1epgZK+SRrojhq04nUHK9XDXJWAF/
	K7kqesPEZH4JcpPaTME0TILD9sX/MO4ahLQSV0APPk3A+9Q1KYa95ZCwY/Yy6fejnyQQ59OYvk1
	JreJPIQ==
X-Received: from ila10-n2.prod.google.com ([2002:a05:6e02:520a:20b0:54f:a907:9e11])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:1524:b0:549:572c:fd42
 with SMTP id 5614622812f47-581f1f423d0mr3843723b6e.47.1797460915992; Wed, 16
 Dec 2026 14:41:55 -0800 (PST)
Date: Wed, 16 Dec 2026 14:41:54 -0800
In-Reply-To: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
 <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal> <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
Message-ID: <ayMTsvQdRBc8BbS6@seanjc-mac.roam.internal>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
From: Sean Christopherson <seanjc@google.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Wed, Dec 16, 2026, Yosry Ahmed wrote:
> > > IIUC, you want svm_leave_nested() to be reworked to synthesize a
> > > nested #VMEXIT as the stable backported fix *and* a prerequisite to
> > > the rest of the series (the nSVM) portion, and you'll grap patches
> > > 2-12 in the meantime. Did I get that right?
> >
> > Ya.  Unless you don't think it needs to be a prereq for the nSVM part of this
> > series?  Honest question.  I haven't spent any meaningful time trying to understand
> > the implications, I just assumed that it's a hard prereq since it's patch 1.
> 
> I don't think there is a dependency, I put this as patch #1 as it's a
> stable backport, to make it easy to grab separately.
> 
> The bug fixed by this patch is that we don't do any pending flushes
> for L1 if we force exit L2.
> 
> Without this series: L1 and L2 share the same ASID, so the missed TLB
> flush may cause L1 to reuse L2's TLB entries.
>
> With this series: L1 and L2 do not share the ASID, the only flush that
> might be pending for L1 when force leaving L2 is flushing L1's ASID
> due to L1 using FLUSH_ALL_ASID on a nested VMRUN. This is a much
> better problem than L1 reusing L2's ASID, especially that I don't
> think any hypervisor would actually set FLUSH_ALL_ASID in the VMCB to
> flush its own ASID.
> 
> So I think the effect of the bug is narrower with the nSVM part of the
> series, if anything.

What about "KVM: nSVM: Always switch VMCB before leaving guest mode" though?
That's what caught my eye.  Hmm, and to some extent, "KVM: nSVM: Service
local TLB flushes before nested transitions", specifically the need to also
do svm_set_nested_state() there.  I'm not just worried about functional and
correctness dependencies, but also the resulting cognitive load of trying
to review and reason about the nSVM changes knowing that the underlying code
is flawed.

I agree that from a correctness/safety perspective, using separate ASIDs for
L1 vs. L2 is a big win.

Regardless, I definitely think it makes sense to grab 2-12 "soon", and then
do the nSVM stuff on top.
