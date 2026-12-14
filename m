Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272560;
	b=PH8DXAyijiYIkB2ka5s15o83rG7zxuXiz0LDdNKszs6hPkzoXBaBljiPpleGgGGDJMVq
	 5tqlSDUuO9BA6kHLP3XihQHvp0i7SkUld4/2wxz5PW5DBnH5o0uC/hVtilzKRjNvcepQ6
	 d/Ci3dbXbqDxMPyayqit59vcDBLQ/ryFKoFH5mNKXmBPdF4D5j9LyQW5VBEnX9vt0Duzt
	 9pJ4G8vd3iaYw8d4P0eZg3yy1cBy4HpLHiLiLQAurxr1z7hv5TyMeN27WL8vp1MTlvZ4z
	 8EBNCM02SAZe/AyaDPsJkLzr0a6rG7QyGK5bKwcoQ4PfFWKXSNuWE6ciK1pFeeS3CcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
	b=N+3eCj6k9RTLj0lNvCMf5/ydXhk6t9mVx67e49oNIpdTObdwcnqVBCA1bkdpQ5sJoavc
	 SaG8UfnrxKqSrhMpLBvrY+A/hF9qQfJ2wGb8J34hVFU3MKFlQ5kxYQBlPFMohOHvkSIId
	 y7CuZ8NTZBTUhCgF2B6wTKsmlc1sFvnPws/RDMAl+P+Z2xpGZyckrpcqyW4AscpEFrxPq
	 IiCmapy5DrGd5yheasLXvHYCo6nYKlDKBXfGGC5tPXXc4PAZkQhiSuqMW4SMAZ7HBX6MG
	 QTrT0w+lbuU+K2A82oJWzS41xKvDG0KRP+CSSqJZiCogmjbyuSAaB2s4as8uR8tWspw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOgROJRM;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06493606A322
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:22:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06493606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--seanjc.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UOgROJRM
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b456fee3b2so3444100a91.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:22:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272559; x=1797877359; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
        b=UOgROJRMuTNYIDxSwvT1a0ooDfWMV82seMPTnNJ79VoaOTIibitALKPvgiKyJBjAFn
         VugNgPDSUGK2b1U5gP/BV91YAhEgMc8thIv51hIS25Gs5w4bgWgjUguqCYQmbR7BdK1i
         71ME0m9X1/NycWcYiwfzkyEyMbCQW6AyG2Oo1FobH52KCrHbvuA2hEMzLn02bWCMxTzw
         VySKS+Suyx9ze0thoVkN/AikfkwyoCXRB9+BSOvzn828i+1IhwOHW/77FK4x4RFr1dFy
         SN/1swgeCd/LDWC1s6GKhDkd+NvixiTt8eftRhQ1z+ZZUfgqP398U38G22N+l0C3H8RZ
         9PAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272559; x=1797877359;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bkck1oRDF4mczyvf9+Mt+fCP37aRpD6zp3V62CYyQ/U=;
        b=tTVOpBIon17YEV8cIEThLsQTx34zPMJkPOfzl56tzKhS0Jo+tHztIz24Qdzp+6yoVC
         7O4TbsyQMCsi6nOFjWdlvqrI2IvEYh2uql10mvrKLfHGs7BJ9tInWlvrHiu1PNqhNI4Q
         i5HN2MwLPh0hHVpX8WizXDEZXi823/KRTmy0qoTEQtcsy7a/7JlmHBwW00TMKD0bfFwi
         dguCDcVRnjbwBh083ZPEnhiMYd+x+niQT2tt3XhSZBvyR6i71P/iRyyXYwl2ze22yGPd
         CFZPGzEa1YhanwFLquUKl3u3HhJkD75/akgmRe66kRwJzcRYDrfZD8REq1VqyYvBtsYB
         Ythw==
X-Gm-Message-State: AB4q+uGaQZA06E1tfSO5BX/PBEEB2M9VVECJLG0PzqmgMNugynQU3w7H
	/DN3q55Se5ZmUqdUpBAAfF1cm47fwTYVo8ZHguEsT4D43FjHAVMInocGzigoTcCO1gyI/N3tsWA
	IDSvLZA==
X-Received: from pjn7.prod.google.com ([2002:a17:90b:5707:b0:3b4:1ab3:1458])
 (user=seanjc job=prod-delivery.src-stubby-dispatcher) by 2002:a17:90b:254b:b0:3b3:c00e:56a7
 with SMTP id 98e67ed59e1d1-3b8e06d308bmr5099076a91.42.1797272559065; Mon, 14
 Dec 2026 10:22:39 -0800 (PST)
Date: Mon, 14 Dec 2026 10:22:38 -0800
In-Reply-To: <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261123121427.2803358-1-baoli.zhang@linux.intel.com> <20261211005139.3938532-1-baoli.zhang@linux.intel.com>
Message-ID: <ayAz7o7Q5oOIPhFR@seanjc-mac.roam.internal>
Subject: Re: [PATCH 6.18.y 0/4] KVM: x86: Fix DR6.BLD regression in guests
From: Sean Christopherson <seanjc@google.com>
To: Baoli Zhang <baoli.zhang@linux.intel.com>
Cc: stable@vger.kernel.org, gregkh@linuxfoundation.org, sashal@kernel.org, 
	pbonzini@redhat.com, kvm@vger.kernel.org
Content-Type: text/plain; charset="us-ascii"

On Fri, Dec 11, 2026, Baoli Zhang wrote:
> Hi Greg, Sasha, Sean,
> 
> Gentle ping on this series. It still applies cleanly to v6.18.67, which
> has a58917a271cb (upstream 719a1d58bf43) but not the follow-up fixes
> from the same upstream series, so kvm-unit-tests x86/debug fails on
> hosts with Bus Lock Detect when the guest CPU model doesn't have it.
> 
> The same commit is also in 7.3.y, 6.12.y, 6.6.y, 6.1.y and 5.15.y, so
> those trees likely have the same regression.

This is not a regression.  This code was always broken.

> Sean, could you ack these for stable? Or, if you'd prefer, reverting
> a58917a271cb in stable would also make the failures go away.

Neither.  It sucks that KVM-Unit-Tests isn't in the same repo as the kernel,
and so new testcases can fail when run on older kernels, but the bar for
landing fixes in stable@ is not "make a targeted testcase pass".  These are
relatively benign changes, but I deliberately didn't Cc stable@ precisely
because I didn't want to deal with backporting fixes that are highly unlikely
to matter to real world use cases.
