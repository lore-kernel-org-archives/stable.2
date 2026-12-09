Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796802957;
	b=mbss95XVl+gjU1AEKGf5922NOiRciQyiiderDBhWlMa5INdPuUcLTGWmIK+ylZr7SES2
	 0gpn9xy+Ts7VWTiZhzWST557vlLcDznlhLoEiVAuLxEYqlTVsAXKUvCZ6Ht8DrpZR5CQM
	 N+PsBZyfHJWd4lRFAjPxp/oXGJxjsggEGWR/5u+y1Cmx6n+gc/l58GiiUGVMm3qugqaL+
	 sE61I8Fy5rXFkNpgOpzQla1OvLxPET457TX2uGxtG9LbIa6i/e9Fxo86J0s9rVmXk5oR1
	 PI/m/gwcnaYOe+yY6gWS3aT4XMKSUZ3h1E/1MhDqKjyRV3Ohh5sBNf3ehEp6bKPqO8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796802957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:Received;
	bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
	b=u+n6cZtnxX0nfn89xtcPcWMt86aScCT4o9u/8ziVfwQVZmHm8c1Sq8h6vZ70VNkT2THK
	 kDwYE26vDP7SCf9rUY6FaFxBFnCpTH0ukoIePUdZQbJxSw14GzH+5qpfd3YCD/w+U108A
	 WDyvLjHwz86gIUuOrs5X+se7SXgzb36CpZZhrxD7uZzOmBGbwRaKe8cfp1Howzq+VFhjN
	 RDH+C2+uyyo+QGImzLDZ4zrxV2C/W4GW/YhimFseYgPZMyfzBUfniN3Mp8KtdSOKYt2NP
	 YuRzrT39ZyHwSU5cxouBu9Y82nTjqCkaeJw48ikcm0NGuncGA7cgCdD6Jh44Aqj/NMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=chromium.org;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Jt6hR3;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F3A9606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 07:55:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F3A9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4Jt6hR3
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1e3569cf9so240148b3a.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 23:55:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796802956; x=1797407756; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=R4Jt6hR3iUzpgDzorYQTCZLsv+u0YxpoN5gaKlb4XCD+OJ7F3PCdQSJsFL71iFNgPw
         aUa0U9FzBmys1Ks4to5eWoCZ5/6J+LgFXv77psoo7P3Qu0WBIxmDO81zsVxG5PqTNJXh
         NYsRrrOCfpjbpddoSeBfwSJYzjXCU3IruzQVl+R0WSiyr4ZUA5AOTL8gOtuof7fdQpnp
         ozLzslORF9pQasofnpm8qAMSrwvMas8xIbOgfWGCkEZnJCE++o8VFWN7nanU+ZHotmCd
         vSW13JtqG9sl/TGL1IWWJH3XWzwnSHNRX4TfhTv+eGAWfjz+0+8OM+NY8aeDdnEg3QIH
         hASg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796802956; x=1797407756;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D2cYhMARK6IdZMxeOQ+lXEVTSnS2V95sxBFBGoSfrcU=;
        b=XOrCVIfSJnwmOkGcyEPhQ3BrmQurppkVm1OrhWmyIurgJnHpcQhyKUkogi9N79n+Xi
         fJ1XF3+khQK7dS3TxLcJ2nMVjhTJGDV79aQoRBZp1B3HOYGBSvMmVZels/2BqggDjfDX
         FvCRbl/GfJYTVFUO46ZzLHvdPunyo/TvaOKJueIXBcDExvE5b/S27JcfM7AFTm0kaycA
         cpA+oBn1HbsUpeHwvngA8oG51ZEB3VSjAl/wFYkAnV24Xw9ycx9JXyX/JKvmbSq9DsKl
         w0P8NI54tATgES8/GMeNukWEO2RQsxmR1xsqPC1vj5wi4BMY4MtkdP9356TvvYHMwE4I
         LXAg==
X-Forwarded-Encrypted: i=1; AL+hErGQbfp5t8cpsPByXWU3wYsNSQcU1OU6KkQ0LQAX8BOe9hWxv0YS7vo99/ygSmVVHz2ch7vvWT8=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2/jfDiQUs4hholCnpBFS7TepHQ07buYyjdAz+fOngj2nLiA4C
	uZ2YlWLoQlWomcFZWgEzv0R3lkzMOoRwcYMysxbZf1r3KCsMCenA2wad22PGXXhfXg==
X-Gm-Gg: AZFdTZftFl/CwaCqT5XUbl5fWci/bi9f4NljBv1NVNwY+rIar6HD7/WKxbypwDpZvEH
	MQrhzYdEdPCaVLqUNhyEbC3BmxXp7z9zVpCVZa2GcDRfTSZgPLklrohyENmdF/pmdTIHXPv3qLf
	lEC0wEXANYUnKoz0V2PqZZXCZbJpCmwgFDSyuLL4YUu/a8oWAoKbYP9xxXKyoVRQt/9VCGa1nXN
	+DJ0hfKmrmJozmnc4lntHaiVtLDabLoe4O3HASK1hh9bAlPFouIt5HlghRSYGnTVOYwxWR9wIZy
	H734+J0mYilep+hR6S0e4kNqB2fUDgDN0blXVPkKin9ysCfl5wI2bhTyls7YQ1aBHATBS7sQ5Jb
	ADoXTIBulCNGA2WmygXl0FJLj4O5D5vFB3VgZ7O3ShQW/Bukg4ih9DxchmHctMxPPA1vPpbjFzz
	aacI+X3Jbq7nWvMNfqWr+uwQxHsqUAo/fFAJkWYDH1OfKH4w5KnC3RSMu3TroI1FroWCm3NzRx6
	oASHNlFe7g4+rt33BDx5YNY4bcyKsyIiDWaRZ9NNzgIaDcyNGoD8gDXorHZjztYlNfXCV8B0JCu
	06bOhIWlLTDDVBE/b6D/UnmIIo3OZ48ftgVjZknCq+FnhoBzP/w0LPbOegqknf9eIt6lIenh1HG
	+9iSO9INKai0wUi0SooB/v5rkWzGfNLcHO3uTnI66w9TAfb2YKyp9miSXxuAi7MqcbymsB/A+kj
	czFw2rP11+uLdOBuENFCp4/Udum7PaB0cX
X-Received: by 2002:a17:90b:1f8e:b0:3b0:a7b5:c046 with SMTP id 98e67ed59e1d1-3b86f7529a5mr2497318a91.54.1796802955170;
        Tue, 08 Dec 2026 23:55:55 -0800 (PST)
Received: from google.com (196.126.197.35.bc.googleusercontent.com. [35.197.126.196])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fc2760e3sm1191046b3a.38.2026.12.08.23.55.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 23:55:54 -0800 (PST)
Sender: Benson Leung <bleung@google.com>
Date: Tue, 8 Dec 2026 23:55:51 -0800
From: Benson Leung <bleung@chromium.org>
To: Shiva kumar Martalu Gachanti <shivakumarmar@chromium.org>
Cc: chrome-platform@lists.linux.dev, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org, Benson Leung <bleung@chromium.org>,
	Abhishek Pandit-Subedi <abhishekpandit@chromium.org>,
	Jameson Thies <jthies@google.com>,
	Andrei Kuchynski <akuchynski@chromium.org>,
	Tzung-Bi Shih <tzungbi@kernel.org>,
	Guenter Roeck <groeck@chromium.org>, shivakumarmar@google.com
Subject: Re: [PATCH v2] platform/chrome: cros_ec_typec: Re-register cable on
 late SOP' discovery
Message-ID: <CANLzEkts7y42ZXm+YqM2MvRqZuXSWhzSpope_PYvje+vfrztdw@mail.gmail.com>
References: <20261204093848.3212079-1-shivakumarmar@chromium.org>
 <20261207074915.918809-1-shivakumarmar@chromium.org>
 <axkGfaoLRS2avq39@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="emE70W35k918i48U"
Content-Disposition: inline
In-Reply-To: <axkGfaoLRS2avq39@google.com>
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 8 Dec 2026 23:53:56 -0800

--emE70W35k918i48U
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi Shiva,

On Wed, Dec 09, 2026 at 07:45:38AM +0000, Benson Leung wrote:
> > -		goto sop_prime_disc_exit;
> > +		return rey;
>
> Looks like you introduced a typo. You meant return ret; here.

A few quick additinoal follow-ups for v3 (otherwise the code and commit
 message look good to me):

1. Please make sure to compile-test v3 against chrome-platform/for-next
   before sending it out, so typos like "return rey;" get caught first.
   For a quick single-file build test (keeping the tree clean):

   make O=/tmp/build allmodconfig
   make O=/tmp/build -j$(nproc) drivers/platform/chrome/cros_ec_typec.o

2. Please send v3 as a new top-level email thread rather than passing
   "--in-reply-to" referencing v1/v2. Keeping the "Link to v2:" line
   under "---" is sufficient to link the previous revision.
3. On mailing list replies (like your reply on the v1 thread), please
   avoid top-posting and use trimmed, inline (interleaved) plain-text
   replies instead.

Thanks,
Benson

--emE70W35k918i48U
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQQCtZK6p/AktxXfkOlzbaomhzOwwgUCaxkJhwAKCRBzbaomhzOw
wpCrAP98KVx+y+svWisuGoDt+ofZLrcNnHQFYaXYrm2pNQlsGgEA0jM8+sdBgG/m
UH46yLkz2UMRveXE3kZMUvoFyQ5k+wk=
=lufP
-----END PGP SIGNATURE-----

--emE70W35k918i48U--
