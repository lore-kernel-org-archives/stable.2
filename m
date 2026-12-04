Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796411365;
	b=BCACfFH4Kai+lNoNZL9BjdHeTw7lSG7r4g6hr4rPRTN7QOGyVy+up0O6LMiph8DIIuT3
	 8uN0X5PUWPiSu9SJw0igpSCcjY7xR7DOho/5pkeMMAo00Uz04weNejatdN3ftsDkkJk4h
	 QI0nqBmWWjqLaFs8kf8l/EQwm1m4pTYaYPSASSpry5A/ugAVpvQwheL/X2JKVtVDiiQin
	 jFLOI8d99BTszLVOUqpMh5MX8vYCcAeEWIsB8wJxAiGEkxIOhyvno5b+sl9c9J6ArssKb
	 bt+0CsZc9GSZlby7N4y9B6Ni/3s9rdRC8UVGBQm6NWHxUNwQ022/4mfN8JLatAPo3LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796411365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=7EgKNu9aXOXmDWMBAscMRWO8XKf7x7m55Wm+ahonF4A=;
	b=bgVJQcPMmWAtCVJhz8AmtVBocc8S1U/rWmzOX9y3IBrzCsbf8EBQPMWWY12gjAOJoWY2
	 A6XS1d5qYIumjqxqne4cZ2ummU0WEfCmJjrB1l0jkq/CGKADW0HyeriBZi4kDNhXlm5Ea
	 TtbDUdbPOyY8VrbbwrfCxb1j4m/EQ7AUqJIzxVGB1wdAydLLd3paolXCN2jCco+8knrCC
	 Qser+nmn+UL7LVGm6VOErv/I2868ocDu4wDtaVK5UKEHvKXm8MgGOtT2hW4Co0UEEG583
	 Pz01qp0YTu6+IKbGy86GnuiMqMhKwrXh9MM7mdJqC4257Tt2yqcqzupu5wGzDA0iFZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFAG+xMr;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED96606A32D
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 19:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4ED96606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OFAG+xMr
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8a052aff9e9so655799b3a.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 11:09:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796411364; x=1797016164; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7EgKNu9aXOXmDWMBAscMRWO8XKf7x7m55Wm+ahonF4A=;
        b=OFAG+xMr+vTs8Yei/ZEMTJ8XzNf6m+Ibou5jpRrOngt8mERGN73fvrfr6vjA9Taoxn
         /UDtGza4YnkpBiCxcVrDu3kquJ+rMhOm0TvgPW/NYM4IhAcyzqUfIL3v5OqJCoBWBo4A
         Nnm4TndJ4x6Z28W8I1ijKRWGqQBrxQi74h6lbfbFAEC4VzoRDbsqUGpxgOyNruGLjacj
         yD9NiA82wxCLakjX8exG9kihVUQ0e62QLlVBtfO+n1FaAsM098s6K/BXoKufALiChtAS
         A6iZ+r0HheYF5g8DAZ+Cnqpn/SIyU6GjQEJ9Q8pagyZ3HZEXPA2i9nuApG4EmyRYCvwg
         fHpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411364; x=1797016164;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7EgKNu9aXOXmDWMBAscMRWO8XKf7x7m55Wm+ahonF4A=;
        b=p3lYbCQ/8VBtUu6UDWKINOcS+lQY24o90DQ5QhSITW3PDIsJXoWVv/gQntN4r+HUWo
         /ZKSt5tKaO16lAZ9AvSLPiOWH9B3KDNrHqhOouw0UDqH+pRrvmBK+tXE8z/Csgekc8hm
         rE/S7Yl3vEX3Uatj0oYaSy1VMLfgG/oyDdir9y5CIzqt2Y0ITgZGDOVlt4wuyJQDrgT7
         9oPBS4D/RitiJFGH2k4qfUb4WxofPz9LWIW/3cBTIwL5klDhOPRqR8yoFuEnnuMCeG48
         9sRwNKJU309oiqfvu3rliat+EtdZU9SeGn5lGX11t1tCC228QaNTkSfEbIvF/NKfCdbT
         eYAQ==
X-Forwarded-Encrypted: i=1; AL+hErFS6jphjKbKJp3SWyVosw5PmUPdiMZybUe8irpBMG9doC+x1XpzbkUlJ76PaPgzA31hDmCCKpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHpjPsCRFvf2bORIZR4Z/9D2yyY9LD3IUX9J3JGFtFbblHvZcsj
	ZS5Ub3YZ4LqItJNArXuBEPdZc6i5EXHVX/g/gKkennHXl4i+fvoNPA5S
X-Gm-Gg: AZFdTZeBEBvuzKZfeqVo96tubec8T7hvtOzfrQLd1z8oCfKdqG4con3JufwzXnq3fj2
	RyrUCu6tUfjBv1dBuXnKrJDQ78j3zaO96z9KQznaZrnCkIilftGHViCjRfJNP8eqZsnmZTdG7hL
	wZLCfQEcZd7B1i8i4BLB7s5VqwOADLnNJDLyrMd6e5K71f2nCaZ1aSD3eKJ0mp9qdf4reaoP/Kd
	JP28LZKNb/LWhV76HW/55Olv/oE94TazEEarbE9w7YCKUiPktiv6w8wg0pmuKhxpykv1umKI76r
	kCGcT9eGWlz+Xbz2loRcQ0qxXjTXrTvCDu8OyJkht4KcG6ki/OSXYCdWFrlxfkUDg+Vbm7M5arf
	gtwtyCKWe2D2mL9WCnUEGePzsZwdz6CXlcIpsa7GBUSCttxKo1cFb2J/+D4kPrIxA56ZhgAOTqu
	WYNmpl3BFqmTQHUw6DjY5ycQ2EkvXlhxsUJRUQOG4DW9QZIt4s0Jle5qujhJ4dbY+36Stge8iJM
	dRQDw616jxaK6856+zmVEwJFQjLbOu1zbkGpGHUPUCwlVI+iNFarOK2M9rY63Hg+NHsoA8Wzaod
	6mR8iF1ktLoEL2YHu9ZiCuKojsNbFy5ttUMN6WeQJF2YYIu0y0jJ6Q==
X-Received: by 2002:a17:90a:e704:b0:3b4:f92:ade8 with SMTP id 98e67ed59e1d1-3b5e05493fdmr2657962a91.7.1796411364460;
        Fri, 04 Dec 2026 11:09:24 -0800 (PST)
Received: from dell (pdf8686c5.kngwnt01.ap.so-net.ne.jp. [223.134.134.197])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm10567759a91.2.2026.12.04.11.09.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:09:24 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: trigger: loop: fix use-after-free on configfs removal
Date: Sat,  5 Dec 2026 03:09:18 +0800
Message-ID: <20261204190918.1355662-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axLvTO2L7V8OmA7V@ashevche-desk.local>
References: <20261203193202.550807-1-0xbeac@gmail.com> <axLvTO2L7V8OmA7V@ashevche-desk.local>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Fri, Dec 04, 2026 at 06:50:20PM +0200, Andy Shevchenko wrote:
> On Fri, Dec 04, 2026 at 03:32:02AM +0800, Yuansheng Yang wrote:
...
> > Gemini was used to assist with code path verification, QEMU KASAN
> > reproduction, and drafting the initial patch; the final code and this
> > changelog were reviewed and edited by me.
>
> This should be moved to the comment block.

Sure, will move this below the '---' line in v3.

> >  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
> >  {
> > -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> > +	struct iio_loop_info *loop_trig;
> > +	struct task_struct *task;
> > +
> > +	guard(mutex)(&iio_loop_lock);
>
> > +	loop_trig = iio_trigger_get_drvdata(trig);
>
> Leave this line as it was before...
>
> > +	if (!loop_trig)
> > +		return state ? -ENODEV : 0;
>
> ...and just add two conditionals to each of the existing if (state) branches
> below.

Folding the NULL checks into the two if (state) branches makes sense and
I'll do that in v3.

However, iio_trigger_get_drvdata(trig) needs to stay after
guard(mutex)(&iio_loop_lock). There is no outer lock shared between
enable_store() -> iio_loop_trigger_set_state() and configfs rmdir ->
iio_trig_loop_remove(). If iio_trigger_get_drvdata(trig) is called
before acquiring iio_loop_lock:

1. Thread A (set_trigger_state) reads a non-NULL loop_trig before taking
   iio_loop_lock.
2. Thread B (rmdir) takes iio_loop_lock in iio_trig_loop_remove(), stops
   any running kthread, clears drvdata to NULL, drops iio_loop_lock, and
   config_item_put() frees loop_trig via iio_loop_release().
3. Thread A acquires iio_loop_lock with its cached non-NULL loop_trig
   now dangling, bypasses the NULL check, and dereferences freed
   loop_trig->task.

So in v3 it would look like:

	guard(mutex)(&iio_loop_lock);

	loop_trig = iio_trigger_get_drvdata(trig);
	if (state) {
		if (!loop_trig)
			return -ENODEV;
		if (loop_trig->task)
			return -EBUSY;
		...
	} else if (loop_trig && loop_trig->task) {
		kthread_stop(loop_trig->task);
		loop_trig->task = NULL;
	}

Does that look good to you before I send v3?

Thanks,
Yuansheng
