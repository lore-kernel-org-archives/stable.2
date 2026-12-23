Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798050035;
	b=QsLoSs8hYTRYSVREwA0FiXXQcHlTdKxfwckveGx1XpGf5j0beQwdcV8/ss5OL2xsBN0l
	 aNAk70FSA86SLP6s1CthptzRBkACTRpPO31NCvhGg/rNMqkhdkxf3fcOtzyRC8OYvZ3OI
	 WQ1YLPy/Ly3rNLXRrC2fAw1P+yb+addn1EoojmAs3D1iR1iIIAazCBKGu9L162PMkvUZ1
	 QmGMCnfVU/lRBqMmPdv+GEIQQjDi1FxGX7lXciiMCyx2itHu59IoaEouY8K0yoBG6YIDB
	 r6wXpil8bzpvVrYQ2clrTfyLNSZ9BaaEnGqMsy2m42ii2jPmnLsKzYxhewDvCsaO3nQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798050035;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
	b=SLg8bSsFGoa3JzBFrsiG45klHtbG48i6l7AG/MOTNHKzFfDncFsd64cPy6oIx/y7UoL6
	 1UDKtWoa3qasI+KGtIzM5CWasvOUU7ftLuCuFRPxWnRK5S67OJEz1hVR9iItPk4DdZin1
	 UDOq+ZIKvwoESWAboSnAxXeErMTil5j4e+8sSYbN6cXq/dzse95EVq9Cq+SRgtvN7RAMP
	 Et6GDcyLEBqG6QeIqdAoFX6KdwFoQn5KSD8CLRyIBYv1t/PLGXfP5DIxv9HDFy8tk0mxL
	 CPHJvAAagT78scozr0KBvjA5F5l/c1GRotsVDaL3EBzciMVZtFyBza0YvSkxE+TlwVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0188D606A334
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:20:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0188D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iA1DdYF9
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a3a7cb097so4110073eec.0
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 10:20:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798050034; x=1798654834; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=iA1DdYF98TGzu6+mvFwjPIXs47cSyLuyUllkI3emgEHTfJlcneNFs+dAQLOmKEvclM
         TM59TR9aag6jIhkkyxHi4r14weTfS21SsOoef2PicHWSDC+q3dEHAtHgCltjb0m3cHt2
         JYngg1rrbgLZBHh0oRkc3wllYj9T0Wf2Gp89oWVzsc5eeJGHubbieE9s7nWiLajFdY7d
         5oZ4IiNv/eCq0a1JoeMM5potDnMyErATF5iWH+x4PxkNRdmEIzf7Y9CihhErraDWP5jf
         waVnlWOHXMbSrSn+9cg2O2S+Z9F7FlPVfTmXGNRs5fTyPuaQdBSg0ofPQUl9Gb/6+csU
         Sl2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798050034; x=1798654834;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+xvSKe6VP0FY8F1xs23cHDF6fROKSv79K24nqgZKQ1c=;
        b=wUDUDNQr/UMCrgBm1SKhVO9WK/dRj3TJnhktp8SGcpSPOvMjxorwVZszpwKMA8szbI
         Kn+jmsU5fhkhVjFxYBWxdvCzOvUw4zI103iCEP/EoKGqwKZ06JObFfpm9wmo5UlXZKe1
         1KtqbebI+pX4PP5lmxK1Fj+79p3X1CDULsSGJA0rmgSbsgppx39v9yoBOdUuKVdTJUIi
         gny14XymzNOOLBp6dmWJ12cvvaARb2ZWq8j/mQzhnqurDAp60k6VjjBCzG4QghAhtwee
         EhlibJU3cs27RZRtbnQqNOUxKO/IS9B2H0S7YMKVrvpR5MtyYmUXTAbbtHL7sCywTvSZ
         ZWsA==
X-Forwarded-Encrypted: i=1; AL+hErF+6s959eCMDbIcSl9Oc9qg0c9ItOoUbF5eJb4L7bvkLNxs2Oy10JrXMVj2Lxaig9nInk8rAbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUD6vlJvyk4SE+kMJslU+f5hsOJ108+LJSULJQZjQrIGM0sugU
	mFGm8LReAfFyKxXcSqbicUGfi0zoy0FCu55DBmAtOoMXoMjyTKO0sywX
X-Gm-Gg: AZFdTZce3ZgXe1Xe3Jb+L6wWCJO3+LxB/RYSbEBGdzAnW4pLMGuO9eqk4789jU/B/79
	vuYtCxQ1IGJls14R28QLBpl9fqHzGIfNMiDwwPzWND+PGA2/uMUEJgflyhRtE9BoGAbmhgrIb48
	Bl6++plnMRHtA/rgxclJoVZpoF1JkxsOJVl2eVJr9HmawdnwVao7lShFkxK8qDAxkA5OutcP3Uk
	xwW9jXW/3A5ji13HCKW0kit4jUXrnoILWgg1vfNE2jgn/0PNtDjrj7bt+OLoI0aEF4Opxd3DY0B
	nO+1Xpr8Xc+ZuuNR8f035MfQvW4P0QhLeJ6sq2us3WvttAWEL+QPMhIr58FaajwIPRU9IX5FENX
	xqDjmqBStFN6Rg+VV16MHc5RqTb0haJ4/ObDB0P37+5VT46D/CLVtC5rVQKYcSAtg0tiuj8WqW9
	cC+xDesDeVJYver09UmH0QWmjwZlhghPhntPUo/94iid+PoGkCl68oOJlL3VBUM2COemO9c9VN0
	nLw1Tg3dOoXH9OxXDIk+vr6gW/N5PZCXUYwNaIClIJ/AGFW3Cbb8uzTYTQSnQf3MHmBYttk6EpF
	lnGqHH9GydNQqVn1slyz6pCA9ptn4P5RzpyEUOM4RWM7klGVPKN4R7qjwqVhli9aupyaF1VHu/B
	iyc5Mhim3vhkqCkTW
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr8244397eec.4.1798050033817;
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:4f41:b0b6:750d:5ed9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm43362151c88.7.2026.12.23.10.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 10:20:33 -0800 (PST)
Date: Wed, 23 Dec 2026 10:20:30 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Elliot Tester <elliotctester@gmail.com>, 
	Marko Friedemann <mfr@bmx-chemnitz.de>, Oliver Schwartz <Oliver.Schwartz@gmx.de>, 
	Steven Toth <steve@toth.demon.co.uk>, Franz Lehner <franz@caos.at>, 
	Ivan Hawkes <blackhawk@ivanhawkes.com>, Dominic Cerquetti <binary1230@yahoo.com>, 
	Adam Buchbinder <adam.buchbinder@gmail.com>, Jan Kratochvil <honza@jikos.cz>, 
	Christoph Fritz <chf.fritz@googlemail.com>, Pavel Rojtberg <rojtberg@gmail.com>, 
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v4 1/5] Input: xpad - flush presence work on
 xpad360w_start_input() failure
Message-ID: <aywQ6qp7P4hUbu4D@google.com>
References: <20261223152259.2165114-1-lee@kernel.org>
 <20261223152259.2165114-2-lee@kernel.org>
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
In-Reply-To: <20261223152259.2165114-2-lee@kernel.org>

On Wed, Dec 23, 2026 at 03:22:28PM +0000, Lee Jones wrote:
> xpad360w_start_input() submits xpad->irq_in before sending the presence
> inquiry.  If an incoming packet updates xpad->pad_present and schedules
> xpad->work before xpad_inquiry_pad_presence() fails, the error path
> kills the URB without waiting for xpad->work, allowing
> xpad_presence_work() to run after xpad_probe() frees xpad or leaving
> any input device registered by the worker torn down improperly.
> 
> Flush xpad->work synchronously after killing xpad->irq_in on error so
> xpad->pad_present stays synchronised with xpad->input_created during
> xpad_resume() failures (matching xpad360w_stop_input()), and run
> xpad_deinit_input() and xpad_stop_output() on probe failure in case
> xpad_presence_work() created the input device.
> 
> Fixes: 09c8b00ae3e1 ("Input: xpad - handle "present" and "gone" correctly")
> Closes: https://sashiko.dev/#/bug/linux-0c0def42-a340-45bb-860d-c99ba757f43b
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
