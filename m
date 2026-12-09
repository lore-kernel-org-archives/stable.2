Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808276;
	b=H5M+sJHcU2zPsbaH8MK+RBW8shpb9Ry4qlbz0OoFT3YDpNHSwjhYsQTkzFAZYJYjDbbe
	 0sgOlr99elujLZfFabL0FtpklsZkcZPy1COZKmRI+uSrs8jOmwSvQEP3IWaF40gHF/lOT
	 76mj2KqJS+Q21ZYE0oJKg3Up00cbB5fyQEa8Yl+/awIJRtnmZ9lSqRYlDDKzehCRdJ1cc
	 HWZq6dhmq0IoqLg9bhJFR9JuDDhBTNLT4J1qEsytY0X6dqtBYydVz4cQOydT4b8YQ+3B5
	 6Zx0hzwvFkB4yRdA5+j05wWtgitX7R0KsPYtQnx2TiOCWJOHT7ZwrmnhdnyU0svoUoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
	b=plB2Iys9xNZV2NtafxDaQToa7PpOOTZo7bnjaJvX+cyzGt0DUzPv6L9yO9eHiXm4xq7l
	 svkv3/NvxY4vj77Uo1LhaEHiNfVdHQpR/5HDNYEjxgcviFfERmWyS4fWYx2CrMR/T20Vb
	 RiCvd1JZfyyW8beoK58XUiJ/1NwaBExmSvY2YPDFHRLk5WfipZJUMY9+YMHpJkOuptJbv
	 P/TCgAlEaGruLkFnUkI3EOiJemMoMhBfkRd0HYhcUfBuIe3y7ClqFhRYWOa7GP9WFJJEH
	 AqM1aUM2KjEJmHZ4ivO8WwPQN6Eqkpkf226Es5LHAxkyiI230UK7PXwbOc/NE6j4dLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvnmwKpP;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E409606A32F
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 09:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E409606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XvnmwKpP
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so484798b3a.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 01:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796808276; x=1797413076; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=XvnmwKpPEgqM+w2MQetZXfhOR294jnk0GtNVPuQhUarGmysYQwZOa3YB0i9MqLsRlJ
         JmsJxaF454FfUPHXCVjqkT70Ny1WyuWgcwoQxCprD4eozU2tFfbuZyY+tEXzO5FR8zYV
         g+prvc2uBUjbJg/0uaFXCBBDFguOuTrtq1lbgJxv1W6Hcvx5LFX+DeArY+Sgn+8dCvfm
         t21mln4Ysjj2i6uzHccqDeA1vkA3tIAEsQga2+IZ7QlDUSkVZMCxQbBeexf+GOJYrCuF
         vHAi/pMPHvfbcJw2uJ/JpmDBf2/qaD0FFs6vyHXpSG2h7MO4vl+Ou/N0m3oFuOr3rsPQ
         ErLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808276; x=1797413076;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsPNCgXOFLcoO5c7q7AUy0QmLir5fnTmRNx774NSD1E=;
        b=q6E4qjF5SZa8tM/4MOQYUbnZ/vsmwIHnzXWstEq7r9JEOcbfyvvxV6SWsASljCLiV4
         iP+qyQ1kh24KxamB53LVYMY42soNwCCXaJBSxOwRm2D0ACWasA6nWvVfKrDgpkhlf0JI
         v9OCsn+mHEALqkSe5tSb1klSMu4ZxhBtAhYZNc0TdN94o9jZ8/Z2pBxGP/9FsL5sGxdM
         cFfwNKupYG3l6Yxrgr48o9mAgQuRKwnTQEkXJ3Twft0gYrHrXHxPZzineKsKts3qgDv4
         BsNlF3nF8GByx8LbAIkDrzXFFiYfhr/qvKT84OHjiFZjr5zYHo4r1GrZ8odMRUuedTFQ
         y9QQ==
X-Forwarded-Encrypted: i=1; AL+hErHYZDt9P91Scwn3G2NstDO4/DaBZyIAvXS2DQZfgtdUDtnMuNCoTQn6x6Um0cFpGGY8AI7NkIE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFuNvYB+nz8C5mCC0EtgahuT1KIYvmz0DtHllnh0us72PBQvgrr
	fnXHxwL8Y3w6QFrvvi5nLQPgKY1QgzFrdqqLWzbFE/dpVoZK6Whl/TYd
X-Gm-Gg: AZFdTZfYrqtjSKXxPbdJO6+7ibR238dYvYddqyu/co8y9DdDkK9tS0DSUAkQHPLS9DK
	KPkGfxe/lhWsM19JxaXCIexWJnqx0tPKKpW5Dix9RvcIOfk8MgOJoLmUui/jagG/l3UymJc01bg
	sIIZcqompuGZHZPWcwtFlW3HRewAmL4Nna6/Yqmvy05z0IhfOmKGy361SuEwAxCJhkNgz7mMuh0
	RO7Qu4PyTpD045Vom2WIyMMg1YiU9TwmBN6ioB2h4jERLZMJDHRkACj/jwx+bCkILzq3oP5Rff9
	T7XtmZ4ZfaRK1Wjzr8VMBpMFYT0C00hFvMSnVibGwMp/HTWSVokDRL/V9vo5DpzLLqFS9Mzln6o
	DWwXR7GskpFwUb+QL5q08zH92nPXmBfbx+x94dfcFvst8/P4ZfLRrRbLu8GQGcBzxe3AY8zsuNq
	YTy1tkPXN0duP7ZMxTbJQCbJEcwCXX165wD7KzEMDz/GYX7DJVmYSSPOuu57D5AGqBYDPYQaAv0
	VAUmcm/JOoTY8kMCwnup6hJitt484BNWEFOhC4PCJXAfvSAiBggVM+X0pkkUYsYjrw4NhunK2cl
	UyobvD5LCIZu0KB3fiHuDOVWdh8p5E8zqPimeURPBY/P3dk7BQ==
X-Received: by 2002:a05:6a00:1793:b0:8e0:f7a5:887a with SMTP id d2e1a72fcca58-8e4fbf89cf8mr2646546b3a.34.1796808275552;
        Wed, 09 Dec 2026 01:24:35 -0800 (PST)
Received: from ehlo.thunderbird.net ([2601:647:5e00:4acd:5db2:5fd0:518d:1356])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88ff213sm1313003b3a.7.2026.12.09.01.24.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:24:34 -0800 (PST)
Date: Wed, 09 Dec 2026 01:24:32 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Bartosz Golaszewski <brgl@kernel.org>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
 Linus Walleij <linusw@kernel.org>, Benson Leung <bleung@chromium.org>,
 Guenter Roeck <groeck@chromium.org>, Stephen Boyd <swboyd@chromium.org>,
 patches@opensource.cirrus.com, linux-gpio@vger.kernel.org,
 chrome-platform@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH 0/6] gpio: fix firmware node reference count underflows
User-Agent: K-9 Mail for Android
In-Reply-To: <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
References: <20261202-gpio-arizona-fwnode-fix-v1-0-3899179bf9d1@gmail.com> <axFcB-FEomsVgqOe@ashevche-desk.local> <76b37401fb46d112333b5490740b6dd1@gmail.com> <fr7g3fq5k32ihedzaalm64swytomkn2to25n3fvmnbqh2txou6@zv32bma5dr4f> <064ce56003fd08a2e4c8b5bb3326c001@gmail.com> <euxmula4n6fkp4qrlouv7tbdnypkjtsldydbflwwqkvmb57d7f@pt3swmapg7lj>
Message-ID: <9F67C7A6-3C8D-432E-A315-12004E0B389B@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 9, 2026 1:14:08 AM PST, Bartosz Golaszewski <brgl@kernel=2Eorg>=
 wrote:
>On Tue, Dec 08, 2026 at 09:18:46AM -0800, Dmitry Torokhov wrote:
>> Hi Bartosz,
>>=20
>> On Tue, Dec 08, 2026 at 03:43:27PM +0100, Bartosz Golaszewski wrote:
>> > On Thu, Dec 03, 2026 at 11:58:10AM -0800, Dmitry Torokhov wrote:
>> =2E=2E=2E
>> > > I'll leave the decision on combining them to Bart=2E
>> > >
>> >
>> > We can keep them split=2E Do you want to address Andy's comments in
>> > another revision? I'm fine taking this series as is=2E
>>=20
>> Please go ahead and take it as is=2E The only code comment was a line-w=
rap
>> nit in patch 6/6, which does not seem worth a respin=2E
>>
>
>It seems, there's a comment from sashiko too?

It is benign=2E Uevent will print (null) and nothing bad will happen, but =
if you prefer you can drop arizona patch=2E

I may look into how cleaner test the node (or maybe set it up upon creatio=
n) later=2E

Thanks=2E

--=20
Dmitry
