Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798762286;
	b=hnUc7LPvhNvcp5MFNF6xwD2yns3is2C6AIsQ+NllwTe7/4U4kc3EdvL8L7PHcGUXoy6c
	 9g9I8o0frnty0bGeq2Utdn/d+q1Psf0AKLVZb1z/dpn7h5a5yvVqGyoWRfdd1+kvP9qoN
	 ZGT4lFgucYK5QzB2FbkNiQxqYq//NtAsDfbpKi+cDjRKDgLDM2Jr/Ww/x9Y600VnHB5ZS
	 CryZWNEPFOSB9H05grZhyUmfUTXieEvHgxixlCk/VdqAVg6xr2Tj0fzK02AstnZXG423/
	 M2u1fwDf1QFSFbppcy5aDfFez4zpfH7+k3xZOdjOcENbemeUnYnbI8K0QXKsSjD1eEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
	b=HkyvtbqNvRnbsSCyMT4KJKQtXeyyrIU0LlWvn7T3e5nV386SXFbU36DQFq5I0GWdHhjO
	 2Ye6vcjkUla7NOEzNULgRmD7tR5vdfoiZV34DCF0qv7kL0l/MUjT1bXhpCW6Z9cWcvIVM
	 ksKTsX3Yes55xFFE9gXCJpohYageUqs2LfAs9omA6FRXLmICg2PzmCefb4prqMlhL+cvP
	 8doeUeyVtRxYRg5UkBgssHwEdy5scak2j3OipUXSqID78YIRYFtWGfa72EsnK9bXnLJxw
	 w9y2wjY4WBko1RHjpInfAiwPiKzJiUWFkxn1vyB6IIhlBaLcUc2oqrE1jmwBhH1osbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flashbots.net;
	spf=pass smtp.mailfrom=flashbots.net;
	dkim=pass header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b="I/N+YhOK";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D31FD606A69B
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D31FD606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flashbots.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flashbots.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flashbots.net header.i=@flashbots.net header.a=rsa-sha256 header.s=google header.b=I/N+YhOK
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-5848dfa44b7so4724890b6e.2
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:11:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798762285; cv=none;
        d=google.com; s=arc-20260327;
        b=hBD4YDTeQBtJuNjehSiR8Bfb9k+ysKg12fJJ1yhTPX9fx3ktuvilqYSfptnAJbaD9I
         SslYumiaY/BpN+Pk5Lgnm4G/nB/OaSGvu7j/mFzCBVDqVIbN6zfF6KSPZZFue2PprwoX
         v4DF+YT0Ifg7xzK+t/h3RY1xfqKT9j2Seehc40722DmNQAPWyZ9Qo29B2x+syCBvQz7o
         Out8V2Fb3jw00StiUEXCwzCoZBbzuE5je02GSIjt9FSROgXe9/16plVfOeefO944+SKM
         L+W+Q9aeBEG3viJBi26MdnCGPCEXJUUm+5lcSyxZ3v4mMP85S7r68i+0kCYFf24ROhHz
         hH6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        fh=m6AeppChJ0aiOKRdai0dcULANsQixEjarse0aV7kBjQ=;
        b=R3CHg08Nyd0PRNWqRvnAFxspXW3DGxBECoDtqfUolOPtsYDOWA86KnVKu31PTv5wPD
         2zkn/yVcw0bSOiWDjddNZPYS0yoRc64ma/HQ5sPvBY5jBWgFPRb/ZC3Xv8dp3n2GUjRk
         E5PqHuc2SOSv3ZpNeGeIqt0bujKACcgh3nGXUq3y8+8oZWKDfaUj44mt/y6MpCTXEqOE
         MujQ1MyK4VnVGzdn+w9GugnHkxsaT4XiWsf6MzZJ5fYoncV/i64M8eP1R481pr7xHPF7
         YauvowovL19UDcXVIx8BzZKUIdMy20cU18aG7oMKVbHA/njDGw4pwgpyB/+J1s0xxJFA
         TXyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flashbots.net; s=google; t=1798762285; x=1799367085; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=I/N+YhOKh6jPyr1UJDIrvuvEIkh4cApaxkQ8L9ipfRK4eGtVAgjLZWlW954rhUQP08
         5v44dEbpTc6l7vL/CLsQZDq9uWVB6fpyqdP6CQGklB9fl/DycOCTdd/cDBkbi59yukz0
         0jpAt5aWt/hfRdocTbE376Af/Xux3XhxCBr5KL8UU21gtStfhY0WTkWnZ1HIY3YHzEP9
         JAwg+2OpvXjAHE6tc//5lmrk/a0do8FiW33ZY9xJUECbFDL8IZSsSjNcz5ox9s5q/Rr3
         Bhrn7C+SOP+BQaHCRPIJztdYkDnAlAKrS108L9lcdQmqafWKZJoFB+vcjVSv+Xyijr4k
         3SQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762285; x=1799367085;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/bG2jbK32nGI7qT5ZLqh9Xt226pTmSrn37TD6hWT02A=;
        b=hGPLx7dhUTPJ2OqHxEwwcm4GI9NumKrWknRdzK7j6LT36lKnC+bbDy9tt2N/CxmgIv
         lG3lZi8H7D/x9MBafGgi7zXOGPG3whT7wIJOhePsqJIgBTZ75R9N8ltF0ZAfVLyuX//Y
         tdn1JNvdV3Wha+IGm5uyBm5ECMrAlH0hzkmtDgg4ksfB5xcmXEsLp5b7UugGoCu2Oobk
         t/nAYc2fULmJdckub+GME7xOEc4s23cOzWYZJxyzur+XerMEMjoyxtXtC51xoZaN34+O
         HYLx1y4Mn327ykL/j8pOCinDK7t0PEDrOVkFDFz7FZDap+9s/k+OuNzNjg3H5t/u8bjo
         R9sQ==
X-Forwarded-Encrypted: i=1; AL+hErHwfWUBlxnj47txz4lQYUP5viPhaHNnsjryCZtfEOYHLmS7APq6X2dTH/JKfHKBDgsWqHJ9wd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi0taUAkFrUhYTFYzWwS++SiwRiZKOcT2A0TNDsoih/HSwci5J
	f0KIdKC58aDhQFqTsQKCu1dJkq1iJQW6+diKuEP6eefCiQkmxJXN20dA6dpc6mqYlcWs0HaLHaA
	RD34e4P7yd5D5bbded2ZSRWBAsYaWQuE+0F6kbL8/qg==
X-Gm-Gg: AZFdTZdxgqIGiwDl9wDWYOn4vy/s3eOgtv4kq9UQHan68WAI52ygIjVLxo27U9W70YE
	x0Wkkv7+RvI2GvOQSsR7ZMBFCZ29m6BN5SeqX01ptJ/zdGm4N0hHJZM7uXpMQCAtCjmYhj9zc7w
	k9Gkf4edTfrilVJ/os0ESb4edB01Fiikh9leiE4i36cOwvvzpep9qZRrhk+anmOy1rWesL9YfYp
	wltpbJPVROKsezvA2YNX/WoIGuNDKA4iTdpR+w8LOghOrRYlD6q7f5Dygl0fvicGKXZX5TDOMqW
	OSRF20hoHZJC1+rwUjQlr1I0QbyzoSOE1oFvhQAOT6agfXitvj9DJ07unEvXuwda0jBjexnySCE
	ZSmb0WfuL1gieps6ut27jFu8GXsfM2njcwsFrcLnzvfXv2pnGnx1JeUKsgEMWgqm65cwt6ect2E
	/Z85/ztE1Sr9wz9PNlO5XYMUg7MWyfLoT583EcpedootrRBaIwLgUG0ipuer29zyGypddecEhrT
	qPboVMwwrmf9Xun+jUqzXEq8fSINuGUpEF8gaIL/kKCciNxECepVBWAeBh5vazORQPgEuWtoeKu
X-Received: by 2002:a05:6808:c1a6:b0:598:566e:36bc with SMTP id
 5614622812f47-598566e393fmr5356740b6e.9.1798762284801; Thu, 31 Dec 2026
 16:11:24 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-tdx-guest-quote-poll-v4-0-d89f26854b88@flashbots.net> <ayyZYWl65tBm0lht@intel.com>
In-Reply-To: <ayyZYWl65tBm0lht@intel.com>
From: Moe Mahhouk <moe@flashbots.net>
Date: Fri, 1 Jan 2027 00:11:13 +0000
X-Gm-Features: Aa3M54oaweYH9FqdGZu1XnvAD-vK8rDKPaDHGyPLmuwAQRxkY7y1Gqk_Q1EDwwg
Message-ID: <CAKV3HMO+LCZQCRash+HY9R6c9fKFDRdmjeRr02h79bwPq9LqoQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5B=F0=9F=9A=A8ext=5D_Re=3A_=5BPATCH_v4_0=2F2=5D_virt=3A_tdx=2Dguest=3A_Fi?=
	=?UTF-8?Q?x_and_speed_up_the_wait_for_a_Quote?=
To: Peter Fang <peter.fang@intel.com>
Cc: Kiryl Shutsemau <kas@kernel.org>, Rick Edgecombe <rick.p.edgecombe@intel.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Erdem Aktas <erdemaktas@google.com>, 
	Tom Lendacky <thomas.lendacky@amd.com>, Dan Williams <djbw@kernel.org>, 
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>, 
	Xiaoyao Li <xiaoyao.li@intel.com>, Jun Miao <jun.miao@intel.com>, x86@kernel.org, 
	linux-coco@lists.linux.dev, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 2026-12-23 at 20:02 -0800, Peter Fang wrote:
> This sentence is imprecise, as previously pointed out by Xiaoyao [1].

You are right. I told Xiaoyao I would fix this in v4 and I did not do it
properly. v5 will say:

  The driver checks if a TDX Quote is ready immediately after the
  request, and then once per second. If the Quote is not ready at the
  first check, the request takes at least one second.

> This talks about a different series but does not mention what this
> series does (the fixed 10ms approach). It is only mentioned in the
> changelog. And IMO it'd be great to see a comparison of these two
> series and reasons why this one is preferred.

I will add this comparison to the v5 cover letter:

  Jun Miao's patch [1] fixes the same delay. It polls every 2 ms and
  lowers the timeout from 30 s to 1 s. This series polls every 10 ms
  and keeps the 30 s timeout.

  - Polling every 2 ms returns a fast Quote sooner. Polling every 10 ms
    wakes the guest less often. Rick agreed to 10 ms in the v3
    discussion.
  - With a 1 s timeout, every Quote that takes longer than 1 s fails.
    Rick expects Quote times to change, so this series keeps 30 s.
  - Patch 1 fixes the timeout check separately, so that it can be
    backported to stable.

Thanks for the review.
