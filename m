Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445406;
	b=jg+tpXBDTYYmxlAN8vLbHpic6H76mGk1Dt7kLgSMeFRRT8D780qfQUQHmeThlbhv/1q1
	 fzpamt/Xg2pY8ReBBmAsp1xR1kB7Yyj28BcL8DcgOZuememgDr+RVm/wlca7i89oDU2pN
	 zEVUCmTxA5Ev8uP40SmAGsfVTCAgn2jPKNDzEPku5NqlKOckE1f/k2c91nMNwzhvOEtoA
	 9PgXvyEWQCD3u0fwrRpYjagTIKYIr8Qp97+saVrtDv4fkcwNuil2Ll6AyroQXSxyfVcOy
	 vBQxc91UMo0gneDSY3VyS2JlYB5HCLW8YgGNzk7mlXM/UlnSvdaKjfFwI9XtyMh86sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445406;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
	b=fCD5f3GoTrtt2ZcePeYL5BZc8Rhsq5PFkjS+w9v+6TUGlkKJaBFlNXJ2AQLj/vZYKawy
	 V9cMMhC1/kUIaHk8DRHtUFvUqrabnL3sa0xnwPRUbnOpiWKM9ItnDty51yQgLuy3XSsqd
	 CmE+iNt/VMvKZjvDr8iA56DXbsbK+IlA0usAiC2utWhDD9PGl044zo1C+alI9lEARdjel
	 QLyXg61WUybiqr5tUNp3mwTpk0Qp1L4acgN1db/TbHzsGv8XHCl043b6fNFHOlzO1RTdk
	 n9Ml4h4z79tSYxtTKiIfTVXROqAAeXyhRq8jgM8rWao4tvIfF5OzYB5Hbwe/Pg/6kHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 084A2606A685
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 08:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 084A2606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rgwzX0Lw
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3c846dcccso1362484a12.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 00:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445405; x=1799050205; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=rgwzX0LwQQCvCkSJIgqML+prgvdWjApBV1Dt7etY8BJ2nqnhsXps58NIJfHwrHphuK
         eeW5j6U6VwaWcX6D9o9rxXKOxy0/fW2qxXLK/rHEfNvamW/PV1Bqnn2EhJENdslLRvn4
         HSg7WO1AFopNsBzM4A6PLtENnYNYsXj85UvXZH2WgNj20YOfVTpNXzIxudoPYVEKrF9O
         7yBCpHhc1eqSTkhObOlczgxcoDvbKxd6gmbBP9MoXs0cYQQYR9/jsx4k9IsRbsC+DHB/
         stnq0CfdVLucewxoNwos/KB6ppWx69PKrlpwJjBlsIJWsa/n1ftfA8ufK46/CDDn/8xx
         I5Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445405; x=1799050205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IAnGGlaozPQvUGHJQlK7PjGKUsyNL57WYLwTk4O35Dg=;
        b=ey/toctpfc3ineQSlnrBnBGZLtmyl+6lUqw0RU84+c8lm7Dud+j1aUp/M4c6DD5dcK
         Y2owckieb8j9z3C1+1RFNjgaTEy6fHUdu6QhSR7cdXSfphIGPlT/lfUVis8LnfYgDQEQ
         mcsfWD9hS7tFNSFHrdV7Wnh/DEkH6B7xkx+ZVGD+BQJxix4kpb3ZMvRHGgTtHt+YQRo7
         1wqZwynsfGg2yzqxM7WI7ut9DhvtxpXtZRonidEMgviXj5F0kq9bfhLzHp8S5mWCguOV
         g671X2uLzheW2GaDrRVD0agMVP6TZWux/ZsnbDNcxkouULgvntP1f9cmSEotKXyXai3s
         ei6A==
X-Forwarded-Encrypted: i=1; AL+hErGyFuizlaViI/K/abx2ndntAL4pxkA3LAJu/HvSt7XdfEO6w6layej3t2VD3eZVnOPmTPZUUiE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH6KWcF4hmU1Nuym35aN7HGMBzNsBgxBTg5hxft5kuyXxMTnM+d
	ngr+82ktwuDaYLDpKfyeGqKUkGV8cEHMepcQuQ7+clr9bIU5CmsER6D5
X-Gm-Gg: AZFdTZeleUEPY1skbu8o/x99AOTjt9HNFdtajO6Di9t/6hHhom3wTkyTAXurOtT1UHr
	l3yCSsBTKHM2UgG4hDqOXTJ77ME2znb+UjySUUESboAjkkcBMxt7D8FV1jEQpPNwSYthCEfLQIm
	Sm+XzZUDXygJWIlUeCr0frye0jKsVl3zzTWN1Jj7f4WhJEA2bdxBUO9kLMVnhaa0P2j643ar4X6
	FmA9G9WAJ2mEzyWUcXYjMORVhbnzj2UrhjFFxFSJ0xOsZcSKaTxx+/GmbB7UwBVIuZ6EatW1Gv8
	o2vLkB3e78gcz1fNl3omcQ+sj43Gu5hO6weXdu2Itlm4Ok1WZ6wj0IP9RK8PAHzTxYXxDIuV3o9
	64xOw9cpm/vw4cte1rxc71dyVHQjC0QfPGMB7S6FhXViu55cQHR6e5IfLBMzIgVRB/N6MLunwk6
	ue/nFWCMpxjKx9IsXo52AzR++S+IfftOTZjU/h4WKt94bpbphhgOsx373hIPiQGyFq33kW5ym0a
	kKiSumQuw1MtDsTWXUZDHaatMBBrwGZGYHXUZlOknTfj9FHgqSMDmpYYg1z+J5uB0ERlJSs3cZw
	jA/P0Rj/knFThhjJwXSJEe7sBQGD6MYTo1ix86sFpRctIbQdwcZVRsM76deQ
X-Received: by 2002:a05:6a00:929f:b0:8e1:4716:937d with SMTP id d2e1a72fcca58-8f274e0254dmr15500425b3a.34.1798445405231;
        Mon, 28 Dec 2026 00:10:05 -0800 (PST)
Received: from amax.cluster.local ([115.233.223.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246264551sm19529339b3a.30.2026.12.28.00.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:10:04 -0800 (PST)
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
	Yihe Zhang <l1zao@zju.edu.cn>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] gve: free XSK buffer when DQO redirect fails
Date: Mon, 28 Dec 2026 16:09:24 +0800
Message-Id: <20261228080926.1415359-2-l1za0.sec@gmail.com>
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

On a DQO AF_XDP zero-copy queue, gve_xsk_done_dqo() records a failed
xdp_do_redirect() and returns to gve_rx_xsk_dqo(), which only returns
the buffer-state descriptor to the free list. When the core has left
the XSK buffer owned by the driver, the UMEM frame is leaked. This
happens when xdp_convert_buff_to_frame() cannot convert the buffer, and
when an XSKMAP redirect is rejected before the buffer is queued.
Repeated failures can exhaust the receive buffers.

Release the XSK buffer on redirect failure. A failed redirect does not
always leave the buffer with the driver: paths that converted the
buffer, or xsk_rcv_zc() failing because the XSK receive ring is full,
may already have returned it to the pool. xsk_buff_free() is safe in
that case because xp_free() ignores a buffer that is already on the
pool free list.

This change does not cover the page copied by
xdp_convert_zc_to_xdp_frame() for a non-XSKMAP redirect; that copy is
owned by the core and is handled separately.

Reported-by: Yihe Zhang <l1zao@zju.edu.cn>
Fixes: c1fffc5d66a7 ("gve: implement DQO RX datapath and control path for AF_XDP zero-copy")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
---
 drivers/net/ethernet/google/gve/gve_rx_dqo.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
index b4dbfb1ba..349b42d60 100644
--- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
+++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
@@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv, struct gve_rx_ring *rx,
 			goto err;
 		break;
 	case XDP_REDIRECT:
-		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
+		if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
+			xsk_buff_free(xdp);
 			goto err;
+		}
 		break;
 	}
 
-- 
2.51.0

