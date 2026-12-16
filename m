Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797437080;
	b=pwCskc3NllM7HNypApkOsVChMDbxQ2EYRNkkc+pNi17NHMhTk3zXiCyFMzHC1RQuh2TR
	 qKEltUSiEA7qZrmQ76/3KwgorHTi8JnNJmhd+JZKP21N0CpP8zOBgED/CFlmFR0uW4o3d
	 agdTGXWyxDRgNCO30sSWuR6R/ELKIgwKJyzDHcgRnRPiu1uuqSu+qbGWrpeerCFO7pmFd
	 D6yFDB4fmYPCfArbp/nw9wtNTKwqVd2xfdI4tw8n+N5BNCBaarg7J+nVH2fxsu5Jf3bU2
	 TA7Fjd88Y3ZhLVW97DjD9CDyL/VCOeN2nktp7jK5ORueK5hAnVZdvENhCthGg38vQJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
	b=gUs3PxrUEykgJddGAxcAm00iaFVtsdILvUKrdMa6W+PS3QKHk/xwSPHwh1/lCk+syUZ/
	 U7AU5h1N5UFE3XHz6fPGcvr/whB5uNUVDTWFXq4ZYv2jWetrAZbsU+bo3Fvl+DLt+Z3vf
	 NHegS4ShhrA0rz/Ru6td8vGolvYk+Sewl5NUly9XMJkIJ9YodyHTse+o+/EeRw2ZNPIJC
	 zxzJq6bpOtbfggUi6YAi4EpCozhxEko0WV5LQBfBF/oiwhGH8nWqw0DvqT5GM8X+sIohh
	 OGnXF5wVX+R/LAWR6dnvLVjM8T9nkwFFCQTkJ0MNyYY4tJ1wEDecL0sDfcelnCeaNPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+KBA7Ve;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50738606A33E
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 16:04:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50738606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g+KBA7Ve
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a192844so346070266b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:04:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797437079; cv=none;
        d=google.com; s=arc-20260327;
        b=QTVD5Vfj1gLGkB0UoWNOZnio+g9txKi8soehY5YEQ8BFEBvC1UU4zwKEdwMsBx1fIR
         68V/ghgaEraontdftWABfwBxvK7PX3q7ifVuyjbGx6pHXtfUJenrTWj0w88dF/46Iyu1
         GRq9wixYjaoQtishfGbn3aC5ITsgcO4QNQ3+2l/FUEcIPoIHA8T/yTqknfSyMhbdlBat
         VAUNoCnCNcEGJVMMgfuV7yULXZ8yaF2arxX/eRgzFHKHERyZ/0U+G7wvRbGCAdOhxL6Q
         sGA3VNcRzE1LgbDAxrcG2hyf3qb+MA8yWbUNM3jZB3SQ/mj3WwDNybJ/lWHs2SNyvDIP
         uS7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        fh=c1VhP8lp0WbErOd/o7eziUrjHHCnJVLeh4jkjMCtHRc=;
        b=s4cv+cY7cFUyYeMCyAJbEzR9+7DffvjKqgbal7QgqAUGz/X80+6OH68Z8qRr5JsIJO
         Uwd7UJght+JJFj+eHvyEjfQmwcNuUY/iABHlNA7W2ByLxUdpyMjW27vILCRn0mhdHW1p
         QlxyeNbOTO5iIw0lba7H6F7ZA6DXp7LddaOOSAi51UBeJy1xwPGtdlCWuIlh6tWAm/AY
         JG6gSr1TGhr65p7SMFs8D6ivIoxjNYeCmVIt31wvh12XikvuQv69hK4JMT/W56MYmhiK
         4vKdhrZJ+uELaUaW/OrHPkTs2etoPWeC4Ty7exCr+yOdJ+2kjvQM8tBt/SeLbxKFoBVB
         qjxg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437079; x=1798041879; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        b=g+KBA7VedSo9t3EUBMAydwv4Rfj9lk9WeEiP8mMnNIy6Zqsewrh3YLnCHYQ/g1YShQ
         22GOfgIWc0oX+BfsHlQHxor8eb49k2ip7R6JotYvba6tkWBQufNk9xNKizUbeba+LrwN
         9PLjPrQOPEY1jB9jk+AbVZLGOABj+H6aFzP3aBrEXvQQNCLf+IkyHG7hSaPzc/8MylWr
         IlKWWu8DdKqa/P2Hz6EKWfrVrRTjd9apVbFOUL8vV+CfTYAQ5FpU0v0ZcXiC8Pj/QWi/
         LhYumAHQSv2x8LBIHS1BlhwRHCVJxjXVm4jX3i1//ZtWJCBs4UIdd/t4aDbT72CR4jjs
         L5Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437079; x=1798041879;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+djkMwHW+jPfdNoZAU3tt2wUIC/zezfDODnVg+pIkik=;
        b=iXvfmLrfJ1PM93E+w0mwECO3DexYffNq6butXbrKDAsRa8mu/xyvdGuHOhDA+wMpr5
         tqkdkj+93vIAYTd9EcHdRP664TyFkydcLD82ZJc18MnUOdk1wqSTRVXYHKj7EfjEKZjD
         9wF+1Irg+1jDhU5Go38PFC7Ye9KUfsyqK1a5Z5ch9w3gUNG92BRN25e4aW6t4jLYE3oU
         2ZPfx8ioeeMAX0IAi8G+4y/6G540zhMXh/GJeJgG/fhcLm9PoFH540IXt1V4JIAhwfwv
         FRT9M8nXm8E/m+D1G/t06WkJRh0Uk2Ci2twd6dyXr1qayQjmM3r1m6aWwT6xHAp7p5Q7
         c7VA==
X-Forwarded-Encrypted: i=1; AL+hErG+ggx6bP0wXMSf2YTPZRL2Cz0Lb2HwM9tYLO0giP6eFgWAzUdp21hXx8bVyRI/9iMXYfL6MNE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDKt0KnwtT9hf4A6TOBSRT4D6LBEbb5R7znT/6AAfX8r1iw9ue
	ga5hFbNg/4REXQk70s0gIEgbOf9FJyJKDy/GEFsTFbK1wRQJ+7+U/sP2SHs6/3zQAJeKAZ45rnB
	yaCyhMWx0j6STn+lR6TvUVeQROPegF6eZv1AH
X-Gm-Gg: AZFdTZeRe4SKvSuKamyryPpJFw6Z+TbS9n8qs0uFsrpSk2/I44Blgh1eCb9+I4BjQUU
	iDm6eEE/7A/raQCUypAB2Se/kGTTSsfhvFwb0802ybiwohIDH0N+MZJFEAaDxb0bQTkXOZBkVNF
	at3GGljwjtiubZL3C1a35XKUqczTWKqCThuVrYn9Fr7pEEA2yqHGmAUD+1X5xdzX1dOk2tTkLOu
	tg6zs+atD5rxAy4eM+xpomx1pKd7MUFwcatjuAspcAtnnuWddTf3Vp632jIMQt6+gExv3tmTJc0
	P4vhmQQ0IvrrpHuv8FoNCJ2olRbqlc+d1075OH5gfHLgwRQCGQfPuPKRZpGi7A9q4s7pQHXzvfx
	0U9MkwEQRqn5flBs1vVk1qtlBAwcEL4jfY4LP7uovpkDaT3vlnHN6A6Ki1WQpM9dNTmqc3Mjsj3
	/MaL07n3n31ZoyxF/r0r7NFtGrtdaYT3cFE5UmX4qb
X-Received: by 2002:a17:907:94ce:b0:c42:82ac:b6a9 with SMTP id
 a640c23a62f3a-c566e63267amr283033066b.29.1797437078335; Wed, 16 Dec 2026
 08:04:38 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <E1xSLiR-0003Hc-1M@linuxtv.org>
In-Reply-To: <E1xSLiR-0003Hc-1M@linuxtv.org>
From: DRIF ABDELMALEK MOHAMED SAID <drifabdelmalekmohamedsaid@gmail.com>
Date: Wed, 16 Dec 2026 17:04:27 +0100
X-Gm-Features: Aa3M54qV-eywks6tr-47RGARfVMGviCzlxT4RD1nUkHaFnx7ND2vHy_k47BP9I8
Message-ID: <CA+xk8n-vdF6c7ozP=oXsJaMjvN4L45gtkW=vvuVrcYw1WSbMow@mail.gmail.com>
Subject: Re: [media.git/next] media: em28xx: fix v4l2 use-after-free after
 failed init
To: linux-media@vger.kernel.org, stable@vger.kernel.org
Cc: syzbot@syzkaller.appspotmail.com, linuxtv-commits@linuxtv.org
Content-Type: text/plain; charset="UTF-8"

cc: stable@vger.kernel.org
