Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469866;
	b=uuvsM0mEFFj2GMMPa4+qj/HK3NLpJ6Den0qesOw/oHrJWUkSAfX3kAQpk0HiLMmsqpMs
	 9jXGcEg5dCkVqAbuTQGS8SwUi0rN1bhbhMS3Pqhvsu8MggdR7oWUzsAPCxEi+BEx4TIIl
	 Gxut8ou/6tUWuIjgf+9ICKgrFi+oaqCqwZ+PgYLBdUNwsI6VKbFlqR3ygR5LV0LdzT68I
	 ecNoaR1gHz0PUdqCOf11ppEFPn2eopq+8iLsaYOyHszcP6qhwWLjfbr9+tr/ycOoq0hc1
	 7UoMpGW9kmOnKLAyg+3ckUdcWnIG6B99jiS29FUCxvX9cm8s5hgKjoC1hIl2xW1o11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
	b=a3kk0ISNz7ascyvp/fLPnWlGikePT9puFLkc0b0nI5tNTHvcpPP45wBuB461AbiCfRpe
	 vYjfYG8gQTqe6hzVxTsqQNIETd0KqllqcDaRhIc4rG8b+ai0C6tUCkHoWQM8kBproJQLz
	 zeC92FbeNljXlg75pEiNhAqeYvWf8qG37YLXIcMGMF2cTD8Dzsn7hJr0k3k30MaUr9jT9
	 9Iphl/IK2iaPEeIUXlk2LxyKJ4u/nXv22ENfqAvh+B+FmJTb1k0RAK6xYIvCvFzuR/ZPE
	 MSHEQggLmPAlKRmRPXdUk/4JGB0syD2ko34TKs4TBK7mZgrTiINr19LHhSQGF/uqpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 717CE606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 14:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 717CE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O9Us5Ihd
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7309e15a4so44365705ad.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 06:57:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798469866; x=1799074666; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=O9Us5IhdSxe78jZ4GsluipeKXnes6atZuiN3sthrb2grfw3zzpbblYTXCTnVDBiPN1
         BclDVMErIgr3BzguYWcAkteYdvcZmImbv0dVVO3+glL6Ze82gLgwJ1SInoaxijIn0Bzz
         //UlejE76W9eNvVPfKwd1JEv1IwEkSVDOgm6HoQdMz2YkP4+xvo0hfTQNcyHa8a9OlgX
         aiu05Bn0F/tZ2BES/o9rPF1QUtgdYZoI9o1HymFzUSatypPdMV42rDrCUjzyx9q4C021
         Yx89vT00PWPvFP+oSgdgomJVX1ooqrXBFFl5JVePUMTfMW/RbVB0Za8WwlwD0KGwmRtU
         26dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469866; x=1799074666;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Oay718OVC6uoYd7eZLQK+hNl0uoRtOTn9lFcbBzXEY=;
        b=OviKxKguNg2kYJ51+InRg1/X/DHNKXxBRirfpecMDknrtmzx94Jigh9eNTO+8SY9g1
         YRrE15fgQukczyfiOKFGBj7hC9OwrtjalRGLInEbulEsOrJ3n6+n+ybO/v2G2oEo02Hp
         jCkGgMuv0sqvY6Wy1x+ahxnAwaYwvbvL24/duMGGEhLAS5S0lUPOckMSiQydjEBjvJE2
         b3RPId2BvtN6VvOnLsBcne5TP7skFAojcHSaacntIRZKjlkFptWsg6Krd5FSZyyELKXD
         Yvb3g+vC0dxJrfTSmnk2P6lQohbObVz1tcdxUFORgY1FtA03z4BOZkNQkbgj2zk47ZeR
         NVOA==
X-Forwarded-Encrypted: i=1; AL+hErHSRs7YJxtD2JOmmy2kbkfd/OigERgkR39u5LO23WjuP7SvDHBqmFzFvtuTARj2ncK5MexbtFo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXJY6XmEAe6HOlCfgqKsHkyWgELoEOkuDR/hS+H8cCz/0fbCb2
	UfwaJ/nAX/HBID4J8pMz+hVeNQ6fi7YeOnogomDEvQ2cSjSjZZF2wKQT
X-Gm-Gg: AZFdTZf4V0CSBG9VuTCmTTF4XyavHu8/oyDs3fI6x3Gg2nCMhVXjK+zcyuxCmW9399j
	+n+XgsbFPNRdtElyziym/g1NjL+hL42CoQIXaH0yz20UXJ+VRfU9x1O4NQ9GOgM5SFiDSX+tAN4
	g/ezRrAYrA8OHB4MGv/DjMEJj8Io7tDtTuvCfhMUEtUS6Vqykgus8M0Zsh6Tm7P1fg+bQTY/LrG
	AH5IpAqSLEfQkE07Wtu4iUMSWqkhZKHJR+QDlh1IpynY40swhmDIZcd/t2tH5Pjdn9ch/ZM8j+9
	c7/rYs5jcBkICzdKdH44cF902pftEbNRgC82gszOljuW3NG2Z5ZWr2LES+vpo96Pcuc+AeR+nd0
	oZ+kq+fCiwK4GFRbP6cEox9gPOigKwveXDlBOSl5Y5BBejfOGPar5NXTsmfgWDb3aDhiq548E8k
	931G1titDbbJjasceFGXiA0sxKXW8y1DP+jSxn46Ebc0OEj5cohK4VN6EFstlvbRkPnaDIbDPJU
	dGwtvFCkgYFXTbOFTCznHTZxBae0hrJTALoKo3/0oIuf2uoQ5cepD7tDg7zNPZTpaCafbkWU9Kt
	uux9/tKJXU8wjd7pW6IdOU2SZYzCRofVPpIuYdoj9uBjX6B1hLqeuQQNUCFenolhLaM/ycxDAjO
	R2Un1SfKbQ3SK3FYoCeS0a79H++oyaOlTC3xC3bm+jnEyGhki9CXF+Cm+22QdDzeRBeCKa4v+kq
	2oammJCa5E8aqmxYa0fxqxyo0uC3oeOiDHpfZgcwQXQwt5SYxylBObXfKP3N3Bxi7GyW7AHLTLm
	72gZ1iM5MXQiGMEsrp5BTzdMp7v/IQ/AUvR2nuIzES9nc9N4zhAuL5aBg5KbXCH8CkJ5WhI0hMU
	x2PT
X-Received: by 2002:a17:902:fdae:b0:2f7:294a:5f9 with SMTP id d9443c01a7336-2f77233b372mr174023795ad.27.1798469865725;
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
Received: from tokyo ([2001:569:7cd6:8100:ae4d:655:60c0:d094])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm156708485ad.76.2026.12.28.06.57.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:57:45 -0800 (PST)
From: Atharva Vartak <atharva.a.vartak@gmail.com>
To: Steffen Klassert <steffen.klassert@secunet.com>
Cc: Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	ipsec@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Atharva Vartak <atharva.a.vartak@gmail.com>
Subject: [PATCH ipsec v2 0/2] xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
Date: Mon, 28 Dec 2026 09:57:35 -0500
Message-ID: <20261228145737.204161-1-atharva.a.vartak@gmail.com>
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

This series fixes a use-after-free of a net_device in xfrm_dev_resume()
when software ESP encryption completes asynchronously (cryptd) after the
egress device has been unregistered.  No reference is held on the device
while the packet waits in the crypto layer.  It is reachable from an
unprivileged user+net namespace, with no offload hardware involved, and
was confirmed with a KASAN proof-of-concept that produces a
slab-use-after-free in netdev_core_pick_tx() <- xfrm_dev_resume().

v1 was a single patch that pinned the device in validate_xmit_xfrm().
Review raised three problems, which v2 addresses:

 - a reference leak on the espintcp synchronous-consume path, where
   ->xmit() returns -EINPROGRESS without a completion ever running;
 - a remaining use-after-free of driver-private state when the crypto
   completion runs after ndo_stop()/ndo_uninit() (the dev_hold() only
   keeps the allocation, not the driver state);
 - skbs parked on the per-CPU xfrm_backlog never releasing their device
   reference, blocking unregistration in netdev_wait_allrefs_any().

Patch 1 takes the device reference in esp_output_tail()/esp6_output_tail()
around crypto_aead_encrypt() (so it is held exactly when a completion
will run), guards xfrm_dev_resume() with netif_running()/IFF_UP, and
drains xfrm_backlog for unregistering devices in flush_backlog().
Patch 2 migrates xfrm_backlog when a CPU goes offline.

v1: https://lore.kernel.org/all/20261210081220.971668-1-atharva.a.vartak@gmail.com/

Atharva Vartak (2):
  xfrm: fix UAF in xfrm_dev_resume() during async ESP crypto
  net: migrate xfrm_backlog when a CPU goes offline

 net/core/dev.c         | 31 +++++++++++++++++++++++++++++++
 net/ipv4/esp4.c        | 16 ++++++++++++++++
 net/ipv6/esp6.c        | 16 ++++++++++++++++
 net/xfrm/xfrm_device.c | 21 +++++++++++++++++++++
 4 files changed, 84 insertions(+)

-- 
2.56.1

