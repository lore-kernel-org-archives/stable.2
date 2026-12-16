Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433151;
	b=iOc76z0yKm1CABO5QGH/1EuwXnObbqeEksBUThXMSYNUP8Hglq6cMAWd5OZ5M0EJj8mT
	 yKIXQTg6NDAQ/osHwWrHLhGGsSHrscBMHRevPCXDX1yfn5lYigbmhQWtxw2b1K/DEccu3
	 78FkxtE8FOI0z3NWcVQWVuFnkPwQAW7rVEBcisC66BVBgkExPAaAqTqRd+Tcuw9f+S3yy
	 zQGR56jfAyLNG3ZEGkmlBvQKG9I5r8rLDaFHiTeol+bNDOOaxPOOCut5FmSb8574eliFV
	 VKPl87oshpkKXM6DfGzIhKi3dYufN/qZvZNFDNvEdhDeP3Qiiue1PedpnhhiPabcSeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433151;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=saePzzqMoSuw48VfNnCox+dseSBYNxI5omcvKPPgVhU=;
	b=S5vSwfqgy57U1H4rwRRlEMAt7DPBE19ZYh44JV3TO4DyhBgygaULTnIQ0AJcesVGo1It
	 2u61KHjHWJdPniI/5UqAg0K6O2pf4Ejh4Hxs4xOIwGQxOYPEuoQCJJ5Ug699A1t4Kuuq9
	 9dyxuZ+zwAv+0hIM1Tt0Pkee19vifJ5C5GgEUz5XxIFDd+AapfD9C+6ThVyfIwUIMHQtV
	 d6Q8NdRxLk7J5+A6U7F+ARhgy+l7rqY4gSysHS3Eq/uTcUho9iymVsinFdrq2K+Cs6TTM
	 nurtOt5LHc01hzI9cA3HOwQzpMVZuKL8ZSlzEqfa5ItPOjAPbQY/Kp2y0sig0KbQiTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ifUKoJ2z;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84058606A320
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 14:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84058606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=ifUKoJ2z
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1a3c08d6928so3096888c88.0
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 06:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1797433150; x=1798037950; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=saePzzqMoSuw48VfNnCox+dseSBYNxI5omcvKPPgVhU=;
        b=ifUKoJ2z4c5r2NNPz/v5YCOHjcv5IKQ3VJMKDk0Y6QdoDobkkCucUNlaRYXAPaPso+
         6NHHwYQ7f3hMdQBhYFyxORbKNfGmDNE5EQqRiw0zjBJdTn01UHxLHbHsAq+25qbnSAf+
         gblK8tCB23aRRCwbXoQn76lQmScTmpE4iEBQQS0lGL6o6mwCv6iJurQWmTTCH/bZRqyH
         pWPlqEEXY2l+rmMKH4b7NRVIx7XzrKhrTDUDmA4uEelfw8Bbq/0XbZQ8oB/mgjCSRO+s
         Mhwz3Dgq/F+Z+24LGUJ/SKzETmCIwA/Igv7MKyQkcx4n69ZhERLJ53lBzrklneQmUbYZ
         MRZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433150; x=1798037950;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=saePzzqMoSuw48VfNnCox+dseSBYNxI5omcvKPPgVhU=;
        b=Nv+K4XPotF24eE84Oq9L4B+GDRWwu+7R2OBEDfojrusMiSMqSxZj6J/JlKw7oC7Lef
         I8xe7syZC4oRDLldcAISqc+NlGu4I0z6ilXv1qLE4nheRR3vPVdE1A9LDmUwEsu22Zow
         LIcxVmLE1GQRkOFdsvsscBVNWp8xWCQaylYdRX/PZc/cF4COBuSsGWViJdr1G7mxZaRY
         NQTb4Bx0CIDr6vABkiZsELSaGVlh7SSl4InbrFsNEKJcrHzK9x9XwwGgBTkBMpHKQorK
         DfLmD5qv5okuXGGCBuKpVWuRZOjExnM34BYsLpVPt0aMUy0InYtwMejeZDAOGEQ8R2UL
         GoTQ==
X-Gm-Message-State: AB4q+uHNlG9BL/gf5Hd/cMrVBOoKM8B9GWJAPj44x8qA5Jo9+ySMOl7S
	cINcBcd/MjZQs1Iefy+BdZUJEySIF0Onj6yq9pYdN4rWZp9pyVK238M08tNSTrX7CMKF/eNzmLq
	+RZcq
X-Gm-Gg: AZFdTZd6JcoWcvABZPl+9e6wemg1QbbgkNiGbV7xhnlHLwSF1Z10NLp/JoXqpsAsl3P
	9GAt6cwNowGq5vQ56Vv1dFQhPoQOHhjIB7+/6izoguYxDVkBd/a8CALMJ2P3vISHpwyjKJbPC4u
	669cMeGNVOtd3eA3wQNZa8eRLOWNvv1h9CuovFKMpGh9OgWl0kxtCEBQmH453RKzKexi25/1Eia
	p+Z1vvgXKoGVvgBMgY861wAkOTsJd2pqgosNB5o/z32HAx+oV9Y/jS7q0hTPP0VLSdD6sY0gyC0
	l4Ia2HEhDiar3SidYk1NyzsMhtT8ib1MNKYIpk7LX6ERpvy7ulFwbH6mXttqOJ6u8rqOXaiKdhe
	4GpyeSbQPZNMNU15Kobc9/bo7+i4ZK1TKowibbvTV9cDFmPxwR+cIfOjJfKFW95gnBZQgx1p35a
	Ufey1kBFfHHFJpGbNkpIGrbXy2Y/d+RdtLNH7BaqtgD9Xs7PXxhGomR3TvjXo4TUkTOJ9VraZea
	XzuZAbOtZWjy1Cdudprm8XH4kgmaXQl7SNIpKj9hf9deAu+0rd8VwE6RQCqUVrXUyv7OsqV6o6B
	KEGtBurfYJLHWScEKpKa9TEERirCEvDL5w/rXBAdDGd/JTXnHCR15zAjNcm5RM3/
X-Received: by 2002:a05:7022:b157:10b0:1b7:7a07:a1e5 with SMTP id a92af1059eb24-1b85898829cmr2760760c88.7.1797433150285;
        Wed, 16 Dec 2026 06:59:10 -0800 (PST)
Received: from 9d4d863af3b0 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841dd718sm11351819c88.14.2026.12.16.06.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:59:09 -0800 (PST)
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
 =?utf-8?q?=5BREGRESSION=5D_stable-rc/linux-6=2E12=2Ey=3A_=28build=29?=
 =?utf-8?q?=E2=80=98SG=5FMITER=5FLOCAL=E2=80=99_undeclared_=28first_use_in_t?=
 =?utf-8?q?his_function=29=3B_did_you_m=2E=2E=2E?=
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Wed, 16 Dec 2026 14:59:09 -0000
Message-ID: <179743314929.312299.5748849329762035760@kernelci.org>

Cc from: regression/stable-rc.yaml

New build issue found on stable-rc/linux-6.12.y:

---
‘SG_MITER_LOCAL’ undeclared (first use in this function); did you mean ‘SG_MITER_TO_SG’? in drivers/mmc/host/sh_mmcif.o (drivers/mmc/host/sh_mmcif.c) [logspec:kbuild,kbuild.compiler.error]
---

Log excerpt:
=====================================================
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:610:24: error: ‘SG_MITER_LOCAL’ undeclared (first use in this function); did you mean ‘SG_MITER_TO_SG’?
  610 |                        SG_MITER_LOCAL | SG_MITER_TO_SG);
      |                        ^~~~~~~~~~~~~~
      |                        SG_MITER_TO_SG
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:610:24: note: each undeclared identifier is reported only once for each function it appears in
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c: In function ‘sh_mmcif_multi_read’:
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:665:24: error: ‘SG_MITER_LOCAL’ undeclared (first use in this function); did you mean ‘SG_MITER_TO_SG’?
  665 |                        SG_MITER_LOCAL | SG_MITER_TO_SG);
      |                        ^~~~~~~~~~~~~~
      |                        SG_MITER_TO_SG
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c: In function ‘sh_mmcif_single_write’:
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:712:24: error: ‘SG_MITER_LOCAL’ undeclared (first use in this function); did you mean ‘SG_MITER_TO_SG’?
  712 |                        SG_MITER_LOCAL | SG_MITER_FROM_SG);
      |                        ^~~~~~~~~~~~~~
      |                        SG_MITER_TO_SG
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c: In function ‘sh_mmcif_multi_write’:
/tmp/kci/linux/drivers/mmc/host/sh_mmcif.c:767:24: error: ‘SG_MITER_LOCAL’ undeclared (first use in this function); did you mean ‘SG_MITER_TO_SG’?
  767 |                        SG_MITER_LOCAL | SG_MITER_FROM_SG);
      |                        ^~~~~~~~~~~~~~
      |                        SG_MITER_TO_SG

=====================================================

When fixing this issue, please attribute this report according to the
patch submission rules:

Reported-by: kernelci.org bot <bot@kernelci.org>

For complete logs and details about the environment used, see the issue
on the KernelCI dashboard:

- dashboard: https://d.kernelci.org/i/maestro:c92a7ea21cb6488be8dd2757c3d72722d1c816ff
- giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux-stable-rc.git
- commit HEAD:  89c943dd706ca35092ce4a270915c6f9da74d7bb

# Builds where the incident occurred:

## multi_v7_defconfig on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299b11849c4b872307d87

## multi_v7_defconfig on (arm):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299b51849c4b872307dda

## multi_v7_defconfig+kselftest on (arm):
- compiler: gcc-14
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299c21849c4b872307df8

## multi_v7_defconfig+netdev+nfs-root-boot+ltp+crypto+ima on (arm):
- compiler: gcc-15
- config: None
- dashboard: https://d.kernelci.org/build/maestro:6b2299b91849c4b872307dee

#kernelci issue maestro:c92a7ea21cb6488be8dd2757c3d72722d1c816ff

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
