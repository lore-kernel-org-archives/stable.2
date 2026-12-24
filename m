Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798110964;
	b=VU+PZR8pZ2DcZBtvyhkVD0aSWn7wKOEvMERkys8lJn0xQlG7l7GX3PCDw+b//nzKdHHq
	 kSRx9eYapF+kfdaPh0+j0NmVUghQieKyHs/hhFogMHPGnmp2iZjfmqnsKZBF1V/hrMe0A
	 9S+bbe/ZYsrD9ewjJaiLMqYvkQ3wUA+Rp768EF4z6gX7l83mHIElwATu3n1gSMJLaH5Zd
	 FxGh9y3YTb2OJ47OUjM6/oCW+mOTUVnAKRjsTpuh+Gju/Yxjf3n3EPhxkX6tm/U8WY0Rl
	 Ro1Obu9hfYDWMsAMOLPx2MGKPAbXkLDYQD3Wm+suj4tnz5mnVFte/v0Mt+RhZS0jmbA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798110964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
	b=O0Shwn0TiX6hUkHLls7Bb3mZpYqd3DXB8A/NpL1XZmrEWcvvb+XvRS8EAhPLZfy8VIHD
	 u1aMxt9GCUQyAvfNgRPFI/h4pZtVrUQc6wAAK6LLe5dM61Ap+x6SbUUNAgiI3BRWij7ij
	 mp/L1sDj9b6T7f0W8j9CsF2bDccw71nU+IVfUVOVC1wIsBQbGDLsm+R2zQN6KGgc0OWUk
	 ZPbpxipe7Ho7qhs5FQSdSzlvvO44hBTgDNKgtEPhxgXCiBm6xLkAaUpstni7vXRgIGjR2
	 G3++e1qNsujzjwwhIZT45uYpfSa8IPQ6EIW8rGRZg30BK9PLPFCBY1hCjPzdk6++H7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=googlemail.com;
	spf=pass smtp.mailfrom=googlemail.com;
	dkim=pass header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x6ajSYhP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9137606A31A
	for <stable@vger.kernel.org>; Thu, 24 Dec 2026 11:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9137606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=googlemail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=googlemail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=googlemail.com header.i=@googlemail.com header.a=rsa-sha256 header.s=20260707 header.b=x6ajSYhP
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c56bf0629c1so490882366b.1
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 03:16:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798110962; cv=none;
        d=google.com; s=arc-20260327;
        b=Aq2xNwVBsAD6exsThYiFDxe7jLEuIekOCwZac9/NOmiucCyQY7SsaeC4W0mJwdF0oU
         YW/qWuL/9nPPUgXNBOtQ/Ejerwmr+aGKyy8k1kzctDqx7Ww5YZEOrq3WJEyMS+6iD7I+
         ta+9+o3+eN+HKyVW59+xhWC2BeskGc7ZOhTICOg+l6osxRtiJAQe4vII/ccUXt6Dn+ue
         FmYc+OMsrsWVEZ09BMvhCI+3VzxjDKwyOGKiQZTJy6sTnvOHGsKYVUmGa8Rm+EE16dfq
         AAulacUBk19ZSXQ/cLVC33nlQwN0N3rkikU0FgXWXdt2Vo8IyvWoLyxbey1i54DHj5Qp
         XnUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        fh=iNu8ztXcjdu8CbcZuCZR8Bcnjd9uftlWE8XcB0XCce8=;
        b=eTRg8+6B7SbRB7OCWXiN1C9QCFX17s7MJEZrBZt6UQ0mnrF4crZRdUmIGMYyh+d7Qq
         wMV+Bz54tfolAlR5dF0hPAGZmocXmfmQ0BoQdQGfI+dRXkNBWXt9NSanJjkCUDtmgdRm
         BbGNgYU8MlB7544VyWpifqUcMf5IMcfwVjU4aEwvTVlsGrxA/e8Ja9kFuy0+FZ1pJ7VL
         iGkc/6l+FqU/JudF3mUatPN2xWipWd8V/0aTDSMlgA5sVXfoKPkhl66lhxXrbx2W3/E5
         kYFB4Oslf2etQtlS0aZ0epHlsg3lAIrThmXZwl/TalnaLYw+rw4e1e1cxHQcoRKpRUzw
         HxOw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=googlemail.com; s=20260707; t=1798110962; x=1798715762; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        b=x6ajSYhPGhqJvwhnv3kd1dxeH41xkY93xYygyopPV/6mM/+/kKfZmV2kDNI6IsxX7T
         o1D7/QElrDBJFdrs191GBR0zOwrDzF5ZjSMQR0ZAt8w2V2ZyLHhxATJyxsrsbhPICsVc
         GB1Mu2e7ZB8ujKjRZrje7CZyTML3Ro0bPgHsxxDO+hCaG7x3kkNyvmljE+Zdlnomt/J6
         AUd1+wtIzw6+Xhlig0Wk/r/czNPQGyxn7JxK0tUKkxcVM1S/MZAUPyP9YIGcs3pws37s
         9XaNtU5oK+hLwv1vQLSLYhm8H44oVyvGJ0W/VARurlhRuJcqcFpLGVfRpeZlHQDFv/39
         D6Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798110962; x=1798715762;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ktf0/C62LdSa1DYrNgleueSn9jUfw1/6br40/oW1F8k=;
        b=NNK6UxxUHWG8X+dCiKt3aMtVOPUtRHJ5khcL9CeRAY96lPblWwMgdA/IA1zMnYd7Cp
         qYyON7gEupeJ8YAWAr837dHuxd8Q+vmln+gpcNrMnMCVmGTKtYB8zZuQxQSdXAJQESDo
         M8wgrGMzMvl9U53MBWbBvF/ze+DuLY1D5C16DneKrPc+sBnqiB/2PgqzvPkr0ctP5lvs
         Y/MMEQSJ1vhAnXLvVg4DoGK/n/X6wXq8KIpM4F/nP8yQg83SaGjtX1/Hf4AwcskdZCrf
         LC95MEf7WOZkjTgCyotXcLhd0dqbhWwKRPMZiVe19yV09kquzay60/RU6NHiTzYx6Fhj
         S7EQ==
X-Gm-Message-State: AB4q+uHqiL1AaiwLuNzERX1usgZDwdRZZE9tKaSR6ho6Ek9bvoKajaRW
	K1w6pPd24pzCTPcGHXRAYmHVvWDjhFbv7Whf0Vudpa1lSwYXRiCTUA4fGRlYOBihuWuQpSWDMON
	13ZcIeIJp9PhIbjkRPWNs3qZbtQKYukwFp3F+GmTzkg==
X-Gm-Gg: AZFdTZc+XDmaIZ60l3MbcvbPHiiv2Euhxmc/9687YSeL0QGnmqaGGZ7zjGKiXKTxbAW
	Wye/ipHjcE+Lfd6FYj5Gj40ZlvSkd/BeBklvg1Njx6+JRASbfAAI7OFKU34kVhqQfwqtFe+XCqL
	q3dbiVS/XHLapqeRsb3ctgThHjwR4CTyzLKZpV+Duwe2A/zJdV5yNvCyzPW4yYEzXPtWxb1KjGO
	3c2ekjfLRa+EXZYpo6IvqMpBx8Wni+rCYVHGvCoe2FMpQbqz+fKEooW6Xwbos/yEbdeDz4fnt5M
	TfScKi7+Ya79F7W/P9CU+LWlUt4RelmWYG7lTsqU87SGgjmTCoVWiSmJDNAxp44ZNC+awsTCTrI
	XuDdpZkfjAipECicIVu5tnsQDpowNjdcDOoF/zwOVEauFoRxFSP80dylv/WzsX8GbLNo0v8H7YP
	oQeW9WvR5Pghi5Mq0/Thd2XsxIqOm+CrNinMRTuf2SUSJB6OuSoEpiZyml7/MgS2YW6/EMIA==
X-Received: by 2002:a17:907:6c17:b0:c55:7331:add1 with SMTP id
 a640c23a62f3a-c59e139e0f0mr663880566b.28.1798110961934; Thu, 24 Dec 2026
 03:16:01 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Schnapka <schnapka.christian@googlemail.com>
Date: Thu, 24 Dec 2026 12:15:50 +0100
X-Gm-Features: Aa3M54rxriHnhcRSHI3pyy0QlPkEpOu0fcmyb4QTinpwz93v2XPh2xEtp3JrG7w
Message-ID: <CAAAQr-qM+v_C4TYs5Loq=RDO4iQ=Y4rV=gxkwxNYbNQ_14at9g@mail.gmail.com>
Subject: [STABLE REQUEST] gve hw-GRO fixes for 6.18.y (ea4c1176871f, 0c7025fd24db)
To: stable@vger.kernel.org
Cc: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Please consider these two mainline commits for 6.18.y stable:

ea4c1176871f ("gve: fix SW coalescing when hw-GRO is used"), mainline v7.1
0c7025fd24db ("gve: pull data in the header for hw-GRO packets"), mainline v7.1

Both landed without a Fixes: or Cc: stable tag, but by source
inspection 6.18.55 through 6.18.68 carry the hw-GRO enablement without
them.

Without ea4c1176871f the driver leaves gso_segs at 0 on
hardware-coalesced packets. When GRO merges such an aggregate into a
held single segment, gro_complete() is skipped and ip_rcv_core() trims
the skb back to the stale IPv4 total length. Up to 61 KB of received
TCP payload is silently discarded per event, with no MIB counter and
no drop reason. TCP recovers by retransmission, so the only visible
symptom is latency.

Picking these two also unblocks bda3c8381653 ("gve: fix checksum state
and gso_segs of HW-GRO packets"), which carries Fixes:/stable tags but
does not apply to 6.18.y without them (see the driver tracker,
GoogleCloudPlatform/compute-virtual-ethernet-linux issue #103).

Measured on Ubuntu's linux-gcp-7.0, which has the same gap: a traced
run shows 4,160 ___pskb_trim calls from ip_rcv_core, matching exactly
4,160 over-long packets in the capture. Kernel-only reproducer, paired
captures and bpftrace tooling:

https://www.google.com/url?q=https://github.com/macstab/gve-hwgro-data-loss&source=gmail&ust=1798157083881000&sa=E

Distro report (same request to Ubuntu):

https://www.google.com/url?q=https://bugs.launchpad.net/bugs/2193565&source=gmail&ust=1798157083881000&sa=E

Christian Schnapka
