Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797548571;
	b=VMXU0ZlFyfMjWpafWOQ4eXcxZPx453hRwkRaXSaZbh/LI3XwMK/PKeSFJgDQxY/lh2s9
	 wkOpi6GI9dPFL0z+I6P0CKT9E9ceUDApB+93u9MGZoF2UV9dSq1WbIzfr3QcfUxIV1CWR
	 93G8nnb/AwC8tz/IfrkFaWH1e30F0+wnAuES0wbtp1hu8rSuPrLpJnI24l9rX7sHcJWRb
	 Y4r09DNsw8ofAu5xiSeGSQrTB54Efa3D3Khs8gdBB/1Fnwa+pF2qFKKrZX4Rp8AtxMdkP
	 C16SWFvWoPBr5/06jwKXpSJ4dlqPYGPTY7yAMXefVRYfUeaCm4nkPPQRPcZhpxSgLjw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797548571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
	b=k5bz/5Mhz9EOIUnq1BgF4Qr7qOp1G7E2EeSis0MCD9uE/TNHKGgrVXG+6IeB1M1SnN3i
	 0OheBLALWsXpBBtUXdkCbbriEVZSDR12Gm6LqI8/BvpxQhtklspfYXE3/qyJWX4eHNvuN
	 3vMGwHWg3qn3NwJjPBQG61jcCEp5bKQfFZiBrUv5puZKZwyBENtoBDruEki3USLdqK6Io
	 YlAAMLpFeMF9yohJvEI7Pc9/St1RETtaq+OdR5kYIDKfiKOoj0s3BbIbl5Fctrbyo7pKC
	 fmd2NnlATTV6+OwVKPIt3nowhv9DnvBYTz+wNrE8BBwmluOmWueUJOEo4S/UGDv1RKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtyehe8u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4E68606A323
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 23:02:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4E68606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qtyehe8u
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-863eebd2ebdso218728a34.1
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 15:02:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797548570; cv=none;
        d=google.com; s=arc-20260327;
        b=eDJjv8EVJ+2ukgK0HpNPrHHAIIFlXj65rs4059zFGFP1FBfUvBB2sMPPFEddjdHfeX
         HcwRAXDd10FV5eOGA+wvrJFA3kUWJbruqHK3kEKshxSmFTtCcI0RPDG0bbo1K4bxD9wi
         Tzq5OWC66Nzau3fGGXf87BidzPbP/m8sFyRpWzwWqOyDjlXtsetNuPj4J5gj/nZSt4+4
         9IytJDkFtGmtyecA8jExj37C+tJhP5O4zRO+1Xnkwwc1eiYDSnlHm+UYAaZf/UR2jxYi
         9A/o7ebsX2PAix41OWWRNHlnhZNQ0AoD+Dq+iLhKOomLNsbzsc9N7NrsJjk0icEaoKkE
         psIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        fh=xZ4vWhrni4rJDlq6gCe4k0+5xh5JwBmYqJ6BZDUCFMQ=;
        b=Wm+R9QgA9lGHhtIOK/vfsaWyKhvQNeHNNjr5RdZ7MQ05zLBkDGyWEB8DgVIDqOMHZ/
         KRiJiqyo+5iIA/+UM2zmGf4TM2CiXMJhfIyBMp3CN7p+QT+Fa9hEQfcdsE8/IoxMUliF
         bKoRDg7wtd8qtzPvvxtGKdt2wZJOHhsrRjTtiKR9/4nLarDlJdZ+JAv1RoPh5w4B/W08
         2ZggfUrgeCr1zC1aglaeOyAocCcke4Kh7fUkdsRtIA3iWyzlBfdr6qz4IKJ7O6m9arO2
         Ew+jn+umVwsHmELWC42RHubhb0ivzoYlH9oWi5tzxOnJMPZn8zvDxb+HXox8M7MPlhe/
         iVYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797548570; x=1798153370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        b=qtyehe8uN9gBbCycVqyhUmqcxZeF3p7uY24GPIFIhgGDBZChe0gTPJGS4bMa8OXPEu
         ueX7TrcdofVXuW6OarFbEMtpaL0WIzD74oEmoyO0AumgLXkW2+HopH4zVmcfTkDmMXoO
         zFQWD5vC505QUgrzCEybBoaF2GyZgGBW9YYggKqkI598erbSMU2R7kCc6pQx84sappFg
         h8VVxEum2yzACjTCjC1o8ZqzMnR1S/rOlBbw44BUmWWfdXMP0m7uPaweqTXb/kxJVAr8
         WBhLt2O0ubi167fKkHkZOgednIxa/VMLgQSvnKTGYpNR2nlfUDLfA26EuC6x+DRl/rpm
         0pFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797548570; x=1798153370;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hGlAekBr0LawRRVMBqnJJip8mDZJhyxMjTNma1DnblM=;
        b=fjCwcOlPt7Agw6WKdSzLEV359AJP/1IJSgv0YcDecKzVZXW+B7j+YAYRMsb27+QNOh
         tJrr52vpzqf0U9JgN0qKL3F4BUMLn5/bDjRvtAUHtcvQQnYIqEddxAysccI3KE1gArR7
         DvimQQ3NCLi2zokQIrpsECkAM1eFFWxex89+Hy7LDokbr7GSr7q++5aH5XTpfBJCitC7
         SQZFn/OLI/4c9ceu+6It81XOop/fmx35bNSMekB/AlIhuhhBYOYk5gIE8QyusqkWOwBu
         LtT9KGTXyqGLZwlKFvXwx9NcRuCHbDJnzntQPWuLKzt80aCbTGul2rv4CBMUVp1fa73x
         rXZQ==
X-Forwarded-Encrypted: i=1; AL+hErGKjAAFth5HuPIrrc62QiV83TbmSXOh+0iVTKUDY1K6STBSoyPYbWJO8dSNhbEaKD6k9OfVuTw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4H6fsaD39+QX/ZptIhQE49ehlIZ5fnF9RpQFa9K9hyjo24k1K
	mc84KLfowAG9J1VHeKg+jMBl3wIOj29ecJlUk9dwJRD8heMPMOl27Tmk6bpKNZ79z0irNKxUOZk
	S+1JZ3cZ2eoEMYzvQil/5blQL+B0ST+M=
X-Gm-Gg: AZFdTZdsWSaKzVKoa1eqbLLjSlPiaG5UlVDaXomD3sWtcNjBBMmjkVfCwPk25SQqW+Z
	G79Jk6S4dbQSLrsJqZN4E10E8E2vmylvTiVKaTUwemn04wzWH/TSbW4T76bTjHUmLfnPUb5pPtU
	nINQsmCVT+OOe4xdp45yhN5zQ5oQV3HqivHmMVkdlVf/w7nPCDENgUK21h3va6I7b6sBU+vvQTZ
	sLCLDJVCno1Ibe823L/ifYuWdTeokZAilv4Ex3wRC2j7vtyRITrH8+37BlJTihYJU+t/BYZ4u6J
	JlNlRD2s+qN7VMiE7d5lZaaRMmuVExosPxWHY1Z9uoL+AfD+gYXwV+d3W4DwHMgwu6144O3gb07
	rQzQVOcYO2ZgUdy+H7D9TlgulrjubdpM4VbCdD7yYsBNhratiTP+TdmUivgOFRkUZdc3P/2ZIrV
	dxsXrUGzqUXD/8y74qbbquN+cHmab4Y2/qiSSBiDlElLpBKDiCqfm+ivdAVHVPWEK5Eroy/ProS
	g3x8NpPqw==
X-Received: by 2002:a05:6830:2b25:b0:863:d804:ec11 with SMTP id
 46e09a7af769-8663025d633mr4592896a34.0.1797548569765; Thu, 17 Dec 2026
 15:02:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-gfx9-wave-limit-v1-0-8575fdbae19b@protonmail.com> <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
In-Reply-To: <SeEyHbrY-au9fKktK-R-N-OVEwCNGwk0t8aMaQ06MobRSAl-D0Fb7tN7s8xLHKfgtB-5DpplqVU0f11szvH0IbUe09-jMQWd9CkS1_xA2dM=@protonmail.com>
From: Alex Deucher <alexdeucher@gmail.com>
Date: Thu, 17 Dec 2026 18:02:37 -0500
X-Gm-Features: Aa3M54oCfQT7XwlFcW68a4-_X64DvTaRE2NJgSxTDIhBDIUfK5jjzvjkkKKZaBg
Message-ID: <CADnq5_NK4q0wLFZi-v8M81aiV+nCOL7qz5G+ZmTrFyrOO_sKOQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] drm/amdgpu: count both wave limit writes in gfx8/gfx9
 compute frames
To: =?UTF-8?Q?Eren_=C3=96zen?= <erenozen@protonmail.com>
Cc: Alex Deucher <alexander.deucher@amd.com>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Nirmoy Das <nirmoyd@nvidia.com>, 
	amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Reviewed and applied.  Sorry for the delay, I'm way behind on patch
review these days due to the increased volume.

Thanks,

Alex

On Thu, Dec 17, 2026 at 12:05=E2=80=AFAM Eren =C3=96zen <erenozen@protonmai=
l.com> wrote:
>
> Hi Alex, Christian,
>
> Gentle ping on this series. Both patches still apply cleanly to
> amd-staging-drm-next (e7b61e848adb).
>
> Thanks,
> Eren
>
