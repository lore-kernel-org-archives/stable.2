Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272674;
	b=GGMeBl450md642ydVH4xHy+KsJnP6mV3ycGEUUdc7aEP0LYNnjF0xof5dGrjBKE4S/Yh
	 V4WyzoV8BUNJC+98h2TmxMKZY2eVYzsfePzj9TPdvXF7p+jncyMgxLveBtV1BNyah5Jl4
	 edDk/jgdii8cd5PQ2/bHznqJrBQ+mnBDAA0NZ42QfWuIaMFuyvH4vnLI+Mgv1LVSNDSKJ
	 62sxFES20dZ71K8Wk6WQrN2NanLxTcuJTLPrCrvBhv59xOCj+whpxcAnv4XvJGKQKEC7x
	 xsgrqj7LrVOhotvn1CcNELxt7bCzWGAd1PzGt7nq/tuwRG7UTIGPxcixpjwREF4q8KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:Date:
	 Message-Id:To:Cc:In-Reply-To:References:X-Mailer;
	bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
	b=lZLGXFOVYid7UOg/pY6E9/qkEuJ74wYn4cQl7wzkBIfeN6rA4TvfC2POXxlelGU41G/j
	 VE+bC6m8tKu9SZl3SYxL/yaOHCFi8/cKc+ci72bvGRpt8ky9L4H5JYBaVr8pFmmKa2qi8
	 +ub15RZ+h0Pd1BESU/W96TCzor0029+aVheKZS/dSmF17L1ekCKRgpyIrfUj9PTELDezm
	 VuBcFuLnbGTdwrNjl3u7/7nUt7hBhXpdSlst3wSCx3ltEKUnhyHB/K4HK5wsnjM/EIgfw
	 UoODJZMDJW70PQXLcpGm9aoS9POZISUETkuuauE1X2hg3BGCvNsmJVy/hxtIntyiIWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEAswYGL;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65B19606A31D
	for <stable@vger.kernel.org>; Mon, 14 Dec 2026 18:24:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65B19606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nEAswYGL
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so1116113a12.1
        for <stable@vger.kernel.org>; Mon, 14 Dec 2026 10:24:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272673; x=1797877473; darn=vger.kernel.org;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=nEAswYGLrmPzjtlDOILMuqZBXdvPuPwoROR/3GPLi/sf/4oU25srCIHeneQp9ptoRz
         7gMwZJqCW43V1UjVY1LXC0hZSrquiGgnj7REevW9MEEj+Ig/46hrVi07W3zw1r7zG8es
         ZzrAOAYLMUkMI/F2+Xfee3IPVxYq4gIXJqmQcErFFEmr5deNDcWgZGmxIGdc3vG952og
         N8sCET8k3b21CrbRBjilo8uzxmfAo2otFXZveruX9SXvr64uq6utvO/wR8L+E1t8XHsU
         yI4wie6Y/16t0ezs1sllMtTXPfyBdxoFS24aeSIs6JKOBCGpnZrHY5tIihgunAcfRBSg
         fwWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272673; x=1797877473;
        h=references:in-reply-to:cc:to:message-id:date:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WWJNl8NeD2SukKmU2BwmfNuczpSAdtJyrb8ds2PGZnk=;
        b=D18+pPJaCIWjYazvG6t5w72oQLR4R7J3RqPYM1QyV17EDFak7dR8vgudhyEOOH1+8y
         qS6BfQBYPFcG3G8Av/77/R+vgg4huUXkzGSHeQBI7DLOZlS4LVImNYIFQhzlKSZPPsUR
         aSy3QAV8qlaQFk/zH5ilm+lJlIMvNrsFt0t7n63iQAGETPQxURCmblIR5EWWU8RIigg0
         LLu+6nKNvzfFmpMY1324ydrTQb0vmqExgwZVEOzTWgoq9VFPj9qMVlND3OFN6FmKGofd
         iJmZ3oN+OqFdDz23b5Ai2/9+8KN7NbTvTn1kayCRdZPEtwd8UlzqK68o9ooJPKTZvL3t
         +WqQ==
X-Forwarded-Encrypted: i=1; AL+hErEbRUdvs2XZuN0VqS851IEDK/LQnCIbbnmuOsH0RLkpvLyayHpCKN+22JAoLPkK6fpE89gMXCE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XrdDjn4hmRtjq9s7UgLhv3vhbOplMy0lRwsRgGXu6uvuNiwYx
	7IIEA2hcwchXSTYtU+Ucn1rKXkJ+ExpUxcR6xIGpEfuRSY9ccIbvED9a
X-Gm-Gg: AZFdTZdWVWA+2e7Jo7hWC3pbwZDIzoyDESR3dUP90e8+BEO8hVz3E/eHOHcvJpJ4bxb
	zLorPMGDhUl+VsknUNTG26euLieaM3TDXTpU9OyKNP5/lIe4W2ajxs6f98bzP4PiOhgZWU6fAU6
	e5OPdqwK0/MjhCjtcPDgarwCkKHA9lzJsk+LeuQ0tsBFH2gjKy008UAIG7AzEAVa6ZW8gVtpw8k
	Dd3L7NrzxpHVGGGvLMm+1BaWaYMnPb/Pb6JkNovZ65z8kc9VUedxcYL9Qse2E++rA6XIHodlFy3
	o10to8NnHcYsez3lkQqekhGVW5eg+yX6p9r7kvxhTNp/VRLZB3PIRxRknuQe9RY9dN2SJpM7NV7
	+wGvbOD03463XmLDHEXX9iG59TGrAIW2Dn95r1du385g3EtqugJLCu7CBeoL740u7K5Cn0B1irM
	JJd8V9Rj00tjlPSR6mjxN5fHksX0fi1dwmzpwnSQYjQvtbZo4CU1QD7DbUWBy/wPY1YhUZIAdT3
	fXL2qjwfJ6zy1kVvdD6I3ID6qUSn5CM2rKuGpsP+tbVhDci5jaHbHuhNlh4JpNnOTIpE27N+AGM
	pU9eflKgzx7NGyZHHPpuqHNIWWVmlergFPaQaFHQQPsVKfFy6pdVZTwhUG4QaKwmCnURALB4FRN
	d511DrVJFqdjPahr20ilymxbeE8p+DwG2aEjowKOVLs6pJdM2C0WYmX94HenJNtGBMkGHdZsWpN
	idJfTdSF4=
X-Received: by 2002:a05:6a20:10ca:b0:424:366f:d02a with SMTP id adf61e73a8af0-424367f1894mr4950218637.41.1797272672662;
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au. [106.71.19.159])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbda42asm4133066a12.16.2026.12.14.10.24.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:24:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 1/2] selftests/damon/wss_estimation: handle early
 access_memory exit
From: Aveline Noir <jm5905938@gmail.com>
Date: Tue, 15 Dec 2026 05:06:05 +1100
Message-Id: <179727156586.53.4795069381314079945.b4-reply@b4>
To: Enze Li <lienze@kylinos.cn>
Cc: Andrew Morton <akpm@linux-foundation.org>, damon@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, sashiko-bot@kernel.org, 
 sashiko-reviews@lists.linux.dev, shuah@kernel.org, sj@kernel.org, 
 Shuah Khan <skhan@linuxfoundation.org>, stable@vger.kernel.org
In-Reply-To: <20261210021206.112209-2-lienze@kylinos.cn>
References: <20261210021206.112209-1-lienze@kylinos.cn>
 <20261210021206.112209-2-lienze@kylinos.cn>
X-Mailer: b4 0.16.0

Hi Enze,

On Thu, 10 Dec 2026 10:12:05 +0800 Enze Li wrote:

> Skip instead of fail when fewer than 40 snapshots were collected, since
> an early exit of access_memory in repeat mode is most likely an
> environment issue such as an OOM kill, not a DAMON failure.

Makes sense to me.

Reviewed-by: Aveline Noir <jm5905938@gmail.com>

Thanks,
Aveline Noir
