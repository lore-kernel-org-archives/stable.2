Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797458363;
	b=1Nsffl9AgeUZ5pC2XAXtC6XRX+eNcrsBpWh314YDSnMS0s8FbzbTDf641KVIlu4P6RMA
	 gqnbhcysoIhDk5nAmvBrX+bOr6HHok/TAGYfUrW52G8BnGInh8zSmXZ5E33oiCxmdVXJH
	 X9L8VsEyXg5Xl3Da39vkUlhKFoJSGJDhu6drjpA4mS3qqkrkOcqcVBEpHlvf9w8fNNLd+
	 kWwjbmlI1QLUIXuVNRJWECYC/2uEXxR74xqhM4OHaRDjWOTXyEHBHye6UdFuZvr7kye0f
	 izBRx7GSw4SsTXWp9xssvZmJardlcndb/C5oUOX7TO2J3D4UACYNZqkPua1sTZPLv8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797458363;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=ybmCux1fnt+ywelJGrPP+tpSGJTlzelEAgsUwW6AdfU=;
	b=w1bYxceHAYDSLwnSqW7WCb2hgdZuy4jEZH7rbYeJFbb8mP6QRGxbxdEvpwer6xdLpa0d
	 fAx5lj8gHmxiYehO+lt+Ax/vTXyXIFAs+ynuT4zsS5AXPX59aziA+Cz895vQqN8MMXNOi
	 Aqo64wleCp75NkqZnyqLkezOussbgZfas5bW2NgyAnODpyjZM5U6FTuK+5jD/rAw3IabW
	 +xBMu9eD4rCF9SjCGJ3sIuTeU1bzf/SJepk8TCQ1w0YJZcSUmaK8R/t3/epO/WGULwUPo
	 JMBRwVO2M+UBonlUrQ/I4UUds//UGr6+rWZUKHU3roGfq5UciPxdxtOFb+sJxwoQ+dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="FF42nN/M";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C991606A33A
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:59:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FF42nN/M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27C6A1F01566
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 21:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797458363;
	bh=ybmCux1fnt+ywelJGrPP+tpSGJTlzelEAgsUwW6AdfU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FF42nN/M9CFkStWoaMe72l6cWbL4Ee5WJWfsPR7RSTORrqzYc+LWpv1xGB3K1dDpz
	 qKLHOMss1em8Uv0RyAIYyQP8y+FMizxOJNUlscuvaRqt/rduuFO8ZrdT3ocdK9gKCq
	 z7a/tm7hZqf9OkAqui5At97ZwJHJ098RIA9N4wTe1iGdLmBhYZY9UfUXKF9OBl/0yl
	 5ePYSfGokmp4gZl6GRxzhDQ6mOzSw1UVDJPMRd2jAmfE3QpOeKCaD6WxJcMKJitNDX
	 4eX9b/6AwaIFqh51liIDewGf8RN7TS9ztK58yrujZ6fEOW+5zLuCR3mdpD/nSYeW/h
	 osifwmYgkoOkA==
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c55abbe80d3so22336866b.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 13:59:23 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFjrqUVPLglpgVs9mCl/HSWZ+jS3+ZSjYOCvWG2GgGF5Penkm7+nLsZnsf1Dy407VZ/fIvoeBU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhVJZg0AIo/GvsL7qg6Cuas5EsUnWL+kbMe48Vfuo8DqyUWx30
	MdYFeRT8xffgoBzdKB9jDv6u6MJTBUoZgfjnPIf4ZOHrDc4pVdve412Oui7cfK2F6jJ5Rai0VsU
	fNjeGdciPRXFlpemPNSbhfy4xlJqTb80=
X-Received: by 2002:a17:907:3f1b:b0:c55:45b4:e7b4 with SMTP id
 a640c23a62f3a-c566e627e8emr378407966b.48.1797458362094; Wed, 16 Dec 2026
 13:59:22 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209005902.2515312-1-yosry@kernel.org> <20261209005902.2515312-2-yosry@kernel.org>
 <ayMBYSfD8KBV3vbX@seanjc-mac.roam.internal> <CAO9r8zNHNOykai0tXaR+_i+J1wgh47CW05Titr_JL4TdePvSbA@mail.gmail.com>
 <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
In-Reply-To: <ayMGyaESW6l0qNkc@seanjc-mac.roam.internal>
From: Yosry Ahmed <yosry@kernel.org>
Date: Wed, 16 Dec 2026 13:59:10 -0800
X-Gmail-Original-Message-ID: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
X-Gm-Features: Aa3M54rmTajvko_MC8DnC9Kdf40gO44MddPjBDb6bmMP6ToqEbCChM81b80SeDU
Message-ID: <CAO9r8zPEbS70oi2mvY11rbKZJNu2xuGrGSjy+6vHn8oLrDA3zg@mail.gmail.com>
Subject: Re: [PATCH v4 01/27] KVM: nSVM: Flush the TLB after forcefully
 leaving nested
To: Sean Christopherson <seanjc@google.com>
Cc: Paolo Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, 
	Maxim Levitsky <mlevitsk@redhat.com>, Vitaly Kuznetsov <vkuznets@redhat.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> > IIUC, you want svm_leave_nested() to be reworked to synthesize a
> > nested #VMEXIT as the stable backported fix *and* a prerequisite to
> > the rest of the series (the nSVM) portion, and you'll grap patches
> > 2-12 in the meantime. Did I get that right?
>
> Ya.  Unless you don't think it needs to be a prereq for the nSVM part of this
> series?  Honest question.  I haven't spent any meaningful time trying to understand
> the implications, I just assumed that it's a hard prereq since it's patch 1.

I don't think there is a dependency, I put this as patch #1 as it's a
stable backport, to make it easy to grab separately.

The bug fixed by this patch is that we don't do any pending flushes
for L1 if we force exit L2.

Without this series: L1 and L2 share the same ASID, so the missed TLB
flush may cause L1 to reuse L2's TLB entries.
With this series: L1 and L2 do not share the ASID, the only flush that
might be pending for L1 when force leaving L2 is flushing L1's ASID
due to L1 using FLUSH_ALL_ASID on a nested VMRUN. This is a much
better problem than L1 reusing L2's ASID, especially that I don't
think any hypervisor would actually set FLUSH_ALL_ASID in the VMCB to
flush its own ASID.

So I think the effect of the bug is narrower with the nSVM part of the
series, if anything.
