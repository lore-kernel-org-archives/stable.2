Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762527;
	b=XaBODwlRkqHhOeRmENl2gXPYOlZgQKxrqsksNLLtx32btv/n8BPP5rllFJinE5HxOsDb
	 GDV1TimvvYhpTWq27pkkDadMSJ4Z1F/07+T6V0hcpOJhDmOtQReldb1XIcomh+AlNvRCl
	 +6WQMX+lyfBm804hZ3Onp3eEAmzhPuJv3H2KgrXRSs6PtDJmeT5vM7ugt5Ooce1573pFc
	 Z3NzGGSu8pKZoPXl9/XxFFicfw8l/0WNNOkRlXb03YlBm46psZz+47pSB+iEw6wDNX17I
	 EjnV/ODgU+uCKpyVdq4w5qCExBBOenrfB+s8nmBGsHP6YDsVEaC4jlUNPYzT+zA36eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762527;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
	b=H/43MB9vk/ein1SmqwdnFOehj91uI5b1LgYRHG7EjMgJc5N5+0qUjMzEUvptYbO8QCDD
	 wXvvq3Cq7v6R+5diK9yluUGpevGkkABvHMhH2D6/oVowZBmD263H11vxC0DfIFyWxTAzD
	 OSx2reCAHrnhExWvifnk9sTQcDl/YfpHHfsoLiD24wK959+WAjd3S0M87ckCx46SkPSWl
	 zdFeZnTlXp4/zgknC1IhTEA44G7LxEet0LdwY2Lcft+/AcSJLSYltTHS1s0FpE+X/BseL
	 71MalzMWn7BBXSz4PO/qJY1lOmLjVFYellZXvGZozv0FGGUEX7ryqAXlN1nNeJ9MJZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7gr8zTC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BC2606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:15:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BC2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t7gr8zTC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so27141845e9.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:15:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762526; x=1799367326; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=t7gr8zTCkZu1r6fu1Q4+31LMJ4CN6sYrbJcn7/TiIzbW+r2THvRHKpbt+v0EY3UWK4
         uAd67GG5fbl+vNtLomoz3EN+arz5qAOho5jXX6q1FuEicMAuT6gEbQfglJhgTfX49T+X
         h+aXwfXR4WKVZQYzfMMclxGWEQhUeuXJP1ivVZ2lFUqbg/KcDzXXPVKjxTm2HQZglJ74
         V9a0q6mVNtiKhMNf7WMqAYqfrTvKAFSAcqVc0fWIGqWUFXC553zHFdjjeX9ZJymbO5Q/
         F2Hhk3UC3VAfNY8P+57EzyIDetMF6CriZUaTAmaJoPBEupjicSdvqr2WFTTKa+2YU+B2
         d9uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762526; x=1799367326;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=IDg5+kWVqSfutGFO06g1IvpHDT4qTI6MG4NauS0st+A=;
        b=K+SCQlDV0Ir9ywAh62fmy0r5DaxwhUX82l01CWEVhIZHndnefRWND/xto021hzauAt
         wIRC6q5NDWuRTLeDzxFEj5uWy6IvmgrLxZPDjGjMli3G8OyI+OjecOW1ZgUyAO2r4DQD
         dGAIyD8T7Q99G+tjMThPlr6BJ040txdlubKEzD/SFTRpQuwen6DqDrFqNHBAYKssPXEG
         be/NPiWOVHv93uOjmbYWm5UX//C+U6LAdTZa6tMYHegT6P3ToL+dop3ssAplSMJApahO
         3pDyAjRkXi/JLCOiijuj5yJgOxt3hZLm8QPy2/sXZDCoNsq2ht6A/uKZhaBz394A5luF
         mBrw==
X-Forwarded-Encrypted: i=1; AL+hErHYyE9ZD4+wRmZJEuTv5EwT32qw94jPWa9rzh3252KoeIRP4oKYNFdX/fDnmadpJWXNc5zK5Mc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGwYQTsk9xXBUdWJi0gi8IQy25R6sRdF4ANZYeO5976Bh4rPHzR
	iiRZFKlMEQmdnqPHvKa5XWYqoW6ocWUn6Pi6l/an6rIbNsNXsBm0MGKG
X-Gm-Gg: AZFdTZe2zfxY3etGxBfeGX0L8Oq4NK3lSyNW+y0xH/qzEWcgk8bHkiFbsdhLXoCdmes
	r13hZZLGnHISrRrO54sj6hFb5g8tzCZ3j4+tRbTeMNSzBZYJyCxPcoK59jLqdj5Nd3SknncMIA3
	USmAfYqFsMOMhFEA2hRJp1Gw8FquH6lnp+bLEIyfrR4Ae9smuhSIQkQ77oL4LmffuVxKdI8raCZ
	Nopoh/jX5vFCfQNqPdz9p0vXtVS273MyE8N5l+xJodR4AFBmF1uArEFGeZ0uQNX9ubJ4BLdHY2/
	/KIrwXGfVx9A7MKXbGJPUGno2fcrY+A1yi+EXKBwA6diKhdiL36ajgr+DK0xnXfYnDndMfvldRi
	SMh5nVnBapAa77UBh4rhP1HLJvTPK3hnEILyvOH64teHKVvaDa4vzK91pYkjZrdwz4hg5DI7rTV
	kg2A87Ma4nof66K3eaAtBs3HfugcH7cOIKAksnv8uPT2TAFZSupOpxxhLZdGFPpSIsZ/51P9Yvt
	V/7AtXaL7mcFvS9kwfe2yYezC80xi6mOhIglewDrwz27nNuwAoutGUEsmxJWklPFcSoxAldIhnu
	vIPXH2DRXnPVQmBpYzmxbCKHDbD0f/S6Gv5phdK9m1jcupuz6DI8YrX64w==
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr496710525e9.21.1798762525859;
        Thu, 31 Dec 2026 16:15:25 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm56732668f8f.45.2026.12.31.16.15.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:15:25 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:15:19 +0300
Subject: [PATCH] xen/gntdev: hold priv->lock when dropping the export
 reference on -ENOMEM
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
Message-Id: <20270101-xen-gntdev-dmabuf-lock-v1-1-79192d4b1a96@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqEMAxA0atI1ga0guBcRVy0TerE0SqtiiDe3
 Tou3+L/EyIH4Qif7ITAu0SZfUKZZ2C/2veMQsmgClWXqirwYI+9X4l3pEmbzeE42x9WVhtnGuU
 0EaR4Cezk+I/b7nXczMB2fW5wXTfZfKZtegAAAA==
X-Change-ID: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd
To: Juergen Gross <jgross@suse.com>, 
 Stefano Stabellini <sstabellini@kernel.org>, 
 Oleksandr Tyshchenko <oleksandr_tyshchenko@epam.com>
Cc: Wentao Liang <vulab@iscas.ac.cn>, xen-devel@lists.xenproject.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762524; l=1553;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=6As5XC/QjBtZKkdMVn2rwlgBiF7ndTITVQK2agfcqHI=;
 b=Uv8ZMYh0GpYoKjE+QRG++fsDjmn3qT08mpVuCr/BKSQT3JQPA2N48dK5PAXNRZX67vK8D5wcL
 tOM36zAGmEPAbGvXNya3ir6OXBdz/KZYrTNpudtGhSQo7tSoQ7PGAue
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

dmabuf_exp_release() removes the buffer from priv->exp_list and walks
priv->exp_wait_list, so it must run with priv->lock held. The error path
added to dmabuf_exp_wait_obj_new() drops the reference without the lock.
If the dma-buf was closed after the lookup, this is the last reference,
and the release then races with other users of both lists.

Take priv->lock around that kref_put(), as the other two callers do.

Fixes: 6f165abe2b40 ("xen/gntdev: Fix gntdev_dmabuf ref leak in dmabuf_exp_wait_released()")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Needs a failed small allocation during a concurrent last close, so the
practical impact is low. No reproducer was run. Build-tested with
LLVM=1 W=1 and XEN_GNTDEV_DMABUF=y.
---
 drivers/xen/gntdev-dmabuf.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/xen/gntdev-dmabuf.c b/drivers/xen/gntdev-dmabuf.c
index df1883aca8..f3584a3830 100644
--- a/drivers/xen/gntdev-dmabuf.c
+++ b/drivers/xen/gntdev-dmabuf.c
@@ -97,7 +97,9 @@ dmabuf_exp_wait_obj_new(struct gntdev_dmabuf_priv *priv,
 
 	obj = kzalloc_obj(*obj);
 	if (!obj) {
+		mutex_lock(&priv->lock);
 		kref_put(&gntdev_dmabuf->u.exp.refcount, dmabuf_exp_release);
+		mutex_unlock(&priv->lock);
 		return ERR_PTR(-ENOMEM);
 	}
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261230-xen-gntdev-dmabuf-lock-3cabfb92fadd

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

