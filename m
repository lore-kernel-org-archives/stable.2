Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798892486;
	b=cg+Fc0pKe8NTMo5sasiujt5ybPIt/LyxqF8CfNdGNx+xJk2DXJ+vc3pLlxlG6pHy/p/I
	 f96kF8pd5k2UiOAHQwQnwn8XIXgFjKdJw1iNvak1QZPWJbMCg9WxkhtMG1AApKah9XGYp
	 stYafRHUFBKbGjLQ3urrt9WczpNDRbRt5l6lmieCXUdp3R/Lyo5W8UCd3ZZDFdl0UxHJ6
	 XRJ70y/NTfWM8RwRSsWlAdG46CMVdXKiPsXgLX8wZr34LxyXvKswbLOKZOGd9GcBeYGNq
	 xOmGi5LvWdbRZMGYRfkLagM0RYEgYVLLzQPRQLg4ElE0vo0UBWvz0DRA8ihq9zwVk3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798892486;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
	b=Hc7+/uPu96cIedYP80wIS5dzMEdGfn6zOm51i/UhS6uAYu/nXGaJTdI6SgDlY3ppKtkl
	 C22x/TpzmKKFgSgitJZJ0bnl9fjMk7bgq94NrD4WynTMAVZLPDZHbsSPa2wtQAYZXvs4R
	 s3izPMu9vMTMVU34MnQJko878pDG1muXdPEbApW70zdXuIMosckgE6Z4wpQzY81EbjXme
	 tETOuFbQ2JeDxeYJj2bXahWkIuu3Exy8oWU9ignDeAdhZXQQh29rLSUFGvZCul6CAch7r
	 8pnIj/NkwwO8m3whS0rE6NvpZHD+H+H0W38eQJVdQMHH+tELhFqoPRzhaGPTeqoxIoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu+Ph23b;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D85E606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 12:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D85E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mu+Ph23b
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f6f6b224so85688347b3.1
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 04:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798892485; cv=none;
        d=google.com; s=arc-20260327;
        b=bw600LOpU/zOCktuLWJYD69ZEnm921h+TvNk/iSXyMTe8sKtPxzKZRMpNSwkcWvlLe
         USWpxlrVRlslyC7tzkoLiPMusw/eiIri6Ug+eIZ2dXAczneZ5EnOWcw/l+YiOi/Ct6Sh
         LwhDJEXulgkI6pRgDqYyXJJu11nIptJ5TJjdqcKi3Bzgy/MnnrPuyyzJynyBt+SWQm98
         /SFzczm8oL4RzdOHpYZ6CDQUFkHGkqaz0+pkR5DSOv2PL4ESNj3wXKIfUgu7uo+41M1c
         Z33FUMwJdBH/ySUBy338Ml/c+QlfR7uk1Y9/IoY4aQ9KwSBPlNacu2UDrWouEVSde2k4
         Ugsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        fh=2lIQ1PIhPDHIp61IpQRhZwhxoFHm6TgTAmZ98SUEmx4=;
        b=OepP2cBkR9o3jfSxJH+pRfM8zeEwSWEiSwLNeFjdiS2ophb8sMsYNgus4wYRz7Jtqe
         n+eMSOtmgrMNsoKIVqrOIe1olOaMYdrJuxO05r+/1OQ1JtyaxYFmiCOUflKrh4DE3PdF
         FqjAaxk93wOQCp3+KHyOwYuGWVHwAdLrFlk1ZWh2NliD9TCCpecRe6TBVlvt9/Ayjh9E
         4UutW5SpZps7YTD/udCW6EJi4JL3jygzdd5CIHXWg8zOwmMX5EDsLw7nws50cEtYvg8c
         vTqGtiekYc+24bxSU562QawZbWYkRTCIxTfU9nuFwG1OJjiaZ7Dr0umwDwUGT6iGyInf
         yhBg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798892485; x=1799497285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        b=Mu+Ph23bRNFIUuBEmw1DjHkKuLMIVHrP5AAuKMgMBG2HtTJZ6CoWIwBTVnyAZshapp
         BAHZ1YSgXCkuNgsIsyzmN8+U248SRzo72tF0nJ6AmKIxHmd2ywsRu7ngCPhPqdPkypxC
         AxCHGE5114tACJbEI7lrVxIzmZzk8JTRrmKzYyFoNyLzl6wAoxYhAhDWsWzdNPlq/b0s
         4Tdhz12h84RH5LLXzoU21cHBXWUgngVqAb2nDBsgzm1Z6n+KJN0+GMYJ5hiZLFNWSpKJ
         UbqOr23FFlA/tNVCdHZcaboSS4D/J64q7HhmsWzKkG2vG1hAlxJBKWepZIE+3pKO7Jqj
         0lFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798892485; x=1799497285;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yCBt6RGC8ft+vDgYEXIyqbND96m5BJHBGk2garaMHxw=;
        b=L+NM99CUgzMND0FuDWnSNy83Adl2jZ0/uY1eKm/YIdlJhLERfPhwXuefTzaT2g4tF/
         5Iu6wAo1unTguBF9g0psjsost/AzueKI04hbSvUUALn1yysvmsizLpuhHY2q+Zh9HpVx
         U5Wn9xNrP1Nlo60Zpx2mSin729suN9V2MNFgmzVB/w2J8uyFNtkn4ARp0zTb4r3In6Hw
         uQ7nyT47QfWTzfA+eruSADWlKa6DCxsGJm+ycckECvLtcns5/dSxfKRx8hpcuCGPCwV7
         OpkLJMwFIaT38fW6wQ83S3fRoyWdmdTzdwE5helhhvNafKesjp5M83BJAFgZlI8h8KZF
         F6Jw==
X-Gm-Message-State: AB4q+uHP8gmRY9Tl73gM6ySmeSfnX/fsgOeVs1Ksu6GZVfzk80GKRRVr
	el2C+i+ObWxVTwm5BWpHYvSd6N6jv/eM1NhopOKWsSEUI8cQ1d/HVQFbg/CDw/BDsYRbpGGp5Ct
	IL1XUyAKtG60JDIC/0QZSV1+uaBOOpJA=
X-Gm-Gg: AZFdTZeBlQROyNLfnCEqRNHANFjbDUMPyU+v9CmZNfJIwajfURf9aG9vTTdJfTP1uSi
	/u5QNCNDmTvYmOZrBpjp+FuOo0Gos34FPob8cBS9Ypm1xgQHFut9muGJTkBUpxxSxMvX5o35xdB
	j5P/h1Bpxu4CKiSZsmEk/JRrtCG7JeU3+qtbtom8pH0zBRtmy6MUsrPqvFhWfBjZeIpSSbmVe9Q
	MyaQPgdtmG5kfUqoGr+2uYfqe4RVw5SgtoV8uMSUhF6Y9DZnEgPy1d5Cpy56+yGUQfr9ftHdM+7
	F2+nb/EhclhSOACUmUxT8TP1RiJGkXxPHgjBJkSmqHPwZu7A23hW9EwTLktoxC4P/B8/1/b74Yo
	gxwdq8+VF1iXvPSj5hHl4lQnd3/3+exW2fNEvzZ5MiBW9fDOInNX8RFCc3N1JY2rjNKtFoKdAe7
	akgh9zLQhFa2Vr+DTo7MyOGSKUEWvceM4+5iNKs2hrCeZ5hIrmEC5XVJ95PbihWiWk2pzeAzuH7
	sq6Z/BNfNsEISHuP0sSj6oE4o2JLleentQiESAEVxyBkNVC0fWxQY6BKx6Igg==
X-Received: by 2002:a05:690c:f93:b0:8b7:e4b3:cf1f with SMTP id
 00721157ae682-8b919363619mr98376307b3.56.1798892485282; Sat, 02 Jan 2027
 04:21:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102110713.303-2-rani.hod@gmail.com> <2027010200-unable-squander-36ad@gregkh>
 <CAJD4rqEH7QSkzxT7D3ZBawdHV1tL+z5H8zzkP1h5bRJGabMA7g@mail.gmail.com>
In-Reply-To: <CAJD4rqEH7QSkzxT7D3ZBawdHV1tL+z5H8zzkP1h5bRJGabMA7g@mail.gmail.com>
From: Rani Hod <rani.hod@gmail.com>
Date: Sat, 2 Jan 2027 14:20:50 +0200
X-Gm-Features: Aa3M54qULidxliAoXrkiIJ2ZlPru4J5vu3pWu2dY_6MfGDQ1qi9Y5orV29dgJqk
Message-ID: <CAJD4rqFgyzxXp5SaSXRy8ZcYUz0QBXe1oqBpwqCKXk3=oXTHWA@mail.gmail.com>
Subject: Re: [PATCH 6.6.y 6.12.y 6.18.y] ksmbd: close the connection after an
 incomplete send
To: Greg KH <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, Namjae Jeon <linkinjeon@kernel.org>, 
	Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(Resending as plain text, the lists rejected the first one. Sorry.)

On Sat, Jan 2, 2027, Greg KH wrote:
> Please just backport all of the needed changes instead, otherwise you
> just diverged from upstream and future changes will be impossible to
> apply as well.

Understood, please drop this patch.

As far as I can see, 6.18.y needs at least:

  0977715850 ("smb/server: introduce struct ksmbd_transport_write")
  49f6a48586 ("smb/server: use MSG_EOR for async interim response")
  c0632d2010ff ("ksmbd: track delivery of queued TCP writes")
  146c3fc654 ("ksmbd: keep retry timeout clamp bounds constant")

The first three don't apply cleanly, and they touch connection teardown
and the socket callbacks. I don't know ksmbd well enough to vouch for
such a backport.

Namjae, would you consider backporting this to the stable trees? A client
that stops reading for more than 5 seconds can get wrong data in a
successful READ on 6.6.y, 6.12.y and 6.18.y. I have a reproducer for QEMU
and can test patches.

Thanks,
R.


On Sat, Jan 2, 2027 at 2:16=E2=80=AFPM Rani Hod <rani.hod@gmail.com> wrote:
>
> On Sat, Jan 2, 2027, Greg KH wrote:
> > Please just backport all of the needed changes instead, otherwise you
> > just diverged from upstream and future changes will be impossible to
> > apply as well.
>
> Understood, please drop this patch.
>
> As far as I can see, 6.18.y needs at least:
>
>   0977715850 ("smb/server: introduce struct ksmbd_transport_write")
>   49f6a48586 ("smb/server: use MSG_EOR for async interim response")
>   c0632d2010ff ("ksmbd: track delivery of queued TCP writes")
>   146c3fc654 ("ksmbd: keep retry timeout clamp bounds constant")
>
> The first three don't apply cleanly, and they touch connection teardown
> and the socket callbacks. I don't know ksmbd well enough to vouch for
> such a backport.
>
> Namjae, would you consider backporting this to the stable trees? A client
> that stops reading for more than 5 seconds can get wrong data in a
> successful READ on 6.6.y, 6.12.y and 6.18.y. I have a reproducer for QEMU
> and can test patches.
>
> Thanks,
> R.
>
> On Sat, Jan 2, 2027 at 1:27=E2=80=AFPM Greg KH <gregkh@linuxfoundation.or=
g> wrote:
>>
>> On Sat, Jan 02, 2027 at 01:07:14PM +0200, Rani Hod wrote:
>> > If a client doesn't take data for more than 5 seconds
>> > (KSMBD_TCP_SEND_TIMEOUT), for example because the network cable is
>> > unplugged, ksmbd gives up sending. A part of the response can already =
be in
>> > the socket buffer then, but the connection stays in use. When the clie=
nt
>> > reads again, it takes the next response for the rest of the incomplete=
 one.
>> > A READ then returns wrong data, and the client doesn't get an error.
>> >
>> > kernel_sendmsg() only reports the timeout if nothing at all could be s=
ent.
>> > Otherwise it returns the number of bytes sent, and ksmbd doesn't compa=
re it
>> > with the size of the response.
>> >
>> > Treat an incomplete send as an error, and close the connection after a=
ny
>> > failed one before another response can be sent. The client reconnects =
and
>> > repeats its requests.
>> >
>> > This is not a backport. Mainline fixed the problem in v7.4 with commit
>> > c0632d2010ff ("ksmbd: track delivery of queued TCP writes"), which add=
s a
>> > send queue of its own to the TCP transport (about 300 lines) and depen=
ds on
>> > other changes that are not in these trees. It is already in 7.3.y. Thi=
s
>> > patch only does what is needed to keep the stream intact.
>>
>> Please just backport all of the needed changes instead, otherwise you
>> just diverged from upstream and future changes will be impossible to
>> apply as well.
>>
>> thanks,
>>
>> greg k-h
