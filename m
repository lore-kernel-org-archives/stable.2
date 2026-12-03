Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796302220;
	b=j/xTRGneRGZ1UGutu3Xdh5O3NtjlI5HaJX5yzGcmgzITLC7ZeN+UDEPG1snKR2RtFGuQ
	 6QkMnSCInosmOOO689Ks6WQjC0vQ8n7D0FdG/lfr71xwddxRBU+wPN3Mdpwx6ZSGaa1v+
	 cONR5MOGMaqnzdSiCC5+JZRK4bANf2ffKQIry5xPad2vGuVTohzugjf7yhTz6jAtrg/ss
	 bHcGMmks+l/LtE+R3rTiHdek5lB+QjksLqCrNo3lyw/iOGVODO+WxOXi3upAPhhyHftAd
	 2E0kfhyD5mKdSUyaI9dshL6eEj0Ta/KwThrAd5C3F3F2QiISl1aR0bWHPKsZlOq7ZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796302220;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=4dA0ojUZGviqnGiO0uWj61JrjqQSwOXH/G08ZN80Tvo=;
	b=FLTxwdQ45WVEqlnsaHIJaqlzh4uQLR+g/Vrhen5HSbBZQJzzT0zFiCAX48tAMV6dhFK3
	 IR6YyKZAcYOvTJTMDVx5oehe6zRezIFr2nxK5LL5d7V06AiKW0fg/BD6tjUdEX4tdI2B0
	 JMer0IsPWxN1V+BWH+SHcZeQJRRmblCsQx+jTvoiFmK0pw9skvJsyIi6iQplBn9jKdav2
	 FXF7+hC7e/fb+PGUOKBzrEOrZFzpPjtfEg0XxxJTpmbocCZwOuOurPwNn8smpBiCZweYM
	 pqdVlo+6+A+VGZhn9AROnCIx762go2x26IwJQI1u0aoJUDwfl7fIW6D3r8VybEcYCKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqACfYaE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A460606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 12:50:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aqACfYaE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2FB91F000C1
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 12:50:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796302220;
	bh=4dA0ojUZGviqnGiO0uWj61JrjqQSwOXH/G08ZN80Tvo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=aqACfYaEfR8j/VWfTEif8J/8DrGcb9yPEEBRy+VvtTnqVBgGPzqMsS3cdcdXCIIBx
	 iWkpTmq4OR7Y9K9DJFvG1dQuSXC3Agow4ZCynd8kQ323JQUHHMQ/0+UsFb3p06Bp+V
	 CO1q+iqpbChOZS7sIlZluo9+0GbLpMJEMhAL0IhyXx+hHRMSWSldgiC7ex17jMZFNH
	 UKJ06pjzH1GhK1PrUXz8o0U8gmVPr2qtQh3RBp3PALHnsje7zP+veMRU87HeODHOPH
	 1mE4lswyd3OwgP7fah6H1ZJLBrSy1D52nUqzBlaTIzfu8hn62XJR1IfnLqbToEzdxE
	 rlDtAg4wv7tgg==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c516a574bffso1306164366b.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 04:50:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH38xIOS0aTb9X1TxPT2nyjaac+N82r9gr8kAbh+XDz791v+dtW6ZVUKbF2YA23Ei962bl2lmE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zhh7QseqKfFOtveyUMMZSDO+qOvpYuZBxliwv4EiB2FnxwriC
	do/hmscJ4CcLxjR1xwa8EHyVp0HpD2pBrwRrnldbGUGdmzhPMZmC7BjRzMq5Go1fvrmh9zWabGc
	NIfJ3KnUjK3DRdXssNCl3L7K14Txvio8=
X-Received: by 2002:a17:906:dc8f:b0:c51:f874:bdf2 with SMTP id
 a640c23a62f3a-c51f874cd51mr1310877466b.48.1796302218617; Thu, 03 Dec 2026
 04:50:18 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203053010.1836576-1-hyc.lee@gmail.com>
In-Reply-To: <20261203053010.1836576-1-hyc.lee@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 3 Dec 2026 21:50:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8tn4aLG7E=nmdOCMFbRs6q2gM9tBdgvi_WnSc+C5Y2bg@mail.gmail.com>
X-Gm-Features: Aa3M54qE-5hZoNxPQacXEZiIGlcMGfk2fqJ3-JDfVsE7FFX_3cCdOABkROLGkEQ
Message-ID: <CAKYAXd8tn4aLG7E=nmdOCMFbRs6q2gM9tBdgvi_WnSc+C5Y2bg@mail.gmail.com>
Subject: Re: [PATCH 1/3] ntfs: bound LZNT1 input to the bytes actually filled
To: Hyunchul Lee <hyc.lee@gmail.com>
Cc: Baolin Liu <liubaolin@kylinos.cn>, ntfs@lists.linux.dev, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 2:30=E2=80=AFPM Hyunchul Lee <hyc.lee@gmail.com> wro=
te:
>
> The decompressor is handed the full cb_size although only the filled
> data plus the two-byte terminator is valid, so a corrupted sub-block
> length can make it consume stale bytes from the shared compression
> buffer into the page cache. Bound the input to the bytes actually
> filled, including the terminator when present.
>
> Fixes: 1e9ea7e04472 ("Revert "fs: Remove NTFS classic"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyunchul Lee <hyc.lee@gmail.com>
Applied it to #ntfs-next.
Thanks!
