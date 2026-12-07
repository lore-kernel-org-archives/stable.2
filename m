Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646862;
	b=SdVzcwY5aq/Ue/81lt56+/F/a8A9JbAmqvMzwt4K/nRxJbAI8yvuFrKS9h7ChAWodEuA
	 OhKZqV5oPQpfbkgKtd8Ehla8WqQ+mmQ0oagngCZwfjqXy9VflU7TzHrbjnYmy53MFNOoQ
	 jSSq5eXb7DvZbEIuXyeI2RTGoSmcRTjAv+7awPMEsHtfYhnPaAY4+jgT+5MkVxMImhkdL
	 wl48edDDhqcciJl6pipFp8J1/aaZpmNdBhjGBmSWXohm9L4FIbQqf94FmBqQzHMVzfnLk
	 0b7NSoOgrwm0S0Jn1Ta0p6jhhXkVOUa9TDiwujEIayfeia8AG1eiVrBx2KQBy6GH1EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
	b=CT66uWRnmU1bSmcGb5I+SVYOC58tJBRrIuuf8GgXpqLOuAzWCsyZ7qkGHd0LXfiJNIfO
	 GBhKrbX0VspvEhCRwHIesx7uVDpHaaifLtY0maQnBqH7X28firupYFJoamoBe61Y6sYw9
	 qj6vYID4YspLeeKKXuAfpo5lOkJVw2bi4QbI+SH7I7Zb9Jcr4g+t6QhawO5mMaROv7Tlu
	 bKjf7CCmOOUr0ZaVp6uW2DvnTdgB7dzlhnTw+jFSF6t/Grmon16Fum/+Bn9GVOECb3ITS
	 OneoQ06IHVXtNSBxiWYMYhqyqkhwK6SWz+mr9yFJcLN9+xd4EuTrG7roshIYAf6BndQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9C8E606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 12:34:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9C8E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XDe3KLvd
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-385c497bf94so2125621eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 04:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796646861; x=1797251661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=XDe3KLvdaoXu9ubY4O8A4PGVgNrM1fZvBCrLlTtQ/Iyg4+XWM5V0QL93UKAmxknD+O
         vROMM1OMfU5AjAxpdP12fJD653UWPpUhQkYwvyoYmw9waZsA2QT/6wBDZzZzH/j/Z60W
         J/mIb9FyAEpo09BjuZw1mYfVWwQdeBehDv58MtA1l/waQXuloWhv5uDkrKkZz5izDgOs
         HshrWlKOectv7XNaD5loTpcGfC9mGUlq2ZIjocWAcpcmiO4yfYi+25FY7ibhcBtGgsnZ
         PszFRowlXJ39qsbGX+e5leRMoSX48MZqroxuKu6kNnBJlZh9erYlzX3+kGyN08+CPjcn
         dj3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796646861; x=1797251661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIAB0+tBaDVtldp+eHUgIvKvUy4QdRmob8PNQ71UQXQ=;
        b=DoBgyjW4net86Mw3/+p/9ZQim9VJvjxwkc+gi01N7YxSb+0Kg9tiXHMfbIl7ojBQG+
         q1R1stM9NrIhRkPSIw5D0dM+YzCImql46fg5bnVxzD6D6bwTZPq468ZDHQ6U3ap4HxJM
         XSLlS9HpqgMAEXCjBlixCSY6WVKTYuCDLM3ZuYjBmWeXj3ONguMxPb4gduy9z5knLKRG
         7HrpsajuIzRr4+ULV3fa/HY56+aFH0d13iEbykU+eHwuIwWUtVWmpEExAQXVxKtYxd96
         JS9HRmKD/e1duHMuMqWvZP+MQk4DnpANs9ICh5X92p60geero9YyYAYnEbMs9g7MVn16
         9otg==
X-Forwarded-Encrypted: i=1; AL+hErHb1oBqaOQKJVa+iJeK6j7xETzqomwfu25vflKzfiEWTKuOsciftJMkyqxfOjHhvnIq0SQ3Nqw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1CySDLtrjF9qENgpcDVk1NaHQsycWCpfckLsmeLLFnfJVgbPn
	uAALBbnyEcJsQ3fQpQm7xy/VDDcaEoMBso97EFDJTjYS4y8VA4/cgb0Q
X-Gm-Gg: AZFdTZfh1arJNBTf6Kjz4QnqAn1d7Bl9HY2FQUfqPj4YKLveadTnlesJ0fLmTwdNjSJ
	0zLdAGxMfJcrmdjmIHnmoD/xfKiHPAoQ72Tip4uE6WbU0GHkcPGhxQIWia3lQAfhKFoBNY18SAo
	zNDAIVXVXnzYX5jdw+/MDJk5KL0Lc+AxESj8vdZGw+NhSMdmTv6+I25YsZInHXot62GU9ioS0se
	CiPKr0lCBobcTVEx77XITdWDxkV1fDcm0mWbfWAyXZSzrIQEcwu7TN7ardmQcOOXrSedatcmwKS
	Rp5lSao+LYV0DBqK1j+lEOpFB4o6sl8alMZ9+hxg0T+t3CChAdOpbtaVUeo8VwRxBhTFlwt6FHa
	xfOcJf3w5eKjpEktiX54Z5i70ns0EBP+VHVgbEiEtGGBOxmqgop/OBppC2OxneFlwm8rlNrQvxc
	V2Bm9iIy3WgXrpLxRM/+uStBMc63hcsM7hiaO5uU49DlPxj2+CXkTnbu8Fb3/SxTyLMChARoi3u
	b5GAHlpjQ4eDKEYavUJxYOxu/luiTAgYElt6dut16ARInL9NWAuL9oYjMli98kWhCh+l0o7P1ku
	RIUxhGsMYQNELcK96J0jPFFrLs/m1VZ8ASiFbUMWIR+tcuARPl0rKG7DTPSEiRcK9WVMekQ+rWX
	oBAFqWeCypf+L18VNHUDN/Q==
X-Received: by 2002:a05:7300:d0b0:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-3875219a763mr11358384eec.20.1796646860752;
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
Received: from pragnesh-TP14s5AMD.. ([2405:201:1007:22d6:e559:6ee9:ddba:455e])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875226fa94sm39373451eec.29.2026.12.07.04.34.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:34:20 -0800 (PST)
From: pg.radadia@gmail.com
To: Greg KH <greg@kroah.com>
Cc: pragnesh <pg.radadia@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	stable@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linus Walleij <linus.walleij@linaro.org>,
	Bartosz Golaszewski <brgl@kernel.org>
Subject: Re: [PATCH v3 6.6.y] pinctrl: provide new GPIO-to-pinctrl glue helpers
Date: Mon,  7 Dec 2026 18:01:54 +0530
Message-ID: <20261207123343.9766-1-pg.radadia@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <2026120750-dock-shuffling-8305@gregkh>
References: <20261207035220.15620-1-pg.radadia@gmail.com> <2026120750-dock-shuffling-8305@gregkh>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: pragnesh <pg.radadia@gmail.com>

Hi Greg,

Sasha requested that I resend this as a partial backport of ec963d04ca86,
taking only the linux/gpio/driver.h include hunk:

https://lore.kernel.org/r/2026-12-06-1-daily-reply-0016@kernel.org

Sorry, I rewrote the commit message and used a nonstandard upstream
marker. Should I resend preserving the original upstream message and
adding a bracketed explanation that only the include hunk is backported?

Thanks,
pragnesh
