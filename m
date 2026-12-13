Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797163622;
	b=htj6lv8akKIOTDrOGpsVpgKd4iaZqE0vMDW3I8WaokuEr/hJxBtUISEekrRyi9aWaq3N
	 OA0kYtBWb49ykkaRBzgd5fNdWpyZAPMIzFT+iuJBT8IhjcBGcC9IyU5hoBs8JWc8IashM
	 aarQpM7UOA1s04ziOARZW0MeJt9ny7rHcotar8nioAmjiAFThZXgSl7sUaNL5lfHi9d4o
	 sLHAzd7g//Lr5ue2f0mhLxk5uxc+POo1F4etZRzAvbPONCtiNCyow+o5FTzrdsfJT03Mh
	 K1g+RYnx4m6+rxmsNPX0UvjMO29eiZbQJXrwdfRLde6XLiBqCKWKK22Ufv8IBacuX3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797163622;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
	b=i1UKNVmHDfLYpZ4hD5piuYcYigEYI79OvBk/CglYTADvEhNvZ3Vis80kCqRnlHnf+INE
	 fWDtNUqxT4ApCp3O34inUS+gvASNKgXnAtl1WbYGHXfP9CcTY9arq10cflN5j/hnewtPs
	 u4QH5Eaq26Jkwj55C/IxiZnjKrsz1402zUYeGNsas11R1dzDE4HnLNoO/vn9g3H4qxS1O
	 NWqR3oKw+t0y12aO7mteCdt7hcBjsP7XIXjfu3nP58JJ4DLDD4Njj/QNdXJQ+rhtUm/DE
	 lDJRxK+1Pfj8dQ3ScpeRPx9FomSyzOZomcXfkyRwxewAIJOjOnuMUD36i+UxCVLn5bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh624BoM;
	arc=none smtp.remote-ip=209.85.161.50
Received: from mail-oo1-f50.google.com (mail-oo1-f50.google.com [209.85.161.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB784606A31D
	for <stable@vger.kernel.org>; Sun, 13 Dec 2026 12:07:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB784606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yh624BoM
Received: by mail-oo1-f50.google.com with SMTP id 006d021491bc7-716d052dc23so1023920eaf.1
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 04:07:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797163620; x=1797768420; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
        b=Yh624BoMxse7KbWxzWmiIiIlYd4wkaxrl5REVsrJHhts7cMpTCe91LaD6Qq0ysnz9z
         SEqRYOhj6tUG2SmWBJ8piv2XSDv3blO2wgBUiefQmovbIxCaic2D8Iq1uv9HMZ3cv5mB
         Pl2fX4RQyc8U15wfUG/EPwzslDBRmF4iC89+OnfzafjzwjVrBcpe9ssap2+z7zB+SGsK
         YddQ7ETrjAGFdXKEcEYsYPPO7EJTRtwebbu+XY3HftJRcxg5jPVNKjvipKuG0Lv4Zogd
         W5jHp4byUZk+xGUEEupUbD5tCwgYGYRJRtbjxfrXOSL+wXORoM+BUFUeb7WmA8Bg7tyz
         0Chg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797163620; x=1797768420;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HTRqpd/9c5/dmZn6UW2aNTzixHvUQOuUwI5ET1qel0g=;
        b=O+Ikj2QsNmnmS2YEH5u5IUCJe4TR8SDDtfIzgxoluxtf65M4O7k4QrM1eu7VByT0Qr
         kjrgdu4e0UWepQzcJz2XmPnxFPjnyQjEps9hr1uf13IrIMFDIHyoQlEfXBEx//jac2S0
         RWMtn2xnIm0Tiyz65bqcnahN8pggFBHjYzwtwAfdJF3RhpstwWIhkgEyxrfFzRZkMh3S
         xKr2Zi4hcfxBD/g/JJHEPnAtglSyPVembVM9S+jb/2V4kI0V1KukrtqcRCbHrGVu+WlG
         RWTNhW+4RbfSdvQN6r8QFkykOVdZc/zXtUaRFxGibkwuPF+RtLxUHO3g1whMqSfCZHbq
         sbCw==
X-Forwarded-Encrypted: i=1; AL+hErEEOrpOiz9zlNlZy4Hy6Gu0NfW5pNJ8mVh3NZdr01lJj1L2DQ2iggUq7548J+2McSO9N8Vd+1Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z83WhH8MY7uUtjV4/tVn3exdLJnqAjwn/bcFsltpRRcHJSmc+DB
	ItIISbe9cFJ2CB4KZKioQmGFPWHkqgBSz0QNEheaqTh8UT2Xh65uqQEl
X-Gm-Gg: AZFdTZf6jVb2r+W9wzGBTV6W7dzaNUDoWwX9B2fINm3x1Ytf+s8iYLi+cytPeuwlDIs
	MwrWmnUcG6uUU8s9KBDLtj7ypV+gV4zEIGz2kDsjiuQo8XdxsulyYtsRXIJEFH1B4Tbtlh2I4cN
	FOPEQAoe6bHdLwkTcFtFYXqsgGQzXtJKe45N5XMrlYqV+RQO0HNEnDpNIggMOOy1pHx3OXqAHeO
	xK5V1OUBRga2uks4/NEGzMyUQWt7fQKk9fK3B2G04Z/5Ee8qAt7HEK+9wZ01FnbGzDFX2Cjk5wh
	iaruVlhttNgPk+d4XfRl15idHO6aCtKAgUR9RWuTkXONFXmUJ9od3NivzFCelVMDVVkBcIkGtpA
	msiDTtFAtaQFI372P4YPLoBYI1aHSW+kjfR5JwTvKk5ite7VF2i4x0WtgMnxJ8V4K/Yg+3tmNfM
	73RrbG99UY2F7eqe7q7G1es2y0UHu4AdajFatJEqpPMc8WvONa+/Ob2wBM7ezY3FoCsEFzvDM9B
	MBkAWzwmPHHMZ9tifgSIsEUVcqfRAu5kg9qkmP4XkE+Y69rb8/htz3KPikQmmExARUTsF1WPepY
	9gIrqz4FDRTj9nA4h4301X1/S7aY358Q9sFE2hbIZBr2UWD+UqvT3bNLTOyiGKq1EZgsTDJ2TQu
	wJR25eNuLK05ILdPw8J+a/EN7zEvMWXr6Ep3qB5o+GNltHQFyK6Pxy/A=
X-Received: by 2002:a05:6820:1c93:b0:71c:2189:a8b with SMTP id 006d021491bc7-71c5fbef6c6mr3816598eaf.32.1797163620546;
        Sun, 13 Dec 2026 04:07:00 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5acca6a5sm2819922fac.8.2026.12.13.04.06.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 04:07:00 -0800 (PST)
Date: Sun, 13 Dec 2026 13:06:53 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ublk: don't return NEED_GET_DATA for shmem zero copy
 writes
Message-ID: <ax6KXbBCvkezCJIq@fedora-laptop>
References: <20261212135407.39d9568643f774ff@gmail.com>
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
In-Reply-To: <20261212135407.39d9568643f774ff@gmail.com>

On Sat, Dec 12, 2026 at 08:54:07AM -0500, Peter Graham wrote:
> The server sees a zero copy write with a bogus buffer index and no data
> in its own buffer.

Reproduced with kublk (-t loop --shmem_zc --htlb -g): every zero copy
write fails with -EINVAL. The commit log should also say that the bogus
index may hit a registered buffer, and then the server writes wrong
data silently.

> -	if (ublk_need_get_data(ubq) && ublk_need_map_req(req)) {
> +	if (ublk_need_get_data(ubq) && ublk_need_map_req(req) &&
> +	    !ublk_iod_is_shmem_zc(ubq, req->tag)) {

I'd rather not support UBLK_F_NEED_GET_DATA with UBLK_F_SHMEM_ZC at
all. GET_DATA is kept for backwards compatibility only, and
ublk_ctrl_add_dev() already clears it for the other zero copy modes:

	if (ub->dev_info.flags & (UBLK_F_USER_COPY | UBLK_F_SUPPORT_ZERO_COPY |
				UBLK_F_AUTO_BUF_REG | UBLK_F_SHMEM_ZC))
		ub->dev_info.flags &= ~UBLK_F_NEED_GET_DATA;

Fallback writes are then copied to the buffer passed by FETCH_REQ or
COMMIT_AND_FETCH_REQ. Zero copy and fallback writes both pass fio
verify here with this change.

Could you send V2 that way, with a note in the UBLK_F_SHMEM_ZC section
of Documentation/block/ublk.rst?

> A minimal reproducer is available privately to maintainers on request.

Please post it as a selftest if you are fine. One test_shmemzc_* case on loop target
with '-g' and fio verify is enough.

Thanks,
Ming
