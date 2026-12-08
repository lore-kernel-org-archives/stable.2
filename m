Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796773934;
	b=T4t4UWodV+1ddKArJ77A3MXsdV5uqfz/H7VaSf4kIIFuGsjvQKDl8h4gTS4wQ6knBDur
	 gpWlR4US3BGFZ1pdJqSzJe2k8ScEbc/Yx5v585wxGl1VrVQmahZxNxXW3KSQEb3uLLg4Y
	 hyZexGQcAeLdeSajA4ymaR7BUSc0E1rxtcMF/07raYeT42OQrh7wy5upaqCSzfey9JfdU
	 ZDrtq4i0Ratcknbyac2s2wBk64sTE4Ka4VeCgyXACLKKawtq9JBYppEtI4jiw20N+7dWH
	 +yHNJHVyRo0kuJ3F2aZCSN7hBdbs9n7NWhY2VH0NLSGPJZoKj/ew6rYa/te2YLTwneQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796773934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
	b=M3UyjVK9tkSstNngdrOUfKh3uwMvLalLek9bL8twFKoex4x3eXRPTla3h9yDRMP5nGZS
	 MiyMx0Y+7q2zzYxVCaSEoSP8pby9gvGa1jQ+pnC5L7TOrUiN2lVH5ZOQNKDEJBqpy7vOM
	 zY49P/WsAltbFpOuuUCOo5rqLvHiqbsWcLaEh7s1MHeP7788/ixCXDLWPOVnnALfgbRDz
	 mpLkYfWL/AXRkkXbq25Jn7Rp4aeVGUftA6hFzdwvmufDIR495UzWKSdQW2rXzM7RKh5Nn
	 /wRimtw13bTT7yy45MdpKEdjZgzAbsFJ8XsICP/2h99Txk/93c8zTRATJGB3T+CaUIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C7C606A32D
	for <stable@vger.kernel.org>; Tue,  8 Dec 2026 23:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C7C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fRxm9cvz
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5198302d38so47957566b.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 15:52:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796773932; cv=none;
        d=google.com; s=arc-20260327;
        b=Fy5YoHtC9dXRRLIMdTgV3U2Ns065FcPXCtDPCwTMpaPoDZgz3c8rX/ku9KaMRvROwe
         ft1qVX6r25XX5Pkx5i+oFUlj7amAvW1aGdkZHw8OewaI1KH6cawk3TL6x3XlfBJRREI3
         l0Ws3I8nuDuiGRDHLOsd6vB3DJwA+13HnHV4sGh1bh6BFfV92Lt70LB5vLQcPphAtMeL
         Lu9cHNlTIZW9z5Euk2mFHxv/u1awW6khJH3SxckHIcRzB9a/x0dJfrGeMVGq1HKli0oG
         bhH1lMPEtwBYmr2R6I6jPbGncbSr9SY5C/Me5fQw+7v3k6S1SWlL/ZXjBhWcsacK6u3q
         ethg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        fh=gscZjZvd5cmjUoeRate65gpkZXvq046VS7LNK0SlNgs=;
        b=LNirmsbW+ZqHU1mk/a5GgECT+psyo5yDUD3QLBJB9gtSX9P0y4bzE7yXIlM9TMYKQX
         JDD5T6xltzxwMugW9gPI7udraVM+Cy1UqwUD5ti2NEwGBHquT+MGKt0nqN7EVux5ko15
         I9wDa1e5H1RP+75ifdNcblpWR8i3Z0Ksy0uGQHxoLNGe3Nv9oxo6KTZMepzd8LVrE+dw
         34ivpio7Hr6KOuz67s+UJp0fxutaUYg5E9Yd+Md74PlSh8QgLPC3BX9Pf6HNyZAD0eFC
         GCPOUmFAeG+2SYfQpXokoCi4R/BZDO1WENb58GYvbRe/XBAe2CvtrcGbkn1VhWNp/b4n
         IzBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796773932; x=1797378732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=fRxm9cvzqkU+s5b5PK7EFvCTuwfoutkWNTWk2xxn2qZO1NwaaHvoEOq3p3MrxwS3Wy
         QXjPaxx8McapGoDf1uYRar+KTtrDoV38Rz5jwxpdhLgrfciS1eYagqHeWd0J5+gYlhNG
         EE2nU8zmwPMgAqO6xSdrFbxvF5DTy5ojVKQ00Cw5Ms+N7H+lCAqdPGhqt8JGPLKe/S63
         Ux3QnOBEvMJFtELl0QGL+caeD4QeFAbfhsmoJ54UdQQbEQBlnBriU47RI5YCITDn+Iju
         N4yFMnqGnxzmRRuKvCvQNOrVGHEKaCNJMCN38TeexEwOFAM5dl5rStowzUm3QrIqIJba
         K/nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796773932; x=1797378732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=nIVQ5ZdASxCjm+ydeCPMeY6h1A8ieWjwGUP8+Bip03E=;
        b=1l/IWy+Mx81a3XOEmA5wxuXNfC1/ByVbEUVARmlu0uPvlViMsjSwBasWXQF2f/QHfj
         c3qTMzBgNADGMqSHz7AOypZtv12MvdrcNmZEn0WdCy9Ib+ZTGdrUe7OM3M5pADVy9FZ5
         0HW/edxABG29krvvqewF9hMRe0s05YD8tWho6Sp7TjJU7JQewexneTUg43ey1ZRPXEua
         6gDz7RWihTqFbsT+bksrYDekjf33EdtmWPrpgj/hX3rWM0uhfyR74QMRhbOR5qjJRrk5
         t06MnyP5+jGCUO4xK/3ClE0C6j8H+FL6z2t1R3iInIeXyavhKAkr92XKQPPOf91wI+x8
         mr4A==
X-Forwarded-Encrypted: i=1; AL+hErG5htU7tVBBMNqZaQw5AxnTVAWU/irlTkTtBrl6nwJCtAEwXdAwwZ6P+NZYzBTfgLzkaojlMc4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/138vIkUIes0xe/lPFaC1zjB8lVVQHGK9lROZ71Kv/uT3oBdOt
	A9/5FR/jrRVfsHtqFTpRhFxjqBGUd3c+RySp3p4pgXfD7GrorH5QsTBlhNwMMYakmOAgj4ZVjiH
	VqWVEF887alfroQ0uf7O8xqLxAJcWvVVXDCuF1un89A==
X-Gm-Gg: AZFdTZcB1+BUAqHi3XOjo/Q0Ww6BR+sLGCqERV3mqDLyYktsUkZvuiQuXsW0Ke792RN
	ODnSgpC7nCmEirMPYKdEaO8dR9tY/1EhdrR3zRAiQXW8yMqSNz0cNFP5eXNg8vk9mIAtKAjng0a
	jDouofMl0ts96YdJlZ3Xmmj5U0qT66IjiZWZQGiD/e/joJnX2AEb4PjcuewIjcXwc4WJxOD6VRD
	i1vgNpNsWd04XlyanK5W7gICVvQHZ2IVp6NdPjnnjrS0qUlP4Z9nzRZqriM+JHE9dRHGwiyFSxp
	Rmjh1/aYyi8c9D9nOGpXP0DkZk58A4tVeWKOWV1Rtly/2ZH3/Z/7y1nmXBx5JEDpICPpWXS1FJp
	cbjZWqyBJ2dyBdXnqydoMTOM7zkCHAVpmdgeLOE1jWv+1Dr6uJF0Y/Pno9Z/QUQABGQEbUJGAYg
	idAsjPIw+ZxGm+J6KIa4t8S/eo+l0=
X-Received: by 2002:a17:906:c34c:b0:c55:8b99:e60b with SMTP id
 a640c23a62f3a-c559666f861mr47224766b.48.1796773932402; Tue, 08 Dec 2026
 15:52:12 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com> <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
In-Reply-To: <20261207-b4-libceph-revoke-fixes-v1-1-9afe8acaf610@uk.ibm.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:52:00 +0100
X-Gm-Features: Aa3M54rjZBHnUXKA7diyeeSA7Pml2BOzNIjEFA0ZaiGv16Rr7wZR0sgQIpgOBDU
Message-ID: <CAOJNxR+ATqaBv_A8uL6LR0KwPfDFPrNHs6=wTnRboQYEkDoFCQ@mail.gmail.com>
Subject: Re: [PATCH 1/8] libceph: free the encrypted tail of a message revoked
 on msgr2 secure
To: aainscow@uk.ibm.com
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, 
	Milind Changire <mchangir@redhat.com>, Chris J Arges <carges@cloudflare.com>, 
	Andrew DeMaria <ademaria@cloudflare.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> In secure mode the tail of a message is read into a page vector of its
> own and decrypted from there; decrypt_tail() frees the vector.  A
> message revoked while its tail is read has the rest skipped instead, and
> the vector stays: the next message with a tail warns that one is still
> set and leaks it.
>
> Free it when a message is revoked.

Reproduced with the kill trigger from the cover letter on ms_mode=secure
(setup in my reply to the cover letter): the base logged the WARNING in
prepare_read_tail_secure() (the in_enc_pages check) 5 times.  With the
series: none in 14727 and 11371 reads, and none in 4932 reads with slow
replies.

Tested-by: Xiubo Li <xiubo.li@clyso.com>
Reviewed-by: Xiubo Li <xiubo.li@clyso.com>

Thanks,
- Xiubo
