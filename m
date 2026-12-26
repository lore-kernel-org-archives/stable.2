Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311540;
	b=LE1kr5kDPY5HD3F/0iTjNlNi1MjqmSChVVIEMHC0/VHfcdUAtmoXr/x0ampWSFlg9dmv
	 8/Ys0HHj1fdWjzGRltlS/ioyzd4oX6EzrCUxpNgDlACUES3lws1R/1psMge+9hp9Kkuo0
	 xrin2VwcGR4Nj1Nf4NlvCe+mJhTGn2IyqU7UEOzQDRxg9eh5+hn8jMYB5M0pslflnOivW
	 XzJ6d9kZJ2n9nyCbXbraX7vH+Ok9mTnDmGZAbBQMgH1iQ03BX7Y1aijQuNt0wdI1pSRJF
	 wI0ClDjVXAr03W+YDfvg1ubHFAbrOHLm7fIEnWi9t55Jn0c1fr5wWZR8Bj0iTmHuxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
	b=YkQsuYRTYQzew/tFNpjSsC2bQXG78DiB1QJJUea/gua3fY9E1VKtE80kvMRgiJq8w/yK
	 Oa7o9NfFHmJo5p6pWx3qUN7W4bT9cQbNHe9S5WGGJLGJxJliX06HaC8E2LI/tAGSjUtuq
	 QKipA43sEa4lNMzljTF9mZuO4moQMVTo/ASyqiC42VHMvNXb5mZc6Vzz9a9tw8P/TEiVC
	 H/WXrecnKBkbBP7Noq9BZxluxSvu5M043gH5vgbQDwVYV9nDyDSQ9GS3taPD06ExVNdUp
	 8hDoA73IEBC8AtOUB4xBa2TgEHn5bbQkfGTOYCel3+9WVwhDjatWPY6I4zTSl9MMZ8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 217FF606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 18:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 217FF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6mYViSR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so28633425e9.3
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311538; x=1798916338; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=r6mYViSRVLsNbGKU42NZ5OclqQWcZt+XClj32fxrcUEt/cYHrJA9YWK7EUgaGaYYLM
         jvSydVCdWAPNvIDoiT1nRmgaXUIdxZs4jcyhBSN9mWOgsvER3yTAjt07KGZd0YDBgoPW
         88GUf9rhAYXG5GhUwKViGH9sgVvuost2/KI8bTWiKZrfvAVjemVqgNoKf8GZ9Xy+y7Yr
         Unk9CkQceTg5VlkFBY2s7ES5uHRL6NkMY4+Zdjh8dTa9LZeitx9cmLZsjgpEPwZp38ae
         IVoH+Luf6ijLGSJ5QLKZszhUMgV0sMSaLesoPaHBg5r9uFGkCUbLOaxfqLj+g2+N9gN+
         SBTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311538; x=1798916338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=upfSfAN1btxBSQx7/wM8rQ0ShVFx2Ik9nPBNjkgxEHqg9EDziK8r658nOys0oOYC4l
         ZSdnmMvvItoHCNgoxi4W2W+AfzHB2oPOx/LAEUKlRirCKMT7b35IrWrEVeHGj0Rzk2qT
         PbCHcWS2KUAMl2Xm1PV82IAcx2nL6rTeeCYGKjW9WgKBEp5Ot/fnVrEhP9zQcIbYnJvZ
         bCKEPqUFPoRxDh43gb/zdlw8a8CEwpYC//pUm9wYhUeEo+2ZDUUCRGOCKIws9gDTwyfG
         C2S/iJn6/CStZCmICxOQDwDOCJDbAT41x6aYgvapL/CSeqf7Aj8jNDtIofaiXdCqPGVY
         U2kQ==
X-Forwarded-Encrypted: i=1; AL+hErGkJPT+m7yjXaj2zCt7Xc3mVIS2ZVQCmAq78h4SxMNb5rDk3FLPEeTpS1T+KvfC/77wWSfyRLk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGaQw1xcl0CmKX32VnUxnZEfQETSYNE1BFqclCibw7Ru71ry8u
	COn4MLDkSyqnmpi42/JSFxYIfP2mpvvPtrcP0ZOHqH8KkW5UAbkxvLEv
X-Gm-Gg: AZFdTZcCZ4St6kGY+dNYF1nEMg6lvKYHsEFl1B3h0z6wiq9hg/qZhYE6r3UQ8N6Tu+D
	AB5J4MmtSL0xp7nzFQFu+hr1DmtQ9ic9jKW/7Y8tfwwfKIoB9duXwqZsv6pakrG51r2it99GtDL
	RsjIdsIjpQnWcuqmCJLvcWGryAjfvSbk6VOMOzNqkQ8fVXkJy4qggJRdr66IaZNrXxFmUeJAuR5
	ji+Dbvj5aWSdlpJR+I+yv40wMIn2KbsJc9AyfRVVxHCbDTEqLc/lvtreOuU8Rn/FAqxQRN8Dpkd
	CXrmzxovKNqXOWBn40GInUQQpyoV7TLZvYDwpg4+pjhrYk1Pg5qCCjqpi0Z9UBlY65idqE9HvkS
	+fSaQbLMnUrjPDFtsmBqwx6HN7dUbw0NkGG486IY8ekqnE6Q+UTM61ym4XqHSyfaYsaYFfyNZmP
	TdnxTIz0Hddeqo898VIueoHMnbbBpg8ci5+L4H6aDlLpfno8M4COpUGO1MMhtTIv6sm5qzw3F4i
	xIbjU485FpRIk+/FMRvlBUyPIKr3yQ9dlmi2awsyrQEUCobqFMma1jEwpw36jxDpmAeWC8Qpipc
	gFMj4M3r9UbO4Zf02WGh1IvcilKWMNMofC4qCQpgneJbJ1+yc6bfdJuP
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr258036985e9.20.1798311538271;
        Sat, 26 Dec 2026 10:58:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm52854443f8f.53.2026.12.26.10.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:58:57 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 19:58:56 +0100
Message-ID: <20261226185856.1602498-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-289093@kernel.org>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com> <20261226162231.1483233-3-mehmet.fide@gmail.com> <sashiko-outbox-289093@kernel.org>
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

> Can this check read a stale dma->dma_transfer_dir from an earlier DMA
> write during a DMA read?

Yes, between the dummy read and the assignment in i2c_imx_dma_read(). v9
tests I2CR_MTX instead.

Mehmet
