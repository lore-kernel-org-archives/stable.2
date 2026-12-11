Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796958048;
	b=PspktT6jYYM61uvUXS2rvX5eGZsUq3HQLB8vX6DOysB1yLsy86gTV6cKt5gH1wlZ6e/Z
	 xB8SsO8dYFkEdmmjaIP6K1bnHW8XRY2yI0GZn9VeFdajyV4wVk+XDCDFy1+//jS9oRpAw
	 fqM62J2nTMxplOIEXS0eX3vHkQHFita/0iNSJH4IAH5KZdnrUCIFxooZ91yfeH/NBsLCJ
	 wxd1a9i+/nusQv8YLYR78YfZGlZHlQOCWuDlET/dTN31WDX0TXT7OpoqrdfgPwAu8Cyza
	 6MSeGWfcR3wUT4Bvyl2Dz27RnLfJEWBkEU1DDV39m8RK61fmPiz47+0Yklsif8KCZMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796958048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=IgI4OEB0VrDoEZiPFR7UqX1WJe/XRXV3nPGpnc2bJl6neAo8hri5ZC8MNX9d9E8+ZO1j
	 KzitV8dY/yC2Lhe+8a00MV1X8FG1q3U2eebVoCMd1xX1FQdoDOlZgX8aQNV0woXaNcMzY
	 i7A1FmBOwm5d7/kBy+m/am0EFHW5Sqji1viw1F2dwTg+izhcZSvK8KS7YT/9im1JqqVpp
	 Fi51beW5/K2VsdXerKENrjGRWeEfpc/lAMkh3lGrW8lzi1wWikbZtEvbLll66HjEqpVZa
	 XyTNAkXjQa6uOfSwKvKCzb+i87amZ87tCnghYhCllEvA69vqvJCSJ+vbBxmKECNWcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSlu7Go1;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1579B606A330
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1579B606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=hSlu7Go1
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-387504b29bfso55660eec.1
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796958047; x=1797562847; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=hSlu7Go1x2gHe+hZhohHjWbZj/HRjzDMiPuxoAWpidkma7EA2XkeyVPYdyZz13T5XP
         evHVoRxcN29269c1Btnn/z2WQrWL9j6Gm8bzsNcCIuIw0szN/8u4tJ+jRFgQTF6vXtDf
         oczXxtLfOke+aZG4xHwcPEdWNDghr3a7RLcyxE35P/V98SnmIDEe2ohklzx8dZt2nGnd
         dDAiAA/qNg5K0QYC/UgbFbtWXvOGsfDXwRXQbcTUM++ST5BOhzvMFlagzNtvObvfYvgf
         yrjNAHa2/g+rLd/sXXK3ykaP6eLeMQsXtTr7VE8p0+IcmdCEO7+unOS26DIApOlveSEi
         misg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796958047; x=1797562847;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=SMn5G4u6yxVxd9Tv/+6wVGM6Q4HtHzhEgBhCZ///y0oBmPOLffIaglQt53O660TGjB
         fBgXazC0Qriswt0837GMC2bdwTTDo/cSv+K0xZ8YbCBpuXEi723F0WfSmHvxlFHOWKFG
         ANDA8VkQ2/wsXzC8fqcN7I+oMzXWpzicuSnVjFqfcttIvzMNa7V94+e3ZkqlelbMxQ40
         knISAckfksbnFhp5/CS+dOElRduMbyO/kLqFs8IlPa7KwMpkNUe5klxeqFqxoe0IIpqG
         EI4/36++C09IEtLIJ814ZsTX2Ph7YL3vWFd+oyrXB4fbQ5v0VzaxEWjVGNtWq7poT28y
         4AJw==
X-Forwarded-Encrypted: i=1; AL+hErG4P5LCXcQEePTzrgn7/A3z6c01sn1XsslXBo/Nn+gL9owwUoemH2Iox1ovoE1Mwjdul2KSDrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG558sA9PZnuWioF89FUmyjOoNbJKbVbX+wcM8TxvdG4QRSZ92+
	b35JTNr96YKZEsK8EkLOtT/QXSFS9szSdibpnMbfBiggeb9KYHkKrx1t6SKDjLPNAgnUNa284oN
	oknZJOA==
X-Received: from dyvs17.prod.google.com ([2002:a05:693c:42d1:b0:387:46b7:3e71])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f694:b0:389:c85e:629d
 with SMTP id 5a478bee46e88-389e36829admr1144610eec.38.1796958046825; Thu, 10
 Dec 2026 19:00:46 -0800 (PST)
Date: Thu, 10 Dec 2026 19:00:39 -0800
In-Reply-To: <20261211030041.2301648-1-surenb@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211030041.2301648-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211030041.2301648-2-surenb@google.com>
Subject: [PATCH v3 1/3] alloc_tag: preserve the error when reserving a module
 tag area fails
From: Suren Baghdasaryan <surenb@google.com>
To: akpm@linux-foundation.org
Cc: david@kernel.org, hao.ge@linux.dev, liam@infradead.org, vbabka@kernel.org, 
	hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com, 
	bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org, 
	pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com, 
	surenb@google.com, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

When storing the module area fails after the padding in front of it was
stored, reserve_module_tags() removes the padding with mas_erase() and
only then reads the error from the maple state. mas_erase() walks the
tree and overrides the error stored in mas.node, therefore the correct
error code gets cleared and later treated as area reservation success.
This leaves the same memory area available for allocation to subsequent
modules, causing silent memory corruption of allocation tags.

Store the error before removing the padding.

Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
Signed-off-by: Suren Baghdasaryan <surenb@google.com>
Reviewed-by: Liam R. Howlett (Google) <liam@infradead.org>
Reviewed-by: Hao Ge <hao.ge@linux.dev>
---
 mm/alloc_tag.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
index 18bec85b6220..b4e55bbf57f6 100644
--- a/mm/alloc_tag.c
+++ b/mm/alloc_tag.c
@@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
 		mas.last = offset + size - 1;
 		mas_store(&mas, mod);
 		if (mas_is_err(&mas)) {
+			/* mas_erase() resets the error in the maple state */
+			ret = ERR_PTR(xa_err(mas.node));
 			mas.index = pad_start;
 			mas_erase(&mas);
-			ret = ERR_PTR(xa_err(mas.node));
 		}
 	} else {
 		mas.last = offset + size - 1;
-- 
2.56.1.987.g2ec0ab4260-goog

