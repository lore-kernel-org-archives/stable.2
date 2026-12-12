Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797104646;
	b=a3OsMSSAWZAvpE9Ex80mZZi/27ut2Fvgx7tDzZ4PNCZgdJu5dQmpDX6YpQ0AugvrxtNM
	 eRwc5ywoVmMJnqD5raARZQlmef0Pms2KJhjf8I8YdB82Va0/W9r+uKhgBjOHLORzEMX1L
	 PPfrXCxcSocq9OeLdjdL+Gzin0ys/ttRpcANj+996bLlMw0p7HR0WWGHc4gBK64nFnwUX
	 4c1K8r0hYYA/zzNLl2CpjOdFjl++uvpaoQFeUKLRwqO7NUNSroMpykw+PNCK3qwE+1eti
	 MLHHQe3vutPpWaJiTAbctkPzLgCuyb5J64WYWte7npUN5e5dT36iHIu5lSAbzEbJq4Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797104646;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
	b=WIloJrefojlHOphuB7JlQIt8rvbcClrgw920Ixui+yJRLlpShVSO/ArscouaTRFYV3db
	 nTJVkvWj5rpxF0/xkLzK2RgHfBFxkr4Fs8VnqATMuuu6bbOqrgdTf9PYH5e8VLlTLMfI7
	 ZCnSZXWKypJfewHxKCFh7zsW5i7EVfoax/fd6w6Q3luN40IF6bw2qE9UQtxitqA7YMm/P
	 yVlhAdL8oTgWxrtsJs9iI6qPtFAzbEuyYqXkitUFsvfb04XXfU6aqCTsh4jZmi7HMmngG
	 sSDK50cJlIGgiwp45PT7Y11sQxpdLZUNQaHD9yWxwxsAg/7BE15yw0OXjlili7fNt3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXOD5ucQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D5CB606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 19:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D5CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXOD5ucQ
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b167ffd132so3297440a12.1
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 11:44:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797104644; cv=none;
        d=google.com; s=arc-20260327;
        b=NCTunoheY9gAplOsNQH1/9Mrerjr65mIfRQleZGt5YTTZhQnd0HDzYkusiuEISLab0
         B5PEZLCtTcYQYdVjKbmGdWWhUTp8sp5xd01KfFmJpgyh1IHXiVF/jynVpya9H0dQOzL8
         +B4+MtT1+ZoBruj6I3BbM0gTpQcP/A5CgoeFYU+1VSpF2mD4rpVh591/2ZgIZNfD0CbD
         v6KUlVm2TMDohlSHyfRteyQtIYOO44wAI+5acuMkd/cTBwFXs/xhWFEcetg9hgmAQvF6
         bX/hSt5vFztLQsZKl/iSLK2W3XztvYWSydlZXDNa3k90BAUT4nuRAFTJaGaR0g9kEDOC
         p3hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
        fh=tF923YY6xxFwutaqdtag4DSX2WpdleNMB3+1G7yxRno=;
        b=dyZkFF2wbv8jAhGz7VJYY2a6eXtW4elGBwS4SnGzQ6U3vYDHagEPu/0xkxaIzTzawI
         Sybs0GriX8ezpVBr9UaJ8oBJTDOaTVwGsSv1asxtZgWyIy/BAPLssI7KqX3Z1KTdDIMr
         B2tx3oGDPC6zZ2eRYRx8RAz5Kv3gt4MpFUPaHL1CaC3+H1aAno4RBAnq+V4K1C7ugvW1
         XziK9LJSzReb3YWXVYBjxjVytp8fHbvsuzjWbzaT4RGXkc+mwyJ14s5752M3kP8BuoXQ
         paog4HFMIyPwZ7u+4+TjA6ce0tvO2fa0t4tzVdQOIDeHsOvbIblMZZCOPVvUtVQMhbnU
         oyiQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797104644; x=1797709444; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
        b=TXOD5ucQBHFkZz3b2JWKkmFdnWyPWgRWQ3J1poNIEeW4YbvuLcIUayIJTxRrz42iZV
         M/OvA/vnZ7KRtHBU+jkN2AcvJ8MycFKBvYsLTwgJiZTwDp0P4OGztmI1JSS1X0yTW1Rn
         eTz+S8r+7HBM6f2muWl5lJIGsHngSIrPup/PxaNVj5kRz9GYUiBYQ4UGZdExm+/irOd7
         dpfd4iOWZ4pLlvneluExbIHZ1i4JqbSYnAnbyH9mhDNkHwYpQZzjib2ubLzIFELjT2yj
         gb368d+VMZeBMs1lcQP0/7EP2C1/ILMRM2H56xjrpjH4TuCFlHhVg4PQK0/AOxIZzJqT
         8iSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797104644; x=1797709444;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nethcnEwDEbWL+JkPwjzTANdMW7lh12iKjOdfzWlRNg=;
        b=ynde6FHi22zDVYTqYPSLsRIXHMYz1X64pfcamlv4de1X9LYOi+7Q4re+0U+gzc6/hg
         /SYgkTrvYykUYagawMmeGOlZ8K7knnb1fNOUPRm0NeJRmEEKQnLSwP5fcTFEsuM3dRrX
         qaISCwwshYqwL9+v/BJnH3nYFoxNGUbj/3xEe/YKPUydqqNnlcFy4WqOqvf6PKx4UgJE
         TckpJbjV+5U/Y2UmudkEg4kqnLrcPYkY7z4BZMKogxTNWrxiLIAFE+TYUKolEEu3ZGW8
         8U1acAksdXwssddKEvUvkTiCRasNvT8BeqRDA8mkd0+FY9Qf6+iSANkV43dMdIUccAU/
         SdIg==
X-Forwarded-Encrypted: i=1; AL+hErEuc1WKqsgkuAYab7jbgQd+WsSOx1qQIyx4VyesMLYXCPxclmKpxPOkMlxehbt+M/VI3WPSwHQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHl2FABOud/3ZUsxUXcAnt3vmXKBQgzYqCaH9ZulREVgZf5GPqj
	7bkQAb4kzzkC7BPLTY2RjtYKS1vkL9SzrVQNVycEsU7vhFWs+Y2xY46yktrGWtqFWkAm+xtXzqL
	/EgCKWIpZTXCAMm1qvjCnOsiRwxNW1QE=
X-Gm-Gg: AZFdTZeFa9QHILJl1FKsn5iw0tX0UboI997hjwP37IxFHLH/pn/ph1z+UNbdcbKwHGt
	53oeP4/w49t9NyCHWIYvnotjPeooLpojslu6UyvZS6G4GLIScAptD1yS2TnMVDzJrGX5CK7aMwm
	7jKedTcGD/6rgXDMj/BTtHwAQjn8j8Dta45gUE4WLmxcDjlO2/fqnarJPc1t9APyIm4dq54+MJI
	ZSHm82fZA7/3pItuK4PJtlw3iCw2wz378w4+BNFgDq2KQU7p3iFm9DDJUylyF9XECSlQ8iVkU7z
	eG5zRpyAI/DNhqzTX/bNE2i26LHK7DG6vGOqo9Musz4wUEQzVNLdcrahnuHWsnd+Xrcxi+/eoBs
	0sp18ewlijaGSBoCZq8VpPzugqoJBc+3OvGGQC/JLD4Eikazuks3hHPqgfqIv6C0CwOu1IBE6zH
	9AbaykMBV+vsiodJs=
X-Received: by 2002:a05:6402:c515:b0:6bc:d93f:b587 with SMTP id
 4fb4d7f45d1cf-6c36c952f6dmr704269a12.26.1797104643832; Sat, 12 Dec 2026
 11:44:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210195937.1486041-5-rodrigo.vivi@intel.com> <20261210195937.1486041-6-rodrigo.vivi@intel.com>
In-Reply-To: <20261210195937.1486041-6-rodrigo.vivi@intel.com>
From: Javier MV <javiermv@gmail.com>
Date: Sat, 12 Dec 2026 16:43:26 -0300
X-Gm-Features: Aa3M54rVW0jq7Y-i0NZwXd-JKsVY7iwUn18Z9YUESm7ufD9EUhb9aWecOsGJV7A
Message-ID: <CAG6q6aWdKrGzGZ+hRbmVh+OyUKg1yumAMQUYQ1ZVKFoOkj9F9Q@mail.gmail.com>
Subject: Re: [PATCH 1/3] drm/i915/gt: Report request watchdog cancellation as
 a context reset
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
	Matthew Brost <matthew.brost@intel.com>, 
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>, Andi Shyti <andi.shyti@kernel.org>, 
	Ian Romanick <ian.d.romanick@intel.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Rodrigo,

I tested patch 1 not as posted here but as it is in your unposted v2
branch (i915-watchdog-v2, commit 0b850694bd56), on ADL-P (8086:46a8, GuC
submission), kernel 7.3.8, Mesa 26.3.2, llama.cpp through Ollama, with
request_timeout_ms=500 for llama-server so that long prompts hit the
watchdog:

- 20 runs: all got VK_ERROR_DEVICE_LOST, none returned a wrong answer
  (without the patch, the same runs return wrong answers as success).
- 20 runs with the series "drm/i915/guc: Fix requests of a banned
  context never completing" (v5, posted today) on top: the same, no
  conflict.
- 300 runs with leak instrumentation on top and vkcube running: the
  same, and no leak.

If patch 1 is posted as in 0b850694bd56:

Tested-by: Javier MV <javiermv@duck.com>

One thing I traced in the 300 runs, which is the ordering that the
Sashiko review raised:

> + i915_request_cancel(rq, -EINTR);
> +
> + if (banned)
> + intel_context_ban(rq->context, NULL);

Your branch keeps the ban after the cancel. Once in the 300 runs (one
cancel each), a second request of the same context expired right after
the ban, and its cancel ran on the banned context. __guc_add_request()
then found the context non-schedulable with 40 of its 58 requests still
pending, and completed only the last one. That is the sequence of the
leak I traced on stock 7.3.8 and posted in that series' v4 thread:
https://lore.kernel.org/intel-gfx/CAG6q6aXhtEF8cHdYoPgYwneNp16LwCsE5F8xKgeOyZxa5xF-=g@mail.gmail.com/

This time it didn't leak: no engine reset landed in between, so the
late GuC disable reply still found the requests on the context's list
and cancelled them (47). In the traced leak, an engine reset had first
put them back in the queue, the reply cancelled none, and they were
never completed: about 7.5 GB held and a hung reboot. So patch 1 makes
the race reachable on a plain watchdog cancel, and that series is still
needed (its patch 1 makes __guc_add_request() cancel all of them),
unless the ban moves before the cancel. Its v5:
https://lore.kernel.org/intel-gfx/?q=s%3A%22PATCH+v5+0%2F2%22+s%3A%22banned+context+never+completing%22

Two smaller things:

- The instrumentation also showed 100 GuC resets of already banned
  contexts in the 300 runs. i915 skips those in
  guc_handle_context_reset() and logs nothing, so they don't show up as
  GPU hangs.
- Every cancel logs "context reset due to GPU hang", although there was
  no actual hang.

Traced with the help of Claude Code.

Thanks,
Javier MV
