Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348682;
	b=n8Ul8Yjw0wbjy+UjVnfePWh1/fSsR5bKz4rptns3NRKHYM9I9ymm9qPDl6H+7qJ0McDG
	 /du7f/m7LX/NLZknl+cyQZo4354+SusZy0t7p9vLvKjP4O3nh3QJphhM4lsd8UWwpLcDD
	 gcsCWHonxMwf7ppu0KD4YT3vwCmit2eTwJLfkXIJT2S2ISl+UKWp7NDxDMSmZ3JRFTwCu
	 hjouRghDZ7ycPfSKvFOw0AP80CTQ4Bhe/cp02iOzUDaJzBqz2dC7VttAsFR4VTFbueb0t
	 ti9leKNIdU2Ol1yXgwDwjx+0e9eG1Sa96T3FjKp7BbV8diTRYEsdMLgKq5+1+58PGhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
	b=aBlzjJ5V5E2rSr4Txdzv3FsUjnjlDzHrbcICuUHE+SnUsGKp4UP32LESsBD4SWRNIlvP
	 l8jIYisnt/4cl5YhWN0xN4wV3J4pVjXUNVJGAeAjLXBTwvDJBnUbLGJKuNUQtLVJ9jrDL
	 W95MerPOk1UfWvpMoh4R28ge5FiaReF7+kAIRPDyrcVN1TN8jOKcP7Wsr3pPVB6BRbQph
	 hes7Sot/nLKvWWIZ7BlyP/ZEztBDXXD08+ElUMieebaj9+cl6oa54xAS8L6swYdc58u9X
	 9EF94krQlhy+/MY5T+2NoB6z6vk12Y5d1plAYPsPduY5Yvt/v6KvWVtX2+Miv55hcUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--elkin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="eZH2U/4x";
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA14606A322
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 01:44:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA14606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--elkin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=eZH2U/4x
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-341eff9e381so893537eec.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 17:44:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796348681; x=1796953481; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=eZH2U/4xpxpBrVkj8GbnRTwR8YlIb0Mc+ZZUcIvt09uU8/RnHgdsPWSFM5jAIQk3Jx
         nGfsz/v4JjOo8Nh7l21WGMHUKGgd6otlfLtzZqoY9e9JeUrVxqv9kx6iZt0oPAdfSZss
         X3LcZzyqqOGXymM9JhijQ0ZKLwVFjAp49oGMLFQTEteh8uh/P1eGCnhud7YBjE4bdnHK
         915SWwYd90sY6F35bYEnNyspFMG3oQALpWLkQzCUgulwtoW6Sj1Z+6m98eP5Ohur3xbJ
         PR6Pn78eYSu1VhHmYvLhcbCoQkFEU8oih+UZ4Ild7yffJ5boHh2zKZlZydPF8kZqVq+J
         bnfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796348681; x=1796953481;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zx1TwbMFX1cBjbO6JMZe+5cYxCmRsevxT6p7nuMZJjE=;
        b=afQOrI04NUzy9KPdz+vKsepqfOWZaCZV7K83Zz5ny0xljZmPSE/4hEMBC2HHnb0L2t
         zFSjqaZJKF/71c6ZRxi888yqJ4xVIIQxDNhdM6sa7dN19E9zNEaz5VfSA19YnzxXUMHt
         L1nPqJbCn70eUqn/7PXuhNGA1wIXS3c84Y4MHbvFaG8QCQc+3smRqUsmUbuYy9htuW7m
         Fn1hNMlE/EpnR0obxvFjslqAVgNAL9WtdZNcSk2Mi+DM/t9Y4KrUBdO+6jPWQlH71BqL
         qtNktA7W75e9Jv12U5luexq+Fd67tVumJvzroUFYcVGOBtsVRpGTcacCGx7jQW33SZPO
         biYg==
X-Forwarded-Encrypted: i=1; AL+hErEOfmSBZ3XNq44oPt8dWGScAz3oI8jVN2IPFC4gdOb9hHbNp/9YcF52RO2bYOusNFxeLNDarPM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8S9Fx62BeuJFsmjcJ9W6pfBe/GR7mFKFlHDvihAPTaIg0xBwvi
	w5Qo04MP4OhoBUIekdOD9QOyMFXu4ysHa05rOK5yzMlFy9YUYTHOjkTS2XbKU2IJ6efMl5W1/u0
	NsA==
X-Received: from dyckg8.prod.google.com ([2002:a05:7301:d188:b0:383:15bf:9a20])
 (user=elkin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8a:b0:386:c724:cc68
 with SMTP id 5a478bee46e88-38751fc4e22mr678780eec.2.1796348680742; Thu, 03
 Dec 2026 17:44:40 -0800 (PST)
Date: Fri,  4 Dec 2026 01:44:14 +0000
In-Reply-To: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <179573157826.3135.7446124224703168884@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261204014414.938480-1-elkin@google.com>
Subject: Re: [PATCH net] nfp: fix use-after-free in nfp_ccm_mbox_skb_return()
From: Elkin Cruz <elkin@google.com>
To: netdev-bot+sashiko@kernel.org
Cc: Andrew Lunn <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Nathan Chancellor <nathan@kernel.org>, Simon Horman <horms@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, oss-drivers@corigine.com, netdev@vger.kernel.org, 
	llvm@lists.linux.dev, linux-kernel@vger.kernel.org, irogers@google.com, 
	stable@vger.kernel.org, Elkin Cruz <elkin@google.com>
Content-Type: text/plain; charset="UTF-8"

On 2026-11-26, netdev-bot+sashiko@kernel.org wrote:
> - [Critical] The patch is incomplete.

Yes Claude (sashiko), you are correct. Gemini confirms this is as a real
pre-existing double-free (since d3e4dfe060cc).

I will respin as a 2-patch [PATCH net v2 0/2] series fixing both the
use-after-free in nfp_ccm_mbox_skb_return() and the double-free in the
timeout path. That way we get rid off two bugs in one hit :).

Thanks,
Elkin

pw-bot: cr
