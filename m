Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625014;
	b=MdYdKyQ8XZ2Ptjb4S+jz9AbeWqkx4LWgrbwOxLm/1W31aNQVmrhhqPNG1tUM39BZb0bn
	 1To6CjNerpCpCNPG2o/EDG+QMiZu01wgNB6Ozs8w7iWT/OcU+TpgDif7yi63wi7zflsag
	 u3hP6/l0TPxYk79yr3HbNFXB+6IgqOdGGXnhwmp2kjp7/u2Whsr6xHjG6belpKwW91pM0
	 aGoBWbBB7pxRXZ2f3AFoSsLuMDnPwC1PwMMEfpePnKBuDI9hIuXVL7KfKTX5TlARjc9Wc
	 cH9y9rOoEJowX2v9u+ymlJ5tB8+1VJ0yb2DkU+W/SzqG/v5UBLVavtRfaOOfE1dy+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625014;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sdqlHA2B4y3+suZ6YCDxgg4iD7G3PiKpGiQCXHJW+x8=;
	b=zQTla8jI2gsk4UNSGm12ElDBwDWQP1VKUtrGFmwLQmr3kJKJFbLkJGKLgEKa3Y/toPM2
	 eYSUvbjLiRs8c3gxvpL1fKjQTZMSoi6fgxvr/5XmI2oyuRQxxQ6sMetaG1PgQ2CIPHCi0
	 fN5ImieHFCwpW/vtXDZHrYH7h9a4JpzETutipSFG/Cjuou0yX4SZYMCSpEWcpxD2de32H
	 CR/PV89zOzTOWljSMbW96h1BhwKIVK9AinXxc3yRvudwESf3+9dr5WhKdRzA4dkf+n3Jm
	 HV2x+D/Ow5kEdEmia/YEr4DY4N1p9fQuqO7R/+P0w6tbqqGf7mr+6zHQQjvxngODCJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMByNHgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5828C606A335
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:03:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fMByNHgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05F41F000E4
	for <stable@vger.kernel.org>; Wed, 30 Dec 2026 10:03:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798625014;
	bh=sdqlHA2B4y3+suZ6YCDxgg4iD7G3PiKpGiQCXHJW+x8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=fMByNHgRrnlMXr9kLAvq41vIWIZnI8KodlMPpYPqE5cB3BTVPDQdwMbStb1v5UuTb
	 mK+3/fJgEG88Il290dRGC4oRft//KJ6THjcW0EQY7e01EM5n2GkeXiBOCWgrv46pS2
	 rjLC7ldUt/+hXqKKvG7WoIwYVyCRBAqaAkOipAP5tY6jzVYrijkCP8UN705J4vZnkA
	 HDQ85mog0gPKqKJKZGz5L4jvbqwNaJJvFnPDYeHmhrPeoSu1lzLqeMKITJlQjr1RFs
	 +UrhwC3GYv+dOGymUXL7iiUiJAZonyZOyFwNrExxefr66aC2V+DBLvI1WyqfXKnO5H
	 YM2Mjjd65mfAg==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso9429106a12.0
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 02:03:33 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGC20jQvhaRQhO7Kh8Wjicq5rgf5RoEyRWBKp7OS8NnrmgNAkFP7LciYSB42wPrOT7e4I7yHfM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGawAse7L3qfbmVS35I+PvWPTSunDpsoMBRGqdfO1An6dNsfyR
	x2/MtwaT+E/ceO55lrJgwhTNt3ZpDk3/u9A13pVDpw6OSYGLZX8b1/xFfYHpsuCo5bIrjUoEpE9
	u31meHmncQf2P8ZkauajsgVMLj0v6MEI=
X-Received: by 2002:a17:907:c10:b0:c55:5428:e6f3 with SMTP id
 a640c23a62f3a-c59e141d7e5mr1531342166b.31.1798625012606; Wed, 30 Dec 2026
 02:03:32 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228105636.447-1-choam2426@78researchlab.com>
In-Reply-To: <20261228105636.447-1-choam2426@78researchlab.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 30 Dec 2026 19:03:18 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_f62rTwtxrXKmbSa=dcdkm2WcEW+NRcbZxgbBwoND5Bw@mail.gmail.com>
X-Gm-Features: Aa3M54pjj1dEigaUUYrAbucBtJYskqwcEVqvif1zJe4Gov5S6VZvDXq6-6Ho98c
Message-ID: <CAKYAXd_f62rTwtxrXKmbSa=dcdkm2WcEW+NRcbZxgbBwoND5Bw@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: check byte-range locks per open in zero data,
 trim and copychunk
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Ian Bridges <icb@fastmail.org>, 
	linux-cifs@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:58=E2=80=AFPM Yonghun Shin
<choam2426@78researchlab.com> wrote:
>
> Commit bfefe7354319 ("ksmbd: apply byte-range lock checks per open")
> made SMB2 READ and WRITE check byte-range locks unless the file itself
> was opened with an SMB3.1.1 POSIX create context. FSCTL_SET_ZERO_DATA,
> FSCTL_FILE_LEVEL_TRIM and FSCTL_SRV_COPYCHUNK(_WRITE) still skip the
> check whenever the tree connection has POSIX extensions enabled.
>
> The tree flag only says that the client negotiated the POSIX extensions.
> On such a tree an ordinary open from one client can still zero, trim or
> copychunk-overwrite a range that another client holds an exclusive
> byte-range lock on, and a copychunk can read from a locked source
> range. A WRITE of the same range through the same handle is correctly
> refused with STATUS_FILE_LOCK_CONFLICT.
>
> Make these checks depend on the open, as READ and WRITE already do:
> skip them only when the open itself carries the POSIX create context.
> For copychunk, check the source and destination opens separately, and
> always validate the chunk ranges before the lock checks. The copy loop
> repeated the range check only because the first loop could be skipped;
> as that loop now always runs, drop the copy loop's check.
>
> Also skip the copychunk lock check for a source or destination that is
> a named stream, as ksmbd_vfs_read() and ksmbd_vfs_write() do.
> check_lock_range() looks at the locks of the underlying file, so a
> copychunk from or to a stream was refused because of a lock on the
> default stream. This already happened on trees without the POSIX
> extensions; the change above would have extended it to all trees.
>
> Setting the end of file or the allocation size is left as it is.
>
> Tested on a KASAN build of ksmbd-for-next with a test client that
> takes an exclusive lock on one connection and modifies the range from a
> second connection that negotiated the POSIX extensions. Before this
> patch zero data, trim, and copychunk with a locked destination or
> source succeeded in 5/5 runs each. After it they return
> STATUS_FILE_LOCK_CONFLICT in 5/5 runs each, and the target file (for
> copychunk, the destination) is unchanged. Opens with the POSIX create
> context still skip the lock checks, and ordinary files on trees without
> POSIX extensions behave as before. A copychunk from or to a named
> stream of a file whose default stream another client has locked now
> succeeds with and without the POSIX extensions (5/5 runs each); before
> this patch it failed on the tree without them.
>
> The problem was found, and this patch written and tested, with the
> help of an AI assistant.
>
> Fixes: c36fca8630dd ("cifsd: add the check to work file lock and rename b=
ehaviors like Windows unless POSIX extensions are negotiated")
> Fixes: 8b57448a147d ("ksmbd: honor byte-range locks for zero data")
> Fixes: a72692c5bcab ("ksmbd: support file level trim")
> Cc: stable@vger.kernel.org # 6.18.x: bfefe7354319: ksmbd: apply byte-rang=
e lock checks per open
> Cc: stable@vger.kernel.org # 6.18.x
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
Applied it to #ksmbd-for-next.
Thanks!
