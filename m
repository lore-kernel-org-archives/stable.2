Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433149;
	b=wHp0SuRiRXgIfnPtuoi3+DYDXqtxkWub78eYVQ3esGgS/OSMv9oSx1K3TYbo6mNMYE2D
	 YPnoZT/6rbaFIqW/2vZVnFIGP0Zj5typhwoKHqxMIXBEl9mZYK4VLDjjqqVOs7NKccyvx
	 adjhY5Sp/JPcGovqg1yzZbJjDkZW8yyIsz01sOfcAreAPYcgbshORl8CPYl0Tql1sGOSf
	 dQBePuAmmuF4vXO5bzF4U6Os6iW5gvy1wDiQmORxjhkBZY9niAyJOb4UIbmiTX7IhR0/u
	 W9vTHBMJQgE9UXZVhhzeIjqHyrX/eWCgjn5xCY7zoXG1kMSyyPyOFoiXUwMzkdQrq5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=FH6X2qs9pxN+CCvtqKNuFyxxFJ3PlU738ykfYC8ZsXk=;
	b=Yp6HoXPjOlP5p4SL1LhVyaArWXDYjhW/ImHYONHjV0mMELQQEH87Kq9WiqAB/nsQiB4j
	 LDyzj6aKJcr9pyRyk8IW77UL7d0QsUW4zdjL/+8I0WvWiXHd8asCXjr52Oc6Na2MIFPHf
	 w+/qAhvVM26EsRKPqfM7ZLB3/poXDmux+sn1VKUJv8cC32TPITEKt3OA19GSKHZJQdDyj
	 J/P8kUJ5E6xjHRGEjXeAIRUQVJy/gkbwFLrTxSTqqhBvQD1pzF27n7VnVfQr07FEEmcXC
	 3x6+vra5CHvhHI0yCvHeB0wm8qYik2rdYyDn2uwmWKjaLOn0ISWmDjFgFwSAuyn2kQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=TPHc+wGh;
	arc=none smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1787606A334
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1787606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=TPHc+wGh
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-48e9476e26aso848610fac.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433147; x=1798037947; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FH6X2qs9pxN+CCvtqKNuFyxxFJ3PlU738ykfYC8ZsXk=;
        b=TPHc+wGhlFoM/SdrCV1yc0uZw6GJgErQcpOtfNez1E2w0tGq+4f49JKLbVxFgd1mNb
         m7u24e2IulgoYNueKM4KVAvx10Q8v6Su4NdRxtWZ4938v0C8GvSbeoyjtch3QfKEdrpq
         K2mC7u3iUnEDerBLnNR+eh3fC6nVNE7ZTvfvDGeUtP9V/8diSgUAE9KPnYcOtN1JYBlt
         dvzrRL2FkkdSdbWN+qjHpiQX/Ld6XBuVHgb5if/soo4eS8mdveflQd7olYMFZS3Tb8/6
         jk8gjnxliUthlD7xK7XpLIQnqaSBTpSB5MPPShyIwO29qFnPdvmaTEJeh+xYsP+o1L0w
         PvYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433147; x=1798037947;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FH6X2qs9pxN+CCvtqKNuFyxxFJ3PlU738ykfYC8ZsXk=;
        b=qg4ZiZ4ZlwDOzH/x1AUM8tQwpAHTwBb4sHwmkD0IdJDorPw8vWn0WvV/+AMDohFQvu
         bqmMR72vDjBXtAmD0RWP8x3V2gvS3pYcHbReglvPRZ5QZLA6lzGeqqe8ObYSvVxH8e1R
         kmkezukVQBstN3BTXmWdjsCodbmrVmdThbL+Qu59hEovXfXI5+aoblWqJSWqZ3GJz7Lz
         +qYAw4lnC5CfC5TWx6B8UGzDNemFChefrcqpHoR2RJIRWCi99xqNJxyo+cK5jFxOIqY8
         MoBUTaczcPQDFuyA3h+lZWiqNoFemc7HSAI7fQf1ih8mVhCYpNmwLvwr2uTyaModt1cn
         oBig==
X-Gm-Message-State: AB4q+uHoNmBvd410mjptnHnc1B25o+IvIq3APX1uCgFonbpUEQIIK4Xi
	/ao6jsM3+3KOiPQDLaiso/w4G6CZafLfPYPQd9mD9ZWkpa2NybuXmoqCBW02B4hPHwA=
X-Gm-Gg: AZFdTZeTYSCqH2xgxu6tGIDkW8NT4ok/79h1ALJyMLd/3JhCknCHAy9+0KhsfLZ55Qv
	I2DDg6HCNAfDTu9XIM0QXv5pGbD/Gmg7zdnkckzrhmZ5SqRYnrP1yj5ZL5sSoB9OEDwjDHFyGB5
	jtkp8Eki87ea/jxrId7YEGiA2g2LnydVvifO9UQBYIQOVbof24YV3caAuRpo4J+CXqqZjdblbL9
	R9Lxj0iSTsaAzhzn8DuettqVpySV/uQiXJdKVeS0A2Upyo3J2VTKpjNCQvLuHoXwmw0l50BvYGX
	Fqil4AsCV1ubyfRicNaunWm+Ol5ypcQUVPARHnyrYJN9+5XlMQJavFXF1a91koA2kSb6G8j+8pM
	uuI2n1bZyEyB3guOFMbYQrH9Zs+VjOEvkQm42zci4DKxwTaFheG0WbwUaZNVi5llvOvlFz+5ABF
	+6fqiEA1O+74H2CKIGhK3d18KNPh/150BmIlbKan9TFnkBiyfIdeiOPJz9CFTNXzGrQdAFQCiyD
	6SY+hXgJIAXdwtuX/BoeORH4WjDN/hghUkN7gV6ZChzu+/evALu5fWo4hTiYomDsj8lqIeJ3xZI
	RukR0AU8g4mRD6PTxpmHaDtD1B01/wBGrikJVLGkjo0=
X-Received: by 2002:a05:6870:4694:b0:4a7:1685:49f0 with SMTP id 586e51a60fabf-508c49bc583mr3009350fac.11.1797433147593;
        Wed, 16 Dec 2026 06:59:07 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50af7968018sm590317fac.17.2026.12.16.06.59.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:06 -0800 (PST)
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
Subject: [REGRESSION] stable-rc/linux-6.1.y: (build)shift count >= width of
 type
 [-Werror,-Wshift-count-overflow] in dr...
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:06 -0000
Message-ID: <179743314556.312299.2345098176397305158@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
shift count >= width of type [-Werror,-Wshift-count-overflow] in drivers/mmc/core/mmc.o (drivers/mmc/core/mmc.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/mmc/core/mmc.c:115:22: error: shift count >= width of type [-Werror,-Wshift-count-overflow]
  115 |                 card->cid.serial        = UNSTUFF_BITS(resp, 16, 32);
      |                                           ^~~~~~~~~~~~~~~~~~~~~~~~~~
/tmp/kci/linux/drivers/mmc/core/mmc.c:57:39: note: expanded from macro 'UNSTUFF_BITS'
   57 |                 const u32 __mask = (__size < 32 ? 1 << __size : 0) - 1; \
      |                                                     ^  ~~~~~~
2 errors generated.

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:4d771a6d63c93395e90866df1ec7d2a0bd88d190
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## x86_64_defconfig+kselftest+x86-board on (x86_64):
- compiler: clang-21
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298171849c4b872304a7f

#kernelci issue maestro:4d771a6d63c93395e90866df1ec7d2a0bd88d190

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
