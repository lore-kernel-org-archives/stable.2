Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.129
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797671811;
	b=FuNTd/BYhul0bwa1MAm7vuVGSua2TUTNpiHqibr5csiB8YC4YMuMACeDBs/6koStZuX3
	 m5Sy07tlVA9+RjQQPnP3UTeIqzeGyaznByNij6bhSCoqW1rmv6v4u84pwAPl0+OQ2yqvv
	 PM26PupHJjz8pz0iRpEajPGjkjS+6yCfXAeTSrJJCNOQ6kf8xXRwJQtpexeInRqo+migZ
	 XARFvJyzuwtJjQ/M/i+jRfG4EhElvTzw6+43/nfZHhRzWWAS+EbbSziJZGvBxHzZp1Qh5
	 ezPs8idA6P0bljwAC1B54RMWrhgr23kjhuhyKaexjpfWEmMOsagQP37J2YhcDeRMR6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797671811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
	b=GupMRHQidPTQfM32Kie4XTLdd2DNZwjSZKc1UUpE2qYciwnOldoLM0XJhPQ7yVqNKHGn
	 ZdrFVT+AV2eVGEaXljEeZe/st8o484qid6HtaEIXwYvHini5HjzULTtXmHip0Rqus+Asq
	 6cO1qxitpBm0Dgr/2Yi1HvKFacRcXhyK65t0lDXFzxLeMnaFbo405Wu8wNOGczc13uQwn
	 ylJ1iHkbWTKT+mEHtOA+9zHt+bzy0S5wt2+6TXPk7SDpKENCrOiAI/sHpzOBaGh+SE8IQ
	 BZNVpApXWivuegSG+AEQw6DeeW0i+oqZNdvI1kAMVSBZqkrL7mBJXGvEG3q2hj20acQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.129
Received: from mail-yx2-f1.google.com (mail-yx2-f1.google.com [74.125.224.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E54CB606A336
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 09:16:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E54CB606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbB8qQB6
Received: by mail-yx2-f1.google.com with SMTP id 956f58d0204a3-6800aa7dbd4so812369d50.0
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 01:16:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797671810; cv=none;
        d=google.com; s=arc-20260327;
        b=HdEVBY+NRSfZOitcndkcJwzLFdCVr5skcwFSHBCvR7obE1DjgNAcbmAi5wT05z+dQ8
         eppfghNul0iLQpg9bZtb6mLb/2g28uGs9qZMwmbx04xqBP2FX429mtgveK3+TApX7Dfo
         yhQ7Q9mGhaEZubU3YZtGo36ZoyZGEBJI7lAsLSvomFM2Bc41IiqhMo2Fgmn9y+jGnSpQ
         fD07Bo1Q7K7biT1j2FXEM8hRydzOXzISdGtlzPDunLeWGLj/ppMtGaJYs5CuXSZ0ROVV
         yp/FH9Hnh5IlveQ6j/H7Er/dpsPP9lyzZEtJA6yqsqkAHRx9GUhW+Qpnw88Q1AQIXifY
         fOyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        fh=9RDpyYePGpkEnetuy6xBwVJ8bE93Ewd6QDDi9LR8KZg=;
        b=CKXUNNfQyZZ5WnC3nH/IXzLqjE/VjjgnFuE2vLtUSwYUeBKbkEX7CpEWxDAbfnzfrQ
         rST1oHpXA38EF22j0S32U1OlcBDl5uA2sUIrkjroacvpAcFGcmRt8iqlGpK26vdib7Fi
         arpFfNFk+r+MNzzm3LlOFJ1d7+HiTEKdvCRI4zprErhCFMkFh+0W8GQFD4J+moCoPugH
         ZkaeHCLcfYFy3Ye7k1O7ByqgHypvo6C98LDeRiDT4VDLG++Bg4+OYFGaey4mk5lz6GbR
         37gyO/zYQf30imEvFzuaJvSXKzCTCsobtw9o0gnDGdb09/iet9WGfvkBT2VSTDA4d2Kl
         kszA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797671810; x=1798276610; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=nbB8qQB6epkEDkyRhjDtKr2SPL3naG5D50tjiHHoFNkx98gLMPZPwsm93+I18JfoI7
         Rkv0E0otYGlQE8M6M4IHZJJLAS6mBi87PSyUqbXdc0IU3BLxoPSxiKdQkdCg/8I+2Dg7
         E9JsMBbmdUBiPkqnCir4O5U5BlZXkOvroHTXP40oOJEzYcbxVdQ/iqR7HdUxowRPu2Mg
         WVvjkMse3Y04azvLxWQl4s/j2atVdtax1zGxa9kuOzRROQklyHxQJx1ZssJF4Nml7hC9
         EQG4QyC8wCnF22XiTYdyrfknV/wYArm5NYgTkC02ycwwHD/sa28eE80wjcQI+u3ZwxOI
         9tbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797671810; x=1798276610;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHg8GQ/3vYZHOQAPJZT+h8354m9vUkLf78D4i1Jom+E=;
        b=qJPETuiuQAVsTvkQSziwh3haYIrJwYHIHTcUGth1qkq074DvT2OVzstigvk5Xi+g2b
         qv1it+lt2Cr+EWwiWXjnZI67ooLZKRVeivTzUo8FRIDhM1Y5gkhSq4cPvoprBPKQeAQF
         npYB6n+wvm3G54AbeuSoKa0peT8lo5NlXDFXrjDOPzi234rGiOaTPwWSgTYZXl+TnDF2
         8u0AwIL1Ty++jrFIddmDamiflg7FUWDkJfWMi3GmgESPy5Q29IF8+wBA7tRrlYfPt9vi
         sHL6saFyknfKy4mzTqEktgEO2kpqAxF3JzejbSU4yNxtsWiFmGj5YLeFIaL6jUULy1pU
         NSwQ==
X-Forwarded-Encrypted: i=1; AL+hErGHzl9pSf3Jeh0uBUJo5pT8SoThRzVLWkAIA3W18BKS6bjESX0DxsSWcBuI4R7C8YjfWaSLx+E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWZ+K9j3x+iHDOTiX+0C6b/KiccwtW6B0TmkEhfMhZzJLsxfHC
	TLLpX2ZmqHPMXcVg+8fRweFkJJRu2EWnvQOdIxv8WrVZmk0ADlP2BvNaUSBoPXJCp8mn2r643wV
	P1OKNcQba5/NS+gmYyIeufcwKjUQlIQc=
X-Gm-Gg: AZFdTZd8sho8NCTgbKMGkjk92rYllk25ruoKW2sk6ard52W6vWDBFd+kPmIwGMAyHMk
	S3gygKRphPcL3EFC1aOj4ButNfw5x54zU0dEIHsKuUPDIb1XZDifWPBqbESIpg+BLPw+dfViJT3
	Xeb2YlAiSrSRWr+kUjOygOsW/VvxIXEfzni2uBiFyf4LmbAYmRDdny6i0EpkLlVMc7r5i/pov4V
	LcFHK9R9fzXVYcErD0ZTAFuhGpXAzGxUF1KBq17M+3Tx+SR+VYhIA+uoy1H63sitnkfyL1Dfex1
	/Yjl5o+wt9i+NRkVD/w8/dY9HIcwqYCkOV5U5eVAtIVzWrLto2lCtHMP0dzClT9zrqAaI3WTbU3
	xYDblCC/j7f60X0tMfQxV/tJqM7xaQB58iZZ5wcpzXfHDvOA7JL1NQdi+fVM=
X-Received: by 2002:a05:690c:7107:b0:8b8:e833:e7 with SMTP id
 00721157ae682-8b8e833032emr2597897b3.53.1797671809532; Sat, 19 Dec 2026
 01:16:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179766869808.382735.6722072224640598624@kernel.org>
In-Reply-To: <179766869808.382735.6722072224640598624@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 17:16:36 +0800
X-Gm-Features: Aa3M54rzGZhCpUDXSlteDEYOdaj-en2Jsi4F4G9tFJMMNa8fUKaLj-HbqjtVD2s
Message-ID: <CAAwbnpcHCFnB74P+PNK2LoxwmYRv85yPBMiPw5=2vQf-Sk2sSA@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sinfo@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 4:25=E2=80=AFPM <netdev-bot+sinfo@kernel.org> wrote=
:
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
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.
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
