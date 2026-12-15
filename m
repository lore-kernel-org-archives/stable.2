Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379012;
	b=uMySgH87YNI6BA3hOOHEtnq32Io996xyLWnpRe4tfc1rnCQ6i90IsGVzHEnon+OgJUcl
	 jDjojEfkGSHhe5O1Z95ao33bnHOo+VFimt9c5WLPlHzTDWFWOtAfB5EbIHJQvaIyz5o8U
	 q1G8URP5oKD+fncIFho0MsTAvoMLPHUze7sj4su8jdu6BKTiSsaSoN8sTcxo0uvck/sDc
	 8PRYTJmEGjj/8eCEPXjysieA0OKz66jXYB13VTr2pg6jZB/XxyTP79I8ue/UWSKzgZQlG
	 DnvoJdEbsO0MZMBbTcfbAtslb5FbZa11a2uEUMvk2NtwD9smfK+BvHt/WT7BVhGgDFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379012;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 In-Reply-To:References:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+Ifv9u9UNE89/fJGE8TS1V9f4vCfbHiw/s9LyX8usLg=;
	b=LMWb4YUETEWY74HlTUJaQ9/CqcwNUcAklvzdoJrJzF3/0cIfoHSIIJ6wxvOkXWzByZmN
	 JywQyL74ELJBfDHDqm2v06QtuOZMs4IhGNNamXbloEGLASMwwZ34PaOcUitdimqqgdQwx
	 oRDLbH9ZE4jpHddC9sCuYXHY+wO6qzvjI+ZFq1XlWdjdkIPxMp+Nh9fG22RyjeBFJDyP2
	 08sSzb74qGQnIlYKWGynQMrrEO3lKw7fhy/nJYrQpj/pe7Z1WiGOrig+L6QAyD7N0ikb9
	 zAavKA+jQ0U8FX5Mc6eeudhG2L/g1l3dVrn4Io+wsfFF3CUoBDI94pjWR5r7fouTQww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rllPWuo4;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD3CD606A31D
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:56:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD3CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rllPWuo4
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387609bc451so1633844eec.1
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797379011; x=1797983811; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+Ifv9u9UNE89/fJGE8TS1V9f4vCfbHiw/s9LyX8usLg=;
        b=rllPWuo4M02R7fsX6AGBtp4wOKKCb57A0kNr3jjUTRTM3xpnz0ykE3Mywfo0XTY7AV
         MV5gchcUgTUzNRS/DlaNzUvPJ9rn5Fu/ygqjVavHcNzBBhOBaf/7SmUvY4B1PXwAyTAE
         WiD1bJoJlUNVi8TiN1u2OltyE4dSvLBnVX0UhPB84KeOXH7vnLW3Ov+J0wWlMU1Nsnk4
         J7W8ywXK+i8u52rdkgaDixWKNT6fCaiUWrZgCmP1Kl+CqwU/HhYMRbgE/mlUwWv5ZQn+
         qqYQ24L7BlqGe6kNdtQLonWYdxL7K0/RURGuWsb5Wpy6Xc5neWUKNTwTtclkC3pRsRDS
         95NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379011; x=1797983811;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:references:in-reply-to:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+Ifv9u9UNE89/fJGE8TS1V9f4vCfbHiw/s9LyX8usLg=;
        b=uZkpPWMOPVnnZWxKPTfY8rZjD1N5fXpDxsYkq8j3/OLpLKN5AnX7X4Ek4tkNBXfWpw
         8MzUpQGCnZbxZ2LW3FEAFIqqqDUWFTT8dR5B9zHtZYi7Za0o0RYD0WoQvXNvqyhJsNen
         m6QSvMeZQRhQFqEGebSawLEeRwV7qbBTx8+7pkuoNb3gA3agk+H2pshXfiiMylIqYDoI
         lc+dMvImt8XKZQ0vaZVTzs2vfqv0XRA5RzdLrxeP6mGV1Xixy7xaTa6ukmkHxB5rcp6b
         qGfcw1Ye8/a+f6G5LBXj1hiCHQHuesRRRLtYsqwSpCJgP9vqZBXssckzjKKlSyDUhh0U
         gnLQ==
X-Gm-Message-State: AB4q+uHrdfBF5tZXgB9msDXUj9u0J/0iHG/QSOH033uXZmeLLy+EtLu0
	VyzykzCqt//krzx1csTyWws2s+UW/ulnn0upQwOrw7xGaX8AvEgBWZ+c
X-Gm-Gg: AZFdTZc+W3p0kRHkC3mquI30carfcQFDVfmE5Q4+b6durqkGhFERq/A+wzI/J/u5vQL
	QhHQxZDH7MKhJYAm0vtb62S102OgIhnKBuM2a01ZG28xTxYpThtTaeHaIvD+DW4Wtgq8jWSRM6m
	9tIhM8pkd/IymiFfSqNgxMzaXfSYj/UBrG+qy24/zqjYNg6KoAgkMpvS8LoQ5DR7nVs3EIP4du2
	xsajGfvWzaQ9jgbyFaqhvbDoH+FgfbPYepU/0gRHcw1a/DGv7om3hmDejoCDPpzMt/j3bxXkydh
	Ppi/1mRUScFpdGsgK3WdevnYAvzlxIK5zBgLReNvLKJ/rukMpDQTjKmMvyn1azsUx7MLhi3XUsg
	aQODMWt/E8R/cPBWDhWty4AuTNke6q7wyh1rlM6GI+vyHqathYq7icAnjQBHSk1lHCSBFPbRrGe
	zFYrj8n7QyCESkLRgEcpfPKfG3MJgKAOIE3AqjIWgLr5ui8wZhe0wnvm6Gv9oLxWok4/dLy2ENX
	9GLSmABJf/E0hJbo7lOqptnXgWR0PNn/IAPhObKweCJwEf8KtII+813XhOwPRTMb9aDcYjB9GDF
	XDuVtLZO437WfBYc5nTH/d0gFg0zkizfuqebA14LBxUVu++xfl8wCNkPERL+jL4LIu1lUxksF29
	CbRuEN1MX6R0kJvrU4Q==
X-Received: by 2002:a05:7301:4298:b0:38a:33af:4895 with SMTP id 5a478bee46e88-38a5790cb9bmr252706eec.13.1797379010729;
        Tue, 15 Dec 2026 15:56:50 -0800 (PST)
Received: from nb-x1-03 ([181.120.128.18])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cdbf8sm7783505eec.6.2026.12.15.15.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:56:50 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>
In-Reply-To: <b7707f3c-ce32-49bb-a62f-979de2f8c450@gmail.com>
References: <2026121556-skipping-clavicle-5d51@gregkh> <b7707f3c-ce32-49bb-a62f-979de2f8c450@gmail.com>
Subject: Re: [PATCH 6.18.y] scsi: target: core: Compare all six ISID bytes when identifying a nexus
Date: Tue, 15 Dec 2026 20:56:40 -0300
Message-ID: <72e53ee4-e195-4091-ab9e-b2919ffcd097@gmail.com>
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

Please drop this one in favour of Sasha's backport, sent earlier:
https://lore.kernel.org/stable/20261215202855.2074988-1-sashal@kernel.org/

The code is identical to mine.

Thanks,
Ciro
