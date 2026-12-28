Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445418;
	b=s7hjbaKmp56/16Oap9BxBbWHr80zNnIl5/l3f7/UiE3/g7pJFe0Ls4VIGFMddmVT6EkG
	 Hm4kCzWsPZI/WporkGvJeo6MSYt20O8itah+IaYOR6FUxrnZ300LjIZHEnWFFTBGtU+74
	 eXCNHPSbOhcezIDiC00KT4VbiTD5xR3IbOpiw9fIuxsNaQM54IgUNN3seCWQYpLvCI0KM
	 LRrkOsEX67iKisXygxsYcaLMETAYAafhkRoRXyfdpIvS6CTFaLAxz9TYINByx9K3l5K4Q
	 xILvU6M/5/qJVq3Mj75jZCCVsl9a0eLyCt16Y1jP+8nRsTUR4LpEfQIDF5uHxaKUgHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
	b=bfqH6JDIx/nQpPU+4l12a/3BtiMjbSuS2PlgPNvwz87oIRrR3MO3WnTvjJozvt6/oaV7
	 Wz3h9w/ydzaxpD0mV3uFaP0Fc7zhpVL87nRLz1Rs7a3q+gZSLIKLpR93uTLWjwSzwq2rD
	 jke7svvv/hDX+5QJrmnMz3HDR51JXW62yyvjBz2fjcvKAN9ZOJ1eNFPLae4RNJjAkRDXd
	 NtgVfPIDhLVla3EiffatYZ4sZEMGPuYntCLgiHk11oyvrq2cJqAcNxvj8LCMs5ir5QukE
	 JhvoFHPuZQ3KTjLryhtBw/DSkMEDDJ2liWbv3SXohTDPndA4kplkoB3GwrCovZFffIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO;
	arc=none smtp.remote-ip=74.125.227.194
Received: from mail-pi2-f2.google.com (mail-pi2-f2.google.com [74.125.227.194])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F842606A685
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:10:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F842606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+QlpAuO
Received: by mail-pi2-f2.google.com with SMTP id 41be03b00d2f7-ce465f05a2aso820355a12.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:10:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445417; x=1799050217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=t+QlpAuOmzzvJz7B8oQSkqAaDIBiX2YZtE1KJaFiaEB3TqVfO0iqPU0p34IfyBlnyh
         DcsCOHzONh8351ErK1G+0YY7LW2yb8omvmbQ4mUqD4+17W/eiD35EX9Tzk2GACite96C
         gs23/6yjYmtKMqKKJx7KoRdhV4dG2DXMH5jZvPmINTaDUAzhVc1Z2oCoVCi3ernRpct2
         gEFYOsOkIiIafnulOC1CzglQjdEVRMgdF69YEdGN/mg8UfoJNH2ZQh0iCIJnVVGQ95mn
         VE+TIRm0mJMAhFHMOJZ5DMv1OMrO8yQFB4dUHeaMcyikiVODvrW/VW3yzJXudo6Ji/aN
         yOug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445417; x=1799050217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jXi/hA6uk5tip7ZXfrAmePzPBSa4KTO7RL2ccqufDxk=;
        b=FBXFRkG/s8slwOw0J39HpEZEFo+5I4Bk8JdPp3w8y4/9o2ZOmuHuvHZlShF0l+X814
         jRA7v2Cf96HwqrdxlmPuveEyCoW5EGRqaZUKDcnOZqO3MOutBCFF7E7D+oIDNXuFt6nL
         Irk1IBdfHJLiuGi96p2TbWM1BnYJYeHrYvv9iVjX5O0uK0KSIXe1vA344M+GGCMzfT4Z
         UnaTIezwIMX0sCRYXsKx5xaoDRQuNJaoyeMQGUEn7GPDvIDS7tBccn+z6rot+oK8qo0R
         7EgQk6IhQzXOQCd8LCT34+u66AN5QkL3tI9oPqJVtnGktHFIoESMvkFs44/uY+bVqp0M
         mB9A==
X-Forwarded-Encrypted: i=1; AL+hErEL1zpqaw12pKsAm1LrvddcWioe1KzoV+AQqVAgTzl3GKs4oXUsu9D3A2CIlm7ccl9YQQUoAeU=@vger.kernel.org
X-Gm-Message-State: AB4q+uETYQ0xfLlKmg9McI+Fuh2OcpLVxhhHtCgJOyMbHIq7dIxbuEl3
	pyutVrZqEcOyanMT1kbsRb7rry3R7wjkFkChp3q7YE79lvLR7fKz9pwi
X-Gm-Gg: AZFdTZcCRkhQ5ge/VOAUWN8zZL954yaIcS7RUwwup3v1hxEsIzSSgRm8Ok3/d9hQnpb
	wfB7Ml1FVY6j4BLnhthwz7Cu4zehXCilDVA1b3o1yTgxbcoLIuHa3DFh1Wu1IZ2W38uS8u7D866
	OZgM5oytsXGg7iSSGrfevfc4wVl/Xb6ExzANhlrPRTXsY/wnRkvmiTMevRcmceWs67+58pPNvHL
	G+GknEIAbCPrPRwdddPAIWFCkeI9eF6GMzZG/qvR3ecyRDBR4yqDroowKvJ4ngbk4fiECim1JVl
	c+HBEuj64e8HNrH28BLmzxi1FhTclrIfOqrTYEFoi+91NsAyCBmH0hRJa4Fx4/oCIUR3SFPs4cl
	Ey3E630iNJrRbV0pdYxHZnzWA4ZsTEgM2W1lRly6YzXds7kH6dR/l+0vYLPKzYQUHuj6gp9ZO4s
	6Iw1ySbftaVl2I6cjAg9H+gw0MSqERDYxwc52+32nolp+kZDBRxxUUNRHoO1hkKjFcK/vHcCW4W
	Al0gaBMG4WPe5elGreKb30gUFLfaOtmlNbNZYf+ISlVOCr8yh+hcI0gRxk+2rjc5yUEyiWIJqWx
	myWHECzxOaJonLBg3RWlRWtwrEVssf2Mr3McHZA90jb0vm54HjENL2Imdp8=
X-Received: by 2002:a05:6a00:1709:b0:8e0:2018:145a with SMTP id d2e1a72fcca58-8f274e070eemr14490238b3a.40.1798445416908;
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:16 -0800 (PST)
From: l1za0.sec@gmail.com
To: joshwash@google.com,
	hramamurthy@google.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	hawk@kernel.org,
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	martin.lau@linux.dev,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Cc: jordanrhee@google.com,
	nktgrg@google.com,
	maolson@google.com,
	eddiephillips@google.com,
	kees@kernel.org,
	jeroendb@google.com,
	pkaligineedi@google.com,
	willemb@google.com,
	liuhangbin@gmail.com,
	toke@redhat.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Haocheng Yu <l1za0.sec@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/3] gve: free converted XDP frame when DQO XDP_TX fails
Date: Mon, 28 Dec 2026 16:09:25 +0800
Message-Id: <20261228080926.1415359-3-l1za0.sec@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <20261228080926.1415359-1-l1za0.sec@gmail.com>
References: <20261228080926.1415359-1-l1za0.sec@gmail.com>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

For a zero-copy DQO queue, xdp_convert_buff_to_frame() allocates a new
PAGE_ORDER0 page, copies the packet into it and releases the original
XSK buffer. gve_xdp_tx_dqo() then passes this new xdp_frame to
gve_xdp_xmit_one_dqo(). If the XDP TX ring has no free slot, or a
pending packet or DMA mapping cannot be obtained, the transmit returns
an error without taking ownership of the frame. gve_xsk_done_dqo()
only records the error, so the copied page is leaked.

Return the converted frame with xdp_return_frame() when transmission
fails on a zero-copy queue. On a non-zero-copy queue the xdp_frame is
stored in the receive buffer, which gve_xdp_done_dqo() already frees on
the error path, so it must not be returned here.

Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index 349b42d60..b566a2e72 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -669,6 +669,9 @@ static int gve_xdp_tx_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 	err = gve_xdp_xmit_one_dqo(priv, tx, xdpf);
 	spin_unlock(&tx->dqo_tx.xdp_lock);
 
+	if (unlikely(err) && rx->xsk_pool)
+		xdp_return_frame(xdpf);
+
 	return err;
 }
 
-- 
2.51.0

