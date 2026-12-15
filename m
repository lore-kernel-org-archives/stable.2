Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354684;
	b=IzEmpzvFLL+sGatbPIpXCb3Vlla056HMbrxbvr4xMOx+SAEcZ5/N2H62MHOyq89peWEz
	 V/YOMj50Ty5xaDXKf0lzJ1IRHDLg+uFNp7eNwEaUmM1RpGwrmwHrD8kdqD0cI8tEOB+1H
	 ehkLKfYfU4I3RAPDKEtvsBOtPGxrg6d3puk3nNhp2o1jExofVwKz4Ss2RU1/kvbZ/jGzH
	 PokiPB7+63OEiyPGivcWNn24bU7KKJ3nUhHpES+6UtVyKemm4Wn6zAZ2F9/veAl0Jd/3R
	 UmEhHWBW6D9zo2ju4LwZdg9b6FZuMF8m871aOVwyKqUMG1HnKFzKjGfc1GWVUL/Nbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354684;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
	b=uw7e+WDJ5Ajmk2CsPnVi5+w+CjPkLOPzEaNxuX+nLyEBckzDpVIunqKZy8bG+S0ZDfAB
	 +QFVkovOufS37cIkAZAMpbNean0txW2CPJ+mozRJNqEuJWXlT1WYrmj0EFmHTeIV1KllE
	 MKuzgxCZfgKoFi3Hqgxq1zxvOMSUC2hxLG35BAHx0eTwKwYzKxuMyHCRaZ5aMGXHOy3F6
	 R+bdaoiqMc9NCn2HLudyO8oFaFZzx3hC2HBlka8J4XmHx2oYBPzGGyEKO+UQwt7+TEDDc
	 VmBEkwuu3B+9Sw4X1nPmXKNuS0ObPI1QRQEW619H0VTSlmvdDKBps6E38PCTBMXwmOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11C4606A321
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 17:11:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F11C4606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AdVx46h2
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-386d1859e1cso785179eec.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 09:11:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354683; x=1797959483; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=AdVx46h2yUpLZwRfmXsr5jyvfUCPWwix55sdHLFmSX59QGJ/0ToTnGhEH8fO2P5iiW
         YXrKJskboBojmMTZBE8vpZLFyR3rmp4fD5HEiSMjYzWdpD5JpUHw9MNpWp+JOwmFkMdt
         zPaxew7UGBL1LbXD5IgeQh2X4nW1Uqhn7ooNe3UkEOa2fvM2OB9REqzoMiVhLe6FlqKv
         QdsL7y4f8Kznuk7WesHB18bOJBp/vmfS804+CGTqJLI+g+H2qGSKYMzELNr03ULQoJe7
         DiNQKfFLs65imSteV+NPCPwcO7iSLrFEnfmtpz4gi3EWkl7zSCN7HkZVw1mdU1WznfgK
         JZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354683; x=1797959483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uUEfBtnYeG3tZ7YnSKs+DSOEB+YCtuAaQbc5UA6uNKQ=;
        b=RPw10evj66dGr6i8lK9aFMYs+M8yh7LkMqj0QYUeaO0JSqg6WZRywg596GG2yjs2TN
         2wRga9BtINfyTqi55WXM6ihRS0APxtgTNONK9I8BhMoUVMwyMTaQVTDmr9cwKkbIbX8g
         u2FRyHYXXQDExdTaHN0uLJJCtKvSmtaCohbQnmLJ3IaWcZTBbxNrjiHP3dqTEflIuIYu
         5Lf54GbEhK3ZRY47Vy0u8eRPZ4Mfv4Vc7Fjt0Wymg4Xx+Q1uqPHDHEz2G7QNhvAolGms
         lA45YnvUm3ZPnc58Cp+4DhKfhFGMd3dVNZTHCbBSq/rz2z4+sG2GbGEHEnla12tX9rkR
         0Tlg==
X-Forwarded-Encrypted: i=1; AL+hErFXMozZxbMuTLdRRUOVSHctrYmbNfmthZeIzReGzFGQhjwi68yObkEMNqCYdF+FQPpsB98iTN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFME35NJ2vTK6ZbNkKnT7PbgBO/kBqx51U+Qwr/+WKS/u7sCd/J
	Ct1fOgzkJ/a8qhfPJxe1kDqWbouE8MKlNsmVspKW/4nzBiRRTkyk6+EmGn5ry6fX
X-Gm-Gg: AZFdTZcc6dmtNiNbZZBVxyus4QMslChyuUqisTson5rFJ+J8WCrr0RlsRvopy7iUd+Y
	/Ti+TqOfZXQlKFVw+9a++YJy6wK6P3mIRL69/1r45rA6jt/ush3YtCHoWJDDbrsvk33nI8HzOgH
	8xM1Bum9PQJrimFK+w0B3rTvmdvL5R1ewOQMyVPPTYBcD2otJvF72qsNNgaWZl05TSs/t025eYf
	bsg0Mq+N56qv32MjZc5wB125pPmLCU47H9UFuxcLbTDHjZxh+Oz9xmDvHf06LLMC93C694C2a6k
	qCxbhhD5fVlAwhNm5sCqA2qvV/5Y6b9hQ5VItOUGTnBUXxC0cxkkALVbpX0+bNqG4dxtX5LrrOZ
	Eczsy19ei4S2dOKCiB+1Goopu9V648BTAiDjqF4eaSeKsKp8wngZcz0V7olMhPwNGuxNv5dSezQ
	bq30c4FtEvYjXnEVqFT2gxVz0cxjGz0rx1ooMohRegzam9ucS2yL+yrr2Hg6J3hP8ei2PYC/ONi
	ci5ch8B/en+4PqtC42ttSI4GMMQxTICyLoikHHvdTyu8eigKUH1evi0faqV5ADeuS3pCsfwOD/G
	njjcmOfQiCdNT3wXbx1UqqZ52FwCYVrfOMg+TB9/CAQ8jCxaqG6mTVAdTX/OZVrnl9ZL1T0uuEP
	Q
X-Received: by 2002:a05:7301:4705:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38a3ea82985mr3037831eec.1.1797354683011;
        Tue, 15 Dec 2026 09:11:23 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:18 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Sergei Khomenkov <shomenkow@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Chen-Yu Tsai <wenst@chromium.org>,
	Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/3] media: verisilicon: leave room for the JPEG header and one stream burst
Date: Tue, 15 Dec 2026 17:10:49 +0000
Message-ID: <20261215171051.2074901-6-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
References: <20261124-hantro-buflimit-v3-0-780903970ca0@gmail.com> <20261124-hantro-buflimit-v3-3-780903970ca0@gmail.com>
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

On Tue, Nov 24, 2026 at 04:40:19PM +0300, Sergei Khomenkov wrote:
> Add a minimum plane size to struct hantro_fmt, set it to header_size +
> 64 in the JPEG encoder formats of the Rockchip and STM32MP25 variants,
> and raise a smaller coded sizeimage to it in hantro_try_fmt().

Hi Sergei,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, then
your v3 and Arun Iyengar's "Fix the JPEG encoder format handling" v3): a
sizeimage of 100, 600 and 700 reads back 688, 688 and 700. Three jobs
into the 688-byte plane ended empty, with no fault.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
