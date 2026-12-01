Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796146696;
	b=ysxsXPzlI20M7+nmIuedRpPXoZ/ZCLXn/zfbDuIc2EMu+py9tNRkmvaEqkSLuw02BdxQ
	 O4w/KKhdYljrtat6eklEx82gjv166I2oTVUxGegJg0nKOJBcAmIoU1//ZDEmHAwQX3yQa
	 Ewa83Qqx7orXZjDitBiNnbKteYunR9RId6uWqVldcqIPZJWrjt1fbwT3Lr8rlwEVnc+dD
	 to/QIam/RGxCSC2kifMBB2YkHslW38tqoByDeZf2s535qCChxS2iDwFw07UXhM026Pc/J
	 CNIpDiQFXAoZip/e5lGNKtQ9yTVKao75ftZWgrgmk7bDdkyi+53U4q3XIMMk89IAePg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796146696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
	b=j+JUI/EOKxS4Cbh3llBvP7PXx6cqeejenwi9ME/kJsPDX2g6OPEWEzJ2u6aRnhBALdmM
	 UBR9wRvziduRNirDIgRLv57xy5oNm78H2ZX108vdBYTJypw0lSCYomLC0byB4JErAxKu0
	 WO4vz/Jt8bLxOWRL7TD7UBM+TVvJ5nCB2OpWzznAAeERsYxyejQLqmU/iQOvxrwnzKm2x
	 lbDvUm1LAns5EiM/8mBHTF162CiTGBtMvNJmfgbGClD+7c1p2/D/vLBeSBzju6IJhKEfA
	 89OWX0UAhKd6k3Vk8EMjxccYOuI3uUGfJ/xFFlud5U+6YoyHTCLdWbWsX/s/eJVih1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B11D1606A32C
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 17:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B11D1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=em4lBWG2
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c36b5109e5so31236e87.1
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 09:38:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796146694; cv=none;
        d=google.com; s=arc-20260327;
        b=EghNvNusQu0VM6laXmxslVLbAa4/7aHeilEmDfSBxumfXzv5Jk5Y2aSQAVGdkXnuOv
         98C8W+gipU1K44U+J0I99rQNZ3IRGKjw+q5wtVdP+ebddwIRjqsm5jZTL5VdjHCK9ag7
         pES0IfOa5T4RlYZZyC15tNPod6c8ykojTCUGzZ1QrgDBAh/6cG9GuhzsAypoxsxqv+aW
         kJBPKnNMd9W+yVjpl2sa7lhtZgT7GPqhEK13eEOxmpemswS/a7KNQJv2zDtX7HGjYKBn
         d+Xzs5elx3reiB2tOAiDAYATTwJoA873PdRn1PF3RhuKyJUBp3HGmsPX9LSkRdsUD8l1
         6yRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        fh=5+mPjNPmBIhUJsR9u/n4HSvo6yfP6Dun/muEqhvk1po=;
        b=n2tospU1g9L6VXYArFeo92YXZb/dMVNyMiUKLUioesn58dZHwdlTclEPZhlf6XqG/C
         v7xpawzqinRoQhgjIRGOR0HtiRD3j6fgrlwCVTBTnz9F8a/NQ7pKfQdil+NtYGZk84pl
         kuDZAcKEgy1dd0gPwdTIwDCv323Ds17Yt4qhAUWtkOk+pmfpMw8gnuTCwGoOYsW9jyub
         xBO368iQeyllPtJClogMp365Q+gapJg2yQJk4uG8saPQTTlK668GAE38HfJlvwx8NIyC
         ZWnzO4IOa4Y8TaTnFUtJflYO24RL4+UvAqQ47aHHmu4u8eZlxIbQ37FylrTbcRfAoiYx
         XILg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796146694; x=1796751494; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=em4lBWG2l4gau4TmtMAk54jq5g0XAgGc4bBmfz2yFx0sse6SODXsEvjv9X/s1xp3/+
         7epS07DixrvbR+MYBQ2KG6dwsqxMQpnqgD/4BJoRK0R7ZvOsrs1FUdRZCQV4t0Lyz8Je
         f389F6e7Y20UxkZSVxPIi41ICgE4JwhwyB6+KvKxNcZmHtZiCIW3gZDga2R3YH96Nrat
         IAEp1zsSNQF/qU9V6CPUVFZQLuNMyrR/NJ/RC0nVwcFZT8XRP1a604D1UWALbLNZm20n
         ewuZbOAeEIrD/kVwHUltISYpjHcy/C0pT179hwqJncBZBS8IWbm9Eu+Np8c9lHlbTriM
         aAXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796146694; x=1796751494;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/em/Zo51nSSnyajpjNIClHIcH+aa7Alflq8kfRCiu8=;
        b=aKtjVKYJcUhF3mAEHGWTw0QbhVIvPd9/gt3SalNe+T/z8dfwV5uLlAcmcn+3xjWxtz
         CN1/aliRaRwqlIQS5kjhDW9g33KLMt7A2GPbV32Aap2Tb/Z0UgkkktAZh4fmiDOI95bP
         0oTSwiQulanuLT3MFhLXddS5Pj9dCGSV+uHmljJalyp+vEG3EMUkz+ewwboTM6R7Klab
         LTe5t5gJKZISFKnzCIkc4HEIQiVpD8bbugKeLnZAd8qVqDfO71NNf080ZVCmiIGfuIPI
         uAMDGfmqZ+LLka9xnSLXgIpSwq7AKcwc/qoPK/qJcuxDVeDaGDuAUbKd5zoUjSxbO8+W
         o2Zw==
X-Forwarded-Encrypted: i=1; AL+hErHfw/FmDzJ4GCc3Vyxg+DwNyFBpa5eTKTQszivcaK4S2mE8U6eSWVrUFxy6wQiWVo1AoFvAe6c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PjKn/bbL+TZ5nh5dh7DhOjrFSMRhKKtBXweJ7YhDpn+lvxGaG
	cqiBDXjob7oz17dwJowO76Dv1zssreOJXD18K5mZu+9qltp2AaEWM2o4XhC5wqvcSusI2URo1kL
	rGc/0eTnySwygpaOrBq04Zsa0I4yAcWc=
X-Gm-Gg: AZFdTZeA7OFmxUFYARmXxnJ0P7ivXtZxsSVLynJVr5MqHYLeLyJcSuqVklGM3qAjyLO
	OvUMxrdkbwR1JwTZeZ7snN0jx81RKstHTNqUtJpBoiDd0iW7WuAFEamSfj2wsTiEjOxK6zueixW
	nFJhLxfA/HjHEGJP2ddGrN+UBdGrroyZVWU10b7en9gqpG8ncsECgMMCheONem8vb78jj+m2rOw
	Qql1mYUc5uZD/3KQY53W9jyGsrQFS9INSq2I4lyIOeVwwhaL8nHHhYEfSkXu0zr4Vy9luUYAcF+
	lgElATINwg1vSzuY29HEIXG6X/WFuxD/kD8p57z5qAaP0+NtTMN6YzOy6FPgOm45pKsesPxdTTQ
	9UaT7dE3WBWG2CrtZCi6PrCTqrEREG//2Wul4ANDJPuk9Eo+bjK1se9I5qNfuT86suwu7buk=
X-Received: by 2002:a05:6512:23a4:b0:5bf:df58:d669 with SMTP id
 2adb3069b0e04-5c1bc69bf2cmr14058384e87.1.1796146693640; Tue, 01 Dec 2026
 09:38:13 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com> <KlrStotqSi2pajqlEaiobw@gmail.com>
In-Reply-To: <KlrStotqSi2pajqlEaiobw@gmail.com>
From: Arun Iyengar <aiyengar1990@gmail.com>
Date: Tue, 1 Dec 2026 09:38:02 -0800
X-Gm-Features: Aa3M54pRVZQFRxV8viczTa1KUlxHPFtyMAcfBlbD7pP4OysX3h42MBZ9E4giaZc
Message-ID: <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
Subject: Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit
 reader setup
To: =?UTF-8?Q?Jernej_=C5=A0krabec?= <jernej.skrabec@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>, 
	Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org, 
	linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Dmitry Osipenko <dmitry.osipenko@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Jernej,

On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> Which part of stop sending patch series you didn't understand?
>
> Nothing of this will land in v7.4.

I am looking through my e-mails (me, the actual person, not any LLM)
and I am not seeing any such message in my inbox. If I missed this or
I accidentally deleted this e-mail, my apologies - it was not
intentional.

If you would like this to be dropped, I can re-send later. There were
also a few other things I was working on vetting; if you'd prefer I
hold off on those too, no issues there.

Thank you,
Arun
