Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798080821;
	b=zHWILVpFY5nD/iB27Ma/TL/bJSCgptBbZr1np5yejnElbjvUzPEouZ5nyaBtOkySzkCl
	 A5A8W/6F8h2KTbC23H3wohpWTo7cQsG+TFZAwV2wHrDSMbpjKHFjRcIMwkDfAdQxL9mSF
	 e2uo8A3t3YLxCNb1ROpAKkiABBc1T4XW+59kaFXWJ907CErlp6CPNL9hSYL+yw0AJqfkY
	 gXtMl+j9gIpYZXfkDquMzUxXDPXskRDcosuffta1sLYrCC7aZG9BQo/4F3M+l2TrVEQxR
	 wmEMbJN37Qd8Dzk4sgsxcJr7mA4C9VzGO/lHVRIBTIpdtyk2YKNX1ORS6mHXIJdMjKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
	b=gXw+2gwGDnq9HNAkJ+7GetoL7Y2EQN98WWtzLVGGd8tm0MZSKqQaaC+b/vBXS7MW2E22
	 +X8Ymn7vVEKgMpkhB9ZKtwIat4sqvS837UTuXw/xYkR73hm2Ehyf3UfZyszzu6Q3lvf7G
	 txorsOGd3hD5hgPMsdqZFsKefNeH8q413GApxyPwSmY+f3jD0oBjAL9N5kUJEfdNquOJm
	 b8EuIK8zu1Fs776H9CugmQfcJadwx6umfbBg2EPDmlXFPPf/dE9ehgz3cuCwp6CBchvSa
	 Bzh/jf7saS4N9pJqoW4QBzS63E92Yz5gf88C6kJJcLWIm2qQxOeAHFZSSa5gYMhecLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s;
	arc=fail smtp.remote-ip=209.85.222.41
Received: from mail-ua1-f41.google.com (mail-ua1-f41.google.com [209.85.222.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA9B8606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 02:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA9B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dS+tsk4s
Received: by mail-ua1-f41.google.com with SMTP id a1e0cc1a2514c-980c4258105so1205961241.2
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 18:53:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798080820; cv=none;
        d=google.com; s=arc-20260327;
        b=celEcXGRnq/GDaL/5hflveW5TiDukQ30v1CWrxoh7GQZ0Br7J4mINNuhUcFPpDQrr7
         bTjlm56wulD2kOmwpcAbV/vG7dG/Krou2fUj0RxaxaJY7sqgXpLtcd3CAONfdvPj/X+d
         T1LgwMk1lBKdIRhVEtvn4SGHbHCd/Yv7PR2tgQ/uKE9XZVhXHJXQdrvqJj5IMtDbYp0s
         3repa+Av2UcMSjUT4r7wUZRNdjb20O8qNqKhKBzliCAAIoMga7yKVsqI9LrKociwfR5S
         qIW7bskLrN77CxtjLzlrdYCrMaYyT9iX+xZQ9GdpmaqEgP9aIAJhhuEs3vUZ7vFM1e+Z
         fVlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        fh=LsJYq257Qwt7/EXzeg2PxuIChUSMz+bbpKIRs1JmuzI=;
        b=hkGil+MX9NyBWqsNK1lTfZRxV7q4vL03CxIrAvAIM8VmV8x1P1PwZmDNYWVVqYvehB
         SGEuxllXa3TZd67v/TXvxir2hsv2MIBr+NIB9dp4uBk4j/LP01VK82/PspoqrVaREO86
         eRxsUTM2BnIoGqhDVwD5kM4Z94njfVYx/LqQxpTz87sPvAt/Wk15fnZ/9Uv8pEPIxz90
         GFTovBYrZ6NM1tostFAprBI9rMhXMrBC3j0ztB7TrXlxZX8OikKLqihV2WKMPrSOMzxY
         y1x5OO5blQT3BfsIRKEnsgSYh24Tz3hvPNnf1QGRGM+TZI8FOuA+FBdPHveoPeraZxFx
         ZtIA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080819; x=1798685619; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=dS+tsk4syV2+q0OTcYyREwvuq8MaA2kcw8ubEP/42dBRwtHKOcg7fpV9xERgNTcJea
         kcFQs6wTPsd5q1tMN3PvKDDeAnhj/uyAJCoh8y4Es87NYE+j9eYe/u2nNWZKrVG5KTum
         WgpYn7cYc5yC2VKqzCg6w9DpvwT7O+59cgeJMlsZp9e3v64rSZPv15NCMqQ2dgaTtV7a
         gQ22AfKfC4y+2lCxxI6iw+yrCA9GUiw+BdIIDPt/wjpH04i4gnCSC6yr/UqFMNHeSL8g
         4sDyBXn9Wx6eKd+HJSv1YcsNdRJeVzvI6+i2jmhqFpJ8Z4rJc2WhO2mF8TTpBa8JCkFP
         dEwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080819; x=1798685619;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1Qh1XAKYQWBSXTvgIngXUODVS/roSNZt8FGkRvLE8YU=;
        b=YiS6DYPQMdG5cKKB/bCyHsV+tmOU/72tsaxMUjceiX13jqcDVcBR1DBaGM5q6toyG1
         Z3kvWo9Dqt5X+4IgsiAutCr6E/QqOOdKdSPubQidfCjuglz2TgQAWzsCtxhJnyonnWTC
         5jxxOkvAbiMSKAggCskSsTdpi4loWe/eTV8i/+qjjP7yt81LdI32aBkqYHZ7HKoq37d+
         2+OFCTomQ3FEc8kG8h17piIZWZjvf3B6T3MwHcmR6WPfHWr6QUanGtqoW7AS5ghE6XlG
         Cf0BzjAGOvGN7mRABfExy8eY1jIxXMoBJ/OYCC81qfk8HqWr/KGGzQlLsk49DVIP4T0p
         s/Uw==
X-Forwarded-Encrypted: i=1; AL+hErF2X4jqyo0akQkQ7krX2vIUvYzDRMPw7ELgC84j0ujuN7O3dWvd4RhqQfTyQmI4b1d7uiLlMo0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKxlEnMI6lgA5+LMbLVv/eVGZ8xWLmzBbfvNplRGoWb+hTZwc2
	kf6IQPJ2SNDBBe7PzOP1/WPp24hYpjyNpgqUiqfow5n1bbgTpGenlT6/16FOr1GgenI4kcOYUkL
	gF3xtuz8aVih7sC7TqsSNPqqS4pVmRgjFGMwleEE=
X-Gm-Gg: AZFdTZe4TEeYShbtzTYfXJFzGBA4xGtEoN4kdMNiGD9pNOwD7cfyp4z9h3FKEqwrNCF
	BkE1MkAtZtHXMYIR99rEI5uRQJVyqSh8blfDJ4yIq2DrEGYxkpFUfgGoEle88nfMvjVw/mAw1pw
	AZbyFp+VGj9160ELrG1EvcBXX4xUy8raP9k3xoxlF/GoCzHjyajH43+4yH3p2/9msQbgP853VLw
	/PsHdqDo+6cx8IwXJPuzsmRDUC3zkmcUpLl0Fd+ZXhJneqXvWKstdy3ocLhgv3xGLlaFFmDHWNt
	ICcSbOoADOVjY6lkN718PH0E9a71hkp9KlIxAC1MQ4SF8bn4GTrcBbcpDycv2C0M43XYfjX83FQ
	dEZhU4oMvQ9v88EoFrRsog4KopKMwRBTMcZtjlm85csbU5I2hlnSaCbfN6i/Rf5L5+g1u54Sc0w
	Gzc+4AzehBhVb/mJQ46Il2Jbl5pfHYF9lksXikd2M1
X-Received: by 2002:a05:6102:e0d:b0:7db:320c:8f2e with SMTP id
 ada2fe7eead31-7ddc004128bmr2783449137.23.1798080819661; Wed, 23 Dec 2026
 18:53:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: bbb aaa <sfsarfe@gmail.com>
Date: Thu, 24 Dec 2026 02:53:28 +0000
X-Gm-Features: Aa3M54qtdU7LBDzoIxomkctfLZJMWVjklDhxoZw4zDc1hlrIecUisj9lnAFSGTk
Message-ID: <CANcvtg1-60ekRS0MgeDHxR2A_WuyP+gZBuSg1f-WaMW+w_FcRA@mail.gmail.com>
Subject: [REGRESSION] ASoC: qcom: q6asm-dai: playback stalls on MSM8974 after 222d04cf55bc
To: srini@kernel.org, broonie@kernel.org, linux-sound@vger.kernel.org
Cc: tvlad744@gmail.com, srinivas.kandagatla@oss.qualcomm.com, 
	linux-arm-msm@vger.kernel.org, regressions@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm working on a linux port for the Samsung Galaxy S5 (G900F klte).
After updating the kernel from 7.3.3 to 7.3.11, I noticed a playback
regression in QDSP6.

The speaker initially produces a brief burst of audio and then becomes
silent, although the userspace PCM stream remains active. In some
tests the earpiece also stops working. The kernel repeatedly reports:
```
q6asm-dai fe200000.remoteproc:smd-edge:apr:service@7:dais: Error
queuing playback buffer -11
```

Starting from a kernel with all three PCM ring handling changes
reverted, separate q6asm and q6asm-dai modules were built with AI
assistance to reintroduce each change independently. I tested each
configuration on the device:
- New hardware pointer calculation only: playback stalls.
- Reset queue_ptr on prepare only: both outputs work.
- Reset dsp_buf and hw_ptr on map only: both outputs work
- Both reset changes together, with the old pointer calculation: both
outputs work.

The regression therefore appears to be triggered by commit
222d04cf55bc (ASoC: qcom: q6asm-dai: wrap the position of a full ring
to 0). Reverting only the pointer calculation restores playback while
retaining the two reset fixes.

This device uses a downstream MSM8974 machine driver and WCD9320 codec
driver. The QDSP6 source is otherwise unchanged from upstream. I
haven't been able to establish whether this also affects other Q6ASM
devices, so I'm reporting the behavior rather than proposing a generic
revert.

Does this occur on other hardware? I'd be happy to collect additional
traces or provide my kernel source.
Thanks.

(note: the kernel debugging, builds, etc was carried out with AI
assistance. Playback tests were carried out by me on the device)
