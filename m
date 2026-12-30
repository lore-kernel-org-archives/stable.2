Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625255;
	b=fr1E7Ew0citANfinbj2Vq4N5CjwdN+wEbt7uZH9u0GshmhvTmt/hiJnnCDTQkV75hG91
	 hhcf/8LFlMeatadisGCNxHGS9VwGnD4UCrfkW6mhtQ+fIdP2VgKWWVUStIFfDfRU64Ld+
	 iKxZjQR8YOeOhsOmDCik4c1Fjlu7/1sjhKI6qIb7eGsyOw2nDfXTr08ywE1E3Ta5HUouw
	 6pR0Vu3W21WeoyLnLCu1cZNtDsFWLDw62XNJiuET9YVndJAoJMbiyOYta1XoJFew0xXv0
	 6dzNTVrMWi1L/P0uj8DjU5UbXTiZSCrBzP9qBucQgiQM98R4brb1H3ZR3xXXOxpToLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625255;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=u4T1s1ctWdbz7vSX12D1cFjQEW0y6Ch7blwDjY0dTng=;
	b=xx2WdbpVwgmKdWySG80+5S3Q3P7/r2mteFHLHNBv2LnAu+vyr2IPtF4ccKg1YLhZsLcV
	 SoVU4n2AtSGBWHyJpZ+WRQciG/KMb8WBE8iRJTvx3S7t0dmKfkYtqCRvb04q4rYIovDb5
	 3WEcRE3XKNkZW64qoO+ygk7ZvrpOYRueq3Sm9Ic6gJp1lwXvxw2EPI4zJ9O5V2J1qHQXT
	 Vocalzx04+3x2H9KA88gs4ZsyS9CaBrfn6xfg9xi+KpGdqG98IfppJmy3vuQD7GmSizdZ
	 n0WRxXubSQAtI6wJAR8rY5B75+jifBqdhDlghIHfLB+Oda0oJWl/ZR1J5xYSr07CBJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFyOf1dG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2C7606A682
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:07:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZFyOf1dG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C05A31F000DB
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:07:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625254;
	bh=u4T1s1ctWdbz7vSX12D1cFjQEW0y6Ch7blwDjY0dTng=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZFyOf1dGmDz9+7oDkrNZJJs22ZvZqweS9FIzn3JgF8WW5VoK70IEClld95a9lQ9fs
	 utKrqEqtZkKAgc6i8my5NGTnpWL6+7asU5A3dhmebdVa5NnNYuw0PiVBkKGkzcJWBk
	 TbmcXd0Xis6ZF3QFXsgJk7LzPiI1mQPXTDsge3AxSfGHyjKy/SDUoZ6TJ/rivsgB9/
	 8sAlqkNKIkFFnKrPWkiaAoHooZ2wy9avfnVS0AyPlcuXr+R9iapcULH4nN9Tf7ODzY
	 STw6MijfO/F2DM9QAsKAtp0/yN7x1imzI06qwfXChxVzmlKDqYRp9yqY7M1ZQWMuEz
	 YoO5mpFzf3z5A==
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6da6da36764so4549925a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:07:34 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEaVYNxqv16JxkqLb55h7A4o3yzt+4jOmjn+lU1bUu7cFFz9ih+d1n8YmSZylpe88WfWCsjvDM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEDMQrMF/LdE6iGCqGd1fNha8dkFwa+iq2LyfiouUpP/yPUbXwz
	M8YjBx1i1XTYQ/+XYzQnx6+a29HWS5W2Fc2A2X64PDdBKoUVTkz/+UTDjM2laZ0S2YsZk1fg9WW
	tlsvujOAbNt3Im6HjuIUlRCpwzPuSfKM=
X-Received: by 2002:a05:6402:4447:b0:6ba:90b8:6584 with SMTP id
 4fb4d7f45d1cf-6d2fff90744mr12180448a12.27.1798625253432; Wed, 30 Dec 2026
 02:07:33 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261229075931.2862473-1-wahidzk0091@gmail.com>
In-Reply-To: <20261229075931.2862473-1-wahidzk0091@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 19:07:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_Voor0njOn8U4uj5ufAbqGrfEcGnxenS8JmgQWubEd9w@mail.gmail.com>
X-Gm-Features: Aa3M54p6_3EwnTng0aUZ2ZtJ0V39nWar4T7jdReGFxqrn4IkSyRO_NM5_7I1YNo
Message-ID: <CAKYAXd_Voor0njOn8U4uj5ufAbqGrfEcGnxenS8JmgQWubEd9w@mail.gmail.com>
Subject: Re: [PATCH v2] ntfs: don't reuse an attribute instance number that is
 still in use
To: Wahid Khan <wahidzk0091@gmail.com>
Cc: hyc.lee@gmail.com, liubaolin12138@163.com, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 4:59=E2=80=AFPM Wahid Khan <wahidzk0091@gmail.com> =
wrote:
>
> The instance number of a new attribute comes from the 16-bit
> next_attr_instance counter of the mft record, which wraps to zero after
> 65536 attributes have been added to that record. The new attribute can
> then get the number of one that is still there, $STANDARD_INFORMATION for
> instance.
>
> ntfs_external_attr_find() matches an attribute list entry to a record by
> instance number, then fails with -EIO when the type or name differs:
>
>   ntfs_external_attr_find(): Base inode 0x1b contains corrupt attribute,
>   mft 0x1b, type 0x30. Unmount and run chkdsk.
>
> The damage is on disk. After unmount and mount, writing to the file and
> linking it still fail.
>
> One unprivileged task hits this by calling link() and unlink() on a file
> with a few link names, after 150000 to 200000 calls, which takes seconds.
> The counter is stored on disk, so it also adds up over the life of the
> file.
>
> Skip the numbers that are in use in the record. The walk stops at a
> record length that does not fit, as the records after the new one have
> not been checked. Under KASAN, the same calls then run past the point of
> failure without errors.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
Applied it to #ntfs-next.
Thanks!
