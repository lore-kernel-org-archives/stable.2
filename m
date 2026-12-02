Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796229850;
	b=I1kVSGQXDBegRdMfmkeMVgCKfZM+BYubr7s43vJrTO5arq9JyVyRo6fs/amkVRpIauiM
	 xHHJPfBWI8KVz4cwCXN3diPJN1A9MUkEQBjbzPneuol7msmZKoN+O8qFNrV4FQsBCAMIR
	 tNzB6e6BcYiJEX+DoRyqsaFUOkdRfZ4pyOoFXWcx8mzVMtCcXxuezcjAAXE3RrUXOBZ+e
	 y66N469gP0XgUJcZ+RWN3Q9iZTOrEwv/YRkH7KQxqnKcNEbkA+oM5vBT+WGOfchrjHu/9
	 QWdRu198DP+ZubsKJnB4zcW0HmMktvoUpl0zvX3yRYxGfqAENXQkD6pzBhXbK2jeFMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796229850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HYvGIXZkObA1UeIAJ7X/4eo6hOBCu33nz8l9jawFsJ4=;
	b=bWXZIM3MsNU2EzIJ8w58p9ra7w2Q8a3BZEmagDfL+SfzfLXwPjm0owbYUBxYxsPUyGac
	 s/WeF5xtNvumr4ooVyJS5aMy9Py803HfmP92k+83NYrzyVk346XJCfrGyi+TEVtBTkmRc
	 qY8P1/+oUGpIQB3feK2a5VbQle5aT8KOj/wE5rHYUg0oEJGvaN8hodFnNqMzhqdRqtt+L
	 NgcAWDsk86KvBMvikkxOc9+xqip/5FiFDHzFo7LbZQrtFfnXYBXTcfk9YQ4ciGhas2Oih
	 kFTAWrngKmAJrg4ICtX0TjKCMj94kJ3ymssW7rpzLnDJFLfkylslHPbx9aa4bvbE9Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+N4D1nl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22032606A322
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 16:44:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22032606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+N4D1nl
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c0ea47f5b8so1561802e87.3
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 08:44:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796229848; cv=none;
        d=google.com; s=arc-20260327;
        b=fRY37SNf4nsWx7QnOj5o47pyWw7PslP5/JNRQTDY5GoJ7+i6sqOfyymyAqIMjPetEM
         4jGKXPST08jm72z4LZTEhhCbg8cr7K8FobbzDuWRzK1oLlil6JJOvLaJsAtQ9xRYQgVb
         1Ok56hbHtheoBnjagKQG4RJkOu/BScxh4lO6lxwWXNOmKSBajAksuPA8CvD/MQPBG1Tk
         lUftEg+cG8Q+cYWF4OgqdXk0cj1G/cgc/6l14GKSjO2QwpYNu1wisHe6a3YMvDfUHVlh
         w2e5xMBIsXhL/VaIWMBC7e5VzRBKYxNr++GWXNBP1c73nX6Yixg6a429It8ofo1Jb+Aa
         Uy6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HYvGIXZkObA1UeIAJ7X/4eo6hOBCu33nz8l9jawFsJ4=;
        fh=t27tezAaPuK7Ayjd7WLQaklK6irLRjgYGoPDk+tJmrc=;
        b=UgXYJjCxZuy+tvQLWJUz2bVVhJpLm5yfEXUJ7cFJtoyO3Z6Lp76ZsXUY7sGW9aZlq6
         +d0WTYCMprDW9PicLsj9tUkcxk7Kfg+f0gSxbrwHeXaTvvTHcxOTKL0INuEHipbRtjKd
         pzDc57NdkGhMsy9nk8yfw3plf59nwKz/dg7I5Zoi5j6usvP2qcPNLc8YBajF0fV/epbQ
         VTlG3+rfmX2FXBrUDdeawEMOujDCePLF5Eng9e87WPWvecDztbgLR5wWmt9EXyzyzz9C
         2EHbexlTU3oQn+WmZwGrE33VQPW8ClYiV/fVm82/IQTIvomr8QQuJyzcVsGIiZyD6eia
         C4iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796229848; x=1796834648; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HYvGIXZkObA1UeIAJ7X/4eo6hOBCu33nz8l9jawFsJ4=;
        b=b+N4D1nlvsNgA+KG6kqEwWPMFWj2KIlM5j9gInArFBQlHOgF/lWbg2/oX+/O/p3Rql
         +/yRtxkTaA6f/95eoai9TE+ZtxT39ez4xaMhwVF1jsgiMSmbQQj6ygrgp2cEQqf0b7nc
         zdSskfcI82Cf0MUChVVuT3Z4AsYHVms3GvUMPjbvBuC14j9h4WdEivY004QSuEBfGp/R
         86TUWXJ0/kEBop+PyWtamz/OV8g2mm40kMKfHo2SWdFxUsXEuB0nqZn5tG2+4xbQgw/d
         MgdwF9d2s/e79TMxcrNNagdaUa6JfCW+Um2aqY9sIb6UutnFf14BunN/5z5DKwS+JyDK
         I8aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796229848; x=1796834648;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HYvGIXZkObA1UeIAJ7X/4eo6hOBCu33nz8l9jawFsJ4=;
        b=h9iZaGKWet5eDzj3xUROmLMBvMvvJ1b77dBHhYeJkLxr0s9LwSJ4UezBd5BXZxxrDt
         a9sGgEmJNHX30LhTW5TR9fkRJNS8/NeK5G66tS8cGKS1ittojZ15q8DYbbrXL1IG4lUh
         thbQ2h8LESyYmFiDjTeTz3NfbMAdzKzjdlSWzzTThVU36a1f9xkrKfXTvujnp/83dA8t
         bEsWdAtfwX9pjFIyTnHH/+VLhmu5EwShp2iSABbjXGELhrvd4QhwA+2+hbiCC3dJKQ3E
         MsuU1Zbh5Le6ksRU50XCQm3bR1EQ9E7RR2GKQS1cMwJlHAsTk54owETZfxu6FqaFflY+
         SEPA==
X-Forwarded-Encrypted: i=1; AL+hErGCFS5n3CCLza6ICbV+7hb4tqOOYOSjEMpy1cTNFc63jhPIplb10L0P0oCPJqO+NosOOFHCu0c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/clCtEblPf5ba6yddj43AKVUREebKlLLhIv+T+jfRuP+cAEfha
	EEZ2wpsv2LEmod9oEri11pbXyN184JJyvdAAhuFkNVjG2OOxyE5MhYIKhaMXEpVhzqyPjflrgqB
	nKx/Ne8uRgeRgL7rxxJoyJPzKrzHKjf4=
X-Gm-Gg: AZFdTZdi6H1IyxWOGm9pESEBIGCPCLXyshx4nU8tTTiYsdhxn0KYwWSJDXpeywTNb3U
	LvAPzp0hkgBR2J+fO04nBLCu1wYObDYXBsT5RVk0F69QmBGCE6yHQllELeLOTH7H2OBqaIAIvtM
	mae/VtW1+np/8ds19XjWgo2ku6gRb30BWeDLmB2gQc7eGxzSuu6y1w42tK/3j62x+nTByOc29Gp
	lF9h1/tACCuSPNLRYRxv4AmyFXZu4xxeothctvzutmXtNwt0n3PcfAUNY6Y6zAZYhqQwDAhnKgi
	dDJbKH7fN3c8CUwyP1iplq/OyQhBTPS0UymMp3t7TZESIdJZp/XdP4XAfPAgFgOrznKXgVNKWZa
	rN9hZ8vqIHR/+42NnKeZfGCzr1r2kdIsR1fruhoSrKSi+1IzcrnMNpVPNJ/GJ/vwkSqZyTtR9eR
	+aB7x55dSaPGEfj0yt9jwxQFty1CZWT+qdhQ7qEjOdoxW9WP0d21SnZknCk3TRpC2roFyO+EG90
	TJxNAXCIwY1/2RRBJQpv6bhbfQPxAyFMhWJ+KpJ1MWdqS9GXLuQo1l3AgWBQT3wd9m5tHxMBA==
X-Received: by 2002:a05:6512:1320:b0:5bf:cf6d:ef1 with SMTP id
 2adb3069b0e04-5c1bc5767fdmr15261137e87.0.1796229848095; Wed, 02 Dec 2026
 08:44:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026120233-cod-quail-7763@gregkh>
In-Reply-To: <2026120233-cod-quail-7763@gregkh>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Wed, 2 Dec 2026 17:43:56 +0100
X-Gm-Features: Aa3M54rAZa0lvWfL7g0hTNyV5lW1-q7kH9cogWKY88pcsQMwT2os8ZIdqPe94UI
Message-ID: <CANiq72miipTCdBqdUnpqzZ0NDhLqOcE0-u0dy2=pVZ5FxLidiw@mail.gmail.com>
Subject: Re: FAILED: patch "[PATCH] x86/rust: use `-Zindirect-branch-cs-prefix`
 for RETPOLINE" failed to apply to 6.12-stable tree
To: gregkh@linuxfoundation.org
Cc: ojeda@kernel.org, bp@alien8.de, kent.overstreet@linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 3:24=E2=80=AFPM <gregkh@linuxfoundation.org> wrote:
>
> Cc: stable@vger.kernel.org # 6.18.y+

I marked 6.18.y+ only because I didn't think it could happen in 6.12.y
(neither commit 4a1e02b15ac1 ("x86,retpoline: Optimize
patch_retpoline()") nor paranoid FineIBT are there).

I mean, it could if someone backports other changes (or if downstream
kernels apply extra patches etc.), so we could do it "just in case" --
I am happy to send the backport too.

Cheers,
Miguel
