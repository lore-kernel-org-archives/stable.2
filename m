Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506962;
	b=XE+C1uo1XBtPREHjumO03c8LDF9dqXhCMxgpj87ByqgZAkNK5rjEVikoQICtIWN2DvK9
	 /8u9+C194nIzRxUDnjTjzyCB30iAeXBbF+VSskXeRcD+LmJSR797oxZbyfFtra9Yzv2As
	 SH4f3lMQ65N4bEr6xpmHMTSu9Nxrfc5hahjRyCKhjRoteBZDaG+J8j6InvIzGJYl21dGa
	 y3J76K1JPoQHVjafsmb6jBDk6gVlQg40VUEDp8XKSfV/eiHcIMQxhvem6vj1eY6DKKj6d
	 +sSPjaFyUVZ9PQDeGYhnMQnOeozUEIPTNRwsVIO1DqIluQSbnrvuHkoNpEootQnH9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:From:
	 To:Cc:Subject:Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
	b=zYLYKWUpoL2fyoT5n4jtejRLP7p2iiY3U5svkWfmOcTb5VEmyPVaEYTkcijdyU96BxIA
	 SLEgjcUy2RVE+30Vh6PkcbK3j1PnPsRedlVS7s3D3Rt76vg001yXEG61aT2Bg2eW0mPUw
	 +1rskIkWwg/+wLcbilzQWqmmnKfzmlPhkS2fgd+0WdDW4I76qrOf+RjHBZ3VNZVVbik1n
	 96kRm5ZyuHtriHiN1+WJoMkthfpt5QVl5rGjdNMunLJIqv9/b0W2fdYJ+NULzhDHn7yKI
	 MTiZR7sLGDjt9NuZA1fsYR4hvw/JQ0FD+fUt+ABF2aTqbp18McxOApQpRA8Xm4TfLOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwF784A4;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E599606A31D
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E599606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lwF784A4
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso461342f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 03:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797506961; x=1798111761; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=lwF784A4G6PhTyIbtGP015MLpiopayY0WjK2HcgYB0jgeP6KL6l+UI3BhYwi/uey0R
         2t8dEWlU4I2loapifrZbKe7xV8XmI0iSKeUny3GWoJIG6jvU6YxxA6TMJQGDl+YNGjet
         oBZDb5Ef3g7seG09Xmu2puOQ/zN9ppdfaZfR3/vxBW59hCH2tNAxFS+mBkDIL+yGvra1
         yjLr5JULmdYUcNprWrfj2AGu+d80WbqSMFvqS4mw3ZAIYXpTodrJ8SHv7EOEipi2LtsA
         sYAU/F5w147S69IXYXwLJQr2bedYipSDKLf0GgVyTYEEBA6gdJZVtci1QnUsvGmux5e7
         /dXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506961; x=1798111761;
        h=mime-version:content-transfer-encoding:content-type:subject:cc:to
         :from:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZTQVfm7D+1wWreuj4XEbAzvnW0qUuX3JEpbl4KkHV0k=;
        b=QJgGLiW81wY6P3Pu5+5lOuBvJKkVAdwZ+tGGgkYeCFUVg3cFCuHVLoNX5kAbjA+npZ
         zu+UQ+/1ZiRU+Do1bJvI3S8OVgR7gTHlWjhu6dmZQ6ooGGG9U7ZtgpDwZsVFXkccWgmr
         6/cj0LHaGZHR5dkGTutmHfI1L77RUqneYT+3GomdsFwfC40SxbEEJQ4l4yD7G9e4NMvO
         OkZsE//MEIJRSuViZaGp41vfot+V1YW8v/IbgjiVvGepnN0JyepB0FbMo5Xh7RKUMb4e
         lThF6fWydkD/YB6+aaWjwnlA1hE7iuwJdNleq6w5KSqRtHq62yOmtYa7D1fHTC7nTV7H
         GvHA==
X-Gm-Message-State: AB4q+uFLSFWP+jqkY1G274TKM1BMtxHjDZoxsXL+7bBS+6Q+SjMiRKid
	q4rTMO4biRJ7lsQB2gcimqA4fvP19zYwMr+jCZ5PGlv4Y2pNtzTrGxSC
X-Gm-Gg: AZFdTZd7avtOR2awhhGvB6abZcXgJ6YfVlIe0mSIAfOH3s3vJzC1WiSjiuXypjpTVcL
	F8gcq0bPt1xevo9XY8Fk7k2TXl0SViMcT+/I8ogwWyg4X5sbibpV+aa9SzFVGoP3JblDF7gvtJ2
	QwlyDqXKDgIC1/HxDjLSkPxqwx8CC2qmP2DnG1vMdGRnd7EbtJd2BZeObYmF5lemAKoSH40NMvf
	nUBmO8BA1079ANtFaKv1dwS2Xs4cvcS1+zUNYBmVCFZRWd9SZxYD3xVJSCjRVFdpPD7URG8+iSo
	HFbthzED4hT3krr2m6ZZMhy5X0H9c8WSb4bIc4VmGQ8VaigfiSOapuPIy4YAqb91h7M734XWFyB
	z6C3ZopZqYfWe8bR9gQu0ytgck+eq9aS91hqHZzIW4A2M2iZMe3PJ0zTcOqpFD60RrHcVGnKXfO
	qRCJm+RXMNIjaJVudEZTle06f08JmsSM1pmJf4hsSk6rrD5tfwxAG+8qThTf2hIxcmyNpbaWlNs
	W/Z02aOdr+rzgP/qIiNWgLXlLPU+skltXVimCnw+4vYNNCquxiEz3uLFm+SLPnEebPZLpRufP0H
	bf1xyqKwVgHQaDxnQ5d9mL0PIvGcExAiwZaMCmNXFJd7mkZ1yBR1Cg==
X-Received: by 2002:a05:6000:40ce:b0:4cc:2387:f571 with SMTP id ffacd0b85a97d-4ec1f1aa5c9mr3109667f8f.36.1797506960741;
        Thu, 17 Dec 2026 03:29:20 -0800 (PST)
Received: from SurHub.localdomain ([196.188.114.14])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e60bsm11619681f8f.11.2026.12.17.03.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 03:29:20 -0800 (PST)
Message-ID: <6b23c790.6be96c63.2c29a2.8ef8@mx.google.com>
Date: Thu, 17 Dec 2026 03:29:20 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: xen-devel@lists.xenproject.org, linux-kernel@vger.kernel.org
Cc: stable@vger.kernel.org
Subject: [PATCH] xen/gntdev: prevent private mappings from becoming writable
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

gntdev_mmap() rejects writable private (non-shared) mappings of foreign
grant pages, because a private writable mapping takes the COW path on
pages that have no proper struct-page backing.  However, VM_MAYWRITE is
left set, so userspace can map the grant read-only and then upgrade the
mapping to writable with mprotect(), hitting the same COW path the
check was written to prevent.

Clear VM_MAYWRITE for private mappings, as i915 does for its read-only
objects and as fixed in drm/vc4 (CVE-2026-68445) and drm/panthor
(CVE-2024-53071) and ptp: vmclock (commit
a5edadbae57e2298a56cf7a4e774a027905a331f).

Fixes: ab31523c2fcac ("xen/gntdev: allow usermode to map granted pages")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
diff --git a/drivers/xen/gntdev.c b/drivers/xen/gntdev.c
index 1dcc4675580ed..b71f5bae25b63 100644
--- a/drivers/xen/gntdev.c
+++ b/drivers/xen/gntdev.c
@@ -1066,6 +1066,13 @@ static int gntdev_mmap(struct file *flip, struct vm_ar=
ea_struct *vma)
 	if ((vma->vm_flags & VM_WRITE) && !(vma->vm_flags & VM_SHARED))
  		return -EINVAL;
 =20
	/*
	 * Private mappings of foreign grant pages must never become
	 * writable: they would take the COW path on granted pages.
	 */
	if (!(vma->vm_flags & VM_SHARED))
		vm_flags_clear(vma, VM_MAYWRITE);

	pr_debug("map %d+%d at %lx (pgoff %lx)
",
		 index, count, vma->vm_start, vma->vm_pgoff);
