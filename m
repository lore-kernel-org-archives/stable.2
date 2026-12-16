Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797382665;
	b=d807SoiTLdgehlbFoD+P7RaYPWYyiwMmdl2szuCncpdcOtVAPpNGCyWHxhFji6x1MoPF
	 2YLdixWM5Aa17OxvtZjLde9Fplh/MvN1E7LWBQN/UGx/vl/WSysogs6o1rR4D/I0C4HDd
	 jqRCD73BZj4m8a+CdV5DBY8NhbCa8+5oajA9z6/eye/BE7/Gd0Ebn3oXG3T9HVAAizO03
	 yr82cpx+HVzr1lU949YAAqXRpAYhHvIovtxeNV5EFmvIlrsSA2A79hM1esKpyzdNy9gaq
	 7YdNLIW68I/Dcl9QjMZbaVNBV+Cw378+mxXgniB5dj+dNC5osLB4FnRkKezOcqHxByQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797382665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
	b=kUf/6mAw8c+0LadK0eT/0TZ8ppnjHUQ1FcFPU/H9zWcbzq/7V695eLPhsqrx8mzPAFC7
	 qkFbBsRpYG0xVuWTy2TurUooeIV2Rep7p5lwaFcvErORLWZLBQuTELtOrWdZrbdpL1OkG
	 4vBppve0L5F5aIk+8MMd1jrmLtFVrkZIxLarQGKb4LOySWgygbW07daPYILtguVAB7moO
	 hNuU1PKESIttUBzRuYFff6auLGKP6pe8xaRu4iqiwnIzxgOdOeFHEeOxPrOiIs9XGh04C
	 OAtjZzqXG0JcAAQTAf8upa86cWElw9fJg5N0blGigSl6mUCAWQJr6IS/ZjKPR3M+RLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8179606A322
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:57:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8179606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CPInsHXX
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f4b1592265so7735095ad.3
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 16:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797382664; x=1797987464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=CPInsHXXv6YPo8pRe9FDsQeIGFJ2JMQbQ1Uo4swhIXRd6Vg07Vm5j4USgY6at06hTk
         cBwQC7ITQ2awMKFwQC45heEVugibMjfeUvWEmtQnKvIEys+5NTNH+kw6e61momBWbhey
         eTsN5H3sVIENjSiZf+aCrMgBsTOMnefIxu/hZ1GbpNxokuhCRaG7AcMEI2QSZ2DJNzxP
         jUy/JNHWIKMhFj7Fcu5ZESWliYIGkMMUSaS+uvDyFufIJP10L5Avb53b3HBrvJwhkwcz
         PjddLQptE1G2dJQO/eu/NLi7DD9SO8srVWN8Nq2DJS7Hp97/PWNKopEQG5g1RXOFya8c
         SDUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797382664; x=1797987464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=w4bwTh7CnlR6+6J15GWJQu3149YQAz/jabJEHwa7QyE=;
        b=kiL/nHJQMF3Z07N8z1WSH+CsSvsCDYjD7bbi6YZTt/zy+kbGiLIIm2BC+7mkFAviEk
         zWjBFvEfrwMWnb+b0vDLc4pBERpMdLzUP/tLXPgD3v0UpRnpYGXO8esKaYVAYAauF910
         8esVLfH4EWv/VuicWK6u94imJNnoHHMNY3RIkJGpgeoLSsyGC7wxV9d+5L/0aEOM0Mri
         h18a/92AkZ/wQJNeoJXGX95tJuX8aSPWMdCuTXPoIS+dsjOn0DcL8HFfTeQw64ZMmxsP
         IqIq4N99fVlC3IrlQhm/wysbADRFLDYEVXTDuHUqlTyJbaOXBYD/lf0WjpVwU+qtcVKw
         QXaQ==
X-Forwarded-Encrypted: i=1; AL+hErHrOKRCmqldM89S2Djg/gES8R10qjvkZAcyGJEve21DGV8SPkE71FTK1cOxPiRsgd5hp/FmE/E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnCZ7HGt2AAdPuvov/1yW3OvLqzXdfL/FNOXJHT8BnCg8Y+cQ
	h9rGSfvZ1JO9ToT4ofwyBd0yyOpKUk8M/hzv6fJPG5X0UPOel6uro9gU
X-Gm-Gg: AZFdTZdfCrkyiUyGBicUbpd3TexWILF1DoPVY7j4HVkam4WnWDrF9GTn5eqSp0FsyvY
	kX1F3etYg1MCaYK5V9nD4b2EfvwsQBnDASnfuskTxrzKsQVpj9Xabpdg5p5EtusBBWUg6Mk2QrV
	w5W/aIu9d+Omx962FeiMnyLuW/8VJi9t6zG9kX12uS+7DMk06fNH/6QGSQ9O8g8tZgw67Uyjnqt
	2L01g2B5vwYmePon7sEGJn1jO6coj8WvmQ0XssSEGjhaEakpGclRLZeiqRTROR3HAt3Xb5qSwPI
	GP/7TexzEpn4Zsn1mHJtnNv9cLKExfCSpppPoHwWcRsfBJUU1+F/Bakjgr1RcLfACyoGPVWwiev
	UHYVuDhigNepXjFRihTkuHuUOEA6+NOjNDGvwrFj+HaseBFPxdbtWDPf5XePzLbGEmFIOZ6dEAl
	jl4C66fxR2Mf3SxDkLauvLiMw+gduk/xGm2pNc41T5sq0NXLwdT5UtBjfgb2LudrNfYdIlpjGKB
	PUnAEX1lJRkolKSM/+QN99pzIy9NPEUx2G6WmzuQPktMvzYZpqdodICP7k/GqIDENOIVwx1aA72
	iPgVTAzsmyBXCOZDf/1QjP5uuE4QFikQtUFjdMNF
X-Received: by 2002:a17:902:d490:b0:2f1:5c05:f967 with SMTP id d9443c01a7336-2f51f2d2961mr8084355ad.54.1797382663935;
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
Received: from fedora ([203.211.104.27])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f511ee0c82sm26673365ad.45.2026.12.15.16.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:57:43 -0800 (PST)
From: Adam Reeve <adreeve@gmail.com>
To: zijun.hu@oss.qualcomm.com
Cc: kessmeier@t-online.de,
	kiran.k@intel.com,
	linux-bluetooth@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	luiz.dentz@gmail.com,
	luiz.von.dentz@intel.com,
	marcel@holtmann.org,
	marton@martontoth.dev,
	regressions@lists.linux.dev,
	stable@vger.kernel.org,
	thomas.zeitlhofer+lkml@ze-it.at,
	zijun_hu@icloud.com
Subject: Re: [PATCH v2 2/2] Bluetooth: btusb: Fix broken HFP over HCI data path for Intel controllers
Date: Wed, 16 Dec 2026 13:57:17 +1300
Message-ID: <20261216005717.114512-1-adreeve@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
References: <20261213-fix_hfp-v2-2-2c796cdbe391@oss.qualcomm.com>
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

Hi Zijun,

On Sun, 13 Dec 2026, Zijun Hu wrote:
> Broken HFP over HCI data path is reported for the Intel btusb
> controllers with the VID:PID below:
>
>   8087:0aa7
>   8087:0a2b

Could you please also set BTUSB_BROKEN_HCI_TU_SIZE for 8087:0a2a
(Intel Wireless 7265)? I see the same regression with this controller.

My headphones are Sony WH-1000XM5, and I have the same firmware as
Marton's 8087:0aa7:

  hci0: Legacy ROM 2.x revision 5.0 build 25 week 20 2015
  hci0: Intel Bluetooth firmware file: intel/ibt-hw-37.8.10-fw-22.50.19.14.f.bseq

With kernel 7.3.6 the controller accepts the Enhanced Setup Synchronous
Connection request with Input and Output Transport Unit Size set to 1.
With kernels 7.3.7 and 7.3.8 I see an "Invalid HCI Command Parameters"
error.

There are more details, including btmon traces, in this bug report:
https://bugzilla.redhat.com/show_bug.cgi?id=2596766

Thanks,
Adam Reeve
