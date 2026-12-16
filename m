Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452143;
	b=YZXI0qX7cNj1kp3xTBh2PVIH1xyuRCeV4NFvnUHtGD/vO7n3INJv+3fQ52C6t6ziM5S6
	 bkNqBu/KNNjjAjN4Iia/OAn1EqFmhYyvy9ah3oLAf0s1ynofvMn65SHCCX88GX8/eFx9v
	 Sp/nBhOBGfzoQsOdr2+e4O7oENi9k+El8IosG3K1FvsqOmDUcA9tEWoaBrJqY+Y14hgl1
	 zWwPZBklaclPNtmENqADw1S6Iq/4DTIgRuXBIev34W7+1KRAvOskDA5f1ZJIAdhPa5UCE
	 JSvY6KC8xG6clhU+C5TcBid5R53W6C6G8SDDxlfvKhxhY3KKwJipSivtewNA65jPsrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
	b=rqT9I6aGlICVfpMaNBcoZCYznk/xyduBedKp94N0H/m74wA8z87XiyY8mb8B3WxAeHn1
	 GTdjS3gR7+DIVYv/hsTAFgvbxdsTN+LCgS02gvt2d3vYsf4mgz3RheL1jdLRq8cA+OWG5
	 mNLMJxx5CkUoQxSe8pMLbPUZratSSg9WBH9d8ZNDf6cQRmBqG0mnKfvQn8UXQOWn13lUD
	 wu17sDAp171xgTkHpALjm6WgVYixhBbto205fp1OxEtPvTswXiglqwHlkytMSyL7UKkfg
	 e3qjSDoXykuDka9gi4gBMmhhr5TWxxFYxhcoLfFoG6vxm4PI+u9/in1bd6Z+RG/F9+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FA69606A69D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 20:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5FA69606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Afesn65Y
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so227515e9.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:15:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452142; x=1798056942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=Afesn65YOrcWAAVah3mddsu3ZikfHYfBcx2ESH/BfGxznKT4FSjoXm2vhTfIu+AV/L
         qU4pTlmwdbGwELE5tWYAyyxUBYPSZHwYmPYGmkqjE6uJY/kfkkEx5lPDxzZuHyBDTzYS
         FA/eSNWkk4p//sgi4r0pqpMEJ7IdX5PakdxWQjkYOm0cSCP3/NXSRfL1AWW6Notsjy94
         RZbzSDfFtOAMdD/r/wHVu2JWoYa/JnVglwAAwxR33FTmENqqOdsNdVJay/GPivC1e6fp
         btt8ZfRHGh+lLy6SIkMhh+amb8KtR3KWiF3f1BfNPhkNIsDYlVUsi/kD0maeclkEZohf
         s0rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452142; x=1798056942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lJeOMfePmhHBZPdQJ9F4RMj9Y3zL3PmFWM/vJtVE0/s=;
        b=VmddACuZ7vDWwCMJAVLDHB1q2DtKMXq4elGsvoaK1nIsRiF5tkTK1HoZnq9p6RkWrv
         ZiamABtng2jHAjWUTD2x9ax8b6/ZAhwt+QpZUyR8fBh3v3iFu57tp+xEN/Fr8WVFJBo5
         UUHJeZUPXCoIQKtbm5yMQqso83QsxK/quwvTFnpiXnGPTcqLENCkvcIt3Bmm1vB3ZM+g
         2yioGkB6H/K8hT8CES4hVg5O057wG2u/cN/geJfBex6u3i809U9GHSTnF63l2c05G+fR
         TDgiQBZZ47SFq6Qyn8Qqc+6/JnBAKAweCqpETxiruQd47qCfKQFR1hfuP6wnBGe1uID0
         gkRQ==
X-Forwarded-Encrypted: i=1; AL+hErEE0fc0UKdgJUC+CzkcZ7P1lvk0CNz+j6gmVHJw47HGH07NStJm7B/gU5tTfJ+YhWwpPIdppVE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNlJxN6+RLFSkpWDN0rLyV+IjhfyhcQ70ftM4BafU8AHU28wBz
	0CIJGs3ylWsQfWA2aDvPB48ZfVmFFnA+2v4ZsNlAd9A/Yr/bBLhOgOfw
X-Gm-Gg: AZFdTZc1275ZJ5zEs+Gx+jeMTbeHCYSBRmNDoAxbXQkS9/0gWo1tP3GPuHVAZXwCwBB
	wqIOhownAilJgOscMighGCRRV/j0RrciJf47yDJ0/5h9DIj244adkyrhNteKbUO4KTKxfouBbMl
	ggqfTsao4PArHdG0wPTOw0otriHPq74yKkUyjAStaY791vJeuhXLleQibQnGuumSP1kF5KCFYY/
	ze8UBXhLjxPc/5xumibQJ9b9knYguZ+AHPhjAXY6DLHFr/aeitC02fZbNy2565LNnL0chQ9xA01
	N8gshxhd/p4JasaJS1plbhe0nibPvSOfLxKoPQHY4qdh6c071WCiNTjt49tywrz3LjPDzkqlNcO
	PCMA5+lTYUeY/44ng6zd8rLu9LKJTwAycTk8EnhYFvMiukzfScGkQedTbQUys57TRncTbNOMMid
	vMakjn3zpbAgGG+nMkrnklP0dr9fvMnA1be6I/CH38dVC3lJ0bWwbzQlG6rMj1mIVs8+Dl0x7Ip
	U/FvgH826QlieJVJs+SiKg3w3njezjq3h0LQMut9rp6gWxpFyBmEk+m0vxzf8mQywj5yBd34L0G
	XBBSx4FiFZdWNtvC9ZBQ1XPpytS1cVc955w30pC0DQsrv+OUyUHGTzLXF6X8MpsvwnXuYstZ
X-Received: by 2002:a05:6000:4550:b0:48e:f47:273c with SMTP id ffacd0b85a97d-4ea597dd98bmr5447154f8f.8.1797452141508;
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ad47sm8593968f8f.4.2026.12.16.12.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:15:41 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-serial@vger.kernel.org,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH] serial: 8250: keep driver capabilities in autoconfig
Date: Wed, 16 Dec 2026 21:15:39 +0100
Message-ID: <20261216201539.3614309-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ayK_bDnXynK8dUNv@ashevche-desk.local>
References: <20261216153555.3036905-1-angelo.compagnucci@gmail.com> <ayK5Ol0vfYbNjlWq@ashevche-desk.local> <20261216162316.3209205-1-angelo.compagnucci@gmail.com> <ayK_bDnXynK8dUNv@ashevche-desk.local>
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

On Wed, Dec 16, 2026 at 06:42:20PM +0200, Andy Shevchenko wrote:
> On Wed, Dec 16, 2026 at 05:23:16PM +0100, Angelo Compagnucci wrote:
> > Do you mean moving RPM, IRDA, MINI and NOTEMT to a new field of struct
> > uart_8250_port, with their own prefix, that autoconfig() never touches?
> > Would that be the right approach?
>
> New or old but used for driver characteristics. I don't remember by heart
> what's there, the struct is quite a big.

I sent a v2 that fixes the problem with a small change:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

Moving the driver bits to their own field is the better solution, but it
is a bigger change and needs more time. I will work on it.

> > One bit is mixed: PORT_16550A_FSL64 has UART_CAP_NOTEMT in uart_config[],
> > and autoconfig() can detect this type. Should NOTEMT stay in the table for
> > FSL64, with the em485 code testing both fields, or do you see a better
> > way for it?
>
> I don't know why they put it there, perhaps to workaround the same issue
> you are trying to fix? Better to Cc authors of that code and stakeholders
> to see what they think about it.

It came from 296385fe127f ("serial: 8250: Add UART_CAP_NOTEMT on
PORT_16550A_FSL64"): the Freescale 16550A has no TEMT interrupt in FIFO
mode. I will Cc Eric and Uwe on that series.

Proposal for the follow-up series:

- a new u32 field in struct uart_8250_port for driver characteristics,
  copied in serial8250_register_8250_port() and never touched by
  autoconfig()
- move RPM, IRDA, MINI and NOTEMT there, one patch per bit
- FSL64 keeps UART_CAP_NOTEMT in uart_config[], as it is probed, and
  the em485 code tests both
- drop UART_CAP_DRIVER_MASK

Does this look right to you?
