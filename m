Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476141;
	b=w+GnxordDtaLYRTVw/9XHbYVsU5Nqb9hFrVBzqdNRidUwihQKzsn5qmh9DEi3AsVz816
	 FOOx04aFZXiKeXo2P0IfcilGQxI2FbIwNUq3zDv7fCz87m9If6LeqmE5a5c5C6bX1VN5a
	 iLTiaFRFxXndgxHfMfmXL5jEA4LU+G+3fAaRcg8ZuFW8Obd9Jy4Mq70YY7W4I4KidDS+j
	 Jn+h+iC1z7/71C410dYinAgx8YNvc1hY2Sr3nbk+sZ17JP/CihrC7dC6GxrIHcgYKpZg4
	 QauuMEpoywOmypC1fc1WUNlEQKF+sZg3nJtnaPeuIJOjYaieuv7yRj9lxD3uOJcrAiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
	b=M+T5yZSCS04rSP8acRoMTEwciCatnIc8CJyEMUrz08HXnSUshcM965FUbcWeo15N2z5x
	 eTXzKchhoIw47619wVfLiwkBjqW1j0rL+ZcRxe/HoCM2BUYyPNeyH8m7wNCJIA8DLtAAy
	 WuPhoLB+WcjyD/Kl+lIXh0OVL7txvJ0C+dbHx0rX4hDcNP+naKzC3tEVwcQaOLUeMOw7x
	 tTJ5sozEF5Dt7kB75j2/7UW8j+9ki3pwJidD0Mos1/gSYs6vW1u3NkRQyVTT0cf0R/4NZ
	 0FRsJ2KGoIAI2fbC6FzMa1r1U7v5dCNrXGniaFGRFxIWMtBBjIGpKdnAmdI4/MMbItA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60742606A695
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 13:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60742606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=px0vNEIE
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so30850837b3.0
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 05:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796476140; cv=none;
        d=google.com; s=arc-20260327;
        b=s2RZOj4njnywsoKreILGZHIcDRaw0vf2OB8ne3iPJynKXe6Xq+ymFlroWjX0DJSjd1
         6f4wcMbuiLmnDu6l4OyxBcnuarP58ZXbjLa8pH+oviNOmGFQfcE074zojsG+1dAzte13
         aKEkzZSRLQQbEhumh8chdtJRNNCNc6yR0j9qfABeexMS+5O7CHX4lTzOuaidGlgSYdAy
         cE0UDGmaeJohq732XaKeFBP50iO2NkfxdzGi9724/qIxxoEgjFAIUpmINafhLmWZc+Wi
         va+hInZ8l8/Hyb0GcxnMZG2tRSb7CY4Uby/FSb1hOXyoeUJbU5O0hNQXeofEqvAe2UlX
         p0vw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        fh=ip/SxY91yqvmlCU24KSCgQ8dLgHA3CVMwboAl/mPQTI=;
        b=nP5q7E6AO5AQ59xxlE2NiRX6OQ4PJx0f67nvvLgccy7Ol5/yPk/vtoX0QBGXFHAa/2
         Huw+TtQZAd2qQFM34UTZPkM0W4kOSlvUqYU3svGQBx1hZ+P+JPLiHwtw8JI6fQImJdm0
         RuD6nFcTqVWSYOHTtk+QwQH4f2njTmCHZmLXZb3eXQQqZ3VK+98dzDkOje9zyqysh/l3
         +LBlPh8GehtI5Zg83JgB+oNzGn8VZsUCk1fwsSSFxPsIlChyYCrmeQIcRWVID2zZFkMF
         C9U8IwwWVs67Fbc3jRV/hAgx+bFtuxMmdeQPzs0yZHD/THU/ftEhHFqZqauHIen0NMKC
         dCzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796476140; x=1797080940; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=px0vNEIEyQqss1RwBAZ15vFLqwN2jD79pA6JYXYaZeEToCd8BcFwOEoHDxoXzmWJFk
         QaVNsMS8i12YAZYPLmAQdLlVdiAPFNqk5qwTIXXOoQiXehII5U4IRXUhY3IUK2GcQg29
         CqriZQDxXAP5F/b5L09atjy4VM3r1FRqcq92cI+KQlFaUpETCISj7ADOyEEI9KOSM7ww
         UuxDvVbdpQ+UY/uQKNbDj/A2t8pYiHd7a2TPYfM7BMSdH1z1CLZpOIIqRyzQ+PGGciZR
         JgoiSRRe4K2dFwj6U9ntvLRuMES+w5TpcQJvaU9U9nS/630jEC+yvCSAc6XysF+gfpSR
         D9iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796476140; x=1797080940;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FnHpLIahNkev+luwC5WeTFiJLmBf4pcdFtPGWw2bE+Y=;
        b=Mb5R8tyf++sgezFz5dj1wZP5fOc4gHpS1oD1uWZ1R4XcZnkYY8ndKTOa2HST1kqQr5
         1HTebKG0OrpGik8jG2EnMqPpalGTD79EXBxiANdwqQMn66qI6+OBhGMkFNjP8O+2DziI
         vpOf9+HqM4cyQyqFHXLdLU6+ueKuU+IoKkvnNei68/nUrMCeBNIHN5sm+NP5xj3MrT/B
         5EaEZ+b29Px3J08q0DEurqzy7qEoqpWOV/xjJeQcJD+4FVlRHIAjlxgF+j9GkZW0PNxO
         MnVZYLdHY1aXa2pjvoR+4heZZZQJ3wdcZsSpFHLOgO7ytX/ZWnv1mth346HeC4OmsdCl
         HLsg==
X-Forwarded-Encrypted: i=1; AL+hErEl8HcvNiX4r2rv+d3vQaoFtaD/AFxvldAM9eCK6uszAEj7bmpIUneLMYuGMNglajfUGdqeGc0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGJt56hvINU4WgcPdjGnW8umVN/3aypa6GQnik6vp64K7ERixyA
	ClAoRlHhT7pZeIl78voCW9DkNKRwld/7ohzXRcqVl/4lwnTcTV5f4LKt37m9xQyFYxB1wujgNzW
	R5qCzRMUGZ7R1ZGEUDILkf7eTCqxG/uI=
X-Gm-Gg: AZFdTZegsYj2TtDvy4U6u3//AeZrarYy5YYdJvE1tvzEEvLqENFBrYOn1x+18C8f0Bn
	ZWhgq77DKAQjbkowZzic2obIWvma1mmuFvQ+aE4LBhpLTUN2cbE5hpCb1vuyjdQD3p/pljLt6fN
	JbsczWD1OgRrtg1Ft5CuJHjcqLuWMUTpna9Voh9q98Lzwg0ZBwEy3Skvp8axzK/mFjFnyrF4qxa
	ZycthYEUTYhQT1ZursRsrZk4PrsKsqijzXovOr4JBocY5bb2YLsyOsbpohhXz2O3sopfr7DZwRJ
	TfGB/DaUFrQDKyVKr1wJQwF5ahqgzdrotPkp+mbU2N248M+wWkX0AtZnLCEzELUniK1x/QFD+k4
	OtQGmvYeQkVj4/+EoRi2/GxDc6DIbwfvPbCkaMk0o4fHfR2XGMRAif8FpugsUs68v/g==
X-Received: by 2002:a05:690e:4813:b0:67e:a188:101a with SMTP id
 956f58d0204a3-67ece08751dmr2546322d50.54.1796476140299; Sat, 05 Dec 2026
 05:09:00 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJJ9bXzUcYt5hT8ejxbFW0QwwHdQS=N_RmG8ZnU07=E2_L_P1g@mail.gmail.com>
 <179633199559.40644.16064698474384532671@jamessawyer.co.uk> <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
In-Reply-To: <CAJJ9bXzpEFk5X9=tT0rZYoSrPwgz4S1rPqGNMzf+aEtfsCVP8Q@mail.gmail.com>
From: Michael Bommarito <michael.bommarito@gmail.com>
Date: Sat, 5 Dec 2026 08:08:48 -0500
X-Gm-Features: Aa3M54rOsC1YdskKJz3iSZDyUbTWEJe3a1kqKJVvuo9GXFjcbrVcuSK0NktVBoE
Message-ID: <CAJJ9bXz-TWbBu2jFgneSb0VuHS1CsfyNJXG4JH_7nGHB7N25Zw@mail.gmail.com>
Subject: Re: [PATCH] ceph: bound num_split_inos and num_split_realms in ceph_handle_snap()
To: James Sawyer <jamessawyer@outlook.com>
Cc: Viacheslav Dubeyko <Slava.Dubeyko@ibm.com>, "slava@dubeyko.com" <slava@dubeyko.com>, 
	Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

> IIRC, the question is mostly about what Slava wants to do.  You're
> welcome to submit and take the bug, I submitted enough already this
> year :)

Upon reply, I see that Slava's IBM address is now deadlettered.  So
maybe the question for Slava is whether someone else at IBM should
answer.

Thanks,
Mike
