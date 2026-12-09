Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796781751;
	b=w8ld+eBq49ZvEeDma8dGXbb2tODwKhAtQjVk9Iw/K40260MzROpXxWjwRLxAseTDOU3D
	 Lre9YTs1uNtMBkTjOAcIFRkmtdyWFKBwhgDT79pw4YBY8YNv+VaB1vaF3pKuaD9qZy+ZV
	 /IhnnrWVDs7affnCTBO/VUJX5w/I/zRQd4Xas23W3c8QM3BilgvcVchZ7Yw6Qfzv2k2FL
	 2EQ89lyh2tb76t2oOJI+K0wNstXztKxtbC8BBkuORoJ/KM3oJi6jACjZdbxkEQGiIhhdc
	 iACOOkbZEdDru62b5EouTlEdq7eMgyX4i+BkWWqEwEvVI94HP6oORB62u0d5TRzvrCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796781751;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
	b=bCJ6RctAR0jWWLiE2Q4VZ7K1uspOgSYJNqcvNn88Sb71Bbw+wajiYBYDa71hkICdX76m
	 OlHeZ+hOAzkPB8GTgBNI1s9AYiAp5zyLdUVvzuhoTwMa8gc7PCjd3F/t9tcYMLdIYcQLc
	 QhcjDpO/JtJTMMmxZKW8NrlNUmzgy/xfuHET8P117UKngInHdbceswtxPei7KJo6tbe1J
	 88LvVWMVBe7k7g6A4gN2jpOHzJMQynMvMJr65zmOi1SRY8a0FNsbNYzYLiKCUoBtqfnMC
	 7ue+egfVl2wuZ7h2fEKm+SYrhNFC0agAnCuh9y4d8HhTcGJSATVE5CZyIuPwQe6CtzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--surenb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BN0pxagb;
	arc=none smtp.remote-ip=209.85.210.69
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com [209.85.210.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04EED606A31D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 02:02:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04EED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--surenb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BN0pxagb
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-8634b4bb1f7so330946a34.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 18:02:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796781750; x=1797386550; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=BN0pxagbTRIOtcBD1GXdV1hWlm6MjoefkD0k34ygCoUi6cTn9tl37HizsWTRjwPR9H
         /a1+GGZZFobRF6zke7h2Ubfi3s3Yw+Hrey3R/WUAUCSlaLhKvGi8lZB2MkllB7L2VrwM
         Xmt0ZghMlTH8mc0RMAb2mBkm0e1frKrhys0+LzcE5qCyBN1VA6xpBRk8zRY2/YOgp7gK
         sc+LKWe73n27dLuv9nDRKQSg6lsUYh7/TT54cGxByFYjgdE7o87FUrgHGFVdfYkSNTxY
         UwZrojeNZ+3Iy+ApVcDei052jO0m3/DeDDTU/QksHQbc2W1UHmMGQvmRLle4RKFWZJgr
         4Mcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796781750; x=1797386550;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYsLfDIvnQnq7y9nKTjHbXy5hYuVJ4BzYWY780LkjjY=;
        b=IhMHOqi/45oWgod00T9ZAUuTbde28p+vRervvJKJibVUnbGxFzAhaXdAJ6jHXy9msL
         OvUJlCqV88httqJH7Pz3ual/ZCM/dTkjlzWiAGvBjdmHvQ6Dpzy8rMGM8Mi65F+1pby0
         RONYI5GBqYRZOQSyveL4+YYgN/KlPWjZ505JcWrUDvG62q2i0FzNNUP2/1ff902dxG9B
         +erl5EL39WLQA+7n/gCcNVHfrhkWYmIZFXYotMg6bDFnx4l+xNY8CnoOtE4opA5tS2Y6
         jtaZOPvGXBZbwj6ojLzMljM6UftvoGJMXR92Sxqiya0KrZwN9P3LSWQmvatsOdRkix7R
         6PGw==
X-Forwarded-Encrypted: i=1; AL+hErEKURQTTTsW8FhgKIvRizlrfmkGhhhwmB/v4JdrGPzA7X7Rxo42yzuCmtKoLYzjfSDJWmzawvg=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Nohk07Rj+K2jJLe5YQvB9nUMrKNbXT0Zl+IM3xBAz2M8BJ1Fj
	T893CGHJaWZQPLwyBcjZDBnSuY5fjD90834zlm5U8KHlRchSng9cV86UUYLjQ4UNNjKjAtF6ASm
	VSVEWpQ==
X-Received: from otil3.prod.google.com ([2002:a05:6830:1d63:b0:842:6dd3:7b6e])
 (user=surenb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:2b24:b0:85f:1601:d3
 with SMTP id 46e09a7af769-8643c40205cmr858979a34.23.1796781749711; Tue, 08
 Dec 2026 18:02:29 -0800 (PST)
Date: Tue,  8 Dec 2026 18:02:17 -0800
In-Reply-To: <20261209020219.509452-1-surenb@google.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261209020219.509452-1-surenb@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261209020219.509452-2-surenb@google.com>
Subject: [PATCH v2 1/3] alloc_tag: preserve the error when reserving a module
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

