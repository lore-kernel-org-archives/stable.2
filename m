Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938085;
	b=weVmrCDuDqa/Ekvatnk0UHVIBeEcnSB3ym02PV1tlTbcv9pgxL4HWhVHjQ8S4OgSIEtl
	 Dq91pqAVbe/gkoHYg4Oj4siN+chCFnOdinTk5GoA6mtkMG7tEltabhZOY7Cg7nzb19TQa
	 gp6iMNreDqVcAoTR58CCZlr8IegOBYUFyOkTU1kJN4+41xhjJB2zpUJ457hGKHOMpXyYu
	 y0m5n8vGpFM/X+zGFl4INbVOACxzh6Py4wZXWZCpIu2eA0u9wQXBbqV+/XjqlOLVrXsWM
	 ozgksK3HGxCZFoYOficOzFsqonuI6S4ixRqj25HnozjwH99VbaST5oq2Wg0CKGIMzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938085;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rH+zNz0oWGptKIt6+rcPngAKT6WuTIacrpqzLb52MX0=;
	b=rmEDXqlEP/tu4Yl8JeNUsEBPl31Agn8hoETwUw6sZqReiMRfS74/6TEJkZP8IQC5MC7l
	 fTeDPvlF+2IllNsBbbt72oKQ1ZyJEGHTj78VDMKMAyhXx6/rgWhcqiNAUS39tYpW3y6kO
	 aD0/XNi0cL9eekqegfWSTEMN1kc9sWBw8JZgMkH0XNH0k6i/9TvzcGDY4yJ/v1IDl30x2
	 BeiSomj5qUVsn8iEKQn3OP0y9QkboV/7+Dh1/hp2wL08MMFv5KnBF4ETP5T0WpvATUHg6
	 T/DHQ3ZNJkCUZXtkiKUR3l4RRFaZ9Q+p7m/qFr+uBDPiF8bW/pRrk2H/hr42RR9a7ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3RvJFLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58EA9606A31D
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:28:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3RvJFLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5E001F00936
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 21:28:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796938084;
	bh=rH+zNz0oWGptKIt6+rcPngAKT6WuTIacrpqzLb52MX0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=K3RvJFLbB5/BYMhh9yidfLDL/4kcx+oJyD7GRlwMRlyHaQlh5ArFuV2yGywRxtNmh
	 5B5bSlbxGesU/p+Za1hkQmE/0Yxku4Ek7Zd8d1lR0UZhg9a7aGIKuDyTg3ghdk/KLa
	 gSDvj2sORncEVBRR+jcjx0TtNzZYNXhMaVWd9yvCbi3Fwx/bir1GUX0ps02udh9Lj5
	 vyQgBFfsESGpZTIC1aSIXqRaRUytro0Icxbsma018rYwWXVsP+cDGLXjbJQwX036X6
	 1jaFi4VtDpVhxnAmD9UXFY2zDm06hJqNUNubXhI81Ck1/HbjjMRKdL8YxofoT0uHwR
	 AWEFo19uqnMlg==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso2608191fa.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 13:28:04 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFedaVSBv+MKzBa5j3MN0kbXqUPabPGIso2Qc98z+GqvIYj/d2zGTU/8W3ru44mTs3mBTllsiU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfSPejM/q653330Cq+CDfdNn0R7q3HRgiJrHxG5cdXaliMkWLP
	8F2tt8fijPadY6Q409LUdCIZ8cM3c/SujYQQ86g3NqCOfUsgOAP1Rf0ZY5yCBxy4Sqstmsab2xj
	5+otHShkwLpFTK61lGgraTIIhAR1P0e4=
X-Received: by 2002:ac2:4c4e:0:b0:5bf:b5a1:3c09 with SMTP id
 2adb3069b0e04-5c505500999mr102822e87.31.1796938083709; Thu, 10 Dec 2026
 13:28:03 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208143729.732005-1-lee@kernel.org> <20261208143729.732005-9-lee@kernel.org>
In-Reply-To: <20261208143729.732005-9-lee@kernel.org>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 22:27:51 +0100
X-Gmail-Original-Message-ID: <CAD++jLkob-mKXivB5n35QueCFVaFg3dZ2kSAyLkq2CrO4FN6Pg@mail.gmail.com>
X-Gm-Features: Aa3M54oW7qccA1n2nefD5bgJZpyXsLIvc04hwzAecHSFVTGmBsyuYKXQoWjsQHI
Message-ID: <CAD++jLkob-mKXivB5n35QueCFVaFg3dZ2kSAyLkq2CrO4FN6Pg@mail.gmail.com>
Subject: Re: [PATCH v2 8/9] gpio: mpsse: Allocate DMA-safe buffer in mpsse_write()
To: Lee Jones <lee@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>, Mary Strodl <mstrodl@csh.rit.edu>, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 3:38=E2=80=AFPM Lee Jones <lee@kernel.org> wrote:

> gpio_mpsse_set_bank() and gpio_mpsse_get_bank() pass stack-allocated
> buffers to mpsse_write(), which hands them directly to usb_bulk_msg().
> Performing USB DMA from the kernel stack triggers warnings and transfer
> failures under CONFIG_VMAP_STACK.
>
> Duplicate the caller buffer with kmemdup() in mpsse_write() so
> usb_bulk_msg() always receives a DMA-safe heap buffer.
>
> Fixes: c46a74ff05c0 ("gpio: add support for FTDI's MPSSE as GPIO")
> Closes: https://sashiko.dev/#/bug/linux-0aa65a1f-4c07-4943-92c9-c25c317b1=
625
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
