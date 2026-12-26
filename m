Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798324906;
	b=jSFBFvR68lQHIVW4MlK1SJRiv/O/6KsXD7Sb91hly701RkjTrxYjObwlZm7McgWPMmls
	 lFITIw/afkjcVvoT93HL6isIGop/WNFUCgg256uT9hfTnkecUv+8gk91eojINbRx/ZXyn
	 fKHxeAiOhnnBG4ZyxzOraVmXotHbXpjUxKF675hxAjmUA4gwja8AwloqvuI6b5S6Jc61l
	 obyN1jR080g5ZQjSWGToZCDh7IeLQCmDnIIcYJDRlaO0R2VU7qikftBGwWQ0kUEL4XJi2
	 9kA7dxMISQbdOjOEnjkr0XT28hjnBWLw2O27AP4LfN4sD7MqNS9sfEJyUWNjnncj0KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324906;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
	b=OqYDwRQwJPxH5B4Nbpxy6rnmNEDhOU7FNQDuLGVPyO1HyEbGd8b/w0Y5ulIwc8Djz3FT
	 QEVf5V+ONYAwWCdqbRVenIeBlLtu1UMwVa/HLUA1wP4Dhtx5U72JN5enQ3tMtFdEQJYGQ
	 +1LaTx/7tqteJehTTUnlZeyQKB4V+ponGa/yL9Vh1OoKtjINvPMmiYEb3ztFsKjOo1j1M
	 Sa03oUWiWahRUMOe8ealdlfbkK8AJG6q4F8u7mBMgHUn7A8E833YNFpN9nTr7Rr/m5E+K
	 udzbn786U14jgDuLNvMBVB9DfVk1vUPptW6+96CImaW+WFRjM/StHkDyh7Od2hzMoLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="cQQI/WPi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 995A5606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 22:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 995A5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cQQI/WPi
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d9f4089debso1194363a12.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 14:41:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798324904; cv=none;
        d=google.com; s=arc-20260327;
        b=Aaz258ANAzzNBr8O1oB7xf+++vr+meJGR5bfU2XYI9ac+5xhzpNMgh0dMhbTdNCcXY
         7iZJYM6qjPLf0Xp9riRzx30F/FX0zarfLxk+5LmyYNX/M9Q7Ibr/wHY3Y58aHA9LYhcg
         r+IXse7hM0ED7//BYf9iboCoFyJcKADnldh03VlmZ4LKc3ShOYU1nmBBGLQg39OfDSmW
         inv2ypjVNyNhDuhPHdCbz3/t4QKHyQpKrYV6iHX5Qk0H1TXx7Gpm3ZsH6aRM7IKPSDWI
         m2I5UO83UlfYQ5dvSq1oK6UNHMOXsMdAM4JyFGMRquAXGjqGnYPkNu6pu6QnSOsVkMjX
         xhBA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        fh=V/jCquicUTjx1LqcHb6OAa2h8eyLRwBrlOZysKWA6B4=;
        b=eyDQQr57SfI5UtC3EKwM9qpbX6hvqKoqu5/uolLQoKXwDJQtVHrawHTt0LxDi80+W5
         y4z9eSSFFO5YtjR1JhjWtiLAs0DWcNBg6PFzXb4Kb+ikRE/RNkIMnLTLfA0PdiLBNG62
         Rp8xbLM+ZJu3J093Kl8M+hlzqLVMhTX+dp0GL/RL1zjp4DTY72/Dn8O3GsVaofWREHbj
         fF3t0nl/Hgzz8KdPsQF/usk5LVQksfh1SSGUkuQhpmeBarWKkiByyBl1EuleI90L7p1g
         KPGRhEUwfxlxcJkYad8P/VYdOlBh0x33Ap83DmL4p0QeXf96KVQwIiwruu4pWrUgqpA8
         /8iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798324904; x=1798929704; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        b=cQQI/WPidoxahueaaj0Qrt0bmeEUjmqQEaIBH479IwGJfAb1yctPndyU/Ph3IM41CM
         oEjtzd+F1x4HbFxzau4m+E8CydXoO2RNIIb0JhIodPG6sagT9rIiSBfMQQmgC7JJu/GB
         7ACHr/GC22SpeuzYQoxMd5+d3dRLiYvMCP4eLq7ukYYVmDvVuXBhvZiiN9Sq5W/Lk77P
         rv/4gRkVFvNeogqVSLudwv4Mc5+PXe0MR5elblcMy1PL4d3wLqGHLWHAEb1zUmjeM9ZD
         w/52yPW3BkIQN0HuR0dH51NJAwlCnpZWmcSqxVbCgG65mX23u84SHIpMunO/EGT3z0Pn
         tiJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324904; x=1798929704;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mUZgQwcrzcmCzAt/DveUQby8mW1PvuwyyRM4yizpvSQ=;
        b=lNNUqyduUboShyeSCIZsRRVN3Ut21Ufc7VDx4aMGei5KHel+aP5GYdDI2mZ3JVktr8
         JXP968oRRmZefyi2GudZnDGs0IlW5ZrNjiqvupWxMKrvY/HxLrNbeC0vun7IwDdWJ9ae
         7/YJF5egoCbqOCq4qTqAQjyCoIKasagZ5sJ8vuqb8F7Yie41gzEmWLo4Imd/PC8/Kc6r
         Tjq03asEFfRwGRA1TFWGf31ioQNhDlk8TdLr83V8Zcs+eUSKvJcB5jS7FPsrIq5yKg4g
         eznJm5JXkzMBXIyjTpnG2s9p5Vp3UuZNLXRljyUQpXu1bKC9XOEWW2tafdBqN4miCWgN
         47NA==
X-Forwarded-Encrypted: i=1; AL+hErF3ilaLM/0MTRQYTM0+PUIHBuyQ51oyFdBrcWDpTtH+ENDiBfzAp3R6IrIXjKAo5j7t+ruq7yg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGPw+bhx7+5jfG3bywH4HGj3Z4kprI6vNjECrlTC1MZ6wcrgjns
	nl501IFWX7Ks02PUmlHrMb5t/PJDWBalip0gN52OSJpqpFU1NCucPH0brU7VYT6a1AgOteuK5tY
	615VunzZtlsFtV7/h+imaZzF3DPmdEAE=
X-Gm-Gg: AZFdTZcE15J2x92SQKgQ/d03IvBFlklu/HYIEj3i9aYMkLZrILKLUnX7PWZ22ewQWfj
	Xmpr6hSrHCDFsI8hVlu2CBDqshUz9QshBTdxajKnNmKWM6ji9wOxHiyF2BLWmGf4qcazC77Ercd
	fsfACJ23d1pjWbF7WMx6lotFfx6R5XwRI/tLCMoKFTcxUeqolj2yCoPdrjPCDpogAY/Dk1PPC3m
	0bVCF+KmyhhfjRtiPQBoB3qn5qMjPtJpsSxuxvJgGep/uFEsgxjUxpfZgJPeRvNZ8vnSQhxakXl
	xkJ5a4iXesr/9WXsL8UG8i04EmQDaAgpYnnBAXI7gjq9P+zIhYI/0g1pf5iB3UyKOSw7kzVQ+iw
	s6E6hfph1SQGHGm3gI/RVLMwWMJaGTJYRTQmc+a8hj9QkqXf+Dfwc0ll+y++W1oQdNyy1xdEdOX
	kPEPZ/Mh4YAvKsv6GgT5OVTwESHIEjI+yhm8QwdxO8uWc=
X-Received: by 2002:a05:6402:450f:b0:6d2:2776:d71b with SMTP id
 4fb4d7f45d1cf-6d2ffda1663mr8282910a12.29.1798324903840; Sat, 26 Dec 2026
 14:41:43 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224212337.66978-1-mike.michalo@gmail.com>
 <20261226222022.2948575-1-icb@fastmail.org> <20261226222934.2949939-1-icb@fastmail.org>
In-Reply-To: <20261226222934.2949939-1-icb@fastmail.org>
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Date: Sun, 27 Dec 2026 00:41:32 +0200
X-Gm-Features: Aa3M54rPMhf3kn5wDbTr7hjMMFwFqbifqTzQtSBTclPRCeafztgGSIX9psObiZQ
Message-ID: <CAO+rqLj3zB-yYET5u3oaf+Bjdr2Fts28bdirex+DOpx22F4ziA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: clear the cancel callback under request_lock
To: Ian Bridges <icb@fastmail.org>
Cc: linkinjeon@kernel.org, senozhatsky@chromium.org, tom@talpey.com, 
	chenxiaosong@chenxiaosong.com, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Will take everything into consideration.

Thanks a lot Ian!

Kind regards and happy new year,
Michalis

On Sun, Dec 27, 2026 at 12:29=E2=80=AFAM Ian Bridges <icb@fastmail.org> wro=
te:
>
> On Sat, 26 Dec 2026 16:20:22 -0600, Ian Bridges wrote:
> > I did not find any issues in the code of this patch, just two nits abou=
t
> > the comments.
>
> I forgot to add my tag.
>
> Reviewed-by: Ian Bridges <icb@fastmail.org>
>
> Thanks,
> Ian
