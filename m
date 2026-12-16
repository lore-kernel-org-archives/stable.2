Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433153;
	b=d/9DIJHqooR3/8+w+kkaWc+hJam7+k+hJ2QjRq91jKospihbHuBSN1tCdYABJBJ+myd8
	 DReXAJuOyCGQNmxiCZX2O9wHZvnXfbshchaoEEBrBiRX69YZ1Wg1m51p5vCvpm+A+kq9r
	 J03WicWdPG8672RzJNWmOqVe7g1rocWQqQi/CaNKhJKq+ern9PNtICPfkugfG5IBDO6Oj
	 3jtvc94shCAvvBA8JqMQ4YFZOUr+mxOHvm2ZugUc9AQ+AdGuHZvAmAELM4EUHAPo2uvhu
	 YkbBOjQZegtT//91LdGpk2EMKFAKuXb25p8DQDYlKEruvfMkJL6rqUJtkYJ+nN83k9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433153;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=M1pCcdsZ7MR6K3tTYsTWXbe07zjIgJ2Ro0gTUH3eA1E=;
	b=EZ8keV4jUciU0PMd7xHDdGCrNbFNGtGVjkbf8TE1b3u8UMtG+h4MYBpMc6LwAyj3l9BA
	 XX6N7KqXhz1WB+QYmISDBcpitsh4FRjSoznsegFy/QNmF8wkzUejvVX1YfWeuKpIySbZC
	 A380pK+yNaS3BCcdKh6VPNcYUObsiAR6ds5Lwm8XZ86UjYqw+0BRKUK9Vw6COBDEwak6T
	 C89H2KFgE9Rf1mKl4x/ZYW+CgHF4ewozgk75/l/Yu/yjgfMFPXjzm3vSvHhYra5JQ/5rF
	 K68QG7qe8duo89LKihN84VmNA01IkxmsLo0MdruUdEcTqyRYVrc2rroFZ27bZY9UpWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=N0ygGiMc;
	arc=none smtp.remote-ip=209.85.167.179
Received: from mail-oi1-f179.google.com (mail-oi1-f179.google.com [209.85.167.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6743C606A687
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6743C606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=N0ygGiMc
Received: by mail-oi1-f179.google.com with SMTP id 5614622812f47-57ed36fe5eeso1238628b6e.3
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433152; x=1798037952; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M1pCcdsZ7MR6K3tTYsTWXbe07zjIgJ2Ro0gTUH3eA1E=;
        b=N0ygGiMc4mjUwkpGqCS/xWy8qdf6fPORMDXLGrFdXqX1DjPWhXPagr378OBKdLeE0F
         JTpltMlqUiWFHvy8mPTjNg0aGxo5zJ11lyB+TGYHr/boSsPSYzc1r9xeHNIQVaqXinFX
         s7LF9TWhKeEj09bfF7KO9ErW7I5dFHFfqcYoci9al+0lhz3HbAS/ZUysGTcRJlgUXLeY
         B2BV2nApIx8DeZ50AKAuCWNvqbw4/glapRHitAuwcUQmeeSF0PDtQmpamRWji1LwWLVP
         Ba7r7q0FzQU1edg/iLKl0h07xTP17zXB+KX0X/y8wHMjmlxjGTw+9vxAbARIqtaN7mfc
         4yEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433152; x=1798037952;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M1pCcdsZ7MR6K3tTYsTWXbe07zjIgJ2Ro0gTUH3eA1E=;
        b=Sa2+Fpyr4D80GdSq1IQWNXsTi2WnWgsgN2zS+lTHBtVRXpuf2iF35Sq0Xq3Y/iZ/hq
         I0VR82Qbyvsulk9owhsTwZJ1fbO7rXcALoH9dFqwXFWmW1g0jsEHanpjSlVCTUG7HSMX
         erPsQxza9G8nNpOLGdXEiG0e/MuqAR5jeyjKSd512IFlKqWGd2SmweS5DYmvg7q+Agvf
         C7VvkfX6w1gn25wXhQkK1cTJgYmV8YD9nQfIDRn3SGhkgDmJnENrknmEW8BXREGnuSXI
         1QZHbg+VM9yIK0RDw0FSX/4KIdfcZP+HvRBLqmHfvLUEX8QRlgKlkXqeEPlecQ+tcLA/
         AAng==
X-Gm-Message-State: AB4q+uGSMaexp2K6LFhywyVFRxANn9Dy2WnwpCVShxAdeDxuuDDJ//ys
	VMtXnEo7bI4y5hQ3ZrdN6KUdCnpmVePidfE1US0i5k8hwkSyX4n7jJJqIKisPR9Ayt2orJJMqF0
	6rgu0
X-Gm-Gg: AZFdTZe892U8RTzddaCvsOFyHqxasHZR+yyQaQ4uOsp+pVudnO113UqSHPld0ArapiK
	5kxwiAauo0q3V1r3pMdcPWZpSsgGO9xp3mmVD7ilo8bIB8bye3+XsgcIbdUnh4BGhiotbXpxoz3
	Y9wCsFbgMeTu0jxk/EOjJfJB7Iw+rL0WGVcF8bmZOmKWI3Zui9xoTEjDRaoLSoA3ChgUsWmhDA0
	LBRZjTOTlbOLyuYBFkkzPXaWDhR+n1q5z1MUtOjJCSok/ObyQQvHb6J+13PpfIbMHa11K9w0ZEh
	Ziv0RmXbuTH7oBYybyrzmSyKVG5OgHDxVObruV6NA+KpV+dD9+KeZFvevfzSTom5yuC8bELXU9U
	fpXu5LZo8eDRAHQOlw/KKx+n9aAOQjIgpDIroaDEsAbpbmb3vWPQ38BD+WGV/kX9tUTdp5o1GiD
	65B+h5mz+R02wmKTcZHjdruoww+kSzKTFv2PobvjTyr6WHAw3mX21RnfBhi2AcbIxVt9D1R8+cd
	jbkAd7ziF5ROJoZJhfLd9JfupM0MZj/92z3kE0Ws0NxYFomkIR8HxEaLrLgi+y0N9CSU1lfqbOb
	t+ydzONYPK6XVDYODJCdnNAFBnHibJZfiBAiI69jYzY=
X-Received: by 2002:a05:6808:6417:b0:580:313b:1e33 with SMTP id 5614622812f47-582425d6de4mr2487276b6e.24.1797433152368;
        Wed, 16 Dec 2026 06:59:12 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58043ecd41dsm4360257b6e.17.2026.12.16.06.59.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:11 -0800 (PST)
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
Content-Transfer-Encoding: 8bit
Subject: 
 =?utf-8?b?W1JFR1JFU1NJT05dIHN0YWJsZS1yYy9saW51eC02LjEueTogKGJ1aWxkKWltcGxp?=
 =?utf-8?b?Y2l0IGRlY2xhcmF0aW9uIG9mIGZ1bmN0aW9uIOKAmFNFUlZFUl9JU19DSEFO4oCZ?=
 =?utf-8?b?OyBkaWQgeW91IG1lYW4g4oCYQ0kuLi4=?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:11 -0000
Message-ID: <179743315044.312299.12557480195129543345@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.1.y:

---
implicit declaration of function ‘SERVER_IS_CHAN’; did you mean ‘CIFS_SERVER_IS_CHAN’? [-Wimplicit-function-declaration] in fs/smb/client/smb2ops.o (fs/smb/client/smb2ops.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/fs/smb/client/smb2ops.c:4531:13: error: implicit declaration of function ‘SERVER_IS_CHAN’; did you mean ‘CIFS_SERVER_IS_CHAN’? [-Wimplicit-function-declaration]
 4531 |         if (SERVER_IS_CHAN(server))
      |             ^~~~~~~~~~~~~~
      |             CIFS_SERVER_IS_CHAN
/tmp/kci/linux/fs/smb/client/smb2ops.c:4546:17: error: implicit declaration of function ‘trace_smb3_ses_not_found’; did you mean ‘trace_smb3_lease_not_found’? [-Wimplicit-function-declaration]
 4546 |                 trace_smb3_ses_not_found(ses_id);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~
      |                 trace_smb3_lease_not_found

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:70cad939b5c4a17cda2f924f7497c8f2d2829e8e
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  b864fa88a6c5397e2eb4bd565dc9f0f98385a57f

# Builds where the incident occurred:

## defconfig on (s390):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22988f1849c4b8723076eb

## defconfig on (s390):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2298931849c4b8723076f1

## ppc64le_defconfig on (powerpc):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22987c1849c4b8723076c6

## ppc64le_defconfig on (powerpc):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b22987f1849c4b8723076cf

#kernelci issue maestro:70cad939b5c4a17cda2f924f7497c8f2d2829e8e

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
