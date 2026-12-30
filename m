Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798636858;
	b=xBKN9l3aBpHDOn1FdJE1v2+t5jyEBFxOAQeRRhuml0DGGhl5dNsGPlcMrQZjvBNLkWJI
	 GX3fBLfhW4PopIUt/odYrOFo5mf7eENkocYetT3MOpn7spf5juN4JtVHwBJnvoVFyZYud
	 X90qZnq1pzBq/+HvDORIOCgECN+BLmEgmBRpvzhO66d2yuo4iI9RkIr9yZhoo+ZJr8vx5
	 i8BOPz4YMUNzhKjUOmFSACU3hzbP9rcfU1Tx8yhGwqrjxg3vUO6rSxErD9CX9NHrplFZ+
	 jsraNO3wsa7OPIHW0hnUk5LOVfl1AAwFGhOwRuOW9e4fxmNOcxjLhXlG7wKqxpyoRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798636858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
	b=YrjUNaTNI3zEs2aV+7qLpKGsiCXIVFPJnkpDTHea0LZKa1EiAW+hWYMnYcGfJd/Q1gux
	 2wqV62ET3AWe0ssZFEZ4DDUi4JkHrToi+GJZLeKCZQo3EUWmZBh9I6BM4Kf5tv6w84sEy
	 KX0iyg3hkxtPk+7R8aJ/EmJ7ALEVa2tmaNzlxrE+cZRl8sKXGTS09UWzCHO0ZIu7uD864
	 tphiDmCJEsCNUmi1cA+JF+SUuiU9/A0XCJ+WdDl346dFfQDpODTDj9+5wg5lph/f7m7ZM
	 LcPkOb3bZgmWrW2EGAJXxA4vgieJShR88muGBA4zc9qnBfDeZTlQlVCbPm63zK0Mw6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lZg7yMz6;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1661D606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 13:20:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1661D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=lZg7yMz6
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso3129757eec.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 05:20:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1798636856; x=1799241656; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
        b=lZg7yMz6Fmt5tepMwkOEi8agvzbXvRxSx6xQf+Fy4SCTaJJOIIy/lOkdCgU6IFAhst
         93+0zchKvY/g5L3uxI6tZPFBi59URx0VsT2CSzIbfqebDoWaqO0q4OE5/GL3F+Cu8D3B
         8/UhhxO0yOfqQteI54bZ1GJJV80HQrXOwf3KrBnICB4SLJ0LPvBLOM81rhRY8Uy2XQvh
         zdLrZNLOZtVbBbyAg0g2FnzWbW/T0L7fbuk6YCuorLjXNDHC006TPNalN8UaAyUKSdpb
         gm8cK2Xu9qxcRuUeC53pjWdthiM/SfjDsi+q+vW2Cyq8/JIGxVp3nCcOW+0yV+VZk17i
         uCBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798636856; x=1799241656;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xCZV2XnXy6qvOBzM0yQDMfKbJdOmAFgrZhylEY/WgGQ=;
        b=dC0HhKYas8Kb/rgAPXKIn27b0yxhd1XeMelyyDKpTJ0LUF6Ndu/L9zuLhgC4Sysdix
         3jQFXQ/0Uen34pw/vimPWEfn3eFtr6r5at0fIOQi57WCF9B3cE4Pb+Z702CT46AeNXbe
         XaP+yLeYNmgdBcMzE46FYQLJcZPxsd99ArEM7hOAF6UKQpbWpyc/VG774mS/K5tjsmpU
         Fqjhv5tuhsGdreG3lJHPNkMPxO/qccGR9XrKYfAkOMaB1g0tGZ1lZYqZ+Av4x41X2viE
         9N7qzZRsTCljLaL0fT4I5yTlkfUlYFWcrJT2d+C5O1GcSN0xVcyIcY40I8KLjOG+MYFs
         /y8A==
X-Forwarded-Encrypted: i=1; AL+hErH1zAy0uqSSz0Pz089lkJerwfzyzrAAgsmS8/SFpEG6yjU4wTWNdR30ZfdKXZhdsk5zDGwOUQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHwSrM8HX7GYUf1VpK8kUZ8fWW2IzHwDyGslOKkq3ZjvQ1aOOG+
	Dexw8SqC68ZkSR/sBkyWav+f3QKRKq640tY6SmiSvubLPmCG0DOYxIAt7x+0WtcPdq0rqOFk2gv
	yc6E6fY4=
X-Gm-Gg: AZFdTZdCf2qD171CfDwsnwzMYU4B+bTn+sKAnkAtsDSWtRt2tSOCSbmCOT1C2G3/NfZ
	2K1z3Lvvek0FdHVrtu2tFk3QF/vuYjhJdAQBE5jJ/iEzuG1Iw/HdLHQuSL6DX4vc3Z3un2CUEA7
	Ldo4eIvKrX0tH+pg6ZG05vcoyZA8OadYnPtBDm6ZujMOggogDmhUWKC+4GwwKYqvfLOXjfP7bGp
	/OE9BI2CNPpF3Xy39abPGWrFczhL5k4SopxBilrlnCD7jo0tgWlkID1LA2jsXMTJ4WIRmnJV/gW
	tVbE2IqhFgO3Boq7YL+1T5n95j2qkUMnuz3OQ/B42O0XIfL+zY+w2OK5cL/kEbCItFRnQ9knq97
	C7mVxRvKgtaeQJ7O+tBCkZA7mM2yA7BAn+qfXjp9whsFFbTvDkj0GLnF5FgQLwhdCWtOkmUTgUD
	K+6fz+Qw560+91nLveh5mym5tzX2w8qOhmVKMTowP9hzECw10Av/0JwOZk0STKE3x4wqlpjcGwf
	1puM9UoWVATLdcAsKiyxDs28ZTGQSr8EmiQoS+WmxRZMilN5zxF2F+61JJwNu+xxLnQARr400Tn
	WLYZ0SQ23S6A3jH1hV5XpErR4jLG0nR9Sdi8rp9gHWLgPczSHS3yUzWZF9NRZySrXt6jn04rIZ/
	7G9+etYkQog/L2AeujsvDgX2ZNhb0eRx4yavx8CVdT7VpDwC8sppgEvFb5QnMIbv92gWJVDw6iQ
	==
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr35913883eec.23.1798636855689;
        Wed, 30 Dec 2026 05:20:55 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm48472232eec.21.2026.12.30.05.20.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 05:20:55 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: David Zhuang <i@dz.ax>
Cc: io-uring@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261229-iouring-waitall-v2-0-5f6509f55e4f@dz.ax>
References: <20261229-iouring-waitall-v2-0-5f6509f55e4f@dz.ax>
Subject: Re: [PATCH v2 0/2] io_uring/net: fix MSG_WAITALL receives with
 MSG_PEEK or MSG_TRUNC
Message-Id: <179863685501.19231.14997103511237822592.b4-ty@b4>
Date: Wed, 30 Dec 2026 06:20:55 -0700
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Tue, 29 Dec 2026 23:48:23 -0700, David Zhuang wrote:
> If a MSG_WAITALL receive on a stream socket comes up short, io_uring
> retries it to get the rest. This goes wrong with two other flags:
> 
>  - MSG_PEEK: the retry peeks at the same data again and appends it. The
>    request returns bytes that were never sent. (patch 1)
>  - MSG_TRUNC on TCP, MPTCP and SMC: the retry asks for the full length
>    again. It discards too much data and may never complete. (patch 2)
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/2] io_uring/net: don't retry MSG_WAITALL receives with MSG_PEEK
      commit: 4c25bd97ff9cfd044e7dfa67f0faa5c667ce84cf
[2/2] io_uring/net: fix MSG_WAITALL retry of receives with MSG_TRUNC
      commit: eae26529a6c2d16296a5d0f4c0a6214a57c3ce7a

Best regards,
-- 
Jens Axboe



