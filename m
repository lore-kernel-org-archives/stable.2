Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573673;
	b=fgoyxT6tetR4zZqCdx9on0BM6SmscgQXJwzA8m2eLbTN0dKoDeUYWtiM8fQeOyqPjpac
	 5I2lgE/GgXUoWDV0pCRAX/mm3l/pm0cLKzhXHo7b5zipp9L2pHaKlH3Hw1Pp6xtCkAoV3
	 mkx5m643HUBBtc1tmL0OiRlIh30KCPupzFTm1m5YoM9LsUBFnZa4xzM97b/7ty7PzuPB5
	 TfXq4sH+60ItaCAqUUxazp37oFLCM0wTzgyg9rQ5c/Zdo0IGhHFEFyq1BpCynnod0mT1E
	 9EkDvefebotS/wufphNpDDDFUoHlD1/Kd9Gab9OgMiqwxUxlT4lZO6Dgn9bEQS2yzkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
	b=XMYIMfV/FisOkA232FJYounyhTi6HMSEGqLdWtZNR0RI/IZPYHos01G19DquC0JTEK2W
	 TXW2jeI9lFzFc6m+RWNnF4ZjwYptGGnO/6a5SfuJuOl0pq9XXIF6GbjRox16QO7VvdYXh
	 XmcATPdiDoxTaJdGtBsnGfVuXXFO9nRPVNbo3WUnu2NUjx7k6uMT3jdP3vjsv42HusYq8
	 04rUW2wv9gJvEdO3NTYL5At5IDGqKyItPGfrohfI0uhzGqDrvLIsjuiSo8It2GmqdpR1G
	 JnEVFmNqWZQYg9TEq9TU+gyJKYT7fv0KHuXbYQr34sVnf/L2OUmEBL+L+MOM6DXLZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andrii.net;
	spf=pass smtp.mailfrom=andrii.net;
	dkim=pass header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SHRmVzAU;
	arc=none smtp.remote-ip=209.85.128.227
Received: from mail-yw1-f227.google.com (mail-yw1-f227.google.com [209.85.128.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BA77606A32D
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 06:01:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BA77606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=andrii.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andrii.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andrii.net header.i=@andrii.net header.a=rsa-sha256 header.s=gmail-2025 header.b=SHRmVzAU
Received: by mail-yw1-f227.google.com with SMTP id 00721157ae682-8b4e2fcc300so13463427b3.2
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 22:01:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=andrii.net; s=gmail-2025; t=1797573672; x=1798178472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=SHRmVzAU6g1nr8S0iHV3fiC5LlBIZoorBYNcyCEEaRxcclHsQhQoo03S9C47fLk+H6
         V6g1/SmfjrhDAqJbtDzotnltj8NINzrFpera4mf2p9q3ya9yaKJBAI2xpA9a0D6P1eJR
         zZ1hX5wHZZRXyXVwfkmrcrGwxVOBEaB1+KSrJgaGt1Okb0aT4/LuJiQ3bCuQHpXHjLUm
         vdoQECpf8yD11tsezO55eL1WCs2q9dZ9qJhYCZDVSKF+xH50ZwLTNY3RcFFxvSA+BPS6
         53n+6QS2UWidxur7+MENYrxQ+9laB8R7n1+3WWkZdj1nSMssSyrVT8Qbhq/f6kkTnffG
         YtDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573672; x=1798178472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pjPYzls5fkZ5xoUihkzOfg29miyhppxIetw6Td4Z46o=;
        b=wmj7A/qCTiRu232QzZP+uSwoKttWETSUiCK1T843dVrOyHVe1ELXjz0fJlGCAF8YUi
         VXuGKf/H6ywJYHOfbSRTe/dozZFNPFG1Y1S5sA0f2AzAlhID9dnCPf/7AgC8L6GCTlBG
         reFHyHPXycQCEnJQJ0DiF9Ia8GMY2nUHygyfbuUD0Eh9JHJteqvDQGqzoX2zasy+kxuh
         +Ny4ig1aepQQ6Go1kJbzU0yQPwhYwGYl2OkOUrVrOdZGR6u2CSnS9obU59ewoaPaNgNY
         SjzbnotE5HO6n4qZ2HaEgQnF0kJIpQc2kKEMp8kkeYaa4tsc/UfRqSoqLqqs0rIzBA1h
         RUuw==
X-Forwarded-Encrypted: i=1; AL+hErF06WnwuDUXp/ussR/HaIQdOGOx/holcMuEJxICktPKfCS7PKnvcfZv8trzeRpsYxR9t8M+kpg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/avpD3lPn3Jnm1jPb9P8aixqF4vE/J4zJFRLN3lESd8sOx9vf
	kk8K5J4YlXTxMXXwj1SGk1+p1LzXmQBkatXI38yCoeAZaJIkN3jiyLPv/vGlRIVDPVcqsil7BWE
	ZOwvZVAhH7YoKfBgkouXpHVvCTSQ3OXzLIQncMIO41VEf4Xfd7W7a
X-Gm-Gg: AZFdTZf4FZelr0pRBRy7o5u/IpXEvRsF5fGn2U5yxS7apHUy0Mr6FS82+D5xUWyFo8v
	1PpBIzDFcytsCchpwTGkKtWGInVXhSxszG1+upu1s/fBwcfV+O1oDSs55j7HoGjwkKyR2x3Vb89
	26pntVgQxpE4v5lr+wu2L9OkjRXFbl80dIQeXcD2sdL/C7vND+vS8wieKPAI8VD6begKNoGzz20
	pt2r1r2MbWGsddWXweKVq61W+L2bzpK1sN76Gp2iCKHB6TvduVyZW04qrjNXxGEFNEz0WDRwaZr
	oCzprIh4brxCQu4kjbb7DnBH81J1Y2bobPKcZBYXL4+Z1uVz3HwhbZAEAF7u0JPQxJd/6eRl8FX
	9rR8W8OF5M2CRS4VBfv3PanWKBA1fUtDBV0JdeA==
X-Received: by 2002:a05:690c:e185:20b0:8b4:cd96:e2c7 with SMTP id 00721157ae682-8b7d88d663dmr11510897b3.2.1797573671908;
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
Received: from andrii.ai (mac.hestia.andrii.net. [2602:f337:ed:4865:7374:6961:204d:6163])
        by smtp-relay.gmail.com with ESMTPS id 00721157ae682-8b7a8483b4bsm2629557b3.49.2026.12.17.22.01.10
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 22:01:11 -0800 (PST)
X-Relaying-Domain: andrii.net
From: Andrii Tereshchenko <opensource@andrii.net>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH ipsec] xfrm: iptfs: report too-big packets after releasing x->lock
Date: Thu, 17 Dec 2026 22:01:10 -0800
Message-ID: <fb0cb758-69da-4e68-a564-ca6226867dc3@mid.andrii.net>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ayOaXW4_OfsdesUh@gauss4>
References: <4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net> <ayOaXW4_OfsdesUh@gauss4>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Steffen Klassert wrote:
> This one does not apply to the ipsec tree, see:
>
> https://patchwork.kernel.org/project/ipsec/patch/4eee16d5-40d6-4808-98f4-3e011e7a4c3f@mid.andrii.net/

Sorry about that. It was made on the tree before "xfrm: iptfs: report
the too big error to the frame's own socket" went in. That commit
drops the sk argument of iptfs_is_too_big(), which my hunks still had.

v2 is rebased onto ipsec master, with no other change:
https://lore.kernel.org/netdev/730af152-1c74-4eea-a3bb-110b3260f681@mid.andrii.net/

Andrii Tereshchenko
