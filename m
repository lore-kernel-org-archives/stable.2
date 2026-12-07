Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796650131;
	b=Opu4CvbdmRI2s5XYXJ6HSlogHhitiitRBTMW1u7mwQyv1FqI9py/1CZ2zitMK8ynOcF3
	 8xXA+lAKAuT6PiKZOmS1AGwFSrMlJNfWUAlx+vgkfU7IWdVTxwFyBrxTCnCOnO75McMJe
	 fL8AASwsxzR3em8JzvxvKzSiBx7eXSzN8j0teLKjAgDH7FpRzXKwkX++6Wf8eAUrvyfnb
	 TVKSjRS2Y3UCC5HcOGVtpVfQ0B0NuqPwQwqMFKNU+gabcJJ9pFm0PWz5AmiQH3SSEQiXn
	 8/r+rzUfJZGvNLKdQmVTfjQ/8M+PJBgr/OPgrzChjeOb1871RnEnvCdY3umt4tcX+/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
	b=XNYXslhbIDUxEcmR4pE9kSbzMIFETts1qPUKdRlLypebZh17AMh+W9AybyYqBJxc4Nn8
	 EiYFqns/bOOqVR1gN6JcgS5pMY8E7l+S76RZ/cRlfgmulBHgZaEFnACDDoNPHyq48wjdl
	 RfbxjJDgBuTQBp7qs4dbRt4UBQyq76gsJidBlaSJ3Y5m/VhLdwTd8HkUCtExroE+WAG6V
	 Wfwg6YUzupaZdPugI7N7KRcxtj+Jc6pW/IwvMLp2Q3rMYCwZ7b6q+VI4BiuV/02Nrfb2d
	 81FXL1TToCXNVsKr1ILyPXJmVjx55vPEEiU+cONbiY1E+Dl1UjLjAOd1X/+eZXUqUlQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5FF606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 13:28:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J6RhwC1b
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c335ff4666so167938e87.2
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 05:28:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650128; cv=none;
        d=google.com; s=arc-20260327;
        b=Y247p8OzKAwg74zTo/k4DKZFYel9JZE0umHsbr7/+UkvxlB3UrobJ+h9gxoHrv32Lw
         DfQqPvBRK8ZhboLJFcPv/Id8UfFrtZDFaEhfGBFkZOqazpV2mENbd/7sbrSLQzW/7O2R
         UeFdg2VhWbuBAY7qJ+MfxMTR3peNL9pDtdU5OnMJzIexbML5fZqBSPOHS6dRTPTvSneC
         RN65vvOOnx/KXfa0tXYqrtwlVcpkfnstJ7RbeAUFpXxkIH2KmVNkl5gMWfAZmPBBF7wr
         xPoch+dvW+kyR7i8v6kgOrvB5p4TkrQLPnfdQwg4BbOSe5mvjoDUDZWU53OeB+KbESC2
         3ixg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        fh=0+O5GK32lmIKPl513PeZzmJ5FeYgSB6rt1NKvz2xJWk=;
        b=QDngzF4kF2tx24Zr/LQgXHidgHbxZxdAyxqAVmjsKADGNIKtmngL7TsdsqI/uYjb97
         l0NBOqG/33cZjkS57V+t8r/VKkRNdKfMrXKAEbfBDqScxBui3hyVGlhGlROMSAPpO8nY
         6Om6WmIbzXbhazEciejXha3FjLVK7G45Z3bmmS7KQwEKHlbj5N7VMhS/tsDolTl6c9ga
         uVGHs4J1yMOg8mM9XPPAvP9MCuPTYqw4QOCJbEeZzaSCIDW4WFrNO+zNayQxaziEykqZ
         5l86Rpatj8zaxl6snqxYEX6c+6bjl7ddmMXIV8YKRG5ZRxZsncbv4puPXB5qMw7o1f+Z
         TVyg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650128; x=1797254928; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=J6RhwC1bE17lE9zhl5nnogFxq0NTL3ymNpZHRgQNR1QVyosGFCJIz9UGl0leJHjxp4
         0nNZlkmeU4on02rgBHGt2w9bAULO3T8c7YiQYICdPu0RixcDbmAZKaT6ASJ5wr3Bzw/a
         FDSkEFKzUmaCyNtD/B3oUN2wunf9nLuZPTXMLT+RNY7BYUX2nko96ZTlGBOBbvlVVxlm
         VslbpA9zYIu3kXVnIG/wW/t6cNnb+Y4YRbyhTXWab/1jddbPZaw8lHzJ0U5iGFYWuuVN
         YprjjSp2znCP9700xG37kiXKULeE9jjeF4D6flBPfuEXh46vNtBREk38evvd/EIg1tBE
         OsPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650128; x=1797254928;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dcmchcqhqx8lxx4DfUTUwpG9uxNZT9iaNxgR9nVDFJU=;
        b=ssrcAatXCyyss0vyQcUbsCGYN9nf3fLXWjHU0qIK47/ow4RIXW3qZneXIqn+nfMxy+
         yS55YY1QP/fvGdzpPvcRxGSo2CwHHqBoheIOAAZDyyp8lQSYtN9+xgR9luXEiAeD8pQr
         Ph4cqClM2oAbMKzKQiFplssP8RNNHHtNpxQFb50Z5XQigcV+mPMC01avdFCtd9TnCjWG
         V3Tp7DOFuUeHDJ93a8lWxXF49842Krizlhq3NNzqZjaKczY6Vkhy8dQZAs5zMoNxtN0R
         r+Xn4MqtMVFrDFxzT1dTas+V9Tu346iyP+gJqbrApI+t69WqYEgIlUlEVk3gNPoUaG/n
         dH3g==
X-Forwarded-Encrypted: i=1; AL+hErGPMDh2meA2+9hszOsJI3yFB3nyvQd/4OG9ROMvJianF9zMb9URaQxaz5k04sBkHxxPqgxoaww=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgtC0T3IlYCSNC4bxlpVb16e9s5vuA0WjwiFKMaTkR7hEHHW6M
	xaDNVSUy75qghmh2chIkiy29ync3Y15hZavotR4HZa0HiI5J71OH+8kf7c0icewpyRM9EF9gZ5S
	/uJH3ooaq5lOLOHy0Pj6JQc+Wsg9vr3o=
X-Gm-Gg: AZFdTZfJdwuEclILLxrN0J4Q8VWAhpOH1s70P7lqedx80kIJPW9is7mjAPbmsr0KGgj
	OBPWiIBkOyyB1jhsypU5h0RG/CNNa1KKL2fCf99viYtJsDnQrDYHF6cTtJOQTkmEiSGcc1vyTJ9
	68FjfxvUl9LURyc8JqXKK6NoOpIYDALS+Sd1FhwLTAn4eDt+eDFMVB1pAPyR/8+P88w6sJliV2W
	46i83XTVCiNg0qffEaqG/4/wCcsfwmCB0jrzZO2HvfMgQ7vdGuLK/oYUGm7j8dhE2+7lI/EOgNz
	kA07yRHL/97ztoMyHPbAXeBa8g3S5jF5SIO1fH33ZrClSDTpCu/bOUeSwX0IQimCQWkrg6GaWMr
	ixiv1/nmbMUqEbwkA2JD3chHKAg4Gk9BL6jBmwBarUDdMDfYDNNzZI7d8yRCdc2iC2zHNhUPlhX
	9SfdBXMQ+X6dHEEOBGOjkfEDfLq8bI4JTykAmvmh4UnouxrGQzDUehIy2fqqztxguhw7AgfIJQb
	WR5e8BTkMcAnfjGqi3IPy1zRJp8WCetXIU1XLZguLM9cuMnUY7DZrHFVOUzrLhYBLpVWR6T
X-Received: by 2002:a05:6512:114a:b0:5bf:a66f:e5e with SMTP id
 2adb3069b0e04-5c38b9330b6mr2412859e87.0.1796650128241; Mon, 07 Dec 2026
 05:28:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203104241.101453-1-yusq77@gmail.com>
In-Reply-To: <20261203104241.101453-1-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 7 Dec 2026 14:28:36 +0100
X-Gm-Features: Aa3M54rnr3kTzN1o_kGSoMYa7JhFbmZqvRXZonbizn1GN-m_yJDr05C8or4JDzI
Message-ID: <CANiq72=2wOWxjnvhMFR=e-cg4POq38R50S9atH9fuSBWw6j3MA@mail.gmail.com>
Subject: Re: [PATCH] rust: pwm: remove unsound Device::chip helper
To: Franklin-Qi <yusq77@gmail.com>
Cc: Michal Wilczynski <m.wilczynski@samsung.com>, =?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <ukleinek@kernel.org>, 
	Miguel Ojeda <ojeda@kernel.org>, Danilo Krummrich <dakr@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	Gary Guo <gary@garyguo.net>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-pwm@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 11:43=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrot=
e:
>
> Signed-off-by: Franklin-Qi <yusq77@gmail.com>

By the way, since we will also apply other more complex patches with
your Signed-off-by: just to confirm, this is your "real name" and the
hyphen is part of it, right? (sorry, we are required to ask and/or to
know the identity...)

  https://docs.kernel.org/process/submitting-patches.html#sign-your-work-th=
e-developer-s-certificate-of-origin

Thanks!

Cheers,
Miguel
