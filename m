Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796308277;
	b=ihSMhJ0F5/3/XlIlIiwM5Xcn1n61GvrMNNpy1n/TqCn7rBwJI9VNlZZcEgfw6pQHoEbZ
	 NQBfGlfOeWPlmNMZ+ylhw8wxD0NxNhjXLeLL6QeNLEiqHPhe8ntoZ9Cl1xTPdWVix5iGr
	 KasoPT5KHMazTwg6koqcSG9obRS5bxhNaiOONi1a/QUhY2PCoI8asoZcWgRtDZQnhg/u0
	 yrgu5yuHi3v9OajS1MFNt4dgqrO1FpM0frT3wjFuSxOcH0+uUUxxvJupAJPj4UN5rZxvX
	 3zEQSvDMRuz9Bv9ia9JxltLCmshBlcWitUxPkLtcqkPeno2q6SeCyjoAYhCpQOyTRxg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 Received:From:In-Reply-To:References:Date:X-Gm-Features:Message-ID:
	 Subject:To:Content-Type;
	bh=7iOA0y1VwIC72MCQH3Alcx+H1qizqIC03mAEZLAMrnQ=;
	b=VQmryIE9NUdBHrSBUaZ286qDwPOC0pduhabFS2Qcvoqet73webeDBzoxJRJI6PAHLs1/
	 SdCyVCngzf1+iSl+7oHiZNjm3LrySTaD9ahMegjni1/0shitmDD2K6MGMYKSvVEjBRXxw
	 5lCN6zrXC8owRCVkB0gFixjs4GvpVQY4EgF4of4GH4QOijof5a06/xO6RxqgqbhPomQOe
	 pNnApnHbEmS0cn3FEJrod19CGkexoc4EyFBdHPFf/NO+ixzISZohWxxgtvcGG3RR/jJso
	 2pNJQ/LttheJ0DUw3S3cC+bJq0ZNWDVe5kraqGShXLHowl8aVcDtyCI95IcDxhdGMbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFkDGL1G;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.47
Received: from mail-vs1-f47.google.com (mail-vs1-f47.google.com [209.85.217.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1E4606A32C
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 14:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFkDGL1G
Received: by mail-vs1-f47.google.com with SMTP id ada2fe7eead31-7a6e560f580so8888804137.1
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 06:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796308275; cv=none;
        d=google.com; s=arc-20260327;
        b=XuTCBYaqoNqDf+ypqkT854qjNVxLNEdmhew0zZ9CoirjmaQSAz95e0dhmaBW5Yg7Ke
         ts2WDoZswkCXz3SKOVH4KUMQy9XglsmD7eE4/Ujvgdc7tYTpfSfdePZju2pdxFUEAa18
         JsiRaDONWQ1hGS4csd4oMo1Yo232VReUc4kesWjpgRWalPoekNWr1QnX2orue+0xuJVK
         2n0EK4n9T/8N8LaRdwa7+YydlS2HoWT4ELuWOgmFafSdNO/RyaxhllN4weRqdzUTb6tj
         nI0LMOzZTKYg38aYzcFBtU9KABHEp0jNaXybPixbxuQ31pNXuxEy1+3YXjeuKO0TemhK
         7PXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:references:in-reply-to:from:mime-version
         :dkim-signature;
        bh=7iOA0y1VwIC72MCQH3Alcx+H1qizqIC03mAEZLAMrnQ=;
        fh=RvEWwL4CdzthXqFPrJY1v5EhszSUJtREhzms1oh7XMQ=;
        b=hRU+LHyxJWtRiiCFpziu/vroy3xUR8DUX/z3BvAU9xGvxBAyHmsbS9E+mQnnAHTaKX
         7RLKrT4cLSEJvERcOJHmuU8kKzSttL2UK7kJwmd71uE2zm35W/V71vFXMGH/noMRVKF1
         M+DEpUUXpqohrzG0zy0v4kzdSIV6z1RDb9DUBUnl6BbR36tcohJN1ZnEoInsFzs2g1+8
         l58c/oGpX7lvVJxYWvYy3/ZdWt1X+NcIDW8k6Le3YjDSdoIleUwPTt+GpucK8zX9jmx4
         ugEJYjIQRSJRvAUwwf5fCtQfg02yG0Ikv4+WEmfF09T5JNL9nPN6aO8qaytEffOGnZLP
         Cz0A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796308275; x=1796913075; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7iOA0y1VwIC72MCQH3Alcx+H1qizqIC03mAEZLAMrnQ=;
        b=WFkDGL1GU9wTWzmeG3h2HpWUdYXm84DAMobqxeObxEXI66jqmlRkAUgi15gq+g0/tN
         dZfQVGRW7/68YPuhWlCqaCn0xCr8YLPMbaVvgrgbKQ4t0Fkl2rE2Gxq2BMGK16fhblh4
         sW64Z/KzCk5KctxvKDhgeGj8y6E5cLonZTs6N2MsuIhIPzSCeaWnqVIRhXTZu0ZREPRV
         46W6Cg0rUy6l2Uj7XHSBKVfOXGyKIlSt2x2mo+KdlVEqpvWe23eNEDx/p8ct0AhJmO3g
         0UbLYJP9aA9BhhMZX2ZnEZ/FKHyion/N3hVlYMXrWDrIksxVLKXYPs1LqGloDjTbvzR+
         DW2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308275; x=1796913075;
        h=content-type:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7iOA0y1VwIC72MCQH3Alcx+H1qizqIC03mAEZLAMrnQ=;
        b=Sj7O6DQU0XmVipUTDOJaLisFLxkd+s9tcOCJEd5aWQY4jZ49dk6GaIfVsab9WxmnUC
         sGs036Gz1Rr7NNHAjVPSCmMWHz+NqeQajefkKbulFoBuWLimhrw8M/gN3mtHoLLPXR/Z
         m3UdJBGceaqufd72Xq4yAbFd1rmagzeezqAjBtAsodUV7/EhsrKuccuD7ggS6c9lhnfl
         zi9v6Jb7AmEVXp/YPhwkY0jF0v8l3c6hlzlfJNJxbwtdZP+iHs7uhc6YLzz0dANERdBt
         ogxc2xr9EMSmGx0QOrPz9UIlCGUvi9VItsUZ60ZnH9GJrOtPrKDejXJIyZBNpt/cjJa+
         Q7Ew==
X-Gm-Message-State: APuU4Z8N6dpmF3wfUwsCKMmRsSc2nWr/GG+DYYgXP47WnJB5lR5Y4dR0
	dRqPGR4kvICEcAoFX0m4dQ//yL3bhcJVyNnAtQCMvSCaHps2H+sSYJ6R91PeeH9VQQUyjWtJS34
	nQCjHf0k88aTfYPmV1BUPtEa26SnyWG5Xjw==
X-Gm-Gg: AZFdTZf2IZu1EqYCc4zzHbKFR4s0swJPzcOwJ9ZlOIumsNsg3fjPAVNY2clq+X1gz8n
	Lpvvh3Pq0M85z4ZujLjIlC6ARkqtv2OO28h+2Lh8SOnjTZGY4qHV/YSPFkE4/7IMnmDcHTgLLTC
	fAMkNttXPwn13g0Sxnwl4K1azswhKTq7QSuQCU3g5+JOXAgoBGmdwGAu4kimM2nv7YACa4XXmsa
	k1gyMBUoInVyOWsutQ2665T5ZtC+zlXk0FParqWXAacea5fIU485A0Uv0rOBoy9AF3meGE5xrhn
	HmZdl/wiM4f+iAZEh4f9K+NgmiwDQOtCifgcGWPdj8Ud+3JUgg1Md+L+8i0mYfRAj/lflftuMZH
	Wi89gdp4A5hFBjmE+XqQM27X26DQgVw6FSQ385kOrmJZEeK23OQJeftjE93CJ
X-Received: by 2002:a05:6102:448b:b0:7cc:26a8:e726 with SMTP id
 ada2fe7eead31-7d739567d98mr31666026137.26.1796308275505; Thu, 03 Dec 2026
 06:31:15 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 09:31:14 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Thu, 3 Dec 2026 09:30:38 -0500
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Thu, 3 Dec 2026 09:30:07 -0500
From: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
In-Reply-To: <2026120248-imaging-satisfied-0f11@gregkh>
References: <2026120248-imaging-satisfied-0f11@gregkh>
Date: Thu, 3 Dec 2026 09:31:14 -0500
X-Gm-Features: Aa3M54paL85nIjJsEYR8x_8VVAzeUbVIn5AHfam0y9_fG18miGWz0eNhotUO6Lc
Message-ID: <CAPzyDVD9p4C0ujnhZQQSDtPp+H2+cWFUifFQEaNSSeLWY27u4A@mail.gmail.com>
Subject: [PATCH 6.1.y] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when
 write_end fails
To: stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

When journal access fails, ocfs2_write_end_nolock() can return a
negative errno. Its cleanup leaves the mmap target page locked for
the VM. On an error return, do_page_mkwrite() does not unlock it.

Use unlock_page(locked_page) for the page returned by write_begin on
this branch. Log the error and return vmf_error(err). Keep the page
locked and return VM_FAULT_LOCKED when the full length was written.

Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
---
Based on v6.1.193. Built and booted on x86-64. A MAP_SHARED write
test on local OCFS2 passed sync, unmount, remount and readback.
Error returns were checked with a userspace stub of write_end and the
page lock. A live journal-abort test was not run.

 fs/ocfs2/mmap.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/ocfs2/mmap.c b/fs/ocfs2/mmap.c
index b9c4d3813563..5978c34ea43c 100644
--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(struct file *file,
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap page locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		unlock_page(locked_page);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;
