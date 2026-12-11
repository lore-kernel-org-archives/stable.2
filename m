Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796955755;
	b=KZPTFsdsWzPXrHXEIAoS1tnZDP8d1ZsneOWAVnahQ0F/twilrj2s2nfMPpOVo8SFkC8R
	 t9charV/CzFqrFISLm3UGpQjB/nsJ2zDrD8ApOIN0kmEOGObEALaDtbRgDqgUw+zrt4fb
	 WEoOP8yuEcd5Nm6roShcyzvDKidKGpuhBDaGD6QzoUypCj/JJf88JomZiSGIzMzuaYQRe
	 wuC5/IQnGgWmn/USmuaVFWDZhY5dZj1C4+3+IBp3kyLwCcKq2XuYE9PQUjoQHEeQhLNfB
	 rwPX7RWGh2FqUNgTXO58AFaXqRgO7VIXrzU/9IjIZVrsIkFjyVmtsCVeXJcMOvPY4yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796955755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
	b=xGEZnWNLc+zKHpxXM6psVCN967ysMZEI/k46XK7QLWJP+Uw4gqFwAciXtgYJ3Y9Rgrq+
	 9N/J4qt2GndI7fGCFXvys9wUr24WmVkeEDNyDBqyCTLVO01VSYUMqQQqNbE0RV9DuVLHd
	 78kIE1OJsHob3gw+hJYcjGWkElKGozOzQ4kXgiLtyUWGlBZkXaUj69q2TD8iTw5g7PCot
	 BdS+OXc9rX14elEagfSj+KPachD7hKxhlvd6wH5Bzjg40YuAu1VJU/SP/x63/kV3Fy8IX
	 pNZDJH8r2+zbkIDmNnmy3PDOUJlk8i7Xfn4KJbVAXYabbxIrPYkJ6gls386z7ficp/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LnckncD;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC6C6606A31D
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 02:22:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC6C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0LnckncD
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso231945a12.3
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 18:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796955754; x=1797560554; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
        b=0LnckncDPtzizmpYyu1UQd/MhEjyz1A/KXe2zA493dZYBlMVtULxI8FxwKg98LdpHS
         K6rKZt1/nWVgn9WJyYimEngZJlgRbsxeNvdpJfjvurlz/J4FXfdeMZKSBKwDvBvyPfjf
         daEA5YOKtTLoXmtYm3q/QZ5aGHASOxEz1eiRlKDpBN9XwnvR30agEzl0J7hN7+grcH6/
         q4Fs8zVNDIgwuEQHvCpxaqa6H+mfO7P5Q3r0wI6H6x0Pj9A6LysU851uH+u+lFs/x2kJ
         8rzfHUynUaZZqMS0cE8h9wZUhA4qaF0sTtRn8NXyufyozrY1bnU9nGbRAeZ+zDgOKxbL
         aaKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796955754; x=1797560554;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BDmM0XxCTUnzAOmkfIQK0ngOJ8NM3P9v1mUmgV9XdJ8=;
        b=0uVqIwH96x6tkh19ffvUhyDHatxXwcgNxuU9yBODwPTLRUNrUhtsDmANQqDY2bpRis
         hVJJAGIU2LyKnUtR7+nShjyXNb9GVxcfn25ochnF5Ys8aKqldm17zyMSmzUVO/PVprsQ
         KfAME00OuY7hFZagF4HWaChG7Vynofccx3ITFemBLqDPceYzqF38DSkyTGa5/Nn9slli
         1DE0/+cYKNvKR01fWRDubB4NEQNYnFUKpX7rK9Zcf/uE1VD26zsMknzD4UCbkAh6YWJ1
         17OjjsSZ0stAESbNVY0uPbA4vooouE7kGCc+9VKRJDloL4BxhLe6LJI3M6m0h1WQqxrZ
         b+Yw==
X-Forwarded-Encrypted: i=1; AL+hErGgX/bRRWu836ZsSvPrhkccM6PoJfJcp/Ef3F9i6JFzXr3ejLyje6fw8nj8prTktMJ2bPYJ/zg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/kSmE558HTEtAoWRdIbhjpsmMBBjNdAKhJybI2SousVUEYrcNz
	gGA+FzrIuN3YFJ4f3iX6oAdveSYb2IiyXTeB9cg3O9QMhGWJoc/6qYG7
X-Gm-Gg: AZFdTZdy/JC1kcxh2CZsvIMb20ULpdJL7PFtwBvbJGTYEfb3OowxAAjcDglpbbFlkd1
	39X+D9sVm+a03z6eVi0soNBiuYLat5ZxB0HG2clImyNt1szGNYjwcbLJW3VEbXv/gbYGLXUetq1
	Fw6ohKeLmTZAtHo5G0dICjmK0+QgTkd2sQj32xZegjV9F4dHYgTcw/FgH093SFANEcOnlHU9L2c
	MLMUfRK8vUaVuNoFCNwSTkeZRhE9tJ9RJXN4IYdqzW+s9Ob1o8gjgp4FK/mxRV7CksdTKJcUKr9
	KIyT/AeEh2ZRjEjUKQ1HOIMLaZRQIb2gtUUOlJD4Ii9UBL6E4/U3Si04LmYz6TJ3XsOayrhU3gt
	RmerF+s+Mb69WRr5GNr5WkP/SNPcAqft0qrfpSaFV/EUkbCt05OBsuL1b+6QOYY3euXz7qXspQd
	ilYKHXOknXATLL2So+VKB89NdcKIHi8BX8U12V5SudTFRO+sqpt9z6d0rGFv8UnOVVA5sGKFs/q
	nF7MiV/Qvm9j81dku7AheXYURmBg56PL1clVGHE9C0jloBMDmW8c3Kyi+s+dvHwdi3JVhYK9S37
	LEL3oufRZw+lWvAUkEzcOkhnqTdNtm6hp7l06BQTPaw9Jg5ec6Hc7lo=
X-Received: by 2002:a05:6a21:b97:b0:41e:7b04:bbb3 with SMTP id adf61e73a8af0-41f3218cf7amr1054476637.48.1796955754152;
        Thu, 10 Dec 2026 18:22:34 -0800 (PST)
Received: from localhost ([27.122.242.71])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195c772bfsm436789a12.16.2026.12.10.18.22.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 18:22:33 -0800 (PST)
Date: Fri, 11 Dec 2026 11:22:31 +0900
From: Hyunchul Lee <hyc.lee@gmail.com>
To: ernest.borowski.git@proton.me
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 0/2] ntfs: zero the old end-of-file folio before the
 file grows
Message-ID: <axteZ9aPo7utdxHL@hyunchul-PC02>
References: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261210-ntfs-write-pagecache-extend-v2-0-3d196ecae3a0@proton.me>

This series looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>
 
-- 
Thanks,
Hyunchul
