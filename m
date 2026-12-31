Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798717287;
	b=NYtl0CxImGHMY5Cc9K0MC+m5UqBA5ZUg7ooSVVcvBDrkeNSZA/FOhhRtAd0zD65naBdY
	 MkXZeO91+vjk8sSiX5ozUuskwBhq9CItqVqAklX12ZzIzfgE2pc2eCYc7vVJh6FwJhpQ1
	 0ghlrTgUaUbmS0D9g8//tdHel79W5CeJryRTZ5iA0G80ouMJEicUbyTCtn0XHdliTzzME
	 1lPLi27k+V0Qqt582TjDU5efjhJh6/HL2nfBpteSXaNEIWPHf20vKhcRs7JIRXWgr6ulE
	 f5da2qaztd2Y5k9JY+9e76CS8mlgtI1i9psQqJsn/8mlYX5yqPMQbEPXl9rEAjro/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798717287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
	b=cpCo9e249xd1MTlk9drIpLVZiIvmnrocaepy+BXW7rrVMGaa7LkiBFn1o81NFfFtUPc1
	 8TG53ZcB+ScWZamKfEnM0yqxYB14oGJHQyMbghQlVQALDm9cKbRRfzCda+blxRMGA5fW+
	 oJA8hWx5iQlsIstsL9rIqJy7WwarZj3RLI/V5YCyxwBV0pPmjRv5lGeaTOhru7NzgiFl1
	 T0z+oF+hb3D3e3hdcy8dhtUy/YbY5scGrl0y6gZL1VMH+VrjmR+e4/dCUwLhFWBHcc7Ag
	 IuYeMTT8IIqiOFPsWpF9oLzRPNbwGRbuVi49tjQfChRSoTJr5l71cVP0IbEn/qjEJxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtAoJe5I;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68323606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 11:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68323606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UtAoJe5I
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso14626218eec.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 03:41:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798717286; x=1799322086; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
        b=UtAoJe5IRBiRFz9K822mA+93/BcdI1UNQNoizqPJm6e7Ou7OWOEubnJQ3hARXdCoTS
         NIQuYV8D41Ooie6+OPIyRaArbxR+lTd4Bk5Mb+lhKUimFa8jz+nnjSwqFGEdHcrMZaZ4
         QGUaR1AkWO17epK9I+uxrbhZjjrpl/0oyZXRS3iTLKDq6EfT+qd52ViuTKJ7jQj6Sse0
         P9wPwL5oOb26bVb7T+DhIUJsq8s4HDKPZDtnLDGSK/vQVE9pwuCiEpeOB5hUCZjzlwKZ
         fW/1I7tPe/nBvj8bSFywdk/awZSw5/ng3HqgoSoHW1jhASROwcVzDsTdWuMkcrW4Tx2u
         gy1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798717286; x=1799322086;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jwSSmfuPybUA/54MC3QBqKZThNj+jwGjPdSCgMXg7HE=;
        b=PSRggQECvdP4QiuFZd4UvHAo8S51cdAxhQgVhaWPFzqOv6Ienq6J/o//WviOM5vNW0
         XTIAEE3e1Gmpop/uKDzb83oSFxb1Qv+kBx2XJ2SmRJpm0lOFt3gllsS0LZY1jOAplh3o
         8h1gjWd6f0JFd3K8vMOes3YJ0pyxxBqxtza1+VQBV7t9M5TA7vNtv4OUiXeSHbJboiKI
         HSPCp6mWl/ObtuVIKK4/57T8pcWgp8BJhEXSvIZXe5ihAri65rqMRbZFbAVh40SRF6eU
         /AqjqBniYTyP/vq1ae2dtsH73qSDNGJmG/h3thzWzeGbuXsXNi0QqG/1BXA8V2S2lunL
         VGVA==
X-Forwarded-Encrypted: i=1; AL+hErFeqITSH5Aiw0dLgC8pk1is0IQE3DB3SorIfsO0uszaifbnEvOCimQtoyMAlOnd0qKXoOChml0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEZgGD4Jrjy/0+fBDhZo+WqAQk5mvPIHZ8aD78gTfD6FOFObuXD
	Chv9mzdIbAqwNxzWolq1yPrRKloGuEvedaKwmJweNHlDK0+WehELbURE
X-Gm-Gg: AZFdTZcBvMwIgaLWHTNzX1/n6KXPrVBzo1pSu1gI2EwVhFEEAF54olQ2yTyqOdoUxa9
	PKnSL2UQQyB5IX7pcQpNCzAjUhjLZS5lFT4huBsar0OeB/PlagarotTha0iiGXQG9DMjvlS+PCb
	t/hMP/RsnK0X1/Vk4aEdRIocXmNMtRsorZ/4Tn7WdqcOLU/l98KPf0f5LtTrGRJCz/oQpx4wtkq
	+c2FGTKRonDSKl0Ugl3Fl8LMim1HfaSuqYgx34n0qNl+EmnxGmaT9wVsnsEfw5JjIuhQeFOR3A0
	8ThSsLXLHo6capUscrt2LaMGG/CE8Dgou4z6XDc3JYRXPHhsS79AAe43fsHpoKlIMypkKGhjtwj
	l5kX2DsCKYLnhwpPHofPx3CzHyJgQsWBEaB3XxWOtNqoZ/Rs9EyhXVLhOT4G82GW9mN8XAq9abj
	M/qdvEpJkYXCFaIIWHpvTVPcPgY4+fl3qYskzTbvsR3/IwJd+yXKhdm8yj/1Me5CYdi/5s5egdl
	PD9H3V1/5C7Yf8FlSnfGOjTV0ylUmH2yievCobB+mv2E+94p2ojomDYEgNeV6G7/RIeCNJ3YLpH
	RlWuIygXZAsDWYaIMcns+0H0xU754nG/x6euT4W4mlkhJ0+3PlleqTU0DH0fBzVZ
X-Received: by 2002:a05:693c:8809:20b0:38d:1c2:d943 with SMTP id 5a478bee46e88-38d01c2daf6mr27695124eec.29.1798717286068;
        Thu, 31 Dec 2026 03:41:26 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm103748318c88.12.2026.12.31.03.41.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 03:41:25 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Minjun Choi <sbfmt06@gmail.com>
Cc: edumazet@kernel.org,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	fw@strlen.de,
	magnus.karlsson@intel.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: Re: [PATCH net v2 2/2] ip: fix use-after-free of sockets when fragmenting a frag_list
Date: Thu, 31 Dec 2026 11:41:18 +0000
Message-ID: <20261231114118.466712-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261231105903.1151-3-sbfmt06@gmail.com>
References: <20261231105903.1151-1-sbfmt06@gmail.com> <20261231105903.1151-3-sbfmt06@gmail.com>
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

Hi Minjun,

I rechecked v2 2/2 with the reworked 1/2 and it behaves as v1 did. A
small point on the stable note, not a reason to respin by itself:

> With CONFIG_IPV6=m, 6.18 and older need commit f0de88303d5e ("net: make
> is_skb_wmem() available to modules") first.

I think it is needed with any config. There is_skb_wmem() lives in
net/core/sock_destructor.h, which ip_output.c and ip6_output.c do not
include, so on 6.18.71 the patch alone does not build:

  net/ipv4/ip_output.c:826:33: error: implicit declaration of function 'is_skb_wmem'
  net/ipv6/ip6_output.c:943:33: error: implicit declaration of function 'is_skb_wmem'

The stable tag already names the right commit. Note that f0de88303d5e did
not apply cleanly to 6.18.71 for me: the include/net/tcp.h and
net/core/skbuff.c hunks needed small fixups (skbuff.c needs the
net/tcp.h include). With those, ip_output.o and ip6_output.o build.

For 5.10, 5.15, 6.1, 6.6 and 6.12 I only read the source: is_skb_wmem()
is in the same private header there.

Thanks,
Vineet
