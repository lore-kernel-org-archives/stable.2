Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466028;
	b=AHtNQA6R247OOwf5vZ9tK3vmgUpK+fhdGmgkeU6OfCA38a5W6186NAT8nkBbBySixeBo
	 qgfZuXMv7dxKgChqDHRNWA8ZzDY7s8MyEMdhr4q+yzt/9SdLhpcEVq9Gojl1c56f/aJ48
	 0/bxR35Pv9khXTfFXpXJML/NSx7l6rz6rlFJ+xWo5/q+v0nkFWDhrUfAZZnb7ZrBafDu2
	 JSKs2G7gkHV7l56iNQiHQNaB36pof4FNLqfbrokvQgblOMlbh3xRwTaS4npVPUAyXFXRU
	 D5OicFBeWa/IYePSjf385USlWPoby+i5EHTogPuQ5/Uy4Ts1PAw4zvLCP6UTUKEUVRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
	b=iCzPtbm027GYKKRGJEVIF+XCpwNaWDWmolypFkPSyjo1Fc3OQrfwrkCfnEXbC/rNnevt
	 SKdl75MMdOo9j0tm8qaDIcJ1T9lIyOXxCEvUbMZ7sAO/VFDbmz9yKBHBdy5iEAxcAtmvV
	 gCi9dfY/UMjtrPuUgRRNtioc4GLHvA5p5pnzRFVv27GekYbOGCX0gC+ag5rlImIIocmTz
	 C0WtT6sUguSchWwgbiFxSM9GZY+sgRfW5qJdSeB5NqCI/nB4FHBtqlamOP+DRNMTYMQ9t
	 8xU6ZQTDsQxKXH0JqXhca/pZ6woKw8KV8wy8rNMdiMEZNKIBJoXCktI8q57rytfanAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPymTxUB;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E33C606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E33C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TPymTxUB
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-866af72be6cso1065305a34.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466027; x=1799070827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
        b=TPymTxUBuf8N6tQf06SQ4ElovHLDjJaqjhJjZ5NcoxFrF5cODek8hTQPS2H37ttPnI
         TOfuNq5xG7Twd4JNlp7qng00SWfZCRtk7HHn4fZlsYXWMM22e1RwT4UJ2qsEbGo1J42U
         LT3KBrmdSkOa7d52pVhHfDbD923Hz/MM8l/c2/AkQ4tKNLonycB0rV0HWZY7TGRv93gv
         lvAX8KGmuvS9ZdYZWwUFTLlzy3DqNpQGcpBkhQAONxtz1vcRFmldIAdI06SIgcBFwZpd
         biA+BO/70rmq2XfRJ9IuMIoUofkI1UD2YuqR0JlM0Razu/cVqCPJ5pPoB5FbtF816cP9
         +yUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466027; x=1799070827;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NyeguCOPfBkFjVz6VdnbevWsRkR/VfmlCu3M4cbgPCg=;
        b=0VXUIRNBXlD/C9Q/CIp+4QO0ktwk1MJnAbII0Q6QnWzd7M2aLwFlZegFBTFcRxI42f
         CFZGQgdm3sy6HwV2AD9rgGHYCG4+GJbpxevZad1ZNB70tP+nfC57+bTLmajiylYyuFsm
         z1rBRyUaevFFv1E+DUAE3MM9kAXWs+gw54YzPtMgI/9f431BxB37Cr0y+h918+2pzJDY
         5SOMKCT32PC1qI4W8N4VHqs5l+MQ0T+DMfvEC4+dOdOWVT+Z6a5pidOt+hsJCX9Awwyg
         bH3LN1+Y7g+LQJFxjpgsazPQV0osVuE33+hV4H5l775MSrRz712SvP494YvHtu7ybDwi
         05cA==
X-Gm-Message-State: AB4q+uE57ikzUfJl7jTxmZW8i3VGnanOSnWkAv1dGZOD9+c8ESOr80Sf
	+g4dmd6APbeAvxiS6VaU5SuHnteN8RfUKVSbZAFVgoVPXOdX1UJCP8+XeAWjgUODR58=
X-Gm-Gg: AZFdTZf0BpWta2Wkz6BvlwrhK+JFEZBraZr+w1jFCUV8ssol8L0roWow6ciazY3XbT9
	Hlqp0OyHv+PhGnBs5XGprvqpANpIL6pGzydn3LYvP3/AX9jEuwftND5Wetay65LuMh7FQo3dfMK
	3zzrXVYGC9qgjcg6z+WZPg42F2zSdVJNLB20mtTcotwiBUfFj+SXGdlcF5DwyTBg/KNTIhpvsBT
	KBOJFqcrYP0SsoXts5nOvnJFbwYsjNdzWlShfB1GlucYTRDiHkhtJ9g732ebyShH2bL3AH0ApbS
	o+rJcuVK+LF+TlgKesXW6pEjwPwFWlopx7kRZh7G76WJrZpkg2X/fyalpJvAYKs/OWODAbNtq7+
	x3kCvkBWtcA+pJsk49gqxjoaZ+OUgFQdzfrp2TqbN+9irEfVAyp6Ios5Im2hw7NPJPfplVJjUt5
	7jjfuiP8N77BprX8dpT6miEMBOq9kAkRuDNUA6MwwQQcAjOQVOyQ5xawT3SYg7PDEn4ak8+UkfX
	nir0aoowyGsDzBZ7L9P9uUvEtZ0c5tyN58HS5GFW567bCpDR6gXOWFRT5PLJhIhzKuqEoezewa1
	3wLhu9dp1H5NrrldVLgRMjLv/hquB4nZlYfNIAB71HGQFMGdfTHMcMg9IjBMcgRH7b/DmTtR1+R
	OQHmPs2Gp1MOWw7GYE+sMkL0CiH+weZFkadOB6qSNCrJoe3FmTiU4A5JQLwCYDDNTdMNQQj4cdX
	11bZ32tD14cDylUhk2IcKLAHSUcGAzpqwm8VLfWivx6sPfsvsOXVnKVLZ5XNJZ
X-Received: by 2002:a05:6808:2381:b0:571:a186:d6b9 with SMTP id 5614622812f47-5899d8ae631mr16804419b6e.13.1798466027004;
        Mon, 28 Dec 2026 05:53:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.53.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:53:46 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Caleb Sander Mateos <csander@purestorage.com>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 02/15] ublk: remove WARN_ON_ONCE() in ublk_unmap_io()
Date: Mon, 28 Dec 2026 21:53:10 +0800
Message-ID: <20261228135323.3014430-3-tom.leiming@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228135323.3014430-1-tom.leiming@gmail.com>
References: <20261228135323.3014430-1-tom.leiming@gmail.com>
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

From: Caleb Sander Mateos <csander@purestorage.com>

[ Upstream commit 15c1339ef44054cc79c49b40b24a26aa80a2253e ]

io->res is set from struct ublksrv_io_cmd's result field, which is
controlled by the ublk server process, without any validation. It's thus
possible for userspace to trigger the io->res > rq_bytes warning.
ublk_copy_user_pages() already limits the copy length to the request
data length, so drop the warning.

[ Ming: resolved a context conflict: 6.12.y has io->addr instead of
  io->buf.addr. ]

Signed-off-by: Caleb Sander Mateos <csander@purestorage.com>
Link: https://patch.msgid.link/20260729171041.45061-4-csander@purestorage.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index 822f266705c5..1deaf88260bc 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -951,8 +951,6 @@ static int ublk_unmap_io(const struct ublk_queue *ubq,
 		struct iov_iter iter;
 		const int dir = ITER_SOURCE;
 
-		WARN_ON_ONCE(io->res > rq_bytes);
-
 		if (import_ubuf(dir, u64_to_user_ptr(io->addr), io->res,
 				&iter) < 0)
 			return 0;
-- 
2.56.1

