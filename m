Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797424238;
	b=CzD3yDrJN5OCCVQntsR/75SkTjlmHS9DXI+1WVUa2WXRFs1b053T8ox0lifyyczizuVo
	 TXcZ+48rabRhQcxidd+LjgpHcshWrDOFZl84TCOBe6/qn8iNeU3Np4+ywXJP3tYMERwje
	 9uugieKYxDwE3exgaAGCWzJTzH1zT7zw/fjIchBmorLr9Ht7obMN7pzl1vMJ3uKUz7xrc
	 EkS3j1jFQVCkc3jBwebCa5jEw/G7MC4u7FLDbvqPilbOCtRyukkxfq1mmLmczWwTwrnr2
	 okjxp+28eITCyHaosGCelGF5mwZdf+YY+//fAahAoY0Qz2cE/jeolPLoNsWuQ3Fx6pA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
	b=22uTnJu0cFh2v63cGqTckRu8pPQ/F5I/3LUQ8QMSyeNwYKMsvjGpooBnO4czmySG8B8A
	 qPhEnOIatvpcODWf6OVzTLtWSNnn/+zhiCoccmHPB0XJDr2pjLRxHzekVzn03P7SH5woH
	 qtUujxarwb6uu+N1LN8DXCQRNxl5OWm4ro/vgmiJSr/Mq3nz5dRD/udStEDg+uPBcoD/z
	 R6mtrzWWrYqj0Bw/z4sMsBduCtgn3u7cydRky3MXYCjLwhNaMIwuIonR6gWXYhMwWHV5m
	 dq8Brd0dbN/LiwHfgIHPWrr+YzFfpoaEAlWUPv0Q9T5NxqqYWe1hlSsL/tCikgvyDwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW80rsRY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DF72606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 12:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DF72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NW80rsRY
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-68081eb31cfso1896148d50.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 04:30:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797424237; cv=none;
        d=google.com; s=arc-20260327;
        b=e3dYMr+WoB0iS3w+g39DPOWiiHOKhvWGxJ5G3oN45T6tGzwHb+r2EN1Ad8kmokgVdI
         YKxOc9rp6R4xVBvo3IDDZjXqOw6Bafs2YcqfHRegDG4pZWfR6p4K4Zf0QCyBYN98GxYn
         fz6Qvg3TEU46C4ntOKK/JY1HQFhFugWw9scJDDifkpuhdmO23+a/QjbpLXUfqGwTZ3tf
         MiL34Lhzl06oaCEBFjF9xZfmS8L44hj2NKES6SnJ6jt9s/xNrit89bGALfIrlC9pnI1f
         ktdgLHOU3dvVahuumVZ4v3JdE8IBjhHzrumtQzOsMcjnSZIwmxsQwenVu+roa11eki4p
         qW8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        fh=gODOVQ56tuYjEzc3xNp6xC9Cf+9vrjxZrRYfbOcEUzo=;
        b=rT4v/dWO/L7msdE18y0xrL92WfD7M2eHBOKDW/u8e0mcBzeB10er1k4RY3p7oKZV/1
         mLpESu6BhskdF1aNMA8tejWDxYuyIPrRmX2SPlzDBIoRWpU/+NV9O4oWvJca6oreYVX5
         wTi/pkRLgDHfzCwUUsXh4y+3GVjCSFb3LtfXB18ZOX0kaWo3iGGLdADQL72ImNNpMk3U
         hznV2xgWbkneYzDftFDU4YQBEFCdwjAuAd6dZYYUSxGHKCDq69OcxDUziS01ja4fsB0c
         bP//oCYjJpg3A/ketSw06+5tmUH7KS95ZfcmhKxqjYO0BFXSgmaXZC+vN8YY+2s7kiV9
         e/8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797424237; x=1798029037; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        b=NW80rsRYToC8aMebevGi+EcI/4gWeGMdy2M3GjlaTY4hezXOUkbq1QVTclvJ+RSwcK
         Ec5RWtGcnAweI+lsS+Rsl1If54xjpreOHDVeOSB93XlbbsQmN1Oz3dqu07rMdJmS1yH5
         zx6WhcSTOdZhqauz+PHt81j8pI28kWMM7giOIXyEjALMGc+upTh0oYAq6lM91pneca8P
         7smN8Nr6KY1pP3K8pp9PZaDAHetrkj09+/1t8125iL33yUNazmHXQu30bpjoqEHjKikR
         SfphszUbNN5kmP3aQW9Fj0CF0CZQYz7y1tGexXl+eY0S7KA0slx7eb9I/TBuUAidACKP
         2VYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797424237; x=1798029037;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YuAh2zZbE1wtsLmWayjrmYPF6EkZbJMvhLJX61MhddY=;
        b=1/av6xgtOUdvCNXVmJokCV0/a7zhSWt8O5SZjZGrP0AUxgwAM0qZ7CRu31CKCWr2KK
         M6vw3s2jGyKpNezbkRxohTmwUrs36eJvuMVPcEh0C2m+ywGbG9c/dZj7faslXYEkpJ5b
         mg71YPNBBDoArcU7w0UaMqFCleHo9StwEtqbICnA8WqnjJ07K0sDWmFNfk+PhYNYtmae
         6EP1ht/pmxvhanXBGK8pmv6nyRUqjaoX6lvaIaJJMMmEH/Ovm2AC7vi/Cea3aV41M7sA
         Bfl/EhD3y3vyfq7EytRSq+j+pQLeeeuOfyoGcfZ4nRGSqQCAaLEuUMNBNsyE8tOhAVVA
         YxBw==
X-Gm-Message-State: AB4q+uEh6YJ07oWpx3if6XjrdmyFN6nvkk43Ec7XRI6YoSyx6oHMPA0F
	x3xR/XdIyGmUe4uPDLcKoxJ874sdgTO4jVhLHETHnaTdEMN2n0YXgjCYuOigr2VTcu4BmwQok0N
	EvC/hGRXBHSn/qJgrZ1LY6DMs4KU+19kYTV4z
X-Gm-Gg: AZFdTZebBs+XxmbW9HPERG6yIZaeKarDRQzGdI7M90NE2VZwKzpm6CUdG/dGhhulUmD
	7kRz28yXYDCUdeogO9GsRt2xW+PDRRCfwGmeCZMtMfdjSu1HvmIle2qKetBXhNYpYFoZNdkCdDS
	756PYSE07okdDcvGz2iSp0QFXuG7UwiPH9eT5QT0wCfiXWVzGojGBYgMWO3KmnjdZ3uDnIPr1Q4
	6mpDmFfoERIMBH0QuEFJAqk2nUV+MeZl/dY9nFpkiCqhMHbSWZgFrFP8OAt45q7YjZkr1Dr6Drv
	rR4WSy7Sa6BVTsJ4vaFfK7Jrr7Qxe7h0AyvOUaMg9f1gF0a0q+JbwIAr5Dnm3+ugsDl+BAx9xGa
	aB+j9QKe+TPI2USl7i8mMhVsB4kDJVc/F2I/Jf3A/JtYMNulwyZuirfZI5z8Mvugx8jVvyJoLF0
	GY3WB++xsYmXbL
X-Received: by 2002:a05:690e:128c:b0:67e:dd17:2d3e with SMTP id
 956f58d0204a3-680a5a5bbc9mr680833d50.46.1797424236783; Wed, 16 Dec 2026
 04:30:36 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Gabriel Almada <gabriel.lmd@gmail.com>
Date: Wed, 16 Dec 2026 09:30:25 -0300
X-Gm-Features: Aa3M54rKaCeHBkYVCILqOx1_WkcgBOCYtlGG8F75gWK5Ns6aUYN8KF73ZHkK0lM
Message-ID: <CAOusNrNLQxxgqWK96_ckiu0VYmAogPWtVo9cYQZqvLT6an=zkQ@mail.gmail.com>
Subject: Backport request for 7.3.y: irqchip/qcom-pdc: Add purwa compatible
 for PDC secondary mode
To: stable@vger.kernel.org
Cc: maulik.shah@oss.qualcomm.com, tglx@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, linux-arm-msm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I would like to ask whether this commit could be considered for 7.3.y:

086eac130a94 ("irqchip/qcom-pdc: Add purwa compatible for PDC secondary mode")

It is the driver half of Maulik Shah's series "purwa: Drop the Hamoa
PDC workaround from purwa". The devicetree half of that series went
into 7.3.6 because it carries a Fixes tag:

13ca1c0b7d8a ("arm64: dts: qcom: purwa: Drop the Hamoa workaround for PDC")

With only that half applied, purwa.dtsi declares "qcom,x1p42100-pdc",
but qcom-pdc.c in 7.3.y only switches the PDC to pass through mode
when the compatible is "qcom,x1e80100-pdc". On X1P42100 the PDC stays
in the secondary mode that the Windows firmware sets, and level
interrupts routed through it never clear.

I see this on a Lenovo IdeaPad Slim 3 15Q8X10 (83N3, X1-26-100) with
7.3.8. The three hid-over-i2c interrupts (TLMM 19, 51 and 67 for
touchpad, touchscreen and keyboard) fire about 480 times per second
each. The touchpad is erratic, the log fills with "i2c_hid_get_input:
incomplete report" and suspend is aborted by those interrupts. Before
7.3.6 purwa.dtsi used the X1E80100 compatible, so the driver did run
that code.

With 086eac130a94 applied on top of 7.3.8 the three counters stay at 1
after boot and do not increase. I checked that over 11 boots and have
used that kernel daily since 10 December. The commit applies cleanly
to 7.3.8 and 7.3.9.

One more thing I noticed but did not test. The same devicetree commit
was also taken for 6.18.65, and the PDC driver in 6.18.y does not have
the pass through code at all, so I cannot tell what the right fix is
there.

I can test a queued patch or provide more data if that helps. If this
is not the right place for the request, please let me know.

Thanks for your time, Gabriel Almada
