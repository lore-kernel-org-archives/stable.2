Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874502;
	b=da0Eya4gqMGAAqgBmKqtmfzwjOix8hzuvzbTJtqWU0xjLrqHsNq4FO3D4eE1+j7HhopR
	 kdvTVVRdp4oEuapWCeHN7Z9MyloJN1HcN9VBufbUFEbkKu/+UfG3AMCILyAeS6BlX5ZQC
	 OKECRdE6uuGxKGQdUdVps0jYwOW2zCoLcnYaHc+GqGzDbIC6CeWTJJ+NanxVOavsp2k3V
	 w6IsfmuIMo4d9AulK+ADFFTUVCjqWgJbjHSE8ssQN8E4SjVqpK1+fipKRce/VSrSxNUq6
	 1WcY2TvH8sWmBleICjCVn87tFwLhb3L5RK1dRQWe8ff6WKdMq+M/q+Vj5fdWMouUjlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9Gs5tghPuzPuvOZZeoQ3QsuMpoc9N3ZdBC8lZsFjCjo=;
	b=qTO1iljnV5g2TObxryWnYmbLlcveLPkyPqjPy8+cx5y9inPAC4dQxflO8pYhHlqJL3Ak
	 jJWu8jlEALbHnGkCTc8d4J77S9HU/CJ2oLpq1jE5ropH7irIJZo8uXBdWioGnpwh0/WbU
	 M3eTgZWu2DYs1xd8DQ3Vjn0EzvvVVVQuFEkA1QqKWu3CNp2sHARgnpqua0ALLS35Xr4rp
	 1EhMizQ5B7eFUjcY+wz3lJcH7jdAt/GANs/UC9oRLRuSflDFf/fAOuz7s8xMTGVpKIICl
	 6LpkvDex2ilELA7w+rKd1F22KfMlE4qN18FVzx89dHLR7LlqOd0CrnwxDC4FQxnOc/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7LiMjw5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9003B60AA829
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 17:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9003B60AA829
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7LiMjw5
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c39b7b65c3so131287e87.3
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 09:35:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797874501; cv=none;
        d=google.com; s=arc-20260327;
        b=BHQxiuDa02HgwPOm6dA28yV2DVWAus1Cw6isMvnfheAbNnpWxBnr/FpSgSNI01X/46
         G6dASkzCAPOsu1TMkA9ztUA5GMKJh/MHAC5M3nKqpeIXd/BqOEpOZU93s8eJ+3dONHIQ
         pe2AL8zd+tIM13MXXzQmdhtqKnDspeGSaMynZ5LzJLykmP9+UH+ZqkYGMhMo5cpoEtY5
         qsIAkAu4bCe7V41m7CQyRZVt4r7dCt5guZOwa7iYD3+ZnHSEFNtX2vX8anJbx3YiVK+0
         svN5xXltuG1avtUzMLNo9w4U2/eO9cRwkPqXO0HZHSN/2QproeNs1WWVCCALrLZmjilP
         TqAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9Gs5tghPuzPuvOZZeoQ3QsuMpoc9N3ZdBC8lZsFjCjo=;
        fh=LJwZOVvAHr2ZHG0KLdouUrIits+ykhmf6zvz55978EA=;
        b=kTyNdjsIefQypxXxBRr0a8nTHansQann3kID9Jo9Dt68JxHPJaR4RCe/oXvUdTphLU
         kkiTZZAH/NA9tP38aTqo9EcbpH/OHkZ8+WK1l1pT6XgupxU67s45ZvHlzlWyGXsc8jL/
         swHOIVMaLOedSjG1FdkJqgAy99oP7wn9aTINLfILALf9yPdDNmb45GNaiL6JoOpgzx0/
         ajOvxTFlV4+PZkOWVcCjbSuBsUs5k5jEjkVnIs0As9x9LWdZt2ZIvvNGIv1q3r3nsWvS
         8vf3PlcwxBZCWKJM7bkUEiSJqL4UcZzuNHz4KHpdQbARNfeyatr4s/6oQsCnx1Y2NdEl
         HrHQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797874501; x=1798479301; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Gs5tghPuzPuvOZZeoQ3QsuMpoc9N3ZdBC8lZsFjCjo=;
        b=B7LiMjw5jyayfxBLLv0oVZODHmMx/CfbRgRUYfQCL08cLs/wTkv4apfqIjCqFaUKp5
         aLHiRXlV5oF3rFr0hdvQCB5IzH0hwF8ozdXEvjrq84CAVfs8f0c21ClHOfnxxMlp+4xd
         SsnXxfJhtK0huXgxQkzCWRBiQYn1H94Pn1KjZG/iUo5qYvt+qZoAmnHE5d6h5yCDUhMO
         BGqbPlyJETzSFOYs7VerSxTjyxrH+R47tvy6P2Q/8L5dpLdO0qF2iCs+svei4l4BBgoY
         jCxV1DNTaiu0kC8yzwSkf9ijPauz4oa6Z7LVI9nlcmaX3sz2+QmzQd0T1B4khgd0BXti
         Ovsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797874501; x=1798479301;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Gs5tghPuzPuvOZZeoQ3QsuMpoc9N3ZdBC8lZsFjCjo=;
        b=yRDeWHKi6iJxkmm3wDyyB8FQboOtQAIftKvAT1kVvRsAUwUggaMWld4WVxpZ4jxhlm
         PnF6+H68O6Md5eh+cO4hhSxFNQ5bag3Ll95PvPW0VjI9mssQMyjzMe40ewpVnN6hgZhm
         AafaVwWHvgZ64AIpPHunZ5SNWOvcj4Dkl8eHK7WmBPRzJYnqT3aRPAN+NSqo4uaGNXUj
         ZYpu2xNlZaNT3x9BpZJaXXFSrd7Ieah06+XfMeAAzlRgoHGbaN88B3qQmAeHW4WqMzyJ
         qn7Zvhe8qziK5Tg+GUJfTU/iKh5J8J2Yh0Qi3VX2Cz/KGhrOdUDxPqjAUu+bqzeS+ARS
         uwXg==
X-Gm-Message-State: AB4q+uEa7+Q+2eBkw0ulDN2Uzf1NrYLHldP6041Khh7SzvKpM2IxfFRj
	YvpYiI5B9WkJ7a+zfLc1OhQBRAjLxxDRRodkPcyO1iH7TupfWVIZTR+FwzhEt6Bkjagsz4KWTGj
	HeB5io1bNgtJcdQIt517b+o0IJ2L9P6ksVw==
X-Gm-Gg: AZFdTZd6uaTh6mKvMvOOxwuS5ZkcKcWtDJkcXtnBCpPJ2CjgyxLqs7oaGP4FjsVkYTW
	YQFYab04Skvid8jpPI51L36EIhdX397+ko6kLqEhbRjiYgETVc7I11gvKamhMZw48W8yQi4j8X+
	Q1Pni1BJjSWiLDTKw6vSqoGrUcz0sniAk12a5QVRePGpYPW7e5hy4T/dwh8RsfH5wlgSV0OHlAs
	ZskMMoDX31Yd62jjc7cxQwqxXvgFJBLkKPausPHm1sebp3SJ315FtND4CIo2LAq99AnRn2M5YWl
	+zM2tZLUTu07ving1lL+kS4FJ7ApxretOEYbeDzOGWwiAaUzs3FsJWpEjgCeVKNG2xxYIxDjf0S
	irH3H2+gx3jnl7bBqTguHIM4hybMEBL1Odc/nPQNHJwl8msdKYin2TUOIS27gRMVJfcklaqtSn8
	sXrlyxZaGGsfbUXbheyJs7VZF4RtfkzBjSPXcDMtk781QuQz/cqJS4V1Q/ob88IBQ7puqtPwF44
	vif4MeBW7CCs1hzcVVcwuCOvZVKfZVGh3/hSMcGHewm+fb9LuXWkxw6qP2uk/9REUI42GrOInDo
	7UTRP/Qthvk9X0PX6RoglPwKHL7pF0Lypeoanm0=
X-Received: by 2002:ac2:4e12:0:b0:5c5:671f:53eb with SMTP id
 2adb3069b0e04-5c5807371a8mr1894438e87.0.1797874500321; Mon, 21 Dec 2026
 09:35:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221023304.1543684-1-sashal@kernel.org>
In-Reply-To: <20261221023304.1543684-1-sashal@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Mon, 21 Dec 2026 18:34:48 +0100
X-Gm-Features: Aa3M54rY-Vmm9DD-iKhXVnpoq77J2pCAf3NjZ6zl7XoqpFBCRVYAoJkwaIAP0p8
Message-ID: <CANiq72=D=bDhRUd7ua=t=jMjedTnE++ogKLuzLbOaYXXrwvesA@mail.gmail.com>
Subject: Re: Patch "rust: introduce `.clippy.toml`" has been added to the
 6.1-stable tree
To: stable@vger.kernel.org
Cc: stable-commits@vger.kernel.org, ojeda@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 3:33=E2=80=AFAM Sasha Levin <sashal@kernel.org> wro=
te:
>
>     Stable-dep-of: 0af5ee5b900d ("kbuild: inhibit all Python bytecode wri=
ting")

I was surprised at this since they are unrelated -- it seems it was
only added to avoid the conflict in the context, right?

I guess it is fine since the config file added is essentially empty
and `CLIPPY=3D1` is not meant for production anyway.

Cheers,
Miguel
