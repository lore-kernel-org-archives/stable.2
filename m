Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868746;
	b=y0a4f1OP4zW9NjAgHLW9nUrDKYyK1ZS9+UTBqYr62sOfOsO+6UfFITWho5cYnnKdDSaM
	 /w9tlBg4oQR8bGcxTy0bGYo6g9/X3/T8TJ7/+iMyDQkH1p+O9/LjvO6FDjKQdxf0YXmpr
	 fszEOeoevbbXmjwS1sGSYw0ECfnn/BdoJblzGQyj01oT+h6mUJLpQfxjxP4mbrRL394hl
	 Mhi3fzIz3ueBS0WiTlnBMyxUYi3vHXgehesUjO/WuF4ETXKeLG9XqAyv53OnuykCEFnYu
	 mMXHiYtTDnwtKA5yzfJElcbNzokZbp5CRl+nvsIsb3JPLf70RY5ox2lK4hZk5cpgaxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=J3yzyhDGzwCjZ/ZJXa1YXoHhDFmIkIw7T4ixB+4pvXc=;
	b=LkU4mr6+JhnudQANKdhnz94ajejlMKJ4GBOnAJefyLa7SUG8iM5zs++DCht2kVgTIo2Q
	 y2HJs/tjk5GYL5quxsnd3CLLYCL86mTLzjUK2g/tVkF+fqztJFNB6jyQv3dv/DS2JMTiN
	 oQjmFUNnczisujKzcz/4+4EqQxJ12896zDTveLVZYKTLl3UxdQ+AAvbIQ9rOc8Ui8Rwd6
	 cy1YYOtjCTvywqwvcQc/nHGxJKEl3qUYGHJJcau8znzEbLiT4qvAHtgNBYLr0gLjj0aBd
	 KaCFhyA+D+0KjV2xX6kr75yWCfRQ5yWkY23wuT6neRBwInbHdbfLUL0ZXV0T7u1AvhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LaXiTlBi;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 347CB606A31A
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 15:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 347CB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=LaXiTlBi
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3286007eec.1
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 07:59:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797868745; x=1798473545; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=J3yzyhDGzwCjZ/ZJXa1YXoHhDFmIkIw7T4ixB+4pvXc=;
        b=LaXiTlBiMuscgofPS8fg7XsgTMyXAseHE+AKm2TcgT6Wk39cqS/cuyg9+MNPLqTrIg
         Od20OYuMK4nptaZupfl4Wbrl2FrN2as9AVW3yRGq3YajO/ltEOvLIR52Ws5cL8eQ83g0
         9eQ1/y8cch2spl5F04C5/Kg3tDQc6fH7yCaIiDcO+kc/xRkDE70YdvOlRSD9Wt6ui+LU
         E+VbTiKIFzRvRj0QB+MXQXWMo9Vlgghu7/vmMDkTuxm/ytMxTWQw3Nb/CUczwdOfWjDm
         NRA5u02pbY1uVVXCF9zTFcIIuCayUb3pQ6o5q8Ubh0BzrfiB4lfLcrEWTlJh6bMCig1p
         cIeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868745; x=1798473545;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J3yzyhDGzwCjZ/ZJXa1YXoHhDFmIkIw7T4ixB+4pvXc=;
        b=ehtrp1xI/mmuYBqH4n3B9TUyKUrUxV9LdOqwXg5lu8bru4wZuEs55BDnsjAp3oJzbd
         RdvuMc08dcVY6Qqna9IPS59U+J0TSMAAtssR5vDc1OpW3lXS/576ewNNK7/+1Smgv2Q8
         8VKe/vVyUXEAR8Jdyk5kU8T1zRcOanadIwLbtGTs5qTlpH9THU+T6IqiQB7C04U54DIJ
         VAdyaQIvkxfMWcxe4DlJF66pWifMZj1xU5E61HQfHON/zmbh5azlSWIFpyKI32nrQikK
         62ahZu9cBe3BV+9Q4qiZQeajYeUVuatEYULZT74H11zdKVF+6INlxAUct5oGBpaj+9TU
         V0sw==
X-Gm-Message-State: AB4q+uH7kMk0GX9Dmh5GaYpb49OZi+IB8aeVfGfLSymQGzG7+0ejCM77
	gF8JP7Kx5c3qMOHhgq4Hoz3ZOHqBSmAylWG0rJgoXO6qFYp9iDL1C02ymgFBSR4Ec854LRQAkXK
	W26qz
X-Gm-Gg: AZFdTZfKEF8L+Z3/49zfyn2LvI7asf66tNafDsso6mqsTA/mLAdYmecCdYiZMiNqLax
	9XROnS0SZ7UuJXPOwrGlpOYVToDohkGfDcNP6gwavmiT0dS5WsQxZhjrxbhUdQw5ARG7xa1ucQw
	/l0WbtGEEOZVrC5uTj5MArHQlcu3m3YbNOpEpAmKvLXSOXlIgCdZKuStcMEy6FJ53b1E78oZZm0
	xZfyJ7pwR6JK1keTrgGpI5UWtGv9FH5/VA/2Si+M5rAoArTEMybnnik5UYApICC5J1zOGPRLej0
	QqKz852Pu7gjJ6oW9a2qpwtuZ3BPR0HAo3000iO3BeBWcr5LpRlHNXUYpDdarjkcJpkDpiBQGMD
	lRIICh6RYQgymaE548giABqL0vPR+axVqQCwjfG4HuFOfgk4z0hYNcSUSai+1pSmI10T71tPitj
	+zHlXoj/wTO7wBqdAuRr814UoYXojWf+esZKwifTSsdQBGGIFecm+dGJ2dtx1eDjVODYxtLnGlU
	5uwCkmfSnzbHxUWYkQeW0SrGw+POqUNQhyoXzayGPg144n+euQyuOpWiq570Zo321HBLE07tj8b
	TWcJww0cmPez+X2xB4CypQdLCKRNm1OO+QaHwRD8c74=
X-Received: by 2002:a05:7301:5f82:b0:38a:c7c7:8f5b with SMTP id 5a478bee46e88-38ac7c793a3mr3079985eec.12.1797868745108;
        Mon, 21 Dec 2026 07:59:05 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm31888375eec.24.2026.12.21.07.59.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:59:04 -0800 (PST)
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: [REGRESSION] stable-rc/linux-6.1.y:
 (build)/tmp/kci/linux/fs/smb/client/cifsglob.h:2149:34: error: incompatibl...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 21 Dec 2026 15:59:04 -0000
Message-ID: <179786874427.584960.18145911521546784231@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
/tmp/kci/linux/fs/smb/client/cifsglob.h:2149:34: error: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion] in fs/smb/client/cifsfs.o (fs/smb/client/cifsfs.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
In file included from /tmp/kci/linux/fs/smb/client/cifsfs.c:34:
/tmp/kci/linux/fs/smb/client/cifsglob.h:2149:34: error: incompatible integer to pointer conversion passing 'unsigned long' to parameter of type 'const void *' [-Wint-conversion]
 2149 |                 sg_set_page(sg++, virt_to_page(addr), buflen, off);
      |                                                ^~~~
/tmp/kci/linux/arch/arm/include/asm/memory.h:296:53: note: passing argument to parameter 'p' here
  296 | static inline unsigned long virt_to_pfn(const void *p)
      |                                                     ^
1 error generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:c958e236b4c8e2e7a6b7f7b65ee7431c632065ac
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  add787dc1b81f619b25e0aadc8ffcd5896828e84

# Builds where the incident occurred:

## defconfig+allmodconfig+CONFIG_FRAME_WARN=2048 on (arm):
- compiler: clang-23
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2935fbc296ef0aaa88505f

#kernelci issue maestro:c958e236b4c8e2e7a6b7f7b65ee7431c632065ac

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
