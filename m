Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308179;
	b=DJyfwwYVO2Vkgmw84Qa1r21Gzdw0216bBGlTtRSBJLOU+M9Jo/vxqRar5Icfa0PvYbOm
	 iVXK6ifu2b4+doDJLZ+ZE8F+CYxj2DGpw78d3TbCkZIPEUlhZFeYsr5VgiUFQsGzC+KAs
	 O+bVneaeF7J10NOVcZeyWcEqJP0CIhy8gpc75CMx5vcA24lLWne+ph45EjCfSC3q8lcQ0
	 rFV/Y5Jlrh3mIdHKgHKq7wsRA1qA5FZzMEN/p+BMoD5KLTfiEwqWbZ0DODP3FpWnCT+Ij
	 D3+MtYjPKIMZq+QkbeD5zFotkk4o6OqHQNL9LSnOIKtglbAE61n6VNDUegGQ7P4WFxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308179;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K3EtgI/cpHha1lFDJVkM8/Ye1EWxmw309IJRLgweIG8=;
	b=PZ+rIuqxYwfq0b3VDxZTOyVIdnPVJNiFlwE3TcP3sEwHLiU3it/ahSJ3RBeigSRXIbz2
	 mpg6YwOXajkPHBff/h8Zb+1B6HGGl2qt4tHrE0AJBPoS0sipjUq5U7BSoZrWWekPRr6ct
	 U1l3O40gAYOiS+8fWiujxsHehB8T0FKMdhGJ1B8v+N1LQNjigI4+EIWxnPR+sLBv05tS7
	 7jX5GP63uIlYHZE80QwtS6FTV8T//LgjRwWnurxuFdV9daGA19ameetecTqtfTKfNqqaK
	 94qXcLtwRqtOX0l3GZ/CcXInBTURyQ8xDob6J1WO8wr3Le8IgQlHAFy5N8iMDh6so/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe6gJy3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ECDC606A330
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fe6gJy3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13C961F00899
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308179;
	bh=K3EtgI/cpHha1lFDJVkM8/Ye1EWxmw309IJRLgweIG8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fe6gJy3zTAvUSS+FBB9szL5rsG+3ax82xSyKbTQXcXnflEb8Lf9ThOfK77LHcoUMh
	 YWVu9OCswHC6AjNvwVjnrCoHtk1A2g+/li66LuXwc9O1Vb3pohKHYQUsZmTGdZO1cg
	 VfLXb1J0on8msOjRXHboW58DoR9jEBFaigX+78kGoJtqI7DgqRST9O65ACURRdZe+r
	 ntxhn+UpC8IHPACemEdp1ZBvad/neSemu+dXLbiekDRTCswotYrRuFqEqaieqB2YHy
	 2VeMZVfdGLda2c69I4jWkiJbs+6H1Lix2AHBc7wZG5gR1ZpgagN9e0+5gnGMVsr0hV
	 8MRmULip92EsQ==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae417eb235so124024761fa.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:29:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGJ64x5+pf9U1xOjWvBOf8aBm1g0dTikqPXEQpBqVEhDOOxmOVLoMMta25mgrsGGMySsL8abbs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/UEA+/Ei0aEMlVVjLDERHFdUaIRoi69/FpUoJVutDI7Z+kH+tE
	BGGv56HgTZ6M72MmIQ4N86DB/y71zS63PC8kbuH3Uvm2UNcjX3TX60OGz5q4Us0DAriGRUxJx0X
	fylhESfWjPQ7SwVAjtuM1fUlNr2DXRDM=
X-Received: by 2002:a05:6512:3043:b0:5c1:ac74:db7a with SMTP id
 2adb3069b0e04-5c1bc67f0edmr12429255e87.4.1796308177571; Thu, 03 Dec 2026
 06:29:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org> <axArDhcm7k4WfU7x@zed>
In-Reply-To: <axArDhcm7k4WfU7x@zed>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:29:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+TNM6Bm4LHvydkqvZvL=4CU1O3bSqEpWOX3eojm=htg@mail.gmail.com>
X-Gm-Features: Aa3M54q1CeiY9EJYCmvs7AvQnzGIUOyd8JUXsyZgtIzC9VCborEyzDsI1uZEwgM
Message-ID: <CAD++jLn+TNM6Bm4LHvydkqvZvL=4CU1O3bSqEpWOX3eojm=htg@mail.gmail.com>
Subject: Re: [PATCH v4] media: mali-c55: Keep IRQ requested during suspend
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Li Youhong <dayou5941@163.com>, Daniel Scally <dan.scally@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 3:31=E2=80=AFPM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:

> Ack, I feel this version is easier to grasp, thanks!
>
> Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

Thanks!

> I already sent the PR for v7.5 but maybe there still is a little time
> to sneak this one in ?

Maybe Mauro can apply it directly?

Yours,
Linus Walleij
