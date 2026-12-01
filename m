Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117551;
	b=4N37S/s9Bv1YtWbN/Nukbw4QmPRpVHkGa85NzCm0rwYq6Xmo47SVGqsQbCqFFGFZgnhx
	 B25uXXI5+LmR5/9dxWZPWrpzp14AW0ZocbusGqjaQmsxQwrKbW25MwR7XV5flfZIrlMsw
	 3yO04bny/Qv6wqd31tt+Zh+kBKPIHw720nP/WpcoNlTTPcZrPei59qPnayOEuzvNHEqqI
	 7TtWfBHefr+ZqFqSJ1nuvFLeO99y8oSbkHqv6dV63MMCfbYbLD2h1F8Ls4QLBHtg4hk+q
	 Qnv7tgRFhny1dKMBbWbkn0nrrkIvld/4/JEsYD+GcRaiY5n/4wWIFvLcveH4Cz+b2Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
	b=lQgPTIEc4WAsuO2aPabjtBP3o+Nwk3z4sb6eju/ru1f7frNLtii/qGvIjCqouZogckhA
	 4pPMBCwgOHcb7Aja2j3wwdcP29wCEcIIRiwnSka1qG/3tPP33Bc0n2esgsRCoptBE0IAr
	 3KoXsTzz7qWVitFdhgif9+v+hk9InAiVvfHLwirojK5B4M/Hb3jCsRj6IcbJhyqcQ0EXd
	 UyeUxb7095CMm7E4iCMIp6kM0erTPEXKa1Hug263kjuKmLAH4TJrNgMcoZNbySRaWXwXe
	 oPJ9COzSf0qKXutreTasIXsmrFf+6JR+GosDgeezjF03EyCWEhmrWK9ORTF53MH3Fng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtR1CRQq;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039A1606A325
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 09:32:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 039A1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AtR1CRQq
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so79005205e9.2
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 01:32:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796117549; x=1796722349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
        b=AtR1CRQqzBpNZ8iwBnyarKkfUx0hEbaApayTJmqAS+s9tv6AQ08QNM704C8AUvopCD
         RbjBWZs12chPDxhMP9uzdBXCzinyFSvbiMqGx8DqP1LF3VY1yCuCRt2K3eclHf7s2w7P
         A1H4P2ZrmQtCjNv6DCczRVj/GxctTddOE2qFqUX2RZMe97zPn057+t85gxOinUqoIeED
         U8AIHAwznLq6TpjmdHabT7MxxgNjD4+yq43Mz0LO1M5I8mf+DrqeC6W2R92NkwxNd8YE
         VyavtEhSPiTkHL4NXrpa+D0nQpftNzgy4n9re8sM7MbBbKbk/LruLZQt5wEsbTIo4Etd
         IPjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117549; x=1796722349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/O+lq593H0PXmK301BWVlv0TbSKoz31DBtbofbQ4oQs=;
        b=BBRZqfUnWyOKzhV8jjijDyTrF6/NSWzCbTw13SNsOppCxCc8S+tFxpCbPhosplwZnG
         mdRJMrI97rf4VHbqKmYHIe+hDIvLy2Upa/SYvfEUoN+8jzJ3FKACBgbjVLISSwykhC9y
         Nnp614ZTcM+8CMmtsjocf/wSMel+vvJ1ENZB24p4ZB3D4wwB2xWpktpS8aUZd0nx2POn
         bEOwE2B3+2S3JPdU5p0tTKr8xBbBI+cMIn4jKu0rOQXvv4WMpqb7tQEkJ6qLkWTHJVFR
         0P0pcqO2x4y6qo97yrWBjq/qvcsNA0q8QjgomdizojxMHlVCDelGtjLHkSqbWRwR9yU3
         11QQ==
X-Forwarded-Encrypted: i=1; AL+hErH4NFkXgq+GEouWEa/LbIls5DEw3Nx8eS3WtHPVADu8/NzOgknT1xaVJDM+QKEI2pqkr2eg87k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Zunr59mJ8vdGMHijFS/n9bbWxCYdwuToNICVdVCxbnr0tbIqN
	ArlohKRAE0Y5ly3omdifO1oSIqOvbPZShr+JkbPydFiuNGnFUj/J51Z3
X-Gm-Gg: AZFdTZfJWNtWookbHJ+ciZtKRsigLM6pF3H3zIjDtEP4RVwCTAi1g3c0q5VKhf8qkeY
	lNncizovphs9ZUAzDAALWkxgaW1IROV2H1ZSU32BssR0uBXlDvajVyv//3Dxg5bCJ79RwuQyEF/
	aH8MEV/XtOUn07LdIYGqxdKMniGvRsXQCUPHQEVm19SnsIoXbKXDQOyFJLGlFNe1zKN+bR3gLkU
	vXsBPOcwlEf8oXIb7fy6SIzoXfMZPHSQye0XAxD7tWh0zVLMVgxv5htGMpOHsRNgmiVIL56/Emk
	H+qRplxcmhoad9LjVZr0Xs5+QYvxEjrM1xk8Nzr64K1GZD29xTlBH2g5TJJ2TGfMgoAnoHf8OpF
	ekZb2ekJKid/VhgJ+nUjBoo5Qr0NdH8xLLXlz2EpjyxTIz7gXgzHIcVfF7r7/IsnqjB94BBxldw
	C+aN6j/RJez/vcgy3Vzt6GrAqXw36SnxBUvu4L6NpnKTzkEAJs9m2MvqC82OnT5rvkGI+ptVh3q
	Md+LkOiOP6ji8hdRQTYSlvcNlVukMxO2CPfLMA3Gbt8Bp9vB40e7jWg1AiyHqdz4J5e8mpTO6cK
	pX+K0FCLbttVFjQKZ6rfABeBKjXjSZAI6Xdp4SrTbfIJhVbD1LUKSgE=
X-Received: by 2002:a05:600d:1c:b0:4a4:fc8c:cfd9 with SMTP id 5b1f17b1804b1-4bb9de0d5ffmr446398255e9.25.1796117549333;
        Tue, 01 Dec 2026 01:32:29 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.116.4.158])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1574579045e9.14.2026.12.01.01.32.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:32:28 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Jyri Sarha <jyri.sarha@iki.fi>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
Date: Tue,  1 Dec 2026 10:32:27 +0100
Message-Id: <20261201093227.242432-1-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
References: <20261201091036.230021-1-maximpedraza@gmail.com> <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Kory,

On Tue, Dec 01, 2026 at 10:29:04AM +0100, Kory Maincent wrote:
> This has already been fixed.
> https://lore.kernel.org/lkml/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com/

Thanks, I missed it as I only checked drm-misc-next. Please disregard
mine.

Màxim
