Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610633;
	b=lX4RMaxgMy8GVDxqVDIzsqk3JM8W5ZWi40TF6LZEf1wfDIsFo7Qr6mTA+rxE7dfpo7x4
	 y12J/4+PUQp30LCQUsEsm7bLAtk1X+bmHg1h2XDNgcOc9g7q/GvbJ2OeslSio8FTBP3p3
	 ptBGfwPmKr7dQbQR0N6b0NTC2ALNxhoeMDc8Xu7VLCLXUn+nfTVm2OWxbxmvz2j3faPLH
	 UhuykFm9fMyzElROnvK7Fu+3z785fAgDdDCYLKXt/9F27kuXzYNsRFDQnoc56eq6SW2gS
	 NrrxAzafyFfOBfIVISl2pqpn8vGpqlRtHnS5dkan6ketHVWnthEhvNB8zf6YWsTVj8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 MIME-Version:Content-Transfer-Encoding:Subject:From:To:Cc:Reply-To:
	 Date:Message-ID;
	bh=TNgFAgd/5NdkKqzNQU4yQ9dBUMbIyhtllTJAtNCmhno=;
	b=WLnYAri5jLvBNb1HT2nwW53J303RmosIwXB3xgw3BfpPLl3IkDz+ujUT2pH8BN7dDd+h
	 JW103kB0b8c6x4CX1ZMllkfjxkT9C+lgNS7cMsoqBxQjIVhD6pYzOmohB9bdLQCiCFnOq
	 jQ0yMIPQGDgDaD5hGUiiGiWM/h1r78E37lm03A8FVsPoS2A5ShQaf8nS7LCNE8T21nxdJ
	 gk/4eZxLg9v1jJlN08NfAdh3JOqLvw27hdpWRVxTY7TxodZFMYF2EsIppmXkZRj/GZgXX
	 Tp4TzIlaRH+HXzgyg2zTB6//HjbQtFPtReOqxLq2elUllgYOVJscuZyJ891LjoJnNIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernelci.org;
	spf=pass smtp.mailfrom=kernelci.org;
	dkim=pass header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Jdx6uoav;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C879606A321
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 02:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C879606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kernelci.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernelci.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernelci.org header.i=@kernelci.org header.a=rsa-sha256 header.s=google header.b=Jdx6uoav
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-386ab9ab619so4614317eec.1
        for <stable@vger.kernel.org>; Sun, 06 Dec 2026 18:30:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernelci.org; s=google; t=1796610632; x=1797215432; darn=vger.kernel.org;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TNgFAgd/5NdkKqzNQU4yQ9dBUMbIyhtllTJAtNCmhno=;
        b=Jdx6uoav2ldyrZWmN/39pFdSL4+YV1L/DTqSIhecBR8mvqieGo9QiCd9EkOmxaTg1m
         g1lJoLe1wtshZ46cEGoqo4ORB0LfigR7xyq1JqU2LQ3niy5oy8CGkl8p97wFCJv7tMTo
         FlQYqX+v2JwZcLLI6wydPqitw6VTc6pbZ9Yk9gY/hCj8JohMb08POf+uhIJ+0cwf0wSN
         9H4Du3+Iki1H9eygR8ZTecNHwI+WRxidfhPvOaTho1ts39scXRqpiKbbMLZ1MvIagQUV
         PHIvaU38UN/kjz9avyRfXjYx3EBv4n7YOEOU1LoRHT101NwdOiuBgaNW8JkQnpF8EjkQ
         Xk7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610632; x=1797215432;
        h=message-id:date:reply-to:cc:to:from:subject
         :content-transfer-encoding:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TNgFAgd/5NdkKqzNQU4yQ9dBUMbIyhtllTJAtNCmhno=;
        b=09j9ydvKZj1Avx0tW/5pS/oxZ27UA7Mc6VNlvAc4LtGNn5+0dFCQln2Fx4b9UEcM5d
         AXpSBfE4Ehxam85LCTa7gUcD12gQrHUe+DnMlhleFeMvnlY3tM7boLJOwM424cI23l3M
         eJXA1f8OsPohI7uVn4Ae/Hzsclu/+OJx1gJnlxA1XWEYYwTjcdSKNvA5Z2YxS4q8Hq2D
         40xFQSyn6LWamVbvDwlzvhmujxuVcccXEbw8bP+tUZUJrS5bRZPnP0o5nEI9BIBKeb0Z
         IagMXYDuAsWkt+eCy5sVApPADZrBU94BrT2JbpOX14phRr0SscwR8V4IGguyCYpY/v1x
         /CzQ==
X-Gm-Message-State: AB4q+uHCR2eiGsUbKiKdfw4Nu++CxWCJjCWT8smYj7zDmWd3g6NIIoIo
	Ge55j/l3XzwASTdi3RqBLHl/7djBSrNp9/TRLbITX/aWWR0z5XUFPcRHy6FUfyQo9T/vcCTP9h9
	yQA2Z
X-Gm-Gg: AZFdTZed+2t/eJ0SjDkZDOgQNm731k9e4PqTccipav08g7CiRIVE19r40GQb+4NSdqa
	Vkrj2sEz2vkwkcp5bEl86DtCDdR7snRY2wc8UugBSemkVnUpG729Pav3KR876Up0/R/KwCMXqXt
	pvNEmT3kobXwMozKbPhCWQGwz3W5qJ9A4NwAyqRWgNpEGtOsUL7jZ/KoBFcDli+QngV5bq5sc6j
	NA74gIOjuav6VWlW2ufLdzv30edaQ0+xRltnbzPftCsp45+iEgg+tJeiYKRcTaxu4Yxk7xRuYFD
	t8YQFtvpxyxf5iq+5Xwme9zEhB/mXrw3aaRYx7UyBAbAGL0BmLGkwWRvjnH7yTuidoFpwrr86WJ
	YZUhOyV5vrMbBqEt54zWAwRwOxMFxGjX9BHx5qv6LMWCaSq3eslbjCNey8LMhU5Q0nxItMSoUje
	wXcViwHeb4EQJsAPJeqyros2mtxzg48YAdIkL6k3kyNhXh4ESd41cLNZ/DjAVOGmxZJB0d7j1rE
	gZk4LL52iYq+++HqrbDGfwN3zLFYvzxnwt8AacsKkU785bCwvy8uA4uy+LLIPF3nYXSgrURO/Fb
	8eyxEcbvqvXMVYSl9zXSIg==
X-Received: by 2002:a05:7301:46a4:b0:386:b894:f6dc with SMTP id 5a478bee46e88-38751fc3221mr9975287eec.2.1796610632192;
        Sun, 06 Dec 2026 18:30:32 -0800 (PST)
Received: from 52d83ede7c60 ([20.38.40.137])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c61esm38061210eec.4.2026.12.06.18.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 18:30:31 -0800 (PST)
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
Subject: [STATUS] stable/linux-6.6.y -
 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
From: KernelCI bot <bot@kernelci.org>
To: kernelci-results@groups.io
Cc: stable@vger.kernel.org
Reply-To: kernelci@lists.linux.dev
Date: Mon, 07 Dec 2026 02:30:31 -0000
Message-ID: <179661063134.720951.100441543747226218@52d83ede7c60>



Hello,

Status summary for stable/linux-6.6.y

Dashboard:
https://d.kernelci.org/c/stable/linux-6.6.y/5988c32aec6c8c13172e7cbec889a6f68e1baf6c/

giturl: https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
branch: linux-6.6.y
commit hash: 5988c32aec6c8c13172e7cbec889a6f68e1baf6c
origin: maestro
test start time: 2026-12-06 00:53:36.140000+00:00

Builds:	   53 ✅    1 ❌    0 ⚠️
Boots: 	   92 ✅    0 ❌    0 ⚠️
Tests: 	 7651 ✅  465 ❌  980 ⚠️

### POSSIBLE REGRESSIONS

  No possible regressions observed.


### FIXED REGRESSIONS

  No fixed regressions observed.


### UNSTABLE TESTS
    
Hardware: qemu-arm64
  > Config: defconfig+netdev+nfs-root-boot+ltp+crypto+ima
    - Architecture/compiler: arm64/gcc-15
      - ltp
      last run: https://d.kernelci.org/test/maestro:6b14c2671849c4b872b2d644
      history:  > ✅  > ✅  > ❌  > ✅  > ❌  
            



This branch has 1 pre-existing build issues. See details in the dashboard.

Sent every day if there were changes in the past 24 hours.
Legend: ✅ PASS   ❌ FAIL  ⚠️ INCONCLUSIVE

--
This is an experimental report format. Please send feedback in!
Talk to us at kernelci@lists.linux.dev

Made with love by the KernelCI team - https://kernelci.org
