Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015736;
	b=YSnWZDLYojfNdPe87agY8Yxc5npuEuGg29jFiSGzUyXiUBGr+cjQCJHOPR4Bt3vU9R9i
	 RHfXN7ZRb4in9EEhWHDfCzvrgdUqq7MGx8kx7LEUYe7yqJQDkDVTBsVyGYqH+APKtu9TE
	 PPnn0OatmWmaoslQDw48D1GPf3o6/Hb7ENiY562DdpCf4QCkrbMZ7b6Zbt8hEtPyXRk15
	 gjrvpm/jiER01Oey6DhcOnjzFYzeZ3lRTiC6k/85kQtX48dgwO9x3J3jx5RxOgPukNLym
	 KJhPXbkNNTFbPrfoZ3fQ8rHVy7ZfHllCVfLwtyTNbMFS9ZMnqSHU9T9eepvyHx+g8RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015736;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-B4-Tracking:X-Change-Id:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
	b=LCP35Nzati+2Gu0G+t2OpWU61h0flUgpuxAvc0o5TABXdOJN1MxiF58Rz8rdMKlyUi2k
	 5I6roLNAMTvkNe8B0hsWlFksRYcxd5Z8BNtr/NbmcQQUox+xeNXZ9lceS9tdChI1QiF6K
	 9Xu67QOGpM3shcRzvilCcIe59Z8aYhxL3SiIDMnhj0djpfV8Z+qO5kDxyrpwvgsDGz+FJ
	 yZBG5BZsjIqz9SuZlpftAYdEKi/gPcxCCJYM3kYL5mbOYViLWqme/X3DPse9YU7PPY8N7
	 WwOnYy6mwhcWHEFgWuFnxXmTPGrWVUpDbodx0hs2V4L3G20/VP/hAbEoQQgMFI40OFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VgtqJKN4;
	arc=none smtp.remote-ip=209.85.218.71
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD63606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:02:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBD63606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--ptosi.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VgtqJKN4
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c5585d1fee1so86741666b.1
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:02:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015734; x=1797620534; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=VgtqJKN4bXj+kpISpK8kfE/YRRda/LaUxezp5kG0X4gMQpfYJEx1jwyA8vMRaHvt3g
         avCf3iPJs3kUcPsNbGGQbgIed/Z13FP9eOiVknZ0LHyGGLVbwJRZ6DorE1TpVkE2Wa1f
         YVjBXTBxMZjEivOUNxK06hkNNuOD/nAPW4JPCOhUrbfKT5B7o+WTPoL9S66mWMEQS4Wy
         o/Kl6Xe4zAJLQv/7wThTppe4eKuu+b/lovnF429vF45IcO7eDA1NuQn93n0ZiTx4hjxf
         V07F2WYAeeLxs8KNtkI0M0c1w0zRDMbghGGN7Hk4vjlrNdvl90Jx2++q7oJR++qeMxi9
         ARcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015734; x=1797620534;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PKgmDtgTFz9GihFq3L5oWva+mSrr/P49R74GihSoWPI=;
        b=C9AAoivfcuBnwRDe61mjKTHTdqwxCJ9lJgFAqkV7LIP7Z+T8TJvSOEy3MV14gDkisb
         PyCqT6yKqQZxHNHYxjHZlqcQry2H0cRwpQ67nZSQExvuJOjfmMrc8KdezrBXgOaiOJDv
         ph4/NAZw2lYRhlVy9BqNTia1ZmzNcE/l/ofUePrF7lUwfwNTKLjVliOxqAJ2zAG/QJMt
         SfZoPog3OGu3zPAr9QeHV7j9no8hoOh0UVaWSFPUEjugPMdC3LWpYKO+DgkIIp52YgcL
         zr6mwUAPy4Twr3ptgZRGg36vp9OjjjGNJ2gcFA1KrvJgiRDDed4cp+s1xzZ9G4Ujc3/p
         ltag==
X-Forwarded-Encrypted: i=1; AL+hErFzu8EQnCeIlouhx+yTC/g0Jmi12fhcz5wlA1K4SVlXP5oxzsdYXIpRGVZM81TUAtY16jL4Ljk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUq+DYzSEfyLouzEgFPkUBXK1vlWJ8ArI0u2NkoBIZqk6Km39H
	lKU0hpW6kVa67VAas9m9/uMnvayv494z2ram0y0zo5lnN2MnjPwv6DlBnzqZ6WcILOnJcO11FRa
	3GQ==
X-Received: from ejcdi10.prod.google.com ([2002:a17:906:730a:b0:c55:88b4:9956])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3f28:b0:c51:8c15:7eba
 with SMTP id a640c23a62f3a-c55d10f84cemr277241566b.16.1797015734088; Fri, 11
 Dec 2026 11:02:14 -0800 (PST)
Date: Fri, 11 Dec 2026 20:01:41 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJVIHGsC/x2MQQqAMAzAviI9W9gKivgV8TC3qkWZsoEIY3+3e
 AwhKZA5CWcYmwKJH8lyRQXbNuB3FzdGCcpAhnpLZsDDZRdxlRefxO48L482LOwNUTC2Aw3vxOr /6TTX+gEYwXHvZAAAAA==
X-Change-Id: 20261208-kasan-fix-vrealloc-1dbec022d015
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-vrealloc-v1-0-609635090743@google.com>
Subject: [PATCH 0/2] kasan: hw_tags: fix shrunk vrealloc() poisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

(Based on mm-unstable @ commit 6e0881316159)

This series is a minimal 2-patch refactor + fix for a bug in KASAN_HW_TAGS
which fails to poison the shrunk part of vmalloc() during vrealloc();
see the fix for more details.

The issue can be reproduced with existing KUnit tests on an MTE-capable
platform, with an IS_ENABLED(CONFIG_KASAN_HW_TAGS) kernel booted with

    kasan.mode=3Dsync
    kasan.vmalloc=3Don
    kunit.filter_glob=3Dkasan.vmalloc_oob

Before this series:

  # vmalloc_oob: EXPECTATION FAILED at mm/kasan/kasan_test_c.c:2029
  not ok 1 vmalloc_oob

After this series:

  ok 1 vmalloc_oob

---
Pierre-Cl=C3=A9ment Tosi (2):
      kasan: pass struct vm_struct to kasan_vrealloc()
      kasan: hw_tags: fix shrunk vrealloc() poisoning

 include/linux/kasan.h | 16 ++++++++--------
 mm/kasan/common.c     | 26 ++++++++++++++++++++++++--
 mm/vmalloc.c          |  4 ++--
 3 files changed, 34 insertions(+), 12 deletions(-)
---
base-commit: 6e088131615932d9434d443b97ec29084b5e96c5
change-id: 20261208-kasan-fix-vrealloc-1dbec022d015

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>

