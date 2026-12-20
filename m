Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797732402;
	b=IhgBSC3BYtXgNgqttu91MoYF7gt51dE7UF72xOsb1tTKcNqW8C6mtsOJ9d2fBhIeKQrI
	 j8BGSj7uDUYd+oVpf/HE0ez9rEQfpevsQ9Ltrs8b6TzvgQ/czs+6ziOercq76dvMMJMB8
	 TyB4ce8GwM7XogWXn9G78oFBKRSN+Kfp+NUt8rF9zllCrhfgzsV1fYBOWK+XO9e5buFAD
	 maAb9YT38lX6c3NEOTJ1Bbzprp/cbhC/Z1cXIYpe8bgPOEtBayh10Bl8wKM/J8BOTnm4M
	 VnIRXt4W3LaD4RngpHPg72H3yYpAchlq4neIuwQeMWpwtTupj5AlAPJJa+9uFKud5XQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797732402;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
	b=f/oul3zAOJ9O4nNZXVl5wStPE8b6dOsIelDF10AWsg0yE+jned3dbKuSeiDDWbPhnkoE
	 0cIObymv6nqORMtaxqairpigqvEsXMM+ZfKGuN94iecxe3i4Wczf72wYMDE1fL1FnqV1u
	 LYWwi5bZpab94VYSuj30o01YoIJWhXPm8CXvWBYlmLl6M/d1whLhW9x61W8wjnAVi3tQ8
	 A0YLUm2zPkDw5UZJZR+FC7+QaQ6wQoNGhZvzWxXeHMQtOhi7tZwhNdhpceoct+Y+XmnBT
	 7nthM7VtOHdyS6W2RZHmNa2wZmzact9JNJVnOxWZmPy9fTwDh+TYTTJltYUtWkPxo8g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6;
	arc=fail smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 469A4606A333
	for <stable@vger.kernel.org>; Sun, 20 Dec 2026 02:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 469A4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZMSBTR6
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b7f2d4fe24so7303357b3.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 18:06:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797732401; cv=none;
        d=google.com; s=arc-20260327;
        b=NaoNeVl5D1VQyC/H64qAgqDmkXtqEqcUuixD7SFJKhLue1/z+gQOuUV1IJ+r2N4Y3V
         feRbfDYksknKmviCWI2lzxEG1sDn/tCOKRREU11KYcVdPzGZ6KRJ3qSTe+1kWV6P8iUs
         R6O+rPzUu/3BgVbzx/B9hm3Z+VB6/zsyakEy7Z1e+x4ao8nT5qRB890WXN+Q4rfj69zx
         DcZZS0bCMjPe/wItNwwkgJQ+UO6Jn8gSb5FDHz4h2gu701wAYo+5J42xy2hYt5zU/Hk1
         S8Ls72hkOPevUb6MQxF2zv54JMogPQajOSkq30bMJ58MbHxm6bQfLmrZLXqFZPayEUcX
         JZGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        fh=vMk55Qt9Th7uwKHJ+iVIz9zphNMCbG/51fcDEGLybkY=;
        b=h4RchXkUwCzELS+yQtedEHcS6iQgJCVTO/t1dfsAHhoHFjBVy361tJ13qVJoSFqGkt
         8gT4GMy05zr3isjiVQH94h9RTYFQXOewYEimitD5HplzysscEVpsmvqyHzDVwdYLqizE
         U9cC0SWi8082Idk9cPJtKexupu5K8X4WSCZmP6VMO+NhU/Yju3J8s1r5Hgb4cWYO8X1w
         hhYs1TrnpP/BxtGpEnUo5mYD0ZexJAdb70k6mRZW6UUf7ENF59g+w3jzFAAefiehOy8U
         GK/o1dccuLaaom4HevE3BTPbBf+XBcL/1l0fqepEsQ/bslCLgdC8H3FufrCvvIY4jxbe
         rnEg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797732401; x=1798337201; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=MZMSBTR6+vqCwF3ReQHfb92oN4yrQivaBaUx7O5GmD/zdJ96JgXUNGKS4GEsw96fYa
         //4Hxb6+KEYy/GvqYHVpzAkrLHoFS6LwVBnv+vLH9tuakWAXHHtXmBWkcb2NAWoDWe2a
         jgbFAoN3Ti8SFRrntM3EWIGwLiRM7I30Z5goeXUKEoGBu48K/tPWw0TQ130e0lOg7WNd
         qFI7El5ojoF1w/qdqVuU+FszTKFrUmcPkvanwW+SoJESFmD9HzVmpn1T171A+jtxo2/+
         1u7pofM9enMXTwrdjGzG3J1b5KH+gsDiw06CVGbyK+OcP9g+po7B6f/WuP7o4ULTtpaW
         Z7xQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797732401; x=1798337201;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3kpopc1dE7rxBTB2/jvk9Zbf5Gdp0Q3GHYyTWtRBJw=;
        b=jfpD4KRy26wsnFgXMQiA64eIGaUBrTAdBzjY9aWSaZJf71JuqmhUX37QSrV9w0UUBE
         +KJgWaso/BHkp+2kJL1vF5x8L/ynjgVBgglJ8SmuR3hlRoZXUkkSqgcPZZURVYgnRjIu
         MGeckPmkhHhKMeaoCUrE5lhYAt/+1LZMO8du3DLTLRnR8rBBfC6Yke7IgBMT0nWUX5s0
         nSbKy3JKKcnwNdV+duvJOGYBtxuIbTuzRaM30LuF1ykHvLpGODDUhl4qk55OOGGh6q7a
         XXLHbtsjK/QcaJOkbEwGgnBSfdsV1UC9T5PZ9KiNaK7tBhH7B2ihO38QmwCvRiqPxfmV
         k69A==
X-Forwarded-Encrypted: i=1; AL+hErHwfG3P7GbZQcBCzTKwzdBxUDYqZsnsmTYNO+XMMeRwzXYjvXOxUFrGCkX5mCkxbxV21IbGf9I=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3l4OXBQhJ0hZBb8jM98YqJlwsCJ6zYpY660TVbpwImdR8z0Lr
	KHgB1wYNbqZ8lBcwuW93hki9PPBm+AV1UruNQHF0A9SMA49U7Wkszm2cPYDz1oahmWrWugtRwQn
	vwf0EuIVMakIm3ZZVqDbNf6S23BGMMYo=
X-Gm-Gg: AZFdTZc7zlQe4oYdny19LMqAwxCL+tQ3r8ND7OoQuwibQmRdLpFsMQFWsGVasrLFP3k
	IRPwR1eGfstrLqXeC3E+kLnqXoKZkIdLyos1/EW9PdsuTRk6pix9Aq4/T/MuOg27ZLKQ2cnRe3D
	B3lY/ieCAu0Xx/cLpgshIiXyMac0kRlD6n3I8LkNLiASSU87/vGA7rO6SAInWrJ0clyYXfW2e6f
	amrXRoR1XFC5T3CgbVZQ6+ksrraAEQljOhUC3YCGD/HCsmx6aL7EAblQCbXCNldn3fuyM6JfdDK
	b+6dZGXkt4VRuVW+B0XmBDx0B56539Sbs2wu7x57tjhn6o30Dyx6Sf3kbrOaSdQLil3ev9hCfxU
	Y7J8dqGcy7rzvzRDWIjLmO2eYcDH1TRKLcgBeFJ40MF6I67cHRzUsg8NL/2U=
X-Received: by 2002:a05:690c:fca:b0:8b4:ddd4:d554 with SMTP id
 00721157ae682-8b8e34252e6mr10010077b3.65.1797732401331; Sat, 19 Dec 2026
 18:06:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219083021.772558-1-l1za0.sec@gmail.com> <20261219210224.29d2b974@robin>
In-Reply-To: <20261219210224.29d2b974@robin>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sun, 20 Dec 2026 10:06:29 +0800
X-Gm-Features: Aa3M54qYTqk3d9WkLQ3qsMaIn4YqgAMH1kOfhL8xDI4HoLS7KM_9Ff82yOc4Q4I
Message-ID: <CAAwbnpfLES-5DEo7=EkyOt9QO0kLy2RY9GwCB__+beTPbRwBGg@mail.gmail.com>
Subject: Re: [PATCH] tracing: reject cross-instance named histograms with variables
To: Steven Rostedt <rostedt@goodmis.org>
Cc: mhiramat@kernel.org, mathieu.desnoyers@efficios.com, sh_def@163.com, 
	linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 20, 2026 at 10:02=E2=80=AFAM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Sat, 19 Dec 2026 16:30:21 +0800
> l1za0.sec@gmail.com wrote:
>
> > From: Haocheng Yu <l1za0.sec@gmail.com>
> >
> > Named histogram data with variables holds a reference to its trace
> > array. Sharing it across instances can make instance removal release
> > the final histogram under trace_types_lock and recursively acquire that
> > lock in trace_array_put(). Reject cross-instance reuse when the shared
> > histogram has variables or variable references.
>
> You can stop fixing named histogram bugs. I'm deprecating it. It's too
> complex and doesn't have any known users.
>
> -- Steve

Understood. Thanks for the clarification.

Best regards,
Haocheng, Yihe
