Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797996199;
	b=f+txG466drUBcEW2gXKpW/CYKg9u+Jl+u3gDSXwVW61Ek/DFDvyPmUh9zsa6omIyQRGJ
	 DRswAfcomqWwUrIULablD8RuNOV8A7gy8YmKqOcyAOyl02NkyqXjcnbOg772KcxLRBw7e
	 OEDrnOXL73QztmaUSkBtdkUfuUTjMtnPlZGpuGepC1mNUvJ3BAI8A8qxESgbTWvmamgIK
	 L6HY2iQ4rV5VXxVqTPS/f2nIC5hJic9yDN6PkPUZatuAviypA2oclLUvj2ErhnLqoH9xh
	 3SYKkZQbsWxGZAVkaL3kVeeN8/4yaf5hKRq3uBd4o9I/MhO8C4JG+Qu3n3hxH9DBQ0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797996199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Content-Type;
	bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
	b=A1hPmteVzCRMXmX1ZUJ3gsO2unwTPeneSdSeqAlBvpRDkvBH0y3PSrbzHlXr5ssZy675
	 crL+d5oQT5LX2qgRvolHIK+IrCXP+BLtcZ9ZyuOXXeRLEP8VXSuJfP7Ls+3iJzKgf7tme
	 N8iMyGmAbn0nR0I11fx/nEwgBUUi1v+LgSFyaZD6O8mtDjxmuJl/5I/TetERJKFjm7C9p
	 /5vunecMMPipgqmckxX1we/jsumFITPDvBr05W2EUEEwm1Xw9c+TcIHeTifb6kS1tl6tz
	 noC8gNvIefFvUuhSEjv7UBpv0Y/65Le82xRv/4nEP/Kft3cqkYZHfhiXOqz5hzZVfLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6957606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6957606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XIWldwYa
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-681f81f3580so1269968d50.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 19:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797996198; cv=none;
        d=google.com; s=arc-20260327;
        b=BHC4pXNldRbKUwv+EerdpPRbpE+llfg1Fer+Ionzub9y7Q7oawx+elEF1j01kIlPwO
         qIvKEp+3hLT40GnuIzi0eQOk7Tq3hRefmsYo/31BxgoPt0Hjyvs7ao12NAP+JKD9PXKz
         J/057+5d/rbIzNSlTVGOAXaDLJz+TQctatwDwBxJZDEFCtis4aa6oPxD5zoUscvm/erq
         YR5ysWju5PE/pVU3tF2ZWIh36imQWMr+dxdyWhMQKG9tdblExj1yZo5CEmPfcCSYb5dG
         d7VBoeQrLKlZahp7Cyj0b4XvvbYklNwc6k6FH054232J3eqqLw/j2+13s/+ezEFAY0ns
         cNyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:references:in-reply-to
         :dkim-signature;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        fh=kZRDXPgmddXLAOzv+rQVuApUOw/k8AwrkU0RAnyOiLs=;
        b=TAFr2dWQeqMpOSpfx4jZhGfJotDeJvB4QeG0q03sz5pBT4vc5UyqrD418teWSWBUtw
         njXyJS4X+GV4U5liWml7n0k1efNP963iOZ5X3tKNsFGtmVAH7N9lko/5Ad9rxZA5h4Ni
         bL6mCLwH5uxiZFxnRefYNOP7xHqpfPsCPY0hZ4PN/vbP8YL7oTD97yLLkkEvBsQ4MHhe
         GuvAO8Fx1T6kgYCw1fJSgX8XaxWn2BfxMor/7Jp4EN5KXIgBXab6M8vDpAvSSacuRj7q
         w6FGNH9W1Nu/oPeFlVMRWq/SEV9EWM95V8psmVBfDWDdJEmJQJ8BMaphjJuJI1yao6ZP
         Ol/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797996198; x=1798600998; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=XIWldwYaJBxO5V1zBMTOPx97t18UgvAK8iC3PRx0OP9W5rBsy07idgonl808M+ha9p
         Km+gm4KR+5gMhjbl+hE9SRx3Leqjgv2KZFVSbrFDOukq76cJodUUvNNMP9CxafXFrShT
         gUcSfNV219fw+WXmFbsO9LIqhnZXVbd2bRNoYDsXePyNevqkiXk77fEtajQ6bkZ1dUwg
         X2/gtWQfHHXa6N+ZODRwCl4EpNrO6hx6ZnVFqwYsthvBUFRLOw7zfTVEiWmuXwnED2Qv
         ZU2Y8yYwWJi5PwwiiyYKrsEi3tbAZD1nrEEwCbfOBIRRkG5MbjaYJwbGFPH0sE7XNNtN
         55eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797996198; x=1798600998;
        h=content-type:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=HcuPF3Znt+dOsdnPts7qFOOPAgIJK5aAVP5CVIgoGMg=;
        b=vk6WPNFtV2zb7NUfsh+aR/4aRi7AGH8pRvIw+WnyosTj/PlWNzQGkVlfZRsHN9T+Kg
         dvnlBXYMfWlMIKDeJODRFtcQVjkSH253Xsf/5l2Bp9zHoPD6Ccc1bwZ4UsbZO+Drb128
         BF3MCf0NoE6NgoKdA6KmgZX46qY1IMKSK8jmZhHsb9kMa8jb0y0rMITzdi2s9F3rCw5T
         tdvrXhOFp5+M5S1tuzdFPrPfgs+4KUxIfiMfUwSJXunSTkAMgmSHcdOHxeeHDFigVlEw
         9bsGyUfw9YkbXAhJaf8N621Q0hUNru09LHHYFRtbf5Hy2EtlzS0NM/enGCxHkHhQ1zVe
         0Amg==
X-Forwarded-Encrypted: i=1; AL+hErEjAUkK0iz0kfA/WAtSZs+dg0eH7rpswRcaexaBrtg/m8dieIRB04PmV0xfJHMQ9DXZqEE8SdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDRzWTHpncvYiu9iPYBRI0AB2SwxtVdYwRqqYC/9ftDi12fQ32
	OFEzuyGbwkR7nY4qmbWPUFFuzfDNXulVGTpMM0NcgxAyTf3FkHiEqUrmNmYJMkrSLThHspymQ2f
	b1Sz7TuEKiEiIglMr5KuR1q0U57MLrjACmWkaz/24shXZ
X-Gm-Gg: AZFdTZfsXJ+k0G+AsbhCQar5SqLq/NARSF9oCkTurchz2X4O/7lAMbS/oRt2PsA1Ff4
	nGFkM3efepEfb93IaEbMVWv3ZKnkAY2pFXIQ1KyV8ehzkU37QxtBpTn4tY3HFdooLxFIQkCLVUc
	Tt3pCQu5XjbTUqO/wRlkobGJdZGjlQt+Rk5LeqCUCtdrhzPKIVcUIzRBhvk5gzDU2wUf3FjZmx8
	Kil8oAnN9p2T5CPACrBWutK/T+sm84keMJPTcOhMMgngLEqz8xRclk/xpZXNi8K9veUnl3ZF99R
	dgTTGanBbzyHXvX/bkvuMbOn4SCWqFnu0RevzF24KNLsiNOogOuSU7MJ7bOWXokjUR6h2femt56
	Vz6uMAh1/Le/ZvJl3lSwBAW9AzzZuZyyfLyPcoH69l0dPCacLDqTIUqMz3vcJXTTnHRQSS6ovxO
	DjmqjM9H6kuE88JNXkqpY4nSq7A0M7n9IfWLo8o2CxNVM6PzshJ+6n6svC5pp6m1j7KkVFJcl/A
	vKfJNRJ20v1+EWMkf4/1uhQ8WsYgH2jm8+ud3tMQQ4=
X-Received: by 2002:a05:690e:47ce:20b0:680:c374:8ea3 with SMTP id
 956f58d0204a3-6820e997cd6mr1107453d50.4.1797996197761; Tue, 22 Dec 2026
 19:23:17 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 21:23:16 -0600
In-Reply-To: <ayqae2076puN6E8q@ashevche-desk.local>
References: <20261222111101.389-1-luob87709@gmail.com> <ayqae2076puN6E8q@ashevche-desk.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bin luo <luob87709@gmail.com>
Date: Tue, 22 Dec 2026 21:23:16 -0600
X-Gm-Features: Aa3M54rR_ZUbJI5aM2-O53xQLtaJAEHMPgCWw1NT7lJzpd19-Mzm44Slw-POj1Q
Message-ID: <CALa7h7EH85YCS8jvWZGapHv2Dap0OouE7OY82sMvMnvsj2W-xg@mail.gmail.com>
Subject: Re: [PATCH] iio: buffer: protect iio_buffer_flush_hwfifo() with info_exist_lock
To: Andy Shevchenko <andriy.shevchenko@intel.com>, luob87709@gmail.com, 
	Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, Nuno Sa <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 22, 2026 at 05:42:51PM +0200, Andy Shevchenko wrote:
> Write message yourself, use AI only for the translations and may be fixing
> style mistakes.

Fair point, sorry about the wording. I'll rewrite the commit message
myself and keep it short if a v2 is needed.

> Also have you checked if any similar fixes have been already sent to
> the mailing list earlier?

Yes, I searched lore.kernel.org/linux-iio before sending. The recent
info_exist_lock fixes I found were for iio_disable_all_buffers() and
inkern.c (fwnode_xlate and iio_read_channel_label), and none touched
iio_buffer_flush_hwfifo(). The bug is still present on fixes-togreg
and testing as well.

Thanks,
Bin
