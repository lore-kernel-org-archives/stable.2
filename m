Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796512416;
	b=gtuXwL4Yvpp+xFywOhP18m1MvvTIxcJnRREjc7AXoZP7thr2cT7f3qGUg5XR8LP4jtRf
	 yrvFnxvUFmc0m2gusPnSse4k9bJWLRZcjBIH522mtB6qVC6PaMPUD/KlBllz8Zuk+pSm1
	 lN28Q4mphJca4kErNLRJsSWHbqThGd2BdWY3P9VSBJrUE23IvX2e44lirmTAdiojcDagO
	 93kjDXLRckWt+1RkTAUa+uxjloh3Q5r5AcM7O71hVCgk/P29DRKT+FsV2hAeptHZ/Zcxa
	 eLl3/Y+uUGcupx9JbOl8gKsyOTPZ4BogYS22j9Jvj5LNl2kkMMYwH7WLf0WiANy7pTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796512416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
	b=zGsIYJwh/wbZjUHpR32i8ZjZbJPk0iEXwD+1XLIoIAVcFMOfQaJAP3L07AP/AF5cgjki
	 /fGfuAMKSBkQ4NM0G5SJ0bcxF75+OXhIfNBgUMk9qONT8lsScHWTbbjmX0w0k0Uwmqhj/
	 s8Lkia6HQViXtEPIp6hDqzbu/NbN4JAU433ux6keyrIBn01nBEBOkVZcPfQ9FK4rumGIH
	 QmSBPQT7wRzUo9FvXYm/lUppofeU/E9vbuvxr2LUM2UYxYPAcXXXnloLzMx3oME5o4Kmy
	 rIofjDRpT2me87FiqZt7tVhcug1tTuaZWFkz2vvzQCT29IUsxsTlKz8Ur6PFuBInRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NYVGe61r;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4CC606A322
	for <stable@vger.kernel.org>; Sat,  5 Dec 2026 23:13:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4CC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=NYVGe61r
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b47eede22so1319828eaf.2
        for <stable@vger.kernel.org>; Sat, 05 Dec 2026 15:13:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1796512415; x=1797117215; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
        b=NYVGe61rTolg5HTkkEmPKHx4pq888RIjgcYzcCuexqh+lfgo8kFr0jQ6N+2Uz8tZha
         8Cv2Y3sH7X9PpPOLI76OF37FHI0VRwHSFbS78z2VUClLnc111NELMDz8EYjRiN/M8+vz
         9waDql+MAvhP4N/tm6A3nRdNQRkT5ci1wOTZzghJIvn1o8Mluxsxx8cOJcN6e82MepRD
         Z7Qv4fsFJIun7SYhnJKT5XwIxPjsjUsyO8twYjbvxtIKWVpSs7UKPcLFKGUOWUhc9jVB
         iMAGzbgpgn+iydjODgNkIfL+C4RkWNWUX9O9fJ4z6cwJb43U2uB18f2J6Dz3m+zB8AC+
         dqUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796512415; x=1797117215;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=liLGvBbRQk4yhLwKHoNSk9funrhBsyB+gIXVbN3fQZY=;
        b=0EyVlBUDY59pI5p4KftSkveXYYxZmQbQYw+6e4+OfrsPjTB6j6WL8mBaje34XVSbbm
         /lCu3fcmpxldUtkp67zASuHw5+22Op31FQ9z9VFMYIqno4p4DzUdiw7mm+MeM0QF6Eic
         bm7zhMRJDB95M4pF3/+kzg/ZnTuEKwZ+8gorgKMSvQ4JrzpIuCWYAIbZtzz5iS3CRSwD
         BOZaAKRHB7OIsTLsLJ803kjhSb+ZNFYa5L8PAMu2c+UonFPvs6pkjAqNh+b0kdAfCKu5
         PAoQrIL5dFaeu/SZWLnjDbDiejPRrYauqcbTC7jv9tt0ATp3YVMdLiZLptF5jGJjpu2s
         rS5w==
X-Gm-Message-State: APuU4Z/OCfjr4Ubzlscejf/tR7AvswIb0qdmhNvnDCceFnK7FO5mXMSf
	FIc87jXgpKrpgn7mO+naTw8SOKo3rKgyWnDIAZLKFC+KPCRQW+bX3bRx9EQibszVYtzgOjgt+0u
	KSashmac=
X-Gm-Gg: AZFdTZe8+XVoRikZjXXn2z9NLnn07tXfTG69p6gp+YiGUfcEGcS1GXt0fn5PjESTmff
	p5oOkLYfHpnspm9e+AoVvCWyvqnutlH9uu2QpYd+SWn0u57OWuR0SzfYEb2BGEWAZXE92xg9h9z
	bEXcKUl3MP7QYe3a5KjwfaWl6gmQnohlrpjNmDMKfCwFPkUlvgPR0x1iv5MjdDi7JmxERIxhuv6
	YVLdFhueoZQ0iv8eu8BbNlgEUSbOTM1buD1USKgCS6slXStZzvSFx5yzm3qaJaUpgvAbv5flIQ0
	FLHhPAPoNwyErOj2EzjUvYEM50GIErH+otvf1UvnI63y3x5/aQ34yvAF4/gnTY38ILkMRIaWV4p
	38is3gX8msFFkjlHtvmMT8q7Q/WIgZr/1nF/ijOcVU0O1nEnT9GXUWYJPmLS+JAI3QncctE/C8K
	aKbk9aW/jnFTUGbQ+87cwq1rEBsINLmjPw8r/02SkXoNPDcofFSzaf4w6ecLIzniQA/ZG6vKVuG
	TNwkBgphaG9ARRGd5dnt1Ho+u8ABZvlqFZ6rAoDrz2jMfWX9M18oNCnRCI99TDKs+tYLUurnnUi
	MvRKue+bLDQ1fdZXirzpVYYjrJ1tQrs02pG9S/lJo/soGmhh0iQ1tMHdjbofYlng9QONGGgKUzr
	OMSd+GuAD18EJJVFlQyW4DUOmMt9qZTtAYNiw
X-Received: by 2002:a05:6820:1356:b0:71a:f8c9:c6a1 with SMTP id 006d021491bc7-71bf20a0126mr5573359eaf.48.1796512414781;
        Sat, 05 Dec 2026 15:13:34 -0800 (PST)
Received: from r7625 ([96.43.243.2])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8331ff6sm6269737a34.22.2026.12.05.15.13.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 15:13:34 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: stable@vger.kernel.org
Cc: io-uring@vger.kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH 7.3.y 14/15] io_uring/zcrx: don't sync dma-bufs
Date: Sat,  5 Dec 2026 23:13:04 +0000
Message-ID: <20261205231305.4158103-15-axboe@kernel.dk>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261205231305.4158103-1-axboe@kernel.dk>
References: <20261205231305.4158103-1-axboe@kernel.dk>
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

From: Pavel Begunkov <asml.silence@gmail.com>

Commit 7e3dc305a86e40ce1f9cd926ecd06d339468f5cb upstream.

dma-bufs follow different synchronisation rules comparing to normal
memory, the user accessing it must use proper API like
DMA_BUF_IOCTL_SYNC. Don't sync dma-buf backed buffers with the
dma_sync_*() family of helpers.

Fixes: a5c98e9424573 ("io_uring/zcrx: dmabuf backed zerocopy receive")
Cc: stable@vger.kernel.org
Signed-off-by: Pavel Begunkov <asml.silence@gmail.com>
Reviewed-by: Mina Almasry <almasrymina@google.com>
Link: https://patch.msgid.link/8e93a756a3b8fea2be7935d34e1b833fd98e40ea.1796301395.git.asml.silence@gmail.com
Signed-off-by: Jens Axboe <axboe@kernel.dk>
---
 io_uring/zcrx.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/io_uring/zcrx.c b/io_uring/zcrx.c
index 6d7abb1636e7..9ee53a458dbf 100644
--- a/io_uring/zcrx.c
+++ b/io_uring/zcrx.c
@@ -354,7 +354,7 @@ static void zcrx_sync_for_device(struct page_pool *pp, struct io_zcrx_ifq *zcrx,
 	unsigned i, niov_size;
 	dma_addr_t dma_addr;
 
-	if (!dma_dev_need_sync(dev))
+	if (!zcrx->kern_readable || !dma_dev_need_sync(dev))
 		return;
 	niov_size = 1U << zcrx->niov_shift;
 
@@ -1425,6 +1425,10 @@ static int io_pp_zc_init(struct page_pool *pp)
 	if (pp->p.dma_dir != DMA_FROM_DEVICE)
 		return -EOPNOTSUPP;
 
+	if (!ifq->kern_readable) {
+		pp->dma_sync_for_cpu = false;
+		pp->dma_sync = false;
+	}
 	refcount_inc(&ifq->refs);
 	return 0;
 }
-- 
2.55.0

