Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596327;
	b=vU0+qfWqimyAlX8fmgSrNsAU7C4b5JNJrIi69xUaW18nlD20+XWBjeUWU2WjCsMoYnTq
	 2rKaaUYqv+JlfGvAwTZC2WDt4cwYhlS3K7qiZp6RxNNp5Yp3yL7XYR4gnjQMxqcUUhLT7
	 OyG8Irb6lv+8AuKESa5us1U7rdTyk7xEbUIJuVV95WpWyCbonzY4XOlEGVGDSyQC3ounn
	 sgJkZBKG3ul9OjvksnQbGZt7zGg/jDPvcBy88T7UYE6y8Twl4jApAPgDOsyttc0B1NYBj
	 0uP6hystw+FMJ8aq28t+jYdMZiRD276XNO+IX0kIDlLK93yGUdRvKrXkN13tdMJ9BcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596327;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
	b=wItTWMITAS8SeX5EZhlCRH4LKXJkAkL4VbjJ1jkUs/PTItChzR9vNS/wgirY18ef0fSR
	 XyANPk1d/Acq9UvXSGnk9d4sydsq6/R4qIxqq1VhMdctCLcVoVW+x6P5LOGBoYhp4FhEs
	 8AhUCOJXVXUVL+6PFl1aM+x7TewPPTjiDFM9a+JIsi9tbtskhBxIiz99JasjQCxmUNsxR
	 c7/ImdY9Zbv81SzwJTUFhjnG4EL514FJmz04verTOUY4L3EGXYFfYkS9AyhRmNzUJtNfi
	 xcWlPBKDR2Vg9jD6N8BFiO6fMJwL3yLyaqHyYH+XmHF5HDmkaNqEyBsIWcbAFJ7+EUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6738B606A331
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 12:18:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6738B606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jT3EfLq8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1376075f8f.0
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 04:18:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797596325; x=1798201125; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=jT3EfLq81/F6BkqReSrfQ516w1Fwn/bWOthsvrhscEyMcW3H0sWZg/CVOkjT2aKtW/
         wlsPLu2qpKiwpVvvLYDPIXSXt8KzdfQ571TMI8jwKMAogMMfHReqJDGeWobr5JckFltx
         VJRvQT8zKYGTIWUjZZ+ez5aJmHPEwUkLrkcHgasDKcQk4Pg/IddQYeniT/JnDA8mbaMD
         mZw3O9cwoD5PIMwVnp3AVu9qu3ICPLMXir309mP10reTC8wRuBjElfOppj53GAXEa9Np
         AcqCIf5gUUshLzwjwTBIC42CTNWiDKIXLnvIwHbfcx/d3qV2/I4vqxutjYu8jrgQ372b
         M4KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797596325; x=1798201125;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U6+EYPmTVUyDluwDyDWb2iyHeZ/J8A+4/5aimZaWRA8=;
        b=hHFBX68CJFBnpnnxtfKtNWVJmUhsAIJIK/vYmr9nfH2SEPBjdVxIM5RisT/kHsmkQ+
         MISV/fyZE+rHmPZRvLiH2We3FvTBTs9E9lNt09qXDtbLwJcrRbiO/vnMcR9P81AwMKGD
         g+pBTW5r5gPEIprhqlf4VZaUtlL9mtUnkbVUF2jAyD/99xxj600r90UzJq8Wd4SPqTAb
         /gmDEXEWDSYHgo+KrGZzA7luW/U7w/+fTpvcgZeEqSkMxvehxzFvLj3OoH87RhqKOXsC
         HiZBdxVW9EUcpImlaByS+tK1fwfGbyHtnuO3g6SvOb3YRY7AY1Z7VyKPYyauSwo99ZMi
         1SaA==
X-Forwarded-Encrypted: i=1; AL+hErGy/ES1xep3ldFcYR3dXlXibGADrNCoak3YzqlzdHMjxisKeF/EdWqLePDGTLFaNcZ1iiKgtl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHul4xF0PmFVGuH8gWImYyTIbnAv3xMi59dQdRenTGS5aJQJhEx
	JsoJMchlwA/XrUnV6M2MB8fC4huNUEgEn/BZohyO+XyJx8gJInkF/otU
X-Gm-Gg: AZFdTZfnkkSm70sn9zX7PujwGRx3JtM5A7HDgOQiypBTLoK6+ucKh2X7fByzP6GBMap
	UacqpdZxiTOC5FD42K/6CnAeVH13x8MsvidOrloMZLpVh4tsgzvJikt1pQmSCjPFHkpavKXkdr2
	wHlpBGeTJuqs6GtAPtaxMjltyWAjQXA4dEfw40GMH4/ZaQVEg3O4Z6JBleZ8YNt4QxuyL97zFzp
	63nlbJgag7FNfyxsVPCISaz+A2pBQm6KVf3ec1hrdKPCCoySvHBCv55TFbfU5Yz4QqyL0lVAZxh
	9CCSD/4zxJzS5nE2VA9vlzR30CQAaGuWMkpA2WLIg7festlBo0AB9Mg55KuBrYQC6W988IZ9RJd
	0YrvOAOpy5kf0yrCGbegUYCmVVXoaLW69WF40nVOJAEvq5xpGRMfONKEsjvot1H0YLULVNud8Ae
	a3d++t4lgs9Pah/2e3S+H97LLXszLIiq+h+3e0R0fKmW/Tz9atL8eAzSnFJNZh43vX05S4ODj6G
	nPOXdMNEFfTXEWNvfFda9HUaXiX4VJaaKup/EvDHERxl5x+oOGkCa/6gDZUNjSovTLX1f61njSi
	g4zeCd1F3VcnfuiUSPoKiQrey1pqB0FuyvffgksVRs380RsKq401HezJJNi5OYY=
X-Received: by 2002:a5d:5f88:0:b0:4e4:93e9:6bbe with SMTP id ffacd0b85a97d-4ec2001aa02mr10115353f8f.33.1797596324635;
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
Received: from fedora ([5.131.7.59])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm19502399f8f.58.2026.12.18.04.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:18:44 -0800 (PST)
From: Petr Vaganov <petrvaganoff@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	ipsec@lists.linux.dev,
	netdev@vger.kernel.org
Cc: Petr Vaganov <petrvaganoff@gmail.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	Christian Hopps <chopps@labn.net>,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH net] xfrm: reject IPTFS SA creation when xfrm_iptfs module is unavailable
Date: Fri, 18 Dec 2026 19:18:33 +0700
Message-ID: <20261218121834.157491-1-petrvaganoff@gmail.com>
X-Mailer: git-send-email 2.56.1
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

__xfrm_init_state() silently succeeds when XFRM_MODE_IPTFS is requested
but the xfrm_iptfs module cannot be loaded, leaving x->mode_cbs as NULL.
Subsequently, xfrm_state_mtu() triggers WARN_ON_ONCE(1) in its default
branch when processing an IPTFS SA during bundle creation:

  WARNING: CPU: 0 PID: 61268 at net/xfrm/xfrm_state.c:3362 xfrm_state_mtu+0x513/0x6d0
  Call Trace:
   xfrm_init_pmtu net/xfrm/xfrm_policy.c:4018 [inline]
   xfrm_bundle_create net/xfrm/xfrm_policy.c:2785 [inline]
   xfrm_resolve_and_create_bundle+0x4e59/0x5e20
   xfrm_bundle_lookup net/xfrm/xfrm_policy.c:3114 [inline]
   xfrm_lookup_with_ifid+0xe78/0x4820
   xfrm_lookup net/xfrm/xfrm_policy.c:3344 [inline]
   xfrm_lookup_route+0x63/0x350
   ip_route_output_flow+0x239/0x2e0
   udp_sendmsg+0x2557/0x30a0

Return -EPROTONOSUPPORT early in __xfrm_init_state() to prevent creating
an SA in an inconsistent state.

Found by fuzzing with Syzkaller.

Fixes: 7ac64f4598b4 ("xfrm: add mode_cbs module functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Petr Vaganov <petrvaganoff@gmail.com>
---
 net/xfrm/xfrm_state.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index d7b00be32203..4f015d413417 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -3467,6 +3467,9 @@ int __xfrm_init_state(struct xfrm_state *x, struct netlink_ext_ack *extack)
 		module_put(x->mode_cbs->owner);
 		if (err && !x->mode_data)
 			x->mode_cbs = NULL;
+	} else if (x->props.mode == XFRM_MODE_IPTFS) {
+		NL_SET_ERR_MSG(extack, "IPTFS mode requires xfrm_iptfs module");
+		err = -EPROTONOSUPPORT;
 	}
 error:
 	return err;
-- 
2.56.1

