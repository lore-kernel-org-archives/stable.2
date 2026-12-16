Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797436286;
	b=qBP82B2xjDEo/H1Hkx6q+NBZdGgnfOC2DoBGxiYAUVXiT6Tcwi/hY2iGnj/AJVrU+k1F
	 ThNb37DCiIlBVUK5nKRj1bJtpQoAJzCHw8CwXs39aSN5B5NkgprOPuNU46aPcMeEhd4RU
	 GvMaQUYjXOxLXYTDSqWbDbkbGw08UXL5CocCj9yO1I+foaQZ1jhp8EAcS59rDJMCQ7Zgj
	 4KH69a4daI2w1rJhWI0ALpEhfwLLPDhn+3AXV+zD5M5EsxnX2CNPrWIAD3C9jJOwW1SAq
	 Ca+43v+OPgXhlYzLwU2F8F6pKY+CzeCdgFWF0ROxfHCC7o0dThsXhBCOON146Ss2SsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
	b=oBzaUfVqr9gi9PJrmnIcqXAt1CawpackNr3tMcN3AWYv7BOenjaidyfMHc2JzBHttj2r
	 lrA1dVDKMCFvV6Znpg79+/kgaAXI/icw8hxO0InGRJTSoTcPjgbMPg8YXQdelQlhZPC7S
	 CPRcn5JxNKimEn2trp5a8P8E5kIhqi17KH5CzxNAdYyshGbXYHGVoHkumZXmJnEyM5iVO
	 Qi+WOc95TWbaWXEKJ3+yk1VykQ69+v9CuobIok8AyCcXOnBEJ3sQRdLejzkQmOp2VihCv
	 I9VszP55sJrzUhiyTfYIVEm4f2o1d9FRFAPBNRDxwExJjagJk31htwxBFLKMfwPDsvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ionos.com;
	spf=pass smtp.mailfrom=ionos.com;
	dkim=pass header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq;
	arc=fail smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32898606A32D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 15:51:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32898606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ionos.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ionos.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ionos.com header.i=@ionos.com header.a=rsa-sha256 header.s=google header.b=XbymaJzq
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so2645619a12.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 07:51:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797436284; cv=none;
        d=google.com; s=arc-20260327;
        b=N0sP6Atd6mtkKjo/rBQSvChUk80JZW0x70hvPOwiU8bKEZksEAozL6d3Ua9Bjtu46z
         o9bnR6OU3Ejpj9FfGv3piPXBglUrketovdvsnzmmtW5/xvrGsMGhrPJ2l8O8DiNPno9h
         CdGmGIS68pvNEXLT8xwqvPfNKFuhssf0kqiqLsyj4K3bSS2IW/4M10MgTMnitrGr4ytm
         8x2kzpO6oxwzauQNKXrwBMMkMHD5Op9+i9q9UkP9zDNrBw8NJpIq4eE4XI6ozH1+vmBY
         z9sYetUvFu6HNYaxXH6CmFdtdGXFnZZrwoGk9f2B+OwdrH8jI8MvHYDuV+mL7zMps3gS
         QHiw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        fh=ATgcurk+2S8V8mFPDmFqDp1oB9Ve/RalE6MSfdUJ468=;
        b=JGSh+wv/st8TyDf3REgbuHf9whkckWnw3Hhfws+azDpn2xPd8A6d/SZkACvjB2ASX/
         eju37bYWj8mzkSRutzmZUq6Ekj+fBRxWkvf1Xmx9X6lW4H3KDU9Aje0a+M1XRPSFLUPG
         k5wC5X9FinfuiOVsEzD4hoFARerMSwcfmaIns3bl9WCZgwi3lyyfX3ftNXebIIHe/175
         R2CnC/8GhXZpWPIR29rE6djO0NEnhYL8V8F6TjjWWFJKE7HVsQwbfnfCUVnleWiSY9qN
         y/C0KyLljHudSQpdG0J7F9xavgG5XA479wahCBus2GtE5rTT/WxBi9zCpApByaFca8ka
         RmqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ionos.com; s=google; t=1797436284; x=1798041084; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=XbymaJzqNFt8g+xgpwL+EX6MLqVxoYA/WvycP/2Lb2S1iFxv7X7s6A8LLICvs2vDeM
         qShsr8lAb61HBTzraroCiejNCYChQ8Kaz1z0qjRCyUQD7ayU7fA0lnEoDTbGWIRnQ71O
         01vPZ+J69bxmcc0sJyf3HOLZNxoLx1bagvPIPcz1WJ7Zt4U23bSXA/Ewt+SecAHZdRHN
         pFPnsUxdMX5ghBJoA1YS7BmYNnisefNcIXAeEzUNZcDFIapAzfQuYdUObgAmObzjJm2e
         O5lkFI39mg3jG2+FGl8W2f/xv4JrtVNItAJBKbxP+4xK9yRinNvYgkndg+NeuyLsPBw/
         2mEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797436284; x=1798041084;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IdzXlnJbHj6dC5cg+39mmBU4mfqd0net8QOf0X7MgJ8=;
        b=G4j5nPkxQkX6NOy+9pQx5gQwNgnJdPOoDoVLpe+XBYhkVw2sb04Z/QIMWLTTeaENK1
         fwW85n2/dbHc+vMVAnWmgHs8ORTwp+4rh3zipdYxWYqvsxvH6R9my4sTEum5MJsGn5uF
         NAdClj4Ech83bXG3MgWf1TABLfjuQ8XnjDFHn8ocvcNlxYGD8Xl5+dwDagZ0QniubrZa
         iJf85Ahy+KnWLuNH6UAApF2IL2R7dXuC8LS1zb03r8WELncjrE82pCHFUKe4CP3kFRiC
         3SyD1eXn/kf18flSs5wnhxbr92Q1sN7Wl+4ONpJX/TZEIylukFN4aZz4oXvcCmNTDnj8
         7PxQ==
X-Forwarded-Encrypted: i=1; AL+hErH+Mn/rO6OoikRPyiTPxYPqs+M2pYA2kAkJoTkh1JvqmrNjv3jPNSgrJtxHEd6TIvzNbUlE0s8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHznriffMXbKATvuVg+yEjhLc9llqHiSEDO20FIq9zdyu3ySiZo
	oTFP/bg5gz4wb0H8naNpqpqTZx5mgDsbpKn3RMtK7UIVsyDLea1Z9hSxlcbDDdNgLLk2ntYlkR2
	/RMXtw5dUr8lHmBAGpkTnFQEClRmZyD+euiMitCO2dTFi7+HN9yX3nBs=
X-Gm-Gg: AZFdTZdlv2CSUJjfdpMsBrUgdth2FJ6Kwb9itDsvBL1grSol3GZQo78GPSMsLKeToRI
	LmRrSxY2NFetT2seUawfWw47vimgGhVqk+Mf3Ncde4JKGx7AWDTnXnQqRwtHp//S0fd+OMStWZH
	pnRYN5Nc5tAg7DjPUZMzyManIxBGqjdmUnqpleVhTQ9Wt0BxvqvBTT2uXX4lQaKVVVfgxhQO9a0
	wZup8AecX6l4bsO8zGARCUrYsF7qGcyyFJjNtSVs/LyoTuUURbzCynyKdoi6FS4nj80TJoUE4vD
	cgmKOuYj1QABfUfB+fX4MSgxKK6BEfJjQk1kLQRd7hNGaLwQfh2GaMV/M2UYQom0Z5bsyo0jHV9
	JaGsBXsDl9xQtZG/SWpf3+st6wjRCTtl4FpQKi0Ix4Wkzu4fzyHkkuWIsB9fr0lJtdNW6Icx4Ix
	2oFyB4Pycc9fA=
X-Received: by 2002:a17:907:3da7:b0:c3f:84aa:af0d with SMTP id
 a640c23a62f3a-c566e51e00bmr322389066b.18.1797436284610; Wed, 16 Dec 2026
 07:51:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214110600.3744103-1-max.kellermann@ionos.com>
 <20261214110600.3744103-2-max.kellermann@ionos.com> <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
In-Reply-To: <CAOuZWzyYQ3rcOb5o1thg4XEhHUrFXmeJ+SoP6xQbiwnMCN=UOw@mail.gmail.com>
From: Max Kellermann <max.kellermann@ionos.com>
Date: Wed, 16 Dec 2026 16:51:13 +0100
X-Gm-Features: Aa3M54pNwjTBD6kGOQZUuSOGurDNmLANt8XhW0OSqB56enxhNMHbq5-5cKgyg9U
Message-ID: <CAKPOu+-oi04y7SYUX8zxUsEy1fJ=KUt9P-AO_T4e5g7jWJsy=g@mail.gmail.com>
Subject: Re: [PATCH v2 2/3] ceph: validate the split lists in ceph_handle_snap()
To: Xiubo Li <xiubli@kernel.org>
Cc: idryomov@gmail.com, amarkuze@redhat.com, xiubo.li@clyso.com, 
	ceph-devel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 2:22=E2=80=AFPM Xiubo Li <xiubli@kernel.org> wrote:
> Two things, though:

Both things here are older pre-existing bugs, and while fixing these,
I found many more old Ceph bugs, turning my simple bug fix into a
rather large project. My stgit stack is at 15 patches now. Sigh.

Will post v3 soon.

--=20
Max Kellermann
Principal Architect
Hosting Technology

cm4all | Im Mediapark 6a | 50670 K=C3=B6ln | Germany
General information about the company can be found here:
https://www.cm4all.com/impressum
A member of the IONOS Group
