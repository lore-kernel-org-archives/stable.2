Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528832;
	b=Q8hXgty26LvDtzoVkLkdHv9hfg2oWd2RoUsa96sYw7007eymcG5dcnne4t53AP+KMSa0
	 7RI2EWrOLdkLaQ+Gci4b3RWrl+iOgpkqbqJyd0Stuh1+bBekOtOjXynEBl64sUxis7Gxd
	 lcsXOCsOcSr8GH1HZgAsAkzaZ+FJ1ZYZL1Xm/ybDxja23EvbdCneqzT+pMC0Wjio1XToh
	 VGE+HcdQSww1S9PIwhvqp7bmifyFGCYDYp6JWvq2zg+W7tyjNuYbMl9zcIzWw30UaxiBB
	 ZJ0CtAQ3mPCFF2cWwu3iD+RXThYC9fqMlVVeH4uil77hnpz9wdlaMnOJLu/FgpUfEEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
	b=WYsCF5+Czo+1N+rZGyG0RP8Ql1ARIMQp4qqXqCdbHzpNnratnXZUwcl6VQf5fZlm4siv
	 jRmxRstIyhjWx6jZwIDMqCXHINUdS1zxbp64bHohSc0APlnR5Nw9R4eaV94oyjAGtkHhF
	 Yxc0GKrGUPVZEXYTNwu/eYMPfVcZPygXUxvCDSBMZAfS8nn5IyRKHbPTYO2CiuMqXxYDw
	 deNb62YQxh1t694kb3yB0SozkUvajanQSOv/GX/uCf7go43iTZnhHoI3PMX0hw/n7pRQ4
	 Z+eMt1WM/J1rng0S/AwdmsqLGFxVwpv3YIVdHINt1jIEwwiWZ9N6GF1ySp5Y0QSc4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQL3coM;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE9E606A685
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 07:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE9E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tpQL3coM
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so2660945a12.1
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 23:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798528831; x=1799133631; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=tpQL3coMJcD7M/ygsuodiUp2CCAh9NrTx+7874ULXMnqwZCtomxYpH9rlw6N0BcLA2
         n2+B9DDf+yfe5c6WqekFLUr6P7l7nK8bC5vG34qfcv2snQul07LPFGkoA4yQGbgEZbKl
         9YFr06QGkYvK+2OULs1Jn7fdfaloJmAebS0fGy59fnRvIIeX3J4wJqTvH+kx6TjmwfYx
         CjI+Bzz1Zeqsq3A3zLwXE+FSJsUUJwz3QLalryoNU1KM6UiuA9YebWsKalTZDoG/8+eW
         7ZwSZbVGbN2dELIDN0YBGstTZ+bS3U/Z4/oHVt2afRXstN4eiWtbUb1iYQb3euzMGGlZ
         FDmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528831; x=1799133631;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZlT2fwn4dWhSEJgd7T2WVxcpsrAoXXf8HrjC1BxiR4E=;
        b=Fz0eR/YwZ7pkzYG3wMtceC5sbusYFab4HNe5K6auNjOX8sqlmY2NV04PUQiCsSXR1o
         LrrJgwC8e3Xy/CNKG5hZr44dM+3O8lPqgWYapNLT7g/PocnhN/bsWeip+EDiUeuiDUwE
         ZM66keIHG/HuEX58zImvquUMp+M+tu3t0vn1NSlb1HA+fCWxKtvrn3Ubz5LsmGy5NvDr
         9Kh0DAS6LsI8nPq6TYZF0MRUHqFKxC1p/jlNd9bdEiSzdheHJMswhkLZ6FNTkU9OZtRF
         brwJNN0vlNgnKpgjWK1mt/JMWengup+0U0fd+/qRQhHcYAtWn+nY7OUlb9+FQ6c9BkAc
         X4sQ==
X-Forwarded-Encrypted: i=1; AL+hErHweQ0qP5NPyul/pVIJMmbXMWnS9ZE48N24RILLfnYwxy03gPYZqDMRw0V60+CFMWp16TYihRE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWwl+7oObu3T+VdJHYKoB7Vjp88uedX5YEL68WMlmjezjbnCr8
	7Hw5K+vR7/0XdOuFrxwq4AFJDWN1qVzkV8BqqiGIpKulBawdUErDZRzu
X-Gm-Gg: AZFdTZdt58u2u3ae8bh2wFMNZT1dC33FzObW9qE1yrDAPbIOqnMUxEju2ZchNFreY3H
	vL8uJAQfdtWRn/aWsoazBXAu1qxn4t6GYV4+o88oB/2cchcLOxp48PeU+rTpHSivMiQ8x98THrH
	eZnw2Hy2TzuTEPvMiAcjcRT0XRyTXwvp0V6Rx3Fkcvsu8cBhd3OqNUdY2Q0a7Pb7+HMdIbHb2c8
	HNJt7kXkubk7wah9rbfx/TDytj47+2vk2RodIxhYXhRrzvDd3AKuUJYkMk32NBNU4szznpGob8H
	1IgPaMO1tjN7giKRRhnQ3DFqjw2AhlerJzXiGfvntd3pl17TVxg1HG5BSZmXX6IOiZfV+bjrmOl
	g/Z4SVoB1YY0a2KWzGCFFgHfW8SCGLXGiYmUWnoAzYBjcQybEcMmTLgHYS9NRCi3WRIeNQ5VkCd
	7nkMXMiDPdgZcH8pxHqx1ZQAU6+UlpPoaphVCOrO+STQWdscEcTIyT+xJUbMcv6bqecPsNIsktA
	riiENVaIMzN/UckG3sfxtz6mlb7Z3FWXiU/lope1sKxqGQY9oIJly82Sc21xRS9Kc5xtYUTFKu9
	RiFH9M7plCRd7/7zrakyAlGrztXFpqIItznLwv9zyaQTyBApQVEdulrxSggYrPkizQ==
X-Received: by 2002:a17:90b:2644:b0:3bb:72f7:ed4a with SMTP id 98e67ed59e1d1-3bbbaed24e9mr14297678a91.6.1798528831385;
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
Received: from WIN-3OK2JT0I48R ([124.56.48.153])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb190f8c1sm3614866a91.1.2026.12.28.23.20.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:20:31 -0800 (PST)
From: Minjun Choi <sbfmt06@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org,
	Minjun Choi <sbfmt06@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH ipsec 3/5] xfrm: don't receive IPTFS packets through a VTI tunnel
Date: Tue, 29 Dec 2026 16:20:11 +0900
Message-ID: <20261229072014.142-4-sbfmt06@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261229072014.142-1-sbfmt06@gmail.com>
References: <20261229072014.142-1-sbfmt06@gmail.com>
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

VTI input stores a plain pointer to its tunnel in skb->cb and calls
xfrm_input(), which gives the packet back to vti_rcv_cb(). This is only
safe if the packet does not wait in between. IPTFS keeps packets in its
reorder window until the missing ones arrive or the drop timer fires. If
the VTI device is deleted meanwhile, vti_rcv_cb() uses the freed tunnel:

  BUG: KASAN: slab-use-after-free in vti_rcv_cb+0x5f2/0x6a0
  Read of size 8 at addr ff110000079b49d8 by task vti-stale/82
   vti_rcv_cb+0x5f2/0x6a0
   xfrm4_rcv_cb+0x8c/0xd0
   xfrm_rcv_cb+0xa4/0x100
   xfrm_input+0x121c/0x6950
   __input_process_payload+0xb06/0x23b0
   iptfs_input_ordered+0x352/0x5d0
   iptfs_input+0x377/0xe20

An unprivileged user can do this in a user and network namespace. It takes
three packets, and the timer is configurable, so there is no race to win.

VTI does not support IPTFS: vti_xmit() only accepts states in tunnel mode,
and inner packets that IPTFS copies to a new skb never reach the VTI device
on input. So reject IPTFS states on input as well.

The bug was found, and this fix and changelog were written, with the help
of an AI assistant (Claude). It was tested in QEMU on x86-64, on mainline
and 6.18.71. IPv6 was not tested.

Fixes: 6be02e3e4f37 ("xfrm: iptfs: handle reordering of received packets")
Cc: stable@vger.kernel.org
Signed-off-by: Minjun Choi <sbfmt06@gmail.com>
---
 include/net/xfrm.h | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 47aae21ea1c..571907e7d51 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -2322,7 +2322,12 @@ static inline int xfrm_tunnel_check(struct sk_buff *skb, struct xfrm_state *x,
 			tunnel = true;
 		break;
 	}
-	if (tunnel && !(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+	if (!tunnel)
+		return 0;
+	if (!(x->outer_mode.flags & XFRM_MODE_FLAG_TUNNEL))
+		return -EINVAL;
+	/* IPTFS queues packets, the tunnel may be gone afterwards */
+	if (x->props.mode == XFRM_MODE_IPTFS)
 		return -EINVAL;
 
 	return 0;
-- 
2.43.0

