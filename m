Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675878;
	b=AFNkNOxMSyarY4DKZRp2hERZCTNfeA0vzFLTYbfuRYZsfwYWDbfd7esq7QTJrErqGkl2
	 /VyesUSIH99Ajpmx6fABtZkFcY4gQV3oeten8AFqXWDtmGCskzWCPVEkTYz0e6Z6/zVGb
	 3qEYCgqDKsnAueIwVwyIIFQ5BXcpFHEMSePGbEgEoG8UiD8TeEmXOiJUrhxvQ6gsdF2vD
	 xtCRVmT5uXmzzh2cAk4puq4oI4hMqI/Q4CNsf7gQbo8qsHFN/3WCsV5Zar9uuHFz6DsNa
	 l3kFuWfsV0sWhz3pQluGXN9Dy4Hr9Tr5psfNvXqqrJzFauM/8+M7jPy7xcM5bybgaIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
	b=jYTBYRt4dBIz/sPXb/u4OmgEB5UABkP2MoUjPRcwb2BZI9RR4xZv1Rwwu5Hu1B5xt+kK
	 Q9cFm6nSgL9B3Yy6HcDgwmh7aW439jHjOjLuTrtRGJ6Hx4wE+bNV+mj3Hw8xTnt4Ngh23
	 2sg+tPB5nEA65Yo3On/QQbuon3XfMkXxlTf0wfvrPmvpeO2x8TmiGZrLqrbyNa3E91OXZ
	 PIjrQLr/bpvb4I2NN1Ijfkd878D0R/qzzoAWLUkLM05AkZYMUraKPneP9Q38F2YEGnVCo
	 fHnr52r1r69yFLhcH1I7lXZTl+9oMvgH+h9VbSBRq6GHMajEIYgYM0B6udYcC9jTt5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C009606A32F
	for <stable@vger.kernel.org>; Sat, 19 Dec 2026 10:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C009606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681df432936so48997d50.1
        for <stable@vger.kernel.org>; Sat, 19 Dec 2026 02:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675877; cv=none;
        d=google.com; s=arc-20260327;
        b=MCDjbskzjdO05jO5Wuy+6gXIgN0e4km3Y50Gs6VJpBTFqvtIQD7d8pzX6CPTa4XbFY
         8emgLcKZc6JqKudDZuMnzHVDN2Bppx6CEQ2eCsNPkP+cEciD8nDPoMRNYid7X0ZGbu+e
         3YAFeSRXa9jFMxh0HaqQ04HeFIKTm3dwGgNghvlxXurba3MWbgCFWdnkzmnsQ4P0SoyU
         J6vqJ3bAQyDFdSRFZzED1OXizzw3ampjWyD3wMBqsxnfW8KMlOuwBuh0B7K6wa72rler
         c7T2s0fwpB8rh+65gB2XF9BUzwfpXE9f5Nm6v6l/Xl2sG8D/U62SIgCAdEcLAmFQnBom
         hi6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        fh=1Ae4ze4qHRP07d/7QkEA8kvKYHjEq4OXOrvQBvt+rjs=;
        b=itG6H4lz2OZ+OL9pAg6F5bgf0F24OqNmPBLoCZqnb+0Zcjny80IJgUFU/S3CTomv03
         v0kXX14UiRphM6NJBk14dxjiRVRImbbzp5UmoYBFdUQ9RFWov7dawV0D4ceeB1naAwsX
         /3fTC26EzciXBmrt3LKvt5/EUJAcisagif+bDguQhpbv3vJOOchx7F9+gkyZKjw3eclt
         fNH6p2jJt2cNA1tkCpE1cUQSgs1uTIW1T07oFbkJ9NPZNk3F+xKzKIo15w99ho/b1pll
         p8n9YUxiE+rs81XvHyq8sCuZlRBDqXILnHHHosvMKU9+KJgTYJKnktMD9twefiMbVRi6
         4KFA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675877; x=1798280677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=efLNfrvLhTt7/2GAWMEwLVOVeq7FbSsw5zGDSHXQv9C2l6j4rYupiaowV733fn/a9z
         OXrtdnbugJAtXJelmlspQbLA3AvXtBtR/FQF1pjiTAATLicYl+KGJPIRTMg1IeaVIB5A
         V+h5cHt2ai+JZxMr6FkhQCzEvPH8qtEE3fVWbX0ca4LKPTQjn+7DMTMyH/UBjjf0h7Ol
         Z5nmaA4YZsJUcRh2/vSgwDEiN029kTSxw99s7NPjEYID6UXupArlXX4dQNnMH78J8Wpj
         DCvTFrbRvY8v4v7t7cVez/5nqAe+UfK9OUnaE7dnOz9RBA+y804RgTMgIxIRcLisgj0S
         FnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675877; x=1798280677;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=AAwwyxyYtnJbksfTN3v312qCyCPiyjtW1g5GUg7bg9JCu18fxS+JOH25T9BNdkRERi
         s4/yojvOLjmO5zXBH7q3sY23sm9Ij/sZZnPL8SolpT1awA3HzqgHUjlG21WhPa7C0xgB
         XwtSr0zLmU7RFCDkKfu0IZapdJGrAuksI3klVRZUULlLKco1iEdfLXAO6QbflVJnFf+A
         My/kf85v5LwWzETdEkxUr5FVzeffCmGa2Dy/cAyllHgvT8UIhQH8wRkIDmgrOcpO7BqP
         is+E8k9l7Ke5a/ZL7pt9401Q0icUiWcVKXfnTcHuW4ywSEbtlv9uti1Fur2FBBk6fpII
         VFLA==
X-Forwarded-Encrypted: i=1; AL+hErHr2APnhuAp5uVnvvZsoER7lFb1BnixXBSfeBc5FZC81CEt3orSp9BmEZyoVItXOxUYqkMQG1U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHeKmppOdNaMdVPVlYahXroao7mio+6MHXV+IrtKeXV4vJYx/cK
	Yzgwm7+xNYdfMuWTCbXZSfZe7U2NpjU+RPc2nuV2N1QLE+tiwfBIEX6WsFBJ+7u17Xgtxcv/wFg
	P1roMrn9YNrSGgT7VJSgfykav1G2byHk=
X-Gm-Gg: AZFdTZcu0Agqx1ZKifGNYJ/VKyyLdTHflUPZsSTpTuRAUl6tkmT6etvclECvzdtzwms
	CwRyljnVz0+ZrN69kyUOpW7gXmE01l6F8NkIpv0zFp/ZgmbMwrVSfpdeyVfqd1U8SRTreOyjYA3
	hltZQfyZSR2WBqXpfUcetcacw/p3ltH11fo6uIoGxp1nO41WHCcCndva/SufWdGtnpxelxM7jU+
	MXmBr/+PGAmM3S4kFnnFNm7JbtfM0rpIhZqrNTOAWL14AZEM9BKF/35ElWEhBRVcPi9z9TOKjUp
	bpnrZI94CbJh/0TTxYzHcsh/A1+5imL8mNPoDLy1cjmOFqiBGWFGnaK9MC/P3GejhYtPeewq3Vv
	qixGU3xFZK05Ua2Nay+Zh06WiSU1cxVZBcIZQqrNHciEd+HbqrnW44fizE4c=
X-Received: by 2002:a05:690c:6893:b0:8b8:dda7:98e4 with SMTP id
 00721157ae682-8b8e4e91dd2mr4125707b3.64.1797675877304; Sat, 19 Dec 2026
 02:24:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
In-Reply-To: <20261219061005.GC989762@ZenIV>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 18:24:23 +0800
X-Gm-Features: Aa3M54pf4ofRvKRW75XZRsXjv2O8DEI6Am67js3Cb65fXoz39zJ1XvLupOS05ak
Message-ID: <CAAwbnpefqAf0irumN9VbZEitGeNv4-p+1x3i9pg-XbTdhLKTqw@mail.gmail.com>
Subject: Re: [PATCH] fs: defer filesystem inode freeing after initialization failure
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:10=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
> Nice catch - normal use of RCU-delayed freeing is for access from VFS dat=
a
> structures, but filesystem might, indeed, use it for its private stuff as=
 well.
>
> Said that, I'm not sure that making that thing conditional is worth the
> trouble - we are, by definition on a slow path; securite_inode_alloc()
> has just failed on us, so avoiding call_rcu() in that case is of dubious
> use.   And I'd rather avoid breeding slightly differing variants of the
> same logics, especially with ->free_inode checks in the mix.  With uncond=
itional
> call_rcu() it becomes identical to the tail of destroy_inode(); I'm not s=
aying
> that we should factor those into a common helper, but...

Thanks for the review.

Agreed. Unconditionally using call_rcu() is simpler and keeps the
error path consistent with destroy_inode(). I'll update the patch
accordingly.

Thanks,
Haocheng
