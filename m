Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798459637;
	b=hEd43C8gYlBV2b+8SqbODp/t9loP41+Y4cDmr/gOvksWBwSe0IsvtUYMibSmYTDFsqN4
	 NbfrSySluIeCDoLQ+3r7N5hRf8hRsdzJ5HV6hZSsXxXHRM5N+iuIJwu7azpRPMGwkP7y6
	 uonoM3dgu34sYS0CMUr3Mz5eapP5zXb4yCVuezVkShq76r9+qECzkTznIidBc4z/M1bny
	 HByNSYmLi1TZ1OQ6NC7hZrU24g1ccLpAtf6txLn7/HMvcy3xuYEHCi9hGP+c0aaVddw33
	 oVzHmpCVW+uZyt+peDnXnaHyFPZoDCT4+ceWyxVjXlvbw56vITS23htw99wxtV7oKKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798459637;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nqNB0fAN51DjA2mePMQAmoGE/gB1QAac3G4l5z9nCI0=;
	b=tRGYqEZiDABiOywKGYuTtWLy/kCzO+sEQaYSYLVEoUE/m4jwFyZAAMD5kYSWcPQFqhbF
	 S1XQsXkLQr4DiOyvA148ibp28SFqSKNqqnN8Af90kydiFXCmu3B3qFf+ZcpC1FLlbzsWV
	 2AORORHOCFVprmO+kLs9MfyfOZgAZDn3jujA69O8skflZPefRWRhKH9NJohTNPjbpImlc
	 yl814Hkm26+tVuW6st2jhd7PAnv8rFIYJywU9/9vOvaEOkHNxJNKcBnpKs6gjdhdgxIDq
	 AsAPrEGVS3OfTOxBLTT8AQzNO05nzdL6fV8trDmHuv6ZgHLQjdAWwsPiy3GztfQSuqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAHOof2S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2BA5606A683
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAHOof2S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38CD41F000D9
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 12:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798459637;
	bh=nqNB0fAN51DjA2mePMQAmoGE/gB1QAac3G4l5z9nCI0=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PAHOof2SZ13IBLbjLRsg02U8DvXfB9cXpQeRtGgiTGaNYLp0wzB0dWSL+eGqTbZfP
	 9susqB+r2DpTFtOQWtoVDLXTnWg0WhvHiZh8NmeFHqhwcBtm5Q/dygeX9Bk38TabtW
	 H5IMFAJdmsFvNDZzMFGOIYrSJqrlUbA0gbk6To6xUhonth6Skjbo/BWslKNjxnc0M3
	 RiibuV8wJ1xFSLX2B8zbroq9Vh0YBPaz+tiu/h+WpBWqYV9+iBqUEVzR+uXHWeFF1n
	 N/IrUPUd+EIddk2IPy8Cl9vyji/Pvs8FyKXe6VytzY7xas8Lb7yFrEzkMqAiwxz0Gj
	 Lj8Fzo6JmTzng==
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so6864117a12.0
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 04:07:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE73TZM5SBpRdBwBenrjDkqOTQ9Jyw2s7/2kxEb3pLlfCj3WFt9CDUC583LSPRVgGexEBIAdDk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV2cPZuK9FPtIZuDmWd72r2tQ7+/WgO9FivHxpyUPOVyQb7wou
	uoN5u7PDHbCEBTlbJqMllNuiDwffaA6AtV/upZA5rvGRQkYznIss6ZlrE4DF7ANUd/SZKXIQgzb
	lG9Lph31+Fb6ND7/HdvPC88KKmepk2hI=
X-Received: by 2002:a05:6402:1cc8:b0:6c4:99ba:e8d4 with SMTP id
 4fb4d7f45d1cf-6d2fff90883mr9617235a12.25.1798459635910; Mon, 28 Dec 2026
 04:07:15 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261227110742.78810-1-mike.michalo@gmail.com> <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
In-Reply-To: <75D781B0-6A52-44DC-BC02-7988748F6725@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 28 Dec 2026 21:07:02 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
X-Gm-Features: Aa3M54oEzaT5ERCKb0_C89M-huJMHKqc1UaIQ9MuYomxAIQnYOxF7d-AV7y5W4g
Message-ID: <CAKYAXd-ob07WWcLzBasP2NiCRMQ5Aq4BGiA_oXRkqGjrfuqsSw@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] ksmbd: do not turn the ACL mask into group permissions
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: senozhatsky@chromium.org, tom@talpey.com, chenxiaosong@chenxiaosong.com, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 8:33=E2=80=AFPM Michail Andreas Michalopoulos
<mike.michalo@gmail.com> wrote:
>
> Hi Namjae!
Hi Michail.

>
> Sashiko has a point on 1/2 that my commit message does not cover. It says
> which checks of vfs_remove_acl() are skipped for SELinux and Smack, but
> not for EVM and IMA.
>
> For EVM there is one difference. If a file has an immutable EVM signature=
,
> vfs_remove_acl() refuses to remove its ACL. With this patch, the ACL can
> be removed if the owner, group and mode stay the same. If any of them
> changes, notify_change() still refuses it.
>
> I think this is minor. The old code already set the new ACL with
> set_posix_acl(), without these hooks, and nfsd does the same. The EVM
> checksum does not go stale either, as it does not cover POSIX ACLs.
>
> This is from reading the code, I have not tested it with EVM.
>
> On 2/2, Sashiko is right that there is a small race. For a SID with only
> deny ACEs, the current mode is read before set_info_sec() takes the inode
> lock, so a chmod at the same time can be lost. I can fix that in a v6, or
> in a patch on top.
>
> For EVM, I would leave the code as it is and only mention it in the commi=
t
> message if there is a v6. Please tell me which you prefer.
Given the regressions Ian reported in both patches, I would prefer to
wait for v6. I'm particularly concerned about the temporary permission
changes during ACL replacement, the EVM HMAC mismatch, and the
handling of deny-only ACEs and default ACLs. Could you reconsider the
ACL update sequence and the DACL mapping rules based on Ian's
feedback?
Since both patches are intended for stable kernels, please try to keep
the fixes focused on the original problems and split out additional
changes to the ACL mapping logic where possible.

Thanks!
