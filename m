Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225221;
	b=DOCh25l+TMKIee5kK6BWNFAtV5zxp4BsXCSzsAhI4hovxnsbmhkJtKbDXLQpVmtPHA2i
	 c3UcPhPJP8HL+BBwetODhZxjIHR5P3S7kshNkjXHYGHUlQsbo0dNTw2sLQGb4Nqd1N8QW
	 jaUSAfd6GTGPOk9xfAmMB6uZeKLvVhGHjHPE7Hma0+2j4EGITF9WreN6YV6RWO8Gl+G2l
	 2XPAaEA5ZsCYJ+bfOdvfSwC86+AFmhV+5DrLtxgJhNYuInL2n36KETBmRbiBqo8TQcsUv
	 lnvMNEAeDLKb1W1xV0ufjyko82i+CTZXMYdYkHnReELLVgq+2Mmt4jTmQSAAjkBx+eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
	b=K6IYdsc3ZkkXzRghsM5BLYdSUKiLkKn8FNgoOLB1Lsjxz+DDuwXQDvVl0wQQnapiNI/P
	 XhaTsf2AXuKwQ8b+tX1gIeV625G8qZwFW5qykRDoXBg0zhGNlsqzVHFrhkdO6sUsS4J6y
	 6ri2FaCqk5mQzql6cMP+g77VvBiOulAQfVovm9nh1vGHIG99Y3OFZVUsRDbXo6u2wc1w2
	 D+UUS3PLyzMVw9R9vOllqg0dW3JFolCyI8VGH6ie0CtwMBnYF3BndPOZ0JA4R6gsCZ4S2
	 9CghzGXjAFkoOagnmnF6u21uxIQZWJig+kpflllDuRkdI3wPEAjZlrIvHRLh0JlSt3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD7A8606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 15:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD7A8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CZY057Fw
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a3e706b5dfso8547400f8f.2
        for <stable@vger.kernel.org>; Wed, 02 Dec 2026 07:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796225219; x=1796830019; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=CZY057FwNYL887xdHmjNo7/m/1Xq1NkUgJYfO+YvhSGLsoo/LXgtZiyHkFzLOZ22z/
         2JG1xQgtH1x9i3ctJGkWj/dCx2zA+1PljrvaJ1rJOoJMGh5Fvl0wayqN2qFBkqCUTqnD
         SHrrVXAEBlcO0cyDB41LVtNE7NwMKpfmh2dO05tEU9jv81yNl7DJdiBaRs3yWQTNNr6d
         78K8XF6gEDIgJAZ6lNJMJEzWlw7W1TsWz8VNbBNOUDPx7DaO2QjMVewZWd5cqK24VhTJ
         PffrvnrtSBwuYGsx86aZXEkUd5YvO+nebNjzXnNTD/rb0M8Onc4PuY/wACxpqgeiEkSy
         BtmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225219; x=1796830019;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QjjZ/HsAzX2StKLbSZeRnaXg8Nf2KLcJ8KTBkN4qB8=;
        b=zj6VvrEN9Pm/trMrEoxwk6+zi51TbEwQq2iktob1YY6jXOKs+qBYEuQqjYJnpAAcqD
         yHjrGTo7Ytrdq/TXbcZi16UN4G3W9+Y7cxEpdzhFKiQfKx8IMjfHNe82yUYG8rbAw/Ry
         o4B0XICUd3CFSYMD1/gvrROQFSmBuNSduH7IWI68nRDuEQYRm97NXxFvcHPMtE+ZDlkY
         pBq7HUkNRkxG60IuCF1F0rVJaEXX/8H7dBQzU3vmai388FKsI5FurmqasWafkVnSoIH+
         YZEuUF9k88BArqNyCG2P6PxkH+7Xx8iaaCchzw8OT0Jninmb6RKtglQPO4BcNxnLASIS
         1+qQ==
X-Forwarded-Encrypted: i=1; AL+hErFgBQ4x7MAoGe5Imviab+0TJe6x8TFhkq1y6hswvNoF5HUjPGuhwJs1JXQ+7PInTVo936YoHnw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/1mHsGWmtHDTEC81PnFFBryg0YcUAa4PBoumxDs+2DsM+lquZ
	hxWyYRtECBG8XLliWqqLSuvt7WznW8MAbCkDg99BXa7o+f+S3PJj/aob
X-Gm-Gg: AZFdTZeaddK2M6xOPnt/MUn8L848fJh4QUiysw/nIXmbIWK5KSOmAvEeCPDOOJ6VD0H
	IV8J59dogXJY64z1F4FVI4VVlHW+ZbY1NzBo+Cc0K25cqro6JWdHSBkcpxI7/0UL5zlOGNxSXQY
	KJ9ROsckYCjUQawKCTmTt1ZlmsfowZxQf5VICzUkqtDwQCh/eENTB84GMkZCzxiPbJxcngQCpoa
	wCyo43Ir7BwunBNhnjPkDUkfF7+o/VfOrlQt4AbjzWqrj0gfZib+4858FfVc/eOtZVbe62Mccsb
	XsM4Wc+Iq75r36KWcOV6k36VSjEKqUN2waJzTWvDDTlygBNRR98TMJsAycH6CJVW1ZNaGs0o/5v
	xKyc2cCWNw76YMzEvMGQ4nNwRHnRqMwR6GsfmzC/0FdJlDHHyP1BSZzSsB8eDdMRlJCvqyDqMJ1
	pY2rb0I3AI1yA8LW4Tqjepz/KeUYR7hZk54F+vsbGJX5VWEd/8OdWGrKKgJ8FMQJzhp9Pn/rPsh
	/CD55ZF7X933u+O5HHbNO6E/uqds8e1KRwyyVHIExFjyijLi3PxnLMe3TZp++ufjQNmK+ncBno5
	CDiXG1+jo37vfhOrjuXBc5oqkbAM767bfFcjju9bQhZ0Hv7V7hpQhqZFn9FKltOd1XRXZwNXzY5
	jK0YyVGzP9sL6se3bUCBYPZAH495USO8AsG5Jin8D0slLc2dxLykU57j0dWOUxJbaoSBZp1WxTZ
	DrwlCHNjte5QZvENBgUHI4crt6eV1dxF4euqZnyYvBZ/34Q0+Fee0u1fc6JZOXvYWNPzYg27LMU
	hSveRzhkUsEOKZ8Zoii3163VfiW8fH1DQqA91UPMLSgxZPItMFm1oytKsx0OaaC
X-Received: by 2002:a5d:5e85:0:b0:492:b5d9:f627 with SMTP id ffacd0b85a97d-4abb6eed70bmr71067351f8f.46.1796225218914;
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
Received: from jernej-laptop.localnet (77-38-48-93.dynamic.telemach.net. [77.38.48.93])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm80646752f8f.11.2026.12.02.07.26.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:26:58 -0800 (PST)
From: Jernej =?UTF-8?B?xaBrcmFiZWM=?= <jernej.skrabec@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Maxime Ripard <mripard@kernel.org>, Paul Kocialkowski <paulk@sys-base.io>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Chen-Yu Tsai <wens@kernel.org>, Samuel Holland <samuel@sholland.org>,
 Hans Verkuil <hverkuil@kernel.org>, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org,
 Emmanuel Gil Peyrot <linkmauve@linkmauve.fr>,
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
 Dmitry Osipenko <dmitry.osipenko@collabora.com>,
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, stable@vger.kernel.org
Subject:
 Re: [PATCH 0/5] media: staging: cedrus: bound and check the bit reader setup
Date: Wed, 02 Dec 2026 16:26:57 +0100
Message-ID: <FAd1yRacTxWZWCQiF0QQjg@gmail.com>
In-Reply-To:
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
References:
 <20261201-b4-cedrus-bitreader-v1-0-678ded51faf1@gmail.com>
 <KlrStotqSi2pajqlEaiobw@gmail.com>
 <CAEy9hNXVgYK6gWCzrK5eh-_SX8Q-UyHkVn7RLEncGqUszBzJAA@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Dne torek, 1. december 2026 ob 18:38:02 Srednjeevropski standardni =C4=8Das=
 je Arun Iyengar napisal(a):
> Hi Jernej,
>=20
> On Tue, Dec 1, 2026, Jernej =C5=A0krabec wrote:
> > Which part of stop sending patch series you didn't understand?
> >
> > Nothing of this will land in v7.4.
>=20
> I am looking through my e-mails (me, the actual person, not any LLM)
> and I am not seeing any such message in my inbox. If I missed this or
> I accidentally deleted this e-mail, my apologies - it was not
> intentional.
>=20
> If you would like this to be dropped, I can re-send later. There were
> also a few other things I was working on vetting; if you'd prefer I
> hold off on those too, no issues there.
>=20

https://lore.kernel.org/linux-sunxi/dc39a5fb6768ad667c79f004f3ff505ee12fa76=
0.camel@d-silva.org/T/#m679af3737f6ad2ce3ae21ba3f18ed3f349f0f888

Jernej

> Thank you,
> Arun
>=20




