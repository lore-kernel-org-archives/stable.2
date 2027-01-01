Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762828;
	b=vINxn59AOEyDJuAU9ILnl0A8K6Vg2LwfpZJVChybLIxhIoDJPL0dy7h/jFiSdtGG4AQF
	 EtMm7MvCtk8IzdnfDwmF53J8rBiMWjeI8k5hiNHXYZgVrfNmPF/5GcQXFd1I1TfFaaebI
	 Xmg3fc0s8GCsgLtZCREkUnsWeqDVH2aVdyiZQb/r1d7NWbkIgNiTPiMoS/C1unhXv6I46
	 nAR72hl+C2G9Szm2iaakPBBTI7/8B5P4AViTo4K6gorKcNDWiS91ITyS8sqnFGtHxF9Xv
	 87lXuBtwCJZjfItez1/9fUTWg4plH+/457RD5AOY7jZU2OSMhd0k2gmCRmvVcCK0Qeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
	b=XykrTlRi/8zwa9WWSoSruacXsLt74FRheacWgDcilhBIuSFDuKb917p6kw32PcdRtbT5
	 ptIhogtCFHvdvHOoBC0u0ytckeJtPLuKF+AkgTVYK5GGT7vjXkYTtn9L9P3sNMSMZzsXN
	 XuEYzzr+KHNEfFPHR4mtUpEoEzVjk3pimQVW119oE28GWCoSl7uFSDeTsUdMjBAenArWt
	 5/rI9S5kCK8R45WwNGN2wz27u45KBH9FNP1YRaFw8nFSqbf/ocSAyNvfKsYPwG0aCjDPj
	 s5PxyCycoOdPuLXTGes3jwTn99iuPbGv78p0LY4cKtNz92ZGI+VwiU2iI+ag6F6o0Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PYyn/ztI";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3ACBB606A69C
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:20:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3ACBB606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYyn/ztI
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4f15bc78ad7so2917184f8f.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:20:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762827; x=1799367627; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=PYyn/ztIQguP2RkRTP00t4bF8yODoAbkY3bfy9r83JFBFJrNU5yV25ZHwhF8T2MNyL
         w2+hnOfzObD0t0JEzqK9EfJNYRJP1wdWdIIAGrt+fKPJRFAB/Y8e/7pubOYIqOiEJueY
         55NfO5PFdXPKlL/32R0VXLThE3MOHpytCt/dX+k4zna6SDG86PAr6wh1/FTWvpzI3Wjp
         illfJhXum2/mCSFsE9/m2JyFml/4MviQKG1SauELHj6O6eH3INrQhKeCJ4jX3a4dOGpQ
         6Hny7WzG5w5ygTd/azfP5GH8dbGcYLCLJtN09aIskM6QLySmUcKna63sP1u55ZqNQnie
         MxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762827; x=1799367627;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmpD0j5Ycu+nDt6prIn5L0azy2edGcoZyziY9WsemeU=;
        b=ocL0ot59cC5flfSP4aHjD/wGlFF6q+iCNXrTfIRsvS/+yXQTMHTgwzpuHst2755Jcg
         xFIL7AI4k4T87va0WrPwgUSTqFL7YuZJtBLQtvKrpoUaT5eF6z6rPGtOwxTviNbyPv3S
         Yc+Osyt7eV/1fxdB6kXQAUw09LxMRg1Xq3fia9l3rNb3AlUSE0r8kEwjatfonRPG4lPn
         Q7wFHbv28wovK8ditiwU2dxnUVg+AHUovdx7lm0dHyjAK+as3dkEUtPwzuPuWbxEja6Z
         Pyx7XPfg/MipE9oOWTpD5+e6lGIxUjx7bs14jGZLRDDi2JgFL8oUxKu7kSK9YWttoZa9
         Ug6A==
X-Forwarded-Encrypted: i=1; AL+hErFYAYk1AduGZ/7p5x9sruiZYlQaJuDpEXd1e6RIlB+4h6tzvduV+11qcwsBhPk5/nU4Ew4R5dM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhb+QIpr6a1Tu2LQVbsMRkPSjJROVE/qGb32j+DGfLZ5okHywZ
	Pjatu2TnapVq3eOdmPQDp/1E4hhrnoRveN+u0n+oYvun8NzqSXeMjtmQ
X-Gm-Gg: AZFdTZcuMkxfCvSg2X3g7oqjWQ0w/aTaJgU/fk2+pKeiq+UkGs0B1iW4FvoPP8ngAe2
	jGxR2O1jAn8NGJexlz00rWAV+UaFnIpUVzFHrje2vQAm6HQPOsjo6ZLZoBwcVqjM+GKlyLQlOm1
	A7ZXe+kMXl22itjNnJP6S72EuU+cOVL242Oy8UmomPkzGhaVeToSJMLpfzr2sf0t5c7TQqq7OrL
	vQ3vpMovtElBC8/3MMHpOxamteBCvKX3LQotojoLiefmsTFxpHH6akNuywo4Hv/ua2SIXhaSeJp
	u6zwHFXbllgbNrsfjUWpFsZlJ195PUFpftqwSloVja5QLfBS8/dqaTyfaE71rZ0oGA+StnVf3JI
	OnP62KP6SXsBjRj+vetLpT6hun1P2OkmUAsBDmnv1Me02xTabgMMTvJA09cZN+Gu7xXW5BN3mMz
	pGxIW6RBfJu5xKbLaX3sE6DvwBYTq0ugEiLlFfnayyjZ0AXv9Wh6fK63uKaQTkbvPHv2ehK1Mwd
	+P0iEl0s+u25ISfKx/+BIQX5oRlrr+ipo3rzlLN6C8tVcvRJ0X+ZwBgf0LKEzYZkL3w1KbdpQlh
	NdmPzAo2yUMkz9I/HYEAIB0abgslrCXQ58VnkOdu2KHZF5kFxLG2QKw6bA==
X-Received: by 2002:a05:600c:c096:b0:4bd:c6db:18ab with SMTP id 5b1f17b1804b1-4bdcf8c0893mr401176065e9.14.1798762826556;
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm93255835e9.4.2026.12.31.16.20.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:20:26 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:20:19 +0300
Subject: [PATCH 2/2] wifi: ath12k: Fix the tailroom check when reassembling
 RX fragments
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-ath-defrag-tailroom-v1-2-1a5d81b509ec@gmail.com>
References: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
In-Reply-To: <20270101-ath-defrag-tailroom-v1-0-1a5d81b509ec@gmail.com>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>, 
 linux-wireless@vger.kernel.org, ath11k@lists.infradead.org, 
 ath12k@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762822; l=2179;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=mBqfbfJ6i82m/LloOlPPcqIWYjDFfUWwVR7WyeYBQYU=;
 b=HUr/bNC1fxU22nOGBG0LzF2Nr17ak9G3PgV3OVeYM2jx0GTeH3MBuH8Ttwz1pOi9nYW5KHV/5
 of4EP2HTtIjBB/oVlk2JI5sTfmz6I+LB5/3dzOWKRxv+1h6783xHPbJ
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

ath12k_wifi7_dp_rx_h_defrag() expands the first fragment when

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

Fixes: d889913205cf ("wifi: ath12k: driver for Qualcomm Wi-Fi 7 devices")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
index 473887ed4b..cdc4bf3a88 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c
@@ -1137,7 +1137,8 @@ static int ath12k_wifi7_dp_rx_h_defrag(struct ath12k_pdev_dp *dp_pdev,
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

