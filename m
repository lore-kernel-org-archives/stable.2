Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798695183;
	b=okTwofXJP8kgw2106N+3dRmFJWqn1XwGjRyqLTyNZUtEEqgp2G0ME2fIIMUf68+sDHgk
	 ojwLlofjPYOAyOcIIxDueQKMhDQnx02EVettdp3FyMpdGG7qokxc0jTZkUMGOoY4RHXWw
	 I31bDCOsOzQzz/QId00r0TMuNKq4yccjtePFP+9zV2hE+z6rcYUuRIHDixwqZwXyqO9pu
	 Bt7w8Wuc7om1XRGP5tfjd7cmt8GW7TqijSNlpVr946BP/hOFLgfIOC5kfOMOC0w+DyqXB
	 fPuBitzk+u2gveL1wg0WHUNel4iSJbj9juG3WDFr49hJ63UPD6XSuBiM6eprDiBw2YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798695183;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wku8zg4EKbq3/Cooj6irYzDk/ikLt/dG4vBQMf2qyAg=;
	b=fXFGSFski8nslvTTfS6eHHJrnpyYhAsalkmevDyeRfDOXOEdApNBO2cbBvXhZHRmHgiB
	 okalC7SROIKgxccap8P/z57jbfq3wWZVHWCjGtgiY34Z28KQo7ZZBFF5o1zOmOb6jvxUM
	 Onf7LOp+EdPuMc7iMsUrcabGjL/OdCJoX+AhpFnjwYEMRtqetV7WDB58e0KvzfSMMuL78
	 4lEYvf/NCxH/QGLFrFN2jzlDQKHeR5NDgwHohEP7VgqrHoeE8UPuHIuAUhRZzewhMBHh0
	 QJxuobXv5pF6NlGAuRwkUSmYT4zeOgREezGb//PMwdSILooZMd/ErElh3Ufq5KIl2Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMr6ohVV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79F4606A683
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:33:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jMr6ohVV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5ED8C1F000E7
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 05:33:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798695183;
	bh=wku8zg4EKbq3/Cooj6irYzDk/ikLt/dG4vBQMf2qyAg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=jMr6ohVVQfnt3GYcH2MEh/TXO3RIokg8I30TKMsj4Mrof/EHgoAHRFaYRCQa3ioJ1
	 m4NHV/xMs9RmgR+4k6zmVA5de1HYE0KpJ4V5WqYFud/RojL/6R/GdcmwcRs//m7t7f
	 TMACOHY1DkFgxgiphuW76v/Zwf0JyKC6UIT+AoDOYwLfvCO+y6aBInjqC2JuucO/HS
	 YGMzL5wHLPCf2uIEFXtGn5/p+1GXdEWqe5qNEwrx1OYidslKOmx5o9TnjTSoaiGOYG
	 4ldo1NcC8FTT0PSNOKZcMF8qFcwKgLz6LXdZynIyKQ3ibGyvqhJwQaTtLmyJGqJU/V
	 UbGJRdN6NWNZA==
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6d02bc3dc44so946070a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 21:33:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG2bBx2fJUI4Sqr/qYE2hYqgkAnnx2v3BTcHXpiraj8pMl1pu7L3KZs4cHLQjKfQoAq+AlEcis=@vger.kernel.org
X-Gm-Message-State: AB4q+uF6JxOAxWX73y7Dk9Mh64l0XHT31oLZh1RQcJpJyObVmFPvNXvR
	hmtoCFfvxNHMh8/65q5OO2pWJ57GHXazVuhbcHjUFvcKwQ+QmWCd2Fi1DThFDuFChm4AI9yeqMA
	diT9HA/2iin63SNFIVwuaUlr/75P6wCg=
X-Received: by 2002:a05:6402:42cc:b0:6dc:894c:396a with SMTP id
 4fb4d7f45d1cf-6dc895b7ea8mr5770111a12.0.1798695182075; Wed, 30 Dec 2026
 21:33:02 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231035117.1354425-1-icb@fastmail.org>
In-Reply-To: <20261231035117.1354425-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 14:32:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_-7rae04Jg+OiO5tzND=3YvC7oRZS0VeRne3NZZORMjw@mail.gmail.com>
X-Gm-Features: Aa3M54oURMmRzkSs0MPq0OJ11kFscRYy1eLMbxgoUoMk0FWHQv_PREexFlt5G04
Message-ID: <CAKYAXd_-7rae04Jg+OiO5tzND=3YvC7oRZS0VeRne3NZZORMjw@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: honour write-through for a named stream
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 12:51=E2=80=AFPM Ian Bridges <icb@fastmail.org> wro=
te:
>
> A write to a named stream ignores SMB2_WRITEFLAG_WRITE_THROUGH. The data
> can be lost in a crash after the client was told that it is on the disk.
>
> A stream is stored in an xattr, so its data is part of the metadata of th=
e
> file. Sync that, but with an empty range for the data of the file, which
> the client did not write. Otherwise, an error in writing that data back c=
an
> keep the stream from being synced. Some file systems, like btrfs, ignore
> the range and write all data back. Some, like ext4, still return an earli=
er
> error of that data, but only after they have synced the stream.
>
> If the sync fails, so does the write, but the new data stays in the strea=
m.
> The sync always fails for a stream of a directory if the file system has =
no
> fsync for directories, like orangefs.
>
> A write of no data does not change the stream, so do not sync after it.
>
> This only handles the flag of the write. FILE_WRITE_THROUGH in the open i=
s
> still ignored, for files and for streams.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org # 5.15.x: fc10b6918ee9: ksmbd: do not open a d=
irectory with O_PATH if the client can write
> Cc: stable@vger.kernel.org # 5.15.x
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
