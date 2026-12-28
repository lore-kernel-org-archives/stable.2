Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466089;
	b=FSH8S32HUCJRv9bnQ8qE00mng+M1fsk47ZAanEl2iRtFsu0hWI3gV4oe75CPkJo+bDdZ
	 GdZEAATUb/BWCcgPHOnq+vWfDaRaTKugldttOy5F+svRnGog45W4H2XeoEkQyvGlXXoKZ
	 JtilxLDthrqyTIMWpP40jMBk597p3rt50dvOw2QsvrGYKjR8Lp7UQOjRY3teBP1u9KWUn
	 fac4iDODeimH1sstvQFSp8wRvGWt+J7OAxU7InTSF0J7mUBPHxDr97PrvkiRx6Bap7ZAI
	 94PpxMOsPzvF7wf2Xq8aIgohOUA01AAR20fKUhX55bN5EUC1cn6oWXK4Ttlw9gXtRZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466089;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
	b=eEfGTw50S92ypEjH4alPQNCuaX1XQjpaRi6tMvfXmDC7NMlpnCY3SmlFppG756Yk++5y
	 qAH2J9bV4G+NtSdF+iMTzk/1+mMugzXBXauU5k2lFU00iZdX8uCnezrJLGP8ZUSdxAVDz
	 8FqMlVOm1DMFhBvWQuvLysHtHAkL7aDuVhYpjBezpLXa2C67UP6nRopN20VprBKiG0LLv
	 hyEb1YEDcuQurUV261FNWbbvA+rbZYC1+0lIv6VWXW3x/qmIvNHhwYiaPj+1m4yMglhqw
	 lMcEtsWaCXhDEKN6jW9YUY9Lo9utOhtsQnsTFnQtGziOBWqPmzlsY5vd2RdZHTPYq+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J0VT/kXi";
	arc=none smtp.remote-ip=209.85.167.181
Received: from mail-oi1-f181.google.com (mail-oi1-f181.google.com [209.85.167.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F3D606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 13:54:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7F3D606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J0VT/kXi
Received: by mail-oi1-f181.google.com with SMTP id 5614622812f47-58041c193fcso2023294b6e.2
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 05:54:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798466088; x=1799070888; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
        b=J0VT/kXiWI9oj+qxvJ7bGMuZv7r0g7cC4ZrvCl6clkb7DzLTYKuW5HTPDXLnbjElpS
         1gHxxhpO5vI5Ta0LcCfBgMJR5oIxf3ccClzyVfL7Q5K79ds2bZ3ZjtzHZnU8hvNTqKQh
         yt7zgJAxg2aSXTNcRVeweqgKNJ1n6umL22w3958cr+/AE2QBBl/grPRUQJJyM8+HTylD
         sxUs069XP0GMr/wyR+fIUzOkdNS8pQchzhnauMLFErBwMOMfkZhXbVkNI8OydSzTQRcR
         MIw00513DibKv6t7VWqhQbm+W23EP8CHrs/eHQJd4ku/a5JvdzeujWvKoOVGVnvPm1wI
         RlMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798466088; x=1799070888;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MaQX+1oCk31xL56wR1RiV/US+ZwNTUJxv7oHBld49+I=;
        b=WfikAKUtu9cgNUPDTg4qTqnMDrixBx6t6RaqLFG7GxA2FUgkBQ04BYb0ltarT5CkD6
         CVkoPOHqcsM3mKNx1ENvU95nIVYcUdMBqlZxeZMKtIAOgS61zuzo0NpaaZFaIzZK/2p2
         jCWcTc4PB1SMJ3FYiQhMdeIjkRTfHfmD1hk/Xn+9r6M3yS+aWFBO2UVCkVuHpKJz2cgV
         b/SgGgrRmcWIO59YUTRu8G71EXwMoH+U9imrxxhysenOPHYB/POlTk43Vb4r7oDLZSkC
         Ju6A87hhmLx0fOof4yT3R94aMuhatnYMshiNUKQW2lLvAYSHgTSNtkfjEzEPvyFXAJL9
         XWVg==
X-Gm-Message-State: AB4q+uED2OPFH5edFMwUnm9dDL7ZaU8wsyiiyblu29FINECxvDuyM04H
	8/47Z8xn+duO/B55h1re4QkA0De12uphVvcs5nnewJ111UeDu2sSYOxUKSu5EsNy4Fo=
X-Gm-Gg: AZFdTZcZhvCHa5myp9BCBHA7GqLh7A6gBkwMyGODtft25qhXZz6vhpA+gN+LwxMoVPn
	eu8Rkd7KX0V4R9UC7ZJAUNqaGSfd2b5unbILP3iIhm/CJ+5g2WgqNdJ/B/4W9lZcE9wT5IZypdj
	1bIpv7oNEpylR5xKHqPtg+KG5ZSsG+1PiDEQSJDkRZCR8DW8pbbhgCFD6TsEdK7J7k+ljoXx7Mb
	sw1gF0DoWPEvV3Ikac9EZIkl9oJRmIPC90p9gg9IQIjh1kdOP8eLltfnbPrlgAO94USu3TohDjS
	DjNsZmgYKLJk7MoEF0L6m+vhYDdoo5h4GKZJdl3qJbySnBKhCRXmzGBw5mt/0n8u2S2FyAENulR
	yHofyAzJDko86aUzhyeACBbGisYXEck3np+B9zcuyG09VzMHPJQro34UZg9a8pmXsbey0w9ocgT
	GpaN8WQVOZEN0hq5/8C3taFccKrj0IOUoGZrD7FJlLlz6f7EdN660G53YmP0bE3MpapxE5Ej8ye
	KMtlZxt3WR7N+sikoSCU1xoz8HMBl8M6v1qD3ESXRPAvJA9we4r4nBtBdJ90/+Oe4np/5UTfWNL
	bKuEwmulWG0BOBiVVkatC0+09tuogel1OAhek3w6MJRn5l3KG/wsMuczqgnENqE5ThMMgybgvBL
	TavYqMNuK6abzqMdRaYSBG7tnXr9wYbeN0+jI006ppSLoC3Ot7ALlh8tUTQ5yT4xce6xfFgphO4
	QTNnT1OwJOa0CVw75p8Xd/SztQtNPAoV+iJywCd+4=
X-Received: by 2002:a05:6808:2e4f:b0:4b9:e5fa:8a17 with SMTP id 5614622812f47-5899d9d13afmr17344356b6e.28.1798466087890;
        Mon, 28 Dec 2026 05:54:47 -0800 (PST)
Received: from fedora-laptop.tail348456.ts.net ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-585669ea5d0sm20286479b6e.11.2026.12.28.05.54.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 05:54:47 -0800 (PST)
From: Ming Lei <tom.leiming@gmail.com>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	Jens Axboe <axboe@kernel.dk>,
	linux-block@vger.kernel.org,
	Yang Xiuwei <yangxiuwei@kylinos.cn>,
	Ming Lei <tom.leiming@gmail.com>
Subject: [PATCH 6.12.y 15/15] ublk: clear force_abort in ublk_queue_reset_io_flags()
Date: Mon, 28 Dec 2026 21:53:23 +0800
Message-ID: <20261228135323.3014430-16-tom.leiming@gmail.com>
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

From: Yang Xiuwei <yangxiuwei@kylinos.cn>

[ Upstream commit 8a14be55bdc6d5a25cd7b0ac5d4d884fcc727b49 ]

Quiesce sets ubq->force_abort for batch I/O. Recovery never clears
it, so batch fetch keeps failing with -ENODEV and the device stays
QUIESCED.

[ Ming: 6.12.y has no batch I/O, but STOP_DEV sets force_abort on a
  recoverable device there too, and nothing clears it. If a new server
  starts the device again, all I/O fails. There is no
  ublk_queue_reset_io_flags(), so clear the flag in ublk_mark_io_ready()
  when the queue gets ready. ]

Fixes: a4d883755399 ("ublk: add UBLK_U_IO_FETCH_IO_CMDS for batch I/O processing")
Signed-off-by: Yang Xiuwei <yangxiuwei@kylinos.cn>
Reviewed-by: Ming Lei <tom.leiming@gmail.com>
Link: https://patch.msgid.link/20260821103047.369522-2-yangxiuwei@kylinos.cn
Signed-off-by: Jens Axboe <axboe@kernel.dk>
Signed-off-by: Ming Lei <tom.leiming@gmail.com>
---
 drivers/block/ublk_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
index c5f598b9ec0e..8e46fc94787f 100644
--- a/drivers/block/ublk_drv.c
+++ b/drivers/block/ublk_drv.c
@@ -1882,6 +1882,7 @@ static void ublk_mark_io_ready(struct ublk_device *ub, struct ublk_queue *ubq)
 		ubq->ubq_daemon = current;
 		get_task_struct(ubq->ubq_daemon);
 		ub->nr_queues_ready++;
+		ubq->force_abort = false;
 
 		if (capable(CAP_SYS_ADMIN))
 			ub->nr_privileged_daemon++;
-- 
2.56.1

