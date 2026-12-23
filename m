Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798064409;
	b=Vryf2rraj6MttlYDvvmxPj9XqYZtBt4lXTCp+AEqtNXeesQQra52sFt4WQFjJFEezDaf
	 aAqQadQ+2/o29s4GV+r1vCYiIvNnJ2L3WCcPPhCJ6yZc+YdGcmg/MKsuog17tNHuvzNOv
	 9BjSnQN3TMXCLVR4aBD1Tt+YGzGjg3fxPy0isCRz250eGGw4wTas4UlHgNaEQhxoS0RVu
	 KOK8YyPA1GQkMkhcVBcNXUzFpEIo79xvwI22Ws7H+3BFS9iPlb8kmbDEsC2qff+VNYkrQ
	 dJ7bqD48AkSItLyQWnu5CrA1Si1xSyU7g2b7Ad4rh2aWTswifqTNl1I5gNnoKz3tSfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
	b=x+MSVUSDhQZsuzwc/Mu5hVXwq2kudE+JNP74rc8xvvhuCROibI9DdZQtfPxKW/dRQ2qZ
	 nPJkjDX+xCqn7EuNDp1cfrTHiKVR/+zZDdhQQLJlWNDt8EFnWtdHzntnYET8J+emOSN/h
	 ph0MiN28zzstVhIxyEpL+vDgO3PuSBjHgQZLuGn4icO9N90erK2K3iL8/VyPBWzfYqB7X
	 pd2YgiYPwJpbHsBT51XZwPBc4ICgvKKRMX9TCSFTd5w4mym2Ut93Z0WETYkK6v8lChb7l
	 TiY3C6RtvP3tIuswZ7dYvVUg8BFVWyEyP9SZkCDV1YVdT+/2S8R4tNjzY0BJOPhaF0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36145606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 22:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36145606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N38ceDbW
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b78c0fffso1353443a91.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:20:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798064408; cv=none;
        d=google.com; s=arc-20260327;
        b=mZXYaMSaxLaam3M32s0qHg3FtR8nw1AEieSDqTKV7ZeKDwDGutz3vJtR5YeShLveJz
         AZ8DsQKZIUH2lCbWWjlNmwnFSIihwYFc3qT4Yc5RTXFng2SujfLLP1nUJKkbJBQfKB/y
         +DTRU9+ZwHCqh3dRN39Zthu9dc2At9mVOfiuxxEBgc0XkKmcCrBNSDQERqnD/QBGXcQ4
         SV+Evvw1bCtE8PrXd0NoR+CKek6O4FcFmcdsO5lIFmUv4uicT3cseKIMYplCvT3KgMEI
         zUBTRCKxIazKZsH/xXvxitPjtCHI4CPxA2l6u6ioQdmL+8i6oxwKlWDrjKzVunsSS7VD
         pYfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        fh=YRrixIWHN8Q5WUAvZZAxh2afLgCg59h9VjRti1t/qXw=;
        b=DJYp/1xQPghaCIuGJgokH1+WUph24S4rCyp/JE1aKB96Ch5jD7Mfug79eymyp5sKGx
         8sY5oSJCR1wuBX5QapSDrKwytmi6aiocK08utzOivI1i0Gdm7HOhJqjGSPSDwetx7GrN
         5fdbXAraK3HcUmOGg504RiS1T6vT62HvYJrplvIOWlhpetD5csy1zz/JfsdszcRcwFJb
         xY5qo1l8wXWfVLnIfx1kZGH2/ATylDX9/kypoF4mhQCc/WRl7lrZ4Dwt7EY6VnX3WAey
         UuWaMj+szIKwSrnbVum7OTKqlrcEZHcWId+TUqE55hTe8YuAXpTD+k9zoZRpdQFpVN43
         DW5Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798064408; x=1798669208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=N38ceDbWJbRn7PCJMD9d9VP0/oY7TDg8TcBvzVmqqA97lYqPDHMjNp2anjnQWwUak8
         K9No8PNLl1dqD/fSnz7FT6KG6YAXBU3U28ObvTcNU74ml0cZxvJ5wvZtwG35A4jQLBHY
         4zabhPijfFkOzA5hAQPYnF4YQrH/4C3UFnlYAvasSLf8H4HbShlZAjuYPfLx8ywqcULQ
         1jwURLmkovFOx79t72gXJw6mxR2yGn4/hlCeIklOMQv2K2pifiPtqOsGOQkHrN3IbV6S
         3YAJXzzzpMdJ215HGzFHZqNkap6IyCeed81yKdlNTYhIC7xJR+NFfBZtz+nLhUk7TKsF
         rooQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798064408; x=1798669208;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I/8zIaAjBx724lMB9HpG6Dv2jDvMY2aRgs3GOpTGet8=;
        b=qO4w273MZCuY3Huy5WZ5hpq3NQD+GfB31Tu9t+i8ddE5/v9mEFALX/MI7ai+QOvywv
         brRBRfbTjWoyYm03zjTUrxL2la5iegcPq17qg9ll8HQfimjJz7J65v4PHb9mBrYN1PFt
         newABeCdTlppZ09Yp9Nt9lzMn3COlb7zz8aK4bmGqurWNbcRbylT/xrP1MXYT2tzVquq
         T5CHBMsr5RjC4W+WjP4siR7uDh6rAPAVzVC0AV+bz4OHqMxadBc79m/m7tE8j9hW7wn3
         ENukUYBFGHQKDG7t7ergMi1IYqw5AcijAP9SOjFzWbN1O2AENNz59DxNmQt4LL5ImY7y
         9DdQ==
X-Forwarded-Encrypted: i=1; AL+hErEFqSL7KC1kg/ZkpNJemdRDKS5X9+hY80xWeXsMb3AyjKIzVepNcl7VTOxSOgpApBTYKKh9tJQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFN4LAmxRtkETd16GycYNC/jSEKrXzWF7fhQwEKfQhe3kDHDVDw
	TX1wU/rh6O2zUHw/BfbI/aGFbnrGyQhW+KiHWhRZIH74jAOA//KGu0a2Y8o2fDekz6bJwGjs1Zp
	LylzVBcognzvszom/7cc8UeiVLYt2rxQ=
X-Gm-Gg: AZFdTZdDPYM2ylVdLi80f6ckp8ODjK1nY47Us7vWu4FEXTDXInWtem2pxeqmfJ2kjuq
	dvjfTc54MVBTEKFk+G+Y5mlpC/u00MoTHtnjTqO4HtLRjRhEJgETm1EjEopGM+lZlKcIxMeRZU1
	MnZGYCR1Tpl4Cnqmw5Cjd6wC4I4HvLIph+PrCFHHYe3v8Ucsd/H5vG/2bRU1HZT+YBe8gbU2lkR
	tO6GHKCrTuo5f0oZullbEYwkOoiZi8gPu7yXxtgBuntUbI/bNi6LwMi6WkYNGpdGO6ipkQP9kJD
	hCUhK+qFOnHgIXP9q/JAfqT/bNSrC1MAeNk40NETYLD6T/ZaTkh2RqV08XNg4OGk6YIbt8WnjBz
	pAhZPDij0RSk87eJoVg+ZbZ9IhMRlPBXdvSyTmPFz+xXdR6TDBcpSsSWdVobzJAiwzn/2Hq5xNv
	RrkI7/jaVpg1yA2lww9kK6a3mB/DsCFGHVyuAAJL0=
X-Received: by 2002:a17:90b:5291:b0:3bb:f411:b285 with SMTP id
 98e67ed59e1d1-3bbf411b4f5mr2496825a91.39.1798064408529; Wed, 23 Dec 2026
 14:20:08 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261222145312.54636-1-soovwv@gmail.com> <f86abe388df8b1c260e6c9b21f120416bd1735e0.camel@amutable.com>
 <CAHt6fQNAdLg1vewGw5oZ3n1EpS6ZYKN_L5=bFnZ_-J=hdDKxZQ@mail.gmail.com> <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
In-Reply-To: <cec8279c7ee66173494dbac3829a4ec7c0fe9d1f.camel@amutable.com>
From: soovwv <soovwv@gmail.com>
Date: Thu, 24 Dec 2026 07:19:57 +0900
X-Gm-Features: Aa3M54rbQ65yljqkIL0M4IIeZ8Nniln5bydDYEeqergFKqiSUphNatOknHpxhqc
Message-ID: <CAHt6fQPnhb989_LW1hRmrfQ3YxSxBivRS633m6wmqOaE_D9uNg@mail.gmail.com>
Subject: Re: [PATCH] nsproxy: restrict setns() via pidfd to the caller's pid namespace
To: Alexander Mikhalitsyn <alex@amutable.com>, bradley.morgan@linux.dev
Cc: Christian Brauner <brauner@kernel.org>, Pavel Tikhomirov <ptikhomirov@virtuozzo.com>, 
	Alexander Mikhalitsyn <alexander@mihalicyn.com>, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the explanation and the link.

I sent the patch because the namespace ioctls and pidfd_getfd() return
-EREMOTE when the target is not visible in the caller's pid namespace
(ee8323fdc827 and 0a5864ad213c), and setns() does not. After reading
your comments and Bradley's, I do not see a concrete security argument
for restricting setns() at this point. I also understand the concern
about breaking existing users, so I will drop the patch.

Bradley, thank you for the review as well. I will sign off with my real
name from now on.

Happy holidays!

Best regards,
GeunSoo Son
