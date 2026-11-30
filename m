Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020269;
	b=0w9op+kCuy9iPQ8WUDnR5t9pd+OvsPZBH8lnKnfIVS4e1WfMLrlFKjzQIlQGm0o7X77Z
	 A4hMkr+XDGJtZ/8GEmLLex0RadpXg9jv2iGq/eco6iJQgC1AOEAXMvBJ+1udOp1/C5osN
	 hqKHo0lMe/BV0PJjKmYcQbk3soMJbFLnShQ246MmWNlLtqOuEa8bLn8MMy3H8i6eY7HJd
	 kJmvwVdaQqLL1rmI+VfCQCIoeRCbQ/1b3M075nWAByXZDKPwmWaM87B4fobE5xDhjx+4h
	 Pnbc0OgDS4i7A/luv5doh6qDUOxdJ/bzw44MCipTDg9ZRGi/MkqE4d41ZtOoaUiZ9gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020269;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
	b=DWbJGMjMJLAUTPvA1/PvWC0L2awwouMkHk+j1VfbTrt0SKDFEkLVZTRsiCtBR1ST/ore
	 bHszo7y5I4WBVWHvFVbjkzzZSA7+ib6EP7T7gC5vN3pjfhB1qD6RuDR2lnCOegabwpn+R
	 GT+SB7VmcFIswxWfAP1Tbdx+N1ya0tQc5GF2Ku2dS5gXGrY/4nftl4zmkv4TIAzaAABIF
	 74umqg5YGKLblvfaFeG9rNC/nNp7BgoKKXD0lmrqmgg0fohYT2ZCKxnNjDEXPAMPtLwUM
	 9lf7ERTH2LC4yRzK7eywk/hCQ7R0hJ8swbStb49pe5Nze4P9x2QFObwElVBDxGEecpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k;
	arc=none smtp.remote-ip=209.85.214.198
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A24606A332
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A24606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--atifashhar.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=aakv+2+k
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f05c68629cso71345195ad.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796020269; x=1796625069; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=aakv+2+kHLr+HWdqHZZ6Z+e/okI8BOPlMdBjWky62vIlf5nGYsTe820GJBdH/qZO/C
         qzmg76H7wTFcY9SWF91NJ/VNwpAB2tHYCI4V95pZXL6sBYHQHHn+okLZ8P0eSM6i11ph
         vnu/JT0+HconweNwlv3+bPsU0BMxqinjrw9hH4i3Lj2fBnV9ZOxcsbgxwZQ59FgOA9tn
         NOzHB0EvYcEuA9EiV1VxB6EgE8YKytuKaSseBm1HqF7skBOIciMVLvAnkY25wniUErfi
         2hWOtUaqWaSBTIaJGe0N0X4B4ihBWop0vxvslDCxLImn/UJtR98z34JZLoEZK+tuAXxR
         mkKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020269; x=1796625069;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=guBnP2ZnkvBY0ZEutsX9AHATH2imQR21XRV70iY3n2I=;
        b=HRLt7ANDkD0I/8IxJNvP/N8QcIhb5l24iQJoueIUQYHCPwR7w+h8Z6GGC1qcFe9hbv
         Lno1VT403bRPDzVOmbKjcksDRB9KwJ1P3aa5lNs1lnT4wgiAsMhewvCLla1Ox+Ta93iI
         x1UQ2IGGd+REkK0EFNSGwa66P5R0gde0UFtNe1kXXxXdPQPLsXwBRg/2G6756zDb/Jad
         hkLg8tkLqCOdLABni9bhKkeKSRObKFfUvYKiHcytUUtJIrNnPMLBV7u3am8vYSltLVyr
         +od7hIisqiXALz9ey392wwnpINVk3t5NA4pHRXv9RaJfln9UjeekJXEUvfQWFeGU5bOp
         mdIg==
X-Forwarded-Encrypted: i=1; AL+hErH+xrmluyUbjSln31ErjhWxapZ/N/rnLBPJTxi4Lp3dXK20Qms5HFfkxIG4715SsUaN5TZVeYw=@vger.kernel.org
X-Gm-Message-State: APuU4Z915cIwzPnWDv6iXPLU3uczTPXwhMHA6/uJ8Jx0adMs+Objm40t
	lN60MjWD07x+4Xk72DESWnAe0BbLRWSDI204NEkEqm5n+Fp/ij6R98+Fmcv2ebYUIpDYUpb7+Eo
	b+a3FMGHxtCBdp3oHqhXitw==
X-Received: from plog24.prod.google.com ([2002:a17:902:8698:b0:2f0:2741:753a])
 (user=atifashhar job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:902:d542:b0:2e9:6790:212c with SMTP id d9443c01a7336-2f03f190776mr338342515ad.30.1796020268333;
 Sun, 29 Nov 2026 22:31:08 -0800 (PST)
Date: Mon, 30 Nov 2026 06:31:07 +0000
In-Reply-To: <20261120125631.GJ229695@black.igk.intel.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261104133745.1432212-1-atifashhar@google.com>
 <20261112145238.3736264-1-atifashhar@google.com> <awBCclrtdWSNHl67@black.igk.intel.com>
 <20261120125631.GJ229695@black.igk.intel.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130063107.3947458-1-atifashhar@google.com>
Subject: Re: [PATCH v2] i2c: designware: Release slave SCL hold in __i2c_dw_disable()
From: Atif Ashhar <atifashhar@google.com>
To: Andi Shyti <andi.shyti@kernel.org>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Mika Westerberg <mika.westerberg@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Jarkko Nikula <jarkko.nikula@linux.intel.com>, Wolfram Sang <wsa@kernel.org>, 
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org, Atif Ashhar <atifashhar@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi Andi,

Gentle ping on this v2 fix now that both Heikki and Mika have signed off:

On Fri, Nov 20, 2026 at 01:56:31PM +0100, Mika Westerberg wrote:
> On Fri, Nov 20, 2026 at 01:52:02PM +0100, Heikki Krogerus wrote:
> > I don't have time to test this unfortunately :( But it LGTM. FWIW, if
> > it's okay by Mika:
> >
> > Reviewed-by: Heikki Krogerus <heikki.krogerus@linux.intel.com>
>
> Yes it's okay, thanks Heikki!
>
> Acked-by: Mika Westerberg <mika.westerberg@linux.intel.com>

Please let me know if anything else is needed on my side, or if this
looks good to pick up for i2c/i2c-fixes.

Link: https://lore.kernel.org/linux-i2c/20261112145238.3736264-1-atifashhar@google.com/

Thanks,
Atif
