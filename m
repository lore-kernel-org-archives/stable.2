Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796816979;
	b=k6orlVRDkHTLixmqw6eqsXlQkBiGROSJ3h0PW80oqQm6bBgDCGa14Vikd71FUgox8WI3
	 kYkkilXb8Ayx4YNFT62JrlxxuiTs3AVn4n5lBnDR6UvUBbps49OAyylo/BC5R79g3UUpf
	 vnKGCXrmyY+RQZFxcj1jOQl/cCO/l1jWh2cc9Zlg0EqZuT1UXQPdqQKnjThlTkEKue2o6
	 bWEA5pyL5tZiU91LhQtxzZC3k3VgUZ0Kdr+6l+/MalpN1q4xlmR3Jvxk8gGmW7d9P4oNZ
	 ca4UQlD6HOMbde61g6NqJUY0EMcCLa/DpySWlcig/emhkqiEdKgyAaQR2g8fJgXp65A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816979;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xhFIx6Zqeb8WmSRNHQVThR6iuP49WiRxhsmilxBngP4=;
	b=K0CDASXZNjM+YTD3/rp3F2UYcenWjHNGUO1HMQ9ATfwC3Rn8eFzHHBZUGFsgeEQOKIAd
	 nITpSvwxK0XeM0si9uHX5Fovgfehew4w39IPpgwNVx23WpegQQcKQQOD48tGEOgDnXvlr
	 JrH2LA4HAvUH5q+3McTNp/VSbhSjc1QKWIHhTEFFDgLmRVXL6zj8ZI8uj6ySq0/MySTtu
	 DObu91WzkuDYI1w78bOjgwSLp2ZLqLAVRHFD7iH30zenq+6RlKjb6gN0zY2bM2+Y5uKCI
	 aU4g7W3LFAKDwPOOua7FcMLNyHI00n0YgT5YLCZx0bjIvNi7NEecTtTB+nu4aD4IKmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0J2cCtB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26F7C606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b0J2cCtB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F321D1F00A10
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 11:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816979;
	bh=xhFIx6Zqeb8WmSRNHQVThR6iuP49WiRxhsmilxBngP4=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=b0J2cCtBzi9NXbAB+SPN72EAkO5bRQfrsj4TlbV//onqteDl5UqwLBlqb7WCRuTrX
	 7LCXy403DsVTiC9WPgJUwxTjjW9KKxXOMKNCdklamB+iwm6B7nTtlfD4CPJOosUJXF
	 DKsFV40nzlKvOYPIfe9SAbg2A/ENHKxv7lTcDV5GAa4mmUxl0eFunne75gDWGCDjjy
	 6nUHgoIgdb3GGkgRhbCbE+0uIYnZ8hBbl3eqTiDy3hVab4zcKRLRWy2Ww6X92VxHcN
	 H7J4eWL+FA9Cfe3RoJJg3Fxm6gNzxiG7Hv2hKyOc/HlT/VP+gTtTcaTjhbgTCywEra
	 SdoEfFYQpIHPQ==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c516a192844so106497866b.1
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 03:49:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE61fdMS64+MW8BDcfjQSHwysL5qDaDbIoxi3BRFRGbTzk+A7RhxLQ23mWCckcrMaNZZXWe4mQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/+zZLMgutJ2a4u9BkMMQiLsSodT/Hfv8DAGc9JRZEP+tpTze1g
	h0pvBHwtBWrV3/jvdKiHBC+W7jeV5S+5qUa2jVDt9sK8suQtFmKn7gkKuQd5oPDaEb6fiip4BoI
	Q9J/DOU8gB4j20oXOqp6N0bBxKq/t4Bw=
X-Received: by 2002:a17:907:c23:b0:c55:9bbe:99d8 with SMTP id
 a640c23a62f3a-c559bbe9b4fmr121906766b.37.1796816977582; Wed, 09 Dec 2026
 03:49:37 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
In-Reply-To: <20261208-ntfs-shrink-size-order-v2-1-ab7afffc5b10@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 20:49:23 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8Xin==1XqB+b5mEbbns3ksZN3WEdo5jE6h4_mQjXq1Kw@mail.gmail.com>
X-Gm-Features: Aa3M54o4zcgKJaqIUyZnE_8ToRl61eXscqaQFVc4iS5VGbQpBJPmmdhL8jR_3-E
Message-ID: <CAKYAXd8Xin==1XqB+b5mEbbns3ksZN3WEdo5jE6h4_mQjXq1Kw@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: write new sizes before freeing clusters when shrinking
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 8:55=E2=80=AFPM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> ntfs_non_resident_attr_shrink() first frees the clusters past the new
> size and writes the smaller allocated size to the attribute record.
> After that, it allocates a new search context and looks up the attribute
> record to write the data and initialized sizes. If that allocation or
> lookup fails, the record is left with the old data size larger than the
> new allocated size. After a remount, the inode is rejected as corrupt
> with -EIO, and ntfsck reports the corruption. A truncate reaches this
> path through ntfs_setattr_size(), and a failed buffered write through
> ntfs_write_rollback().
>
> Write the new data and initialized sizes to the attribute record before
> freeing the clusters, and only lower them. The rollback of a failed write
> can pass a size larger than the data size to keep the clusters allocated
> before the write, so these sizes must not be raised. If freeing the
> clusters fails afterwards, the attribute is left with more clusters than
> its data size needs, which is valid.
>
> Truncate the page cache past the new size after updating the sizes in
> the attribute record and before freeing the clusters. Because a shrink
> can now fail after the data size is updated, make ntfs_setattr_size()
> and ntfs_attr_truncate_i_locked() set the inode size on error to the
> data size in the record, as ntfs_write_rollback() already does. If
> looking up the attribute again before making it resident fails, log the
> error and leave the attribute non-resident.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!
