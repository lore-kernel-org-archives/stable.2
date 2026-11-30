Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018699;
	b=ynFH8i50HecKumpXrhFj1iAFgaod0QIyGD2krM8pEmiId4vweKtHqezT+zShHYPRb5dq
	 svsFqe4jXUx4WXdnnLTV1sc4zSFtZez93OzVVoLHZxMXaQmY3H0DJ/F+qOZgcG5lE9kLn
	 SBoIYIHcnaNNrJ2+TTnzvnc9l26hh9ipSfiZ1BhF3Fs/Eiwv21TQ792Em2kLUGawLKLqR
	 zXxyumig2mEiUYNPEFwGXpBYq9dTEMJ/1qAPvBKyEyGt43QA8Xk6iDeqqfU6VnfU/z64I
	 EnP3aL0E6L+rvhbphvhw9NWU+CHfs5+I2mMQoFeC0/+PFDA/fhr57UIb2iw+2XBX1Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
	b=xqNUbsuoHVzdRPC3oAg9MTyfabOLDFNQUuNcxegDQr+ctu7NvELSe7VO8RN0QRZSqNq/
	 VoZXmCCfavOBbIMGx49TMuTw9fduEPCFR+3kkitougnnpjM2mfZ4K03vziXKZrlN6kaZH
	 UNjGhOQZOexvD0X0q8VhABpfpMNBczDvqPNFzPvFn4u2/9iDRcQ1KtuaURKp8U4h30XoH
	 AtHqMVDE5Q2+vdNUYFFp8SM1ymYwLv3tJugFGNHGqz7DRZD9vqLwO+bImh6n9qpAEXOD5
	 8zUEAc/N3cY/f5Fz/jfAH8V9f4bv0g5UST27uQocyGEZUYCFSVOxA2DUIg2HxfHKxMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED13D606A327
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED13D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1150266a12.0
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 22:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018698; x=1796623498; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=CXCy0jvpUq8jG0JrGAMBSXtu+BH7nWv3tGafKL2YB541+TAJFTW4xHPNGBL4KnhdDc
         yvptB85jLgue3s6aRcPClSIPNlPqZW4R6JosJirg49GJMyseVy1yhowpSfN+fPCoFe9f
         ZZqKIT4CCV9U5ka0ZIIjYzGjIH62a0MOhNib4Y1llGaMi3/e84KdIfnIOLmjZ1mkDpJb
         9sb8uL1AWf4XN/38FFgrtAjecncw2NG/kWy5arNYnMB+I59a10YOPAdQabcj6IN7w3/k
         aoaO66k46/J2cJuQNTOJOgxiI0M6ZHi+OTiFcPSWPgk4N/cH1VWbWSjmHyL8cpYpPOpk
         a50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018698; x=1796623498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=ohhxN+T19xpZUI4zPduFkzBqkvahlNvdY7zhitVCLuWPeMLwSxKHByhpqcxkc8saM6
         tXRvu+8ZzbF92EgWtYS3GaLdxT4wIxf7+1s3e0a8C82ucw0quWoStxqBuX9nSsdSc0/U
         8sFanKcCjS72z5K3Nxd2ouNL0kKem+WZBtqjPcepoS+6tda/9rRg/4sgnsFxjU+ri0zw
         L5hNqJenkT95gd212usOInBcMfVxarPQGWMAOSeO/GyogedzqTwBP912Mh4f+tFkX7K0
         wnBN2b97/BFHt5G0KjH6wFXUxcogaOoLSQCl1bYuhyilar/Xa8FkqM7pZbEIWXb3Q7mO
         aevQ==
X-Forwarded-Encrypted: i=1; AL+hErGND5ODG7/PAEsv5erV87LOAH4iORSO4j/9VKZ/hWCTGHva2Rd7NphfsMkkhfEQ6GYUK5b7YWw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m1HBHeKk9J4GMkRubhAwtsoAEw3+4oiofgDoNE3PLBx/lPN4o
	Q+XLIrVylx0GDWUaLASDEz2enEvSrvLk67vRgpzC8d9if2PHzwbtLBkC
X-Gm-Gg: AZFdTZdsFGFkh4uKg1PRGgVKndyeZ2Nqi7yCmf9Bw6JTnyYQogUcU91i6C7L22tev9Y
	2qQ/lJjjiOVaYuvl9jedtN0x4jMYWkkl/Jc0aTUnkqcagM4CGnpWKRQhFEalJtzEfon+4+VG/2h
	vt5n4MEf2PqyMZPXs450v+XxG4nKTa4whMPUt1VMhBnMREHpHc5w2rb88xnyDcxlUgFYFLWbX8l
	yyg7ccRDEQVN8OFSWvCdTwNlFz48hVAUh0Ffl7YvGkH2o3JTZ6i6B/ZNmRZn2IxaitlvMY18ilm
	xTu5AUIaLBfsenT8vh9q9dUvglJHZJOLcIkUigu/S7oXjZ8ItOED2SAcAjT0Ko/NVKoe4CeGUxq
	tbTk0IX2wfLl57nzEaQI5pIORpSP4heHfUtKMFm025IIq4dAeJ7BGPstLIp+6WX9qZDsQK/y8gu
	nCmrq2g4WcW/JMlMS6w/e0BJiDITwczf5qwarXiJOIxI1hv3SUJ2hD6LCq8bTdf8yidxfvKtHFg
	9kMgWUd3PT/uAgAq6TFgjsZoQ/HpJoUaKFz+9+/fqvV3AFqJyZPX1Qx2+Od2qAVBoyTqpdbBJ6V
	/rH00G4CSyGtG50wQb6K44W1MEfX7Bs5QapXnEdB4gnjdsa0dB9nYuS65rg+5npBdhfNM68=
X-Received: by 2002:a17:902:f54c:b0:2e3:643:279b with SMTP id d9443c01a7336-2f03f1ed636mr238578685ad.31.1796018697845;
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm160901225ad.50.2026.11.29.22.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Date: Sun, 29 Nov 2026 22:04:54 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Anthony Liguori <aliguori@us.ibm.com>, 
	Markus Armbruster <armbru@redhat.com>, Juergen Gross <jgross@suse.com>, 
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] Input: xen-kbdfront - check info->ptr and
 info->kbd before dereferencing
Message-ID: <aw0SApwGUaSJ9Jod@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-7-lee@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127201050.3532488-7-lee@kernel.org>

On Fri, Nov 27, 2026 at 08:10:00PM +0000, Lee Jones wrote:
> When XenStore disables either the pointer or keyboard device,
> xenkbd_probe() leaves info->ptr or info->kbd as NULL.
> xenkbd_handle_key_event() dereferences info->ptr->keybit and
> info->kbd->keybit before checking whether those pointers are valid,
> causing a NULL pointer dereference in interrupt context on key events.
> 
> Check info->ptr and info->kbd before testing their keybit masks and
> remove the unreachable NULL check below.
> 
> Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
> Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
