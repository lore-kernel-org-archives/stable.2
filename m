Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408488;
	b=XEXjKTAmXbO3l+rU7YpfwCOB9uX2wau2CmKJpoJJVtZ4+YZ52zEFDoWwvtnloeg83sRx
	 BDtoN/y90H7KtbqPVDacTDRcyWd2otCSQ+oi677tw+QOmnZ93/qdC+MVV8w1nJzc44/mT
	 Uyv4qGvKo6oWGIhSiev5uZinp8A8qq4f06pQeZuyU1aH69W+O2X2W2F4a4sHnHc7xWZCg
	 bHzH206bXq9XFP4D1Su4WcMYVA7qB+AvRbKGiAz8yy1ADbdx67pyPy/nvbBiRc9AlfcgM
	 KQanK4c+ZVd0U0u6gJ0gNQdO3ESKoY7ktUFb8zXKpb0nH+smf1plD8G4Hujojp669tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
	b=FiSIe55bIcXtLGGkfbqedfCdd0rNXfKayCN0K3vWUS4nWGFs7xImd5gWxLUG+oXco2I2
	 Zjv7Iobi6u8bYmWJOkCxkjxFexv1dRQYEmcWaz0W1ZX+XRJ0QrYxx1sH187UU5jGC/CLp
	 skYFEHkNshYAhUBlJ3kb91goSKJgxjlsC2Az5yb5EnmMNSBNVLDPAADG7iIwJaiX4KeBX
	 Yhzph0ZHCCnwgdKkLPjuNSI5ulYYzBtTMwx5PUi34iSYHt3Joi3/C9fka0wEE6PksE8ub
	 tBjE3ZKOLHgSe/8w4oTg0nCWs9WdVdhIYhsdg/Q7pPfjELMfZwfYTPDQ776W8EHTDoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+4mzqzg;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12E34606A688
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 18:21:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12E34606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=S+4mzqzg
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386c3309469so2208515eec.0
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 10:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796408487; x=1797013287; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=S+4mzqzgh0hJ25XYlGltYLpk3XsuxWjyZVDFie2ERqS4zumJJcns8g3Qm6WYIRFCfH
         52Hq0qqL1fzTkCkmV7tCZrTeMnpEg4To5xJ3Hf0Lx68rZhSQ5e26lN8yv5bkQkngdwsU
         C9NkoZG58GSAZ7US/aqacYe811XxL1ofGUMCM2N0dkW0ahRisZmpl3Ctccholj5+Xafj
         6AftDkU1BXiaxP+Cx+TxOlqSSDfK0xpmFsNscNtJirJmO/bRmaRT7t4x36JNVHMlrnJO
         HJm4MmGmuo8B/bSHCxat/YfiO5UGMtAZDAUXsXEvrYo7c3IgVf8S8b+gsFisxl2F0O7g
         h1Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408487; x=1797013287;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99bMO03GtasZyLXyTPQvzrhILrxOFqtDTanSJXYa9sY=;
        b=PXcJrAjY4gMnBELxeJssTZQPwfE8c6Dj2BqNVMQwrXDDur5tQInIM3LV0HY05uRPOt
         dNUgoIMOds3Xurv5AllO13yN0iJ1Lobz75VOoZMpeBsZeaUN4HjAA8X2+CVDcLUY2su7
         MfbLyMxaLJyqGp47GKWvsqavxliOERf0GUndh1zK0hmlUtUW1+2NwgbAL2kfetMfQLwT
         E1ytCU794amBthPKBtdo0XY+66fxH3b/s1ESnxA4IQNEDSeVTmlVKvlO0MY1C0P+zv6V
         vDIniUL72fBnX8n/G9n5087OKDC6Brgy3ioqbd+u/CyZD28ZRnMcs7Atr4hBwf96tqus
         AwrQ==
X-Forwarded-Encrypted: i=1; AL+hErFlJB60yxM/0uVBCabhsZVhwagI42d2WYqKK3ngHSu+nsmnorr3hv9SImdKYDDTah9yWozv/6E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUvuY80POxTKJ46tpO+mtLFmhB0bUFKbIz7q/801Y+t3Toszj4
	1eD8VzPhtePjdDlUyoP+TTshktCGeRDDvONvcE4+b+EczBMETkP6UddhhMSnkKtpiJOdYPupJsW
	ZRg==
X-Received: from dycrt20.prod.google.com ([2002:a05:693c:2d94:b0:387:4e93:f418])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7301:106:b0:384:d59d:199c
 with SMTP id 5a478bee46e88-38751fc30d4mr2559300eec.1.1796408486922; Fri, 04
 Dec 2026 10:21:26 -0800 (PST)
Date: Fri,  4 Dec 2026 18:20:35 +0000
In-Reply-To: <20261204182035.364657-1-elkin@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261204182035.364657-1-elkin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204182035.364657-3-elkin@google.com>
Subject: [PATCH net v2 2/2] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>
Cc: Simon Horman <horms@kernel.org>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, llvm@lists.linux.dev, linux-kernel@vger.kernel.org, 
	irogers@google.com, Elkin Cruz <elkin@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

nfp_ccm_mbox_skb_return() casts skb->cb to struct nfp_ccm_mbox_cmsg_cb,
frees skb via dev_kfree_skb_any() when cb->err is non-zero, and then
reads cb->err from the freed skb to return it.

Read cb->err into a local variable before freeing skb.

This issue was found while trying out new Clang static analysis checks for
kernel bug classes. The finding was triaged and fixed, and this commit
description was drafted with the help of AI, then verified by code
inspection and compile-tested against linux-next (not reproduced and not
runtime-tested on hardware).

Fixes: d3e4dfe060cc ("nfp: add support for sending control messages via mailbox")
Cc: stable@vger.kernel.org
Signed-off-by: Elkin Cruz <elkin@google.com>
---
 drivers/net/ethernet/netronome/nfp/ccm_mbox.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
index 86d2569ff176..a6e20606b1b1 100644
--- a/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
+++ b/drivers/net/ethernet/netronome/nfp/ccm_mbox.c
@@ -420,10 +420,11 @@ static void nfp_ccm_mbox_run_queue_unlock(struct nfp_net *nn)
 static int nfp_ccm_mbox_skb_return(struct sk_buff *skb)
 {
 	struct nfp_ccm_mbox_cmsg_cb *cb = (void *)skb->cb;
+	int err = cb->err;
 
-	if (cb->err)
+	if (err)
 		dev_kfree_skb_any(skb);
-	return cb->err;
+	return err;
 }
 
 /* If wait timed out but the command is already in progress we have
-- 
2.56.1.987.g2ec0ab4260-goog

