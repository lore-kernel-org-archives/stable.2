Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671834;
	b=MMoh5v2RKzk+C8MdLNaRZfOI/LtW6PFLrUNZbf4JUutd6ote7PsdAmTLFMFacnFCw+LP
	 FaDlTZSkwNZBqv/ZcvaBxBmc1Iang38lr2CZKeYfkWxWkHfOrjeHfS1gWfz+kGWIkp1QX
	 /ns2F3CDdUa4V8mFU6N0JxVNRyHKWdWgVEVk883rb9xMXrHLmEcM3lYiC6jCdWALsCWAe
	 xmdWq68fbYf1LmyW14kfgvXibpygcJgvkde5bxV8sXeDhG9moXIHUH+PCzoosFWscS6qo
	 ujjGYa5FW4vtKSwKWb4IlgYtu94c0BJv1VWvDQykeAPHf7167SeQgFRQvHejdeTFZrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
	b=XyYZEaoxmF761haa8e+dtP2XkhYo8l3szQbuEN31Zz/TiaQjVNohoiYW5nhHD4+qMQSP
	 78oYHCa9dOEZX4PkU0B5Q1BobLhdy5Prex9MCMFGB15hmmLwDAuHiwxBnPBYnN4NUC+8U
	 mKue/oF9btMu/BKxQNHR4U/P+7BsL2L/Lt+CsC9k8wE1nsHqbRkadYxwq/sVZYybZ3FYH
	 J1VS7Whvck3Xx341jlZrq3LY51WFrC8Qsx6ugIPBsc4MjxEW3PWavVuK/XsIQSFhOEkdE
	 tFdMut+NUg+DYQQ7YAXvHiNM2B3CgA55LgDs0la7c0Fn5xteYZoC03VESltO8n43OjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.139
Received: from mail-yx2-f11.google.com (mail-yx2-f11.google.com [74.125.224.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC0B1606A331
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:17:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC0B1606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKJVcbqP
Received: by mail-yx2-f11.google.com with SMTP id 956f58d0204a3-681ddeef490so50660d50.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:17:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671833; cv=none;
        d=google.com; s=arc-20260327;
        b=o5RfhUQ4DFxTPV3rUwdfqYk+P1zE82eNydWIyN1lFHsg+ickXbDZBlTNmFTbXWXY/T
         NrKiWaz5/OdWP99z4ty+C/PvqBaJdxnlge6hCoMnG0EsjXJU/7fuO399i/KRW64yQkER
         Zksk3NNVCbrUg/tBj6ucYNj75osjbSaoTcST8T3qIkQI/aJhuvNISzV73MjpZOSTm7U8
         i0sOc+FtsDyxwtkg4ZACdJ3aSCJSomsB95jdGfstgzApvdla1nAUXb4neofRaqEA0ILv
         IyA7b0SoSK7nEKjakWsClIYoqRPNN4v5++HZUnTAM047Kgevk9Xdccz/jb5Tkydjy1JO
         RI2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        fh=o+Ukjmx9z/lWqjOZ+hW8h3WWzGSUiRCB1rQtSCAdBIw=;
        b=hSkt9L1dfiRkUj/hMnG5AkCd3Kq2kIgxdwk8786yVH4aQYc0KNQfha1N0kaYo2WUDZ
         kNjuVlyNLN7lEZ64gi5EOo5D2rEyDTp1esBRNiCGknXiSlNP7lwQCCF8VI/G3VZtUBK7
         pj6aRJInNa/dCU95ouFB57yuuH7duhaBbRO+aujMG1rxiR9agBblj6S28W4P7St+wuDi
         gXhGCrmSWCDUaZDswI45loLXX4/o2uBgMFvFS0IaPbrF7Klq0NF5G0wYitLlJPt62Bex
         1JhPKzko95WRlr00Jyr1fCWshb13s+SeG3T+GTX0KSgXblQBMwywZ+qSDTwQ/tGyyyiI
         z49A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671833; x=1798276633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=aKJVcbqP7NUNe1UMb/lnDtZ+wm5t595gWWd5fi1HosN9vQC7oAe3suLinGxxGdOpVU
         2NYPdidexh4jEO7XeBnwA+qPUXdIekVVKxdKscHqba2oWlt2a/YsAf1o4Ujw2aOWGUYZ
         dgck+Ht3zndjtZPwv10dwhPI/YZSBbcxu2yJEMAMthLq7xlwV1KPb0rRgNOLwYxzCfbX
         zCOT2fL4WBzv0P6vc4HGZkfiCDBp0dUrL1UW2RKS8ZzZwMp+GpmSv50iqkJTOs+WOuI1
         JbzohK/MDoSBQCUtFXB9BnQjOklAbVGLLZQHJh+xGhHoetraZVWuBEIZSealu1hbeGuV
         kjdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671833; x=1798276633;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jO6arJdLX2KRR3XecmeTvarLlvia6udOTfLVbgbcywc=;
        b=gHDvYn62oAATVF354WVBoyauhVQbHa8y+K0Y+RdyCsk3Ff7wfCunrxRLgP8glrqY0I
         VzUgX3b1A20GDRSV15ErJltlC6egx/xuC8syfAdZ/p2Xg1Ge2jsabvK0l8ukNuB3A2zP
         dto0UfPbV+DJWES03tlq5a0CXNMMy/ydQc4XGFn4DLgd8vnagkTp17Yud7YXKZ+KlsQK
         rvM9JM4iZcfj+8QjOR5ihN6DMvUuhJykBjajQwQIg77PAPeA1dV7UyNYeeiDfyrP0N4B
         J55pauD3XOHBcSrVHgQfoxxyQHQWyivIZFy8s/AgGtBijOMi5wZSY4FZCIG+1+tVVKGa
         W24w==
X-Forwarded-Encrypted: i=1; AL+hErEQPbDH3FtR2DsAw0q/8rkAOR290VSvqHwJcPPqeSZYKyE/8xPjML1+NJSyOuUvyuXQx0pqYx0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJtiRxdSJRzTEyHcx5bR8PVm6tl+3ipPuHSOq19VbMXLf5M05I
	PhkaCixGJExiE41E2WopRj546txZqT32z8ROBEUOUvBPTPezQ6tCWgUP1NyXJhgxOQLKPMCkRC3
	MIPX8m6rCqBeZb3/SO3xTgXxRmmIgUco=
X-Gm-Gg: AZFdTZc5/VZhsX3VRhX2SRsOtLvOcXqo8JOjM0sWLDa2l2GPFS6YNksbYOWD97WIVpm
	bEtd0t2w63uETjSuUFICuCnlUI6X0XmjaxfhE0s5bjdGRN71OqRMP80qsNvG17EFHu6+nFVe6VF
	EW0lSleZhnS1gZ742+Sd2Z4ypRRJC4t0H7lQkJ8jMAeVlzL3czz6dJdVSCP1d/pqxDrxE8nexPs
	OsQ4baAhXahA0t6hwhLBLWcnt1tO0+Hs1IXHGTZcPOS4ZaB1rTwEdOcKPENjrHgD906l1jny8sn
	Kmkk4Bstt3lMPmCUIsDGGDJsiDkb79QGR0w1zXfJAtvG6wLsCRuQEzWtWvflaVeIRH3C+3BLLUR
	8pTat1fMbjLswm4FLwcBEBbWLkPX2jNS03HBEjJVJkNI5oH1wTpeIiQdpzMBc
X-Received: by 2002:a05:690c:e1c9:10b0:8b5:94b8:a17 with SMTP id
 00721157ae682-8b8e338d19amr3239297b3.37.1797671832926; Sat, 19 Dec 2026
 01:17:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044818.3929348-1-l1za0.sec@gmail.com> <179765608625.382735.7220328433113036104@kernel.org>
In-Reply-To: <179765608625.382735.7220328433113036104@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:59 +0800
X-Gm-Features: Aa3M54qoUBmiehQVWoWWWRwpyLvxRfCZa3aud1hTcXVxjv-SXlKNpOQ68TZHeZo
Message-ID: <CAAwbnpd9COXBYisYfpnFnqJvby3j6CMQv7iHLUbccbn3m7q7tA@mail.gmail.com>
Subject: Re: [PATCH] svcrdma: allow initialization when sysctl is disabled
To: netdev-bot+sinfo@kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, trondmy@kernel.org, anna@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	horms@kernel.org, yebin10@huawei.com, linux-nfs@vger.kernel.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 12:54=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrot=
e:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

Hi,

The issue was identified by a tool developed by our research group.
The tool combines static analysis with LLM-based analysis to identify
potential bugs in Linux kernel drivers.

These issues were identified through analysis only and have not been
triggered or reproduced at runtime. Therefore, we do not have runtime
symptoms or corresponding kernel logs to report.

Best regards,
Haocheng, Yihe
