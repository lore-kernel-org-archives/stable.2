Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747398;
	b=vm0LQgH+MmVj5ildhfZKIJXO69scXsloGFJNfICvZadhOQ8IfBBFS3F8aRFM7ABL5ZgY
	 Mm8XPZa0sbz240gcjc0s45kGes7OnbKMMk2R0NmWwu94cAdKMKZrSpBOX5XfvLGcd6aNc
	 17JzrAvXm+J67a02YiJ+T5RsefcFrVYyQIJVAmlkQj6Rjx8R/7ygOO72dMhVsVXMtSSZD
	 T4IKt2T6j+nOHnX9Fqg2q9ro6UR5IjdzOEkjxGHSogEyeWzj1p7WiUs6f7yoYwv6lH+sS
	 k6NJMpvb9qnJnU/4bsZ+sTBHq3we8LeZ9/XukEU+FJqdOuSrUB+EH0jo9l51p0+pXHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Subject:From:To:Cc:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
	b=tnmb7zhMQi6z7ChHV7MTzLK2PAGBRrBa8SAhMi8SaKgaCtwzmk+BPJP2Td7vBVe4l5SJ
	 avz5sTH6qjqQGYNNbPskOi3biQUV/zcSYLlGKY6slasUxd4b6XNN50aLNfFRQCCHrk+GP
	 TiJCux/V/vrjkoXUNZKlTfrc8lseWJePQ3Yl1GC2fL3Ii0wNMj8fIfbtS3t0YGzgW7zF8
	 0gGOpnlF5jrKE2qrHlxX7oDPw/06I1W4HKqpk6I9QTDqOyCoXo00UP/p/4+bh1EqcoKfQ
	 IKglDUYflV+qpU4J3Ilh0BmAGv2OPP7fXKx7XzLFmu3V32gegddLmEBqDo3rAVWzWXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl;
	arc=none smtp.remote-ip=209.85.222.51
Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F12606A32F
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 16:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F12606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mLFAglXl
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9912c47367cso729603241.1
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 08:29:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796747397; x=1797352197; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=mLFAglXlghErOddPmDh41YXOiIFgo0/kjY4s5FieOB9GUbEOmhwikB6V9ugSMN6h/b
         jqPTjAXCwxvHuqdDX0TEN1Nlbf0pyVOCEDlXfPGVrCTZ0BL0xUqwycs7KwT5wm31wn3Q
         gWTzCg1EBZcblo/G45wNjrRuDMUOCvw4ct6et5cH91jyQhEgodwYKcDKTEpSXXYA+b7n
         WSw3MO/A2pi2i3B0sbirlZzq+2uEfaLTvzI0QOXK3JWvrBF49aR3lkuByxcwZP/rp1gl
         joj/yZpNlVkvTiYsvs4LbQQPULXMr3Giq32MZQFQvujeU/mphCbhR4l930Kfc4IbSvGs
         Prbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796747397; x=1797352197;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5P9upo7Nx0sprU9+M+AFfTU5FBWdAa5zwQ8pBJIVT1k=;
        b=kqxkpo8QQ9q7USW+EeDAGUoB3fHpz/vKa2qZ/6xD4h0sWw/9I7600JhmUdhE/3y4Qp
         NAZExAhSSV/BuEfoYVxpYk8hZXs/oM4Auk/AK3kDkeF2RQjkiyc5cs4D+4ZJ94Sbxa20
         UDIDSxcFtBlpCXIA+XBocMaa1FbD2XaT17Jihs2cJfNQKZhDHPLhiA4chmGRLQY28VXH
         1cYRKpHZsZhooRKqIr9JnbNOFsgR9EPg2nLcWvrmR+zFHdL3MILmpo5yH0kWhLg1oEkB
         0Qp8zYUzBeBQGKQDk7+8sbhrKERDRexv2BhHXG/DHbkKdVet92IP1611uBuVbf39elsA
         O1KQ==
X-Gm-Message-State: AB4q+uHuYNTqzzWgE258yx1oMX3xNf/c9jAj8hnGqrmhBN05OpTO/z6+
	ZrElwCCGnqgbtI69Zm2ETuZECJ6JAWU+YQaVk6WoZi1SFFj3NTmzQZ02
X-Gm-Gg: AZFdTZfyMgiMCRyLojbNk9cxbbGZBeGL7kBFmkOhYe8WBWHHCIP5kbk/m5u7CfkmWXX
	NX5SQmEeN8mKoossNBP8cLh6oUnTQkoz98ENBPrAMEkItxSpfYWSbR1hnxeRbEpYIs1TOwIgAKS
	U5EZxZ281qGJEXkM4RhVsiSbjqYabaKRQZ9mQvmHaWFThueiLCHzVzRG16CusqUBicLec66wTdt
	pWbSixvsEykQcoTesanRJdlVeqjfLvQTlClHLxW4QHdmKGMGlrE4AJ/d5nC35vhq2Xs2ezsqLh1
	O/lxsoUAM/x4aOwEkmTr31QUzNRhuBq0CfEWPTtoAmz2ZIitDJgybOc/CDbINncxYu1d9rirAvK
	gykSEsSZz+3mzBRj7ifdmTglSGQUbnjtdEtYeFbxsc15d2y9kTAN5LLbO4ZdgNg5oWJ+7YGjpy9
	sKqhHkU6JJW1r0PEIh9d+opqWR//2cX6TYxK8Aw4/kOpwh6kXaW2UKUarOIuvcNo/CZql7gK855
	vQVBcrf3/rWAuL7XUBV3fRiL413pz4r4aNlABXYIaLy2bF+Nr6D6zBMEoEpLxUG0GFs9fwUrkHT
	e7Np3/60vBMDYoh8bnb2zH8U2dULWWmGhf0EBD3ALfwTKKHT5jK8xiBwZUGea2nFbStn+fnCsrX
	qqjdxRHtnGP2NJrfdpoJ9veFkOcl5+9wuXkXi
X-Received: by 2002:a05:6122:6c0d:b0:5f0:2b92:8ae5 with SMTP id 71dfb90a1353d-5f047d7b59fmr2393879e0c.19.1796747397242;
        Tue, 08 Dec 2026 08:29:57 -0800 (PST)
Received: from [127.0.0.1] (251.204.73.34.bc.googleusercontent.com. [34.73.204.251])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f0354d5201sm4495581e0c.16.2026.12.08.08.29.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:29:56 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:29:52 -0800
Message-Id: <DNFHSL8MPW7S.Z3WNT9XSEWZV@gmail.com>
Subject: Re: [REGRESSION] 7.1.y: BPF programs on syscall enter tracepoints
 only run on CPUs with a perf event
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Matthias Bertschy" <matthias.bertschy@gmail.com>, "Thorsten Leemhuis"
 <regressions@leemhuis.info>
Cc: <stable@vger.kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>, "Greg
 Kroah-Hartman" <gregkh@linuxfoundation.org>, "Mykyta Yatsenko"
 <yatsenko@meta.com>, <linux-trace-kernel@vger.kernel.org>,
 <bpf@vger.kernel.org>, <regressions@lists.linux.dev>
In-Reply-To: <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
References: <CAJr6hDSfRsU7vT3qyO-EzWLQAiFTet6VTrAJDY8F2E8Ur4dkww@mail.gmail.com> <684bd175-9a20-4f7e-bc28-dacdc902978d@leemhuis.info> <CAJr6hDSyq1wEnnB4wZDWsXk+Sv4ea52DRo2-EuGx7Ydso6rzrg@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 02:26:12PM +0100, Matthias Bertschy wrote:
> I'll report it to the distribution instead.

Pls point them to this revert:
https://lore.kernel.org/all/20260816133101.83109-1-admin@ptr1337.dev/

Alban tested it on v7.1.13.
