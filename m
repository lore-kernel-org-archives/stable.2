Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797231987;
	b=jcoccexocrhp2bTTII1J7tx1RlElElrElr6eMr6WFW6Vu+TK/I9yL87P2seaPYdfBW0H
	 wbnMe+c3CkTxPD5LrSLje1g7DCTPOYMyJQx+Cr7oBRth+A5u/YO7jGGJhuYnSq+NptRSm
	 kvuW9XtmCkVdzQSjMvvfQHTD5ANmB8nH3kauPWBiOr8C4c2pfXwvUjhj5u3uEVmX/UEjb
	 I/YRWt2qXEZI/j0W1sQRXISYrrJEOAKIwStyBFKlqt5FZloUdQELLBr47+wQSiH19cfWi
	 9jqQDCp1w9fT1r1A5NudcACqVhOhFpfEdcYbzLzgWFXAbD7kLGvVjwfUHHckf86klsQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231987;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
	b=WwhMzIblNMg1UV7l4isiaCkqdCTAqPnCR4HNSuzxmlqUG+JS6S7MZsLO44Xi+CtX+Quj
	 IhAabGPKtiZNWZQAnfJXtwiUca1T0yuR7HpyWZSe6k2Lxz8z3/2pHx51qO5aimljto/k4
	 xxCOwV/yvb7J03SrAhSlYNGIRt3KgHUcuOL9VHcZ7rgp4Lrv1G2YZKRTtO3ILyQQg1cec
	 JqX287lCKaO2ivEjWwqmiav49uO8AbG7EYuq6DND697BML5E1/XhDSvg0GvTL5j85i5mW
	 ETgnVAbneBxd464iqbEY+HyCFrxuTpJYvWhSbI1NvL9QvlB2zzAW9vmgSEngmZYA/5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB6C606A330
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 07:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EB6C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuWkcIG8
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so3121684a12.3
        for <stable@vger.kernel.org>; Sun, 13 Dec 2026 23:06:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797231986; cv=none;
        d=google.com; s=arc-20260327;
        b=FgqcorHgQcJ+R6Ybj1nQRg74VyZi+tawwxreIJq0q+IHdpOW0rUiX9j//cfDTUbtKz
         pwJtyFHd5l4qki+ZG5H5n3lVWRLL40D/9UNN2I+TG5NSvTfU1kJ8enGF7UBDlejUIcGY
         uPOiqQ8KGXDgscio1T1uXYSSqk1y6faw0w5njNTH5AaZ+NoLrLntSrvVH92GfNGyqx82
         7vJ1AWFtfKoXtzC4x/udWCoYyhzggJ1lXrafDP2sSCpzEcWUfsuvCbSNXS18rKYcGvhs
         jlh9EMk2v2w1VIEp6ay/7t3Qb7ZN104MIP5gph1I2HJxFBPb8F5cwCM/BXnHX3Hl97SV
         Btfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        fh=5Fs3fykLYETbnB9ymM/7+JSKziRhB1OoVKlMonmxits=;
        b=IRN9dpe5zDJMRmkx74rTP1Y4QYvNEYuMGUp+Dl7SnWb6QqsKm4cUe7uY1UzvCAGD5A
         /ZGv3ShX1T35/qrlsLrFI5821ahjQaTC4wCA7s8tSQzRwYaPVfIwlC8gBZCucz3hYBYC
         rLK81DU+Bed2H8ltRlzqaUthJ4RCM7bobhkT1t+kA05QZH7VMoPz30fNN5mK0BEUu1JV
         9dRjILK+Ru91o/FcpsXWKqGvuMunQ0ArFrxFC/H1gJBN9rdHWQGWeKuRQYW09+GQzBOi
         gYcJMVoLJPfE9/WQeE2PEwex1kD99cOLwY1viIZAREJ4FuXLfRQExYumiB57867nhYyG
         51eg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797231986; x=1797836786; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=iuWkcIG8sjAORZ1uM1MG4KGQctqTz2DRzKceq9iQKVvYc4ifgiYvkBoOYFqN+4tOJr
         jW5F6aSeDNa4YH+kqC+/KIOW4C4iWYZEk23ugYaxhPr6ha1rfJkFr3pFr4V1OznUs7jw
         k6ukw8jJmLjCvwMBLdbhWkRODIDI28uBA7/seZs2XtZN1/IPsoXFQVzXCUD+D1HbItu/
         xcEU5zsQ4kl1XLis58xQm+/dEmuub5St5/+jXct3KRLIPCu1nR9YioV/uuHYnH4scZiy
         u5Z/F0/pJDEWJzAk0CFkjZsS95eJF8Bi9+A218/5C+518n8XQxmxp3T5vDPfJTA5QNX9
         jsUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797231986; x=1797836786;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RGgNyEPDDzEm1A1+k5C4KA196+LSGbIbY3rCgynnZKs=;
        b=N3tqX/POk/58bHm7JblJJV89mOH9XgPEeIkjzEGQ7nGF25e3U8lr8uSc+6Fwi/PY8b
         TQo1/EX7KvAa9fnS9H5Hh6iPBgM8ZJgCB+s7Si0aiHm5Wh83lRd24R8finbpB+/h6D27
         Q5SHJ9oP9I83EfenqCdqGp76HBUSSfKbfY4iA742fWIp35Ha4Pr8meFOYYJNpgjOv1DT
         we88dqXOMCJYBb+bFqVVATrhCOpvSlOa+2SS6DwPp+76bfCzMiFxeUDh2B7slwj29ntF
         YJ7vyPKoJghf2j7F853OukGUsz9+/qDBUW1voKnhZidZ/9DVzTZZhVTWX3O48KXTiCg9
         AYAA==
X-Forwarded-Encrypted: i=1; AL+hErHpEdhDsiwDxFKnNtwGUzwuNVn6V26fNfwg/CImFIS7LfcdThvp9OJFrSoYk1fIlH9r5udrojE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRGYI+eKMT1I4JuJHECrL5GdLXatO6c7mBQBBE5nIg1hgXh7tE
	zhR4DnH5EuleIyqe4DR0XckRwMHkkHRr9+p0O8M/5Wq2DZ2aCFR7iXveHTEWmQYt38RY/W9+bEe
	mpsRQDe4s5MAq//zjNOON1naxPMUrsBk=
X-Gm-Gg: AZFdTZfeqXTQraQD3cAj+YMmYQMUsrPNcQrpdiS9ZOVL8IPahTLlO/PUiBQb0LfTAvx
	uAKzj74wrPAykt3YyNcS5xlirZw/ZVssTk3pO4G0f2NRZOaybyzhTbsUsdjIBP8zEMp8i08D0M6
	Or+hI6NLiZbpATs5DhU8po+KYdNktEIYxQ6FibrrGeV6zIWWvuwXDn+FtgzjruxjPPEyOed9/iI
	1WYXPSBQ9TzqkUpxlExdWpsq1XAsOQGaYvLAZjFOjK0wj4+L5v25U/wDiQ4AeeLg3AXAXzW5tup
	m0Bchb+bC4EHfuWROhOiWpuGAMdGdaJTfg5CHpV4ZE1k8KeT5MJmYVqMazNqqVcBo5W8O8TkWd5
	fwTw3V7Ub5fcRJ4iG72rca+QK75oByrcKSm9b
X-Received: by 2002:a05:6402:c714:20b0:6c4:faf0:111c with SMTP id
 4fb4d7f45d1cf-6c4faf01372mr950832a12.25.1797231985573; Sun, 13 Dec 2026
 23:06:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kbug-l033-v2-1-e3d4fa4c8310@gmail.com> <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
In-Reply-To: <CAOJNxRL9ZmyHx9ABp7quWqVM9sPy5eTiL5vboohiVUzWhd0cNQ@mail.gmail.com>
From: Anh Nguyen Hoang <anhnh.4work@gmail.com>
Date: Mon, 14 Dec 2026 14:06:13 +0700
X-Gm-Features: Aa3M54o1e9-TE_jw24NgXK8A6SMf2iTsuKgzO-Fm3LLKwMQplGBBCCUJgkmtI2U
Message-ID: <CABjBT5UymmOGD+d=3h3C2A6_MuRmornNvmTQQr30m3kAk_YKUQ@mail.gmail.com>
Subject: Re: [PATCH v2] ceph: do not copy unset bytes into snapshot file handles
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, "Yan, Zheng" <zyan@redhat.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Dec 2026 07:19:22 +0100, Xiubo Li wrote:
> So what reaches user space is mostly a kernel pointer; it may be
> worth saying so in the changelog.

Thanks for testing. That should be in the changelog, and since the code
wouldn't change, it can be added when applying. I'll send a v3 with
that sentence and your tags only if you want one.

Anh
