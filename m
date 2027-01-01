Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763949;
	b=MS2IAl7+qwuI4UCXUVJlBhKngNhi/HOsfdKT59OLsJNWLN4Qp5zqC1/AAbs0bNkAT5U1
	 gaw33SXp7p7ynpdlLnbLANeNQMTleTbtT4FpZLLorTp5r1mHXRyCW4BU1hCkpZ9b5Mto8
	 IspI18yRLwdcRY7Z6WuGQ8ZxBpeCYX16Vdaggw/cC3+tHoojbelg7kb6PuHto6bMb9VXz
	 vof/PDeRemrhdJ5p8ALOEJCxtDc7uUjjCcS1rpvnFLomWJ8Ap9kVfJiGss2ENOTeRUurF
	 bRAjyS+BwHS6KMW7IFVlfIGPt8tiE8yPpI+C5xpHvlgOhRvXF3Swz34vKOLUCgpFdGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763949;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding;
	bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
	b=s8234WLnLaBAnHWTlTRuwWfkBEcy6vxzZI2SsFUSH5HoC+R9JG5Qs5CSBU5CCVashjpw
	 t1Y5cYAin2vcXzsLnzShP9rdkOyyVa6iW+xhA3dRROh2UAN4HC7n+/qWAqz+SV3FA1eBE
	 XKssq+4nbsHfhHyyrWfF6JeQIWoPwoBoA5E/fXwYu2Y2dWmIJzEhHYdP1wmuBunMOXF0l
	 pbNcU5srPXgEELSJLhsSOWFR6fh1B6moUKgrIapxHr2yiua266TUoFFCQ9NL9RwPR+FsG
	 44SuuN6tesosFbWXT3M1Xsj4PNhHuUMBVir/cl9jVsHUQ5fYPqfHSaLOTOrNjQ/dC6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJbUjtLT;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC426606A68C
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC426606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TJbUjtLT
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf3936422aso31487545e9.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763947; x=1799368747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=TJbUjtLTOI0CxRdz6tK3/CZJ6+wfdY62iF7dj6Xb+qUW86d/rxfejnElgbx/0FXJBO
         FDk46A+ckQBN8SbYMqr9SmerY04LNvJEzC1R3tK+fo2a8FQVsC4Kmf71qRqALXIZUDiA
         ofGiXZC8A4si9ZSvNjXLYfMCFgZW+SxHc2upjjD/oAdT+xiLbri3WEbkcteIgroAFYNG
         q/pZplwr2zmyem9FxYzJfJILSf2dRq/fwKlJXno4W7hul4A5DMzXxgi1SGbPwqAKD3tX
         XkkT134CeeogueGFCgIE6zGXS8jPJNB5xLeoknjz6ZlRSjalmeu/v/PPGesz+o6ocsHJ
         CEfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763947; x=1799368747;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C+pHBk8XSuXgbR9qEvF+4HxyMxamOM0aVmeXMT9K6wU=;
        b=vLpmNE4u9vQQ6L5N6w6M1QqoFB0Ylw+q8tna6Co3FlVLGj5y6l8N7QPJK3UA7/UNDX
         dpinxgPYDPER4O37fLIZ8ZLKCUhd8uB99diQXs6lLaRxszIJCH+afAiIIN6iKhrxrgor
         mQx4z4tN8cC+RuKic4v9LNljPxGvIAhf4nJzFk/mkAZEGUuuHjQoZNPWz0GMcelYQ4nw
         ytwxpQmF6TR9LlcD0pBMS6Cv+ODPB1abRiwFCA1Ga9KNpI4fcFuUwx5rvw8pQ1w3ZdkQ
         as587K1chPYJO3DuRxKtjrXBVqhvUqKnmbUGqzd12N8/NKq1+OwDjXWgRSw5pjzQ0dZc
         J/wg==
X-Forwarded-Encrypted: i=1; AL+hErFPnYWXCUDQRSGj4NHjRH8spTNsXOLOnZxWTimrtyhRiTubrpMafrzh5vPPLiK/ZKpgtJmfPEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYW2wyAi/JRpXDOM9tz4fjsZ2sb5lDGoj4N5K9oP6ms5Rapkcn
	hMJy2xlyLa/n5Q29OclQkx+5pfrLq8UPuBY3BVMyfDs46xlP2Ut8zueZbcwaS3rH
X-Gm-Gg: AZFdTZeHoPLP6jzry14Fp6OID655U5kr3hyyA4aBB+28lQXnF2+XbirGEAdRQI0hLMK
	ypLNs0NWPqR8FtPcjSHwn8ZZzNBSF1hgDXeOU6ueGT//fL8kAnIG8Mlf0MLiH+Uvxpf/nIHJO0r
	NpvIBBE3k1XDUTpr17he1Q393TQupkDdkeH04wB8aqyPuwFGLS55fvTcRdc+a+lbtzKY9BWXsN6
	s0G1cdLmWaLZpKN6T+Ou1gRJtUyZBKwtIBluZsyU95k3G+KDunumW/jIzyMX0Fv3L4ES6X/PSup
	acCm74UBYVzp29KxbNQdX3N5JQ4eaOZ1QVJCbY6KuzSvblj8/XA+vANxo9i7C0mH+ZbZqoYd8CT
	2seY/S+CrUQplWbICrcqJMDU3Gx9EhD6e92Dvzd4uycDkZ9jY+QfptXVCt382DIva7tuc06gi1E
	c6SC6i3xM6zGBV28GYCnN1YWxAD3K6LoLcDRU0G92akxY9mbMfXlL8tr/+1wMvjlCvU13Qxvjex
	91Te3ce+iU4rv2QTHhCvyKEKaCrt/SqFSQGbXLmpmGAnz82KG5KzsCk1bcA+wm2G1LDDCXDVVo9
	P4B6pZOfG4saNZDQwtTbEC6HhNndIMfa31mHaqTrwjNEdnwbo7varaQWyuNnT/Iks6dGm499rAo
	=
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id 5b1f17b1804b1-4bdcf8d62f3mr533475945e9.22.1798763947236;
        Thu, 31 Dec 2026 16:39:07 -0800 (PST)
Received: from archlinux.tail29d403.ts.net ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm907823515e9.8.2026.12.31.16.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:39:06 -0800 (PST)
From: =?UTF-8?q?Orkun=20Emin=20Sar=C4=B1?= <sariorkunemin@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH RESEND 1/2] wifi: ath11k: Fix the tailroom check when reassembling RX fragments
Date: Fri,  1 Jan 2027 03:39:03 +0300
Message-ID: <20270101-ath-defrag-tailroom-v1-1-b3a4af0e74bb@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763848; l=2102; i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id; bh=OtcVBshk7NnGPBy60JrjLIMoX01u54w0OazPiTapzK8=; b=5beAIv/98DgXVb1bSxIK9iIoL8K0XGBxYdG0aSXiXWqQw6Z047qrAxbzvVxRx6Gf6MFFTKfWH DcFogeUTfcaAGxwRNZ++YutKgFaEYDNVMp39fviP+c79f/SY+IE/Lna
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519; pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
Content-Transfer-Encoding: 8bit

ath11k_dp_rx_h_defrag() expands the first fragment when

	msdu_len > DP_RX_BUFFER_SIZE + skb_tailroom(first_frag)

and then appends the other fragments to it with skb_put_data().
msdu_len is the length of all fragments, the first one included, so
what has to fit in the tailroom is msdu_len - first_frag->len. The
check instead allows for an extra DP_RX_BUFFER_SIZE (2048) bytes that
are not there: below the threshold nothing is expanded, and above it the
expansion is still short by DP_RX_BUFFER_SIZE - first_frag->len.

So once the appended fragments need more than the tailroom of the first
RX buffer, about 2 KB with a short first fragment, skb_put_data() runs
past the end of first_frag and hits skb_over_panic(), unless allocator
rounding happens to leave enough slack. For example, a short first
fragment followed by two fragments of about 1200 bytes each: every
fragment fits in its own RX buffer, but the reassembled MSDU doesn't.
The fragment sizes are chosen by the transmitter, i.e. the associated
station in AP mode or the AP in station mode.

Compute the missing room from what is actually appended.

Fixes: 243874c64c81 ("ath11k: handle RX fragments")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath11k/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath11k/dp_rx.c b/drivers/net/wireless/ath/ath11k/dp_rx.c
index 6d95f7b343..73e6c4e204 100644
--- a/drivers/net/wireless/ath/ath11k/dp_rx.c
+++ b/drivers/net/wireless/ath/ath11k/dp_rx.c
@@ -3387,7 +3387,8 @@ static int ath11k_dp_rx_h_defrag(struct ath11k *ar,
 		msdu_len += skb->len;
 	}
 
-	extra_space = msdu_len - (DP_RX_BUFFER_SIZE + skb_tailroom(first_frag));
+	/* msdu_len includes first_frag, which is already in place */
+	extra_space = msdu_len - first_frag->len - skb_tailroom(first_frag);
 	if (extra_space > 0 &&
 	    (pskb_expand_head(first_frag, 0, extra_space, GFP_ATOMIC) < 0))
 		return -ENOMEM;

-- 
2.98.0

