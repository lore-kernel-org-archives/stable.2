Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676312;
	b=bnKif7M9EE2bHA/dkrtXn3wLyDhClSDMF0qF07whvsOZJVA/9ZLxneZN90O0nX/dHa0O
	 oJ8rw9TGD2ExZ+K6vbZn1vLs4Klm1cgn1vdTu5zI+wQiXwmIV/wRT5C+h6n1Mlt2/sumy
	 N1M1YMBZ7h7ixUv1o0mT6k4lbrjg4oyKZs37T0r/DD6AZcDxwRm48xYjzw6waqmN5Rx2e
	 bVUg7YhEE/eysdMX3YhgGGN8Zlk+JavtPvxIaVQvhpUyY2OCgAWYRwghmW/Sqmz6GksPw
	 k72U+I81KToOlT/suCIlbHfLNzCy99bOvRWtSsxdZj6unp5YnF+hjKqfTvw6FMhDveg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676312;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6cAnYN4GvJ3RhsFj3AgTOWMqg3wfNyfEekjoSmeQV4Q=;
	b=q+Eep7piYHecCePyMQrkarPvMdBak7wSQ4o+BiplsHUpE+6njNhza6YcsK8SyRTz9py4
	 R5FW09NZLmtz2x40U9kHA0JOAR/mI+4VkZTzOvhvLEM4DWFlC9EOUS0y1+Qy7J+VD4KcD
	 OiKVG6pqO+mjhkJA1yINgWTqBZl0JtzWEs0hAZI3qERKNU0wso8rm4yxi0JI/CblquVzt
	 vVmsoW4wNzQyrEJtoSmDZQsPJuuZKhKjvneCgwpK8fGNoDGkYOl4E3zzTSaC7wtB2zw50
	 GPAz6FnpewbEDWzPTQQWw9MV57DDQA/d6hrEtIS03LsygnWDTEcqRA4Do8C4K/LW8dQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mJtFaN/l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 381D8606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mJtFaN/l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E481F000DD
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676311;
	bh=6cAnYN4GvJ3RhsFj3AgTOWMqg3wfNyfEekjoSmeQV4Q=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mJtFaN/lUthd/8+5auSFvJryfdc7ZSWcM8hgDArnEQa+gYmaNJSSFNXhWeLsedKhv
	 1xO2jn4VlSXLpbxzfqNrI/uFQhoA75JoqfZfUX2gS5/zMkPXeuqVJJaZ0qdQ4JuI7n
	 o2xnT8wKUHyMBJEs2CThCH0DE8eK3dr8QPEMIzuym+AvU9AMNVEwu++DtSNUaGCU6X
	 KODKR4ne9/NtsiIy/KCQNL4+nRKsLERXykbD8Zw1+Qu7qhYnz8xjkNfmHLLWnCr1cH
	 PsvkXMa06BUo0clXbVNM6x165ZGBrPIsYYvFH0HYwR1z7Xf3NJyCUtoiz464uMYdPi
	 Zj9y2rjpKWtaw==
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5552e47aa3so1015957966b.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:18:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3kyA7Iv5o/IW+JEmjIntleVb2iPjM8DVFt1BsaqDiG1mpD/q2LTkA/smzIR822jSVhZWnRU0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuCwCgan9WGXcgLYtFJT0cQg9VIjT6N8lq9mIhMx+Hc0E2JayL
	SA6ZjNn/8DRzCLL57xKzHSTcDz+MiInWYW4t2YXqpsLyE3jdPmixeyeHYDGBwm5s9vXEuurmr56
	nioHCCO2cK3zwUvupPZIF7hbslOSDzoQ=
X-Received: by 2002:a17:907:60ce:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c59ea5fd53bmr1356088566b.1.1798676310545; Wed, 30 Dec 2026
 16:18:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230162517.777920-1-icb@fastmail.org>
In-Reply-To: <20261230162517.777920-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:18:17 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8otTgX4fE=Pfz_gBcN8GU_oJzkuZvPT6t7NwLN0esk+Q@mail.gmail.com>
X-Gm-Features: Aa3M54qElsI6zrQOMiadm2rGZOKZnJzbsoN_OYezuWkAFbG3YG66oYmnIq9j5NQ
Message-ID: <CAKYAXd8otTgX4fE=Pfz_gBcN8GU_oJzkuZvPT6t7NwLN0esk+Q@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not open a directory with O_PATH if the client
 can write
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 1:25=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> smb2_create_open_flags() uses O_PATH if the client only asks for
> FILE_READ_ATTRIBUTES. For a directory, the function first removes the
> write rights from the request. A client that asks for FILE_WRITE_DATA and
> FILE_READ_ATTRIBUTES then gets an O_PATH file, too. Such a file cannot be
> synced, and SMB2_FLUSH on the directory or on one of its named streams
> fails.
>
> Check for this before the write rights are removed. The directory is then
> opened with O_RDONLY. That lets no one in who was refused before, because
> smb2_open() already checks for read permission in this case.
>
> Fixes: e2e33caa5dc2 ("ksmbd: discard write access to the directory open")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
