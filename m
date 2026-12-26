Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292868;
	b=c6PsIRDC6F+BRsmxRGTScwytVUcnm26tvsvUPz8Keqx8Z6DHLgNiAB7Ogv847p/W2WyJ
	 CCrN5JQHnr4ByvTrkBg5QT0YsStslv9121ndf6b4e/vsPiaKA33p0CypFkGyxraTJmheg
	 kEdL0+nm2urv9EY+J72pA4e9lJvopobIppf+pWXJ3Wu2c7rNLIoNsUzxEno01Lz+DrYxG
	 DgrtJRLBKcO1vMPgSKb35BLgIdXsyz4tIS7JWF6YGdbWSbFhnGf2gNGeebyg0lnDEt/OL
	 C0GrzGaSgNvUfLI9QWUmo0nhvsM3tbSnbWMDcwLwPZhKArhOEiXV00+Kga2/ufp9iiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
	b=klqDEBwITU2feNFcdpqVP3Mt/sbI0rNsfbUeKzxvsrzoby65Hmfyvf8y6L6bU/OOftSp
	 90VcMYzfnqYOp85hTCkR2zd6sJovpjTRGPBp1fMg6+l90/31wc4gVtP7DiYa/YmUcErrm
	 Z0O2lpJRSXFQ2RT+yETNeO57iLEoCEiC159IZISo+RJsv/TgAQWRYVquU0ECuUMA26V5y
	 VW7lLetqp4KBchhbZCdHMNLiVfFu4YUGg/PKLiuwMwGqK7yPKvZPmy9qICApWZQZWaaWR
	 Vl42R+ITtmU0zQN1/3P/iDS8EokvxGkMaVrBOoDyMemlCXOsS0Rh/v+kEL6VgqeZ8vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkBJvFRg;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99EB9606A31F
	for <stable@vger.kernel.org>; Sat, 26 Dec 2026 13:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99EB9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tkBJvFRg
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so2692391a91.1
        for <stable@vger.kernel.org>; Sat, 26 Dec 2026 05:47:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798292867; x=1798897667; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
        b=tkBJvFRg9YZXnBggr1GK19QVBKNXxXuhkoGc8lgCZP/uKUa7FHbL32BatDExttCCp6
         iR+lFCa5aPH8O9ZSe62Fs6Yqk36NLcrn2jDoAru3+zaAvVv+OZNikOiM58GoVSJOdWew
         5dQhidHDQgfaqmw0vv+o10CkQesTb1ozsGB99sZcfR4nWQYfhOrvc2vUyss6Gye+Ly5N
         9LV4bNeXIcIyvOav/87eHn+jLSPYHUGhFS1w4c1vQbNm4/HLmQQV8Yfocw0sQ7NrNGvy
         H+HX0FLXEoG3fuO2icAxn6p7IbGw2LLQA/v5cEF5UK3rBUROPCn/OJQl/k0uROlSlMu/
         M6qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798292867; x=1798897667;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vaSFF3H4PPd3duScVD5roQG7hRfEv0WpXCN9HtA4SEU=;
        b=LwFp7HzafrKnalTzZMsS0u9mB7rr6yzNziWy7ZXvxtWh79euyE7jkZEhGlT/dY21Nm
         qin0vhV1V4wchvsU6bRTYYzLdwDlHEJdtqCux8MHFRLTXl2omY+DNiYPSGUyxUPrBf0e
         9lV1M7s3HaTux0r1d22GUy3VNAKn1mzW0ftDecnIMoWOPrkUTlYh2SFAFzXTw+ogg3qB
         rBD76ieU6BOLhSAeXx75pwiptdZdjAkd00J6rjFpD5DopHH8nm0js405XcOr5v/9JUJo
         cDiLmfoRMRhP4NaCaqKEstJPFuUxvenhMM9LHp9aDf2F38/TqNxTaA5XRHdBlTfIdFaN
         Dlmw==
X-Forwarded-Encrypted: i=1; AL+hErERFf6jHUTr3yQfkKItGbgIX+gz/PDXfz/qcJ36DyYeO75AUHTSFjk3tM3eY9mV1WVvE2tVlrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEs7CdxV9KPajk3YtejMYXa6byVBCp82KdRB9T8T8yXPnEC97NJ
	u9t3qyRqNqqQYFLx9ETvL6ZyVskaTF6Q/xnHtCKv8WhFAnPst96BKjQDafxHOG28mrQ=
X-Gm-Gg: AZFdTZfJsMuh4Xa+koWBqJqNMbExNz/Rf7ieI9fWS5QT/0+E8zQniUTix69LaILj4EX
	4dTuczDQkIwnIlv+hVFFtPTt3yCMnK8kZ/C8zG647YMlu3Db1wBeHKiWFQ/s9xZMDylz7DEz+va
	M9/yEYogzN5H+8+ESZS+Z6FdW8jv87JAojZiAaynaaQ/iZ7f0WKgbvCKEXHlnYganXh+xhXbxi8
	SsbGxgc9l3CIVEi6u5Pa7sscU9BJV+vCs8E/wj6KgctQoAzdBxPLCEH8oT5ZcCNs7aK6L2rLugM
	l9/0YK6i/rq9zxhgGXvxyDVUKRfSMiaobE8cu+2UMxDIcZwl7/1lhq4vhPnCnaGwpr68pJhjn9G
	I6U0t4TR+fJnIb2gx7H2Uoiud3tLN7VncJmOPM6EixHXOS6RTQWIl3n69Qbqc2mE57+uP/Qb+1J
	/KDvXUcvW9LZQOKNDiq+Q3620vknf8Juj4pRiXJuIaz6gxGmKf6E6DCZmlGaiZZ2gdQAz64aNd4
	ZyOk8aOCxLu9y30oYG0iOkJ/hhZML8kTpqvrA+cF67Tkgv0DkH+CSPEQbzPvh9JFDUmIv8rvwLw
	NSdykoR0nJT0JOVXe0YinjTByXbQYsivgnHniWjg1JZNDY3Fuuy7EyOgXB8CfqM7faK6oyz5WcN
	P1e5vow9wZwK+
X-Received: by 2002:a17:90b:4c10:b0:3b5:9a2:c8ab with SMTP id 98e67ed59e1d1-3bbbb9d8657mr11439520a91.67.1798292866815;
        Sat, 26 Dec 2026 05:47:46 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c4ed87bsm23349168a91.2.2026.12.26.05.47.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 05:47:46 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: luojiahao.fs@bytedance.com
Cc: jaegeuk@kernel.org,
	chao@kernel.org,
	linux-f2fs-devel@lists.sourceforge.net,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] f2fs: compress: fix FI_COMPRESS_RELEASED checks
Date: Sat, 26 Dec 2026 21:47:42 +0800
Message-ID: <179829279027.3470626.2167195048731958519@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
References: <20261221062230.3151139-1-nzzhao.sigma@gmail.com> <20261221130827.1005815-1-luojiahao.fs@bytedance.com>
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

Hi Jiahao,

I note you put patch v2 in the same thread as v1.  Could you please start
a new thread when you send the next version?  It helps patchwork/b4 and
reviewers track each revision separately.

Thanks,
Nanzhe
