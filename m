Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798180945;
	b=WYvTKdffFXYCiJC+COExlVnnyaBuLsNi71E5JSrZN6cc/mWIgFXhD5oupfXeSEDzuEVE
	 Dafrqf/kQsoYL3xu5t2BNtFihaqIGEggigMkNQ//k/+CEmjfh+x7s8IWny826xzYDwRrB
	 oucfEmCHku4UCbn1+lXTJMZgA51w00i5Skapu3sXHMGGDQiGE79fgaa0P/5Ww50mRopAB
	 eU5X4YiGmrL1MhCyq+7RysacOzMdiOEe3RweMN4VRmjYaffEh7QrxrGwNIwgg91eCZ1Nl
	 rKk7WGTx8JOmeFoX371mVmFG2jJ3l8Elz1lYlqsMOTGju61mbNRpvQWAveXL6XJTZ4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798180945;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=be7GysIi44nh3vQmaWNKbBE22IS/sgoneo74TOZKICY=;
	b=yth4n8igM7k6sanyCHKYtVaLBo2T3YVsKFhf9+pQl1RqXRstH74XQUYxEGm0czC/91mk
	 1qgEDCdJc29Z8Xi0opK8qiEOa1SutOlXPBazbJrc/qE25ewFpVLcmaBJV5IsyogU4896c
	 X/DAKVcNz9eAE/c/pys2DLEZRLfVj+rr47bNWn+mEvFWWFCjLLKPvtUk23DSk7PxjgslN
	 pts0HKgkkVJ1Chr/jQq1vUBqOxVbh8Jmb6Wfl2r488Z5gYz9lvnfXlaBkLPPiHzS+L/M1
	 lB4Kst3+yNxLVJUHg8AJicBA1iK2qubpD8SdCBq+wQ4MU502SKFXaIa3zq5kOsJj+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDgbHmAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79A51606A31F
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:42:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDgbHmAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB351F000E7
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 06:42:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798180945;
	bh=be7GysIi44nh3vQmaWNKbBE22IS/sgoneo74TOZKICY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UDgbHmAQmSjxbPIv1x5AxFiKe3eriCASqQvk5jOSbJyPhxPaC9LSpXJDzA5iv60nO
	 ooLQN/69IPY7Yx5VSrSw8pn1pRcDCbUJdtryyZhjMYnNzKit9JEwllDZOnPFFuAAsV
	 REF16sPa4cV3eG4Zrq3leGWLYpWY9fSbDJmZrDG3j9VpmLZ/aOQuDHYtyoBc8WAJ6F
	 5i4h7ySAdN1xj6rvFc+ko6JfjrG8yy0cPiZd+PQUeT0J4kVyOrWrCfiGbHysYD7Bzy
	 FBO7VtbJM8+2I5nu2pT/u7h5a8lf/Gfy55X6l2jAoObr/Pirp05f+spUy3jFLH4x9R
	 lldhuFUEE+WXQ==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c59b602888cso521216166b.2
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 22:42:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGq479Kub2ytfMNbfMNdHudq97xZa8dgmg+675XQ815eXH+a8whtK1l2V3Hoe8TcMKbpReiG70=@vger.kernel.org
X-Gm-Message-State: AB4q+uFojMhPYMeumoyDOTcNEn2B8hqsRgFYYoe5x+C2hTJ6XdAVPJ7u
	y1g+iTJPG+W0L/rmnRzl/+umFCZWwz+cSfO/7Nn4d7CPPyz+huGg8OE7+2YFhJzXFNrXEafTZr2
	0YzEfMqKwGnHab//hEYiUTPuwpMum9IM=
X-Received: by 2002:a17:907:9309:b0:c55:930d:ff34 with SMTP id
 a640c23a62f3a-c59ea9363e6mr690860666b.44.1798180943762; Thu, 24 Dec 2026
 22:42:23 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224011903.712-1-choam2426@78researchlab.com>
 <CAKYAXd__wc15nDhF2Z9bYrTxe8HvioYkWQa0F1OUXYrB4Gu5KQ@mail.gmail.com> <20261225032055.1820744-1-icb@fastmail.org>
In-Reply-To: <20261225032055.1820744-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 25 Dec 2026 15:42:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd84n0uWZ2e0n0DTazX_MRvJxkPnXN+6yieOKYqBG-NCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4OlYcB4ZE8WNAZB8ggGtgAFFRbUmigzUMQsoUY1GWlgBNYjposZotTl4
Message-ID: <CAKYAXd84n0uWZ2e0n0DTazX_MRvJxkPnXN+6yieOKYqBG-NCyQ@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: apply the remaining byte-range lock checks per open
To: Ian Bridges <icb@fastmail.org>
Cc: Yonghun Shin <choam2426@78researchlab.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 25, 2026 at 12:21=E2=80=AFPM Ian Bridges <icb@fastmail.org> wro=
te:
>
> On Fri, 25 Dec 2026 10:26:06 +0900, Namjae Jeon wrote:
> > What about alternate data streams? check_lock_range() would pick up
> > locks on the default stream. This already happens on non-POSIX trees,
> > but this patch extends the problem to POSIX-enabled trees.
>
> I can confirm this. Client A holds an exclusive lock on bytes 0-99 of
> the default stream of "f". Client B copies bytes 0-99 of the named
> stream "f:s" to another file with FSCTL_SRV_COPYCHUNK. On a tree with
> the POSIX extensions, this works without the patch. With the patch, it
> fails with STATUS_FILE_LOCK_CONFLICT. Copying to a named stream fails
> too.
>
> I also have a question about truncate.
>
> The patch changes ftruncate() on Linux clients that mount without
> the "posix" option. I tested three cases on a cifs.ko mount. All three
> worked before the patch and now fail with -EACCES:
>
>  - Shrinking a file over a range that another client has locked.
>  - Growing a file across a range that another client has locked beyond
>    EOF.
>  - Shrinking a file over a range where the caller itself holds a shared
>    lock.
>
> MS-SMB2 does not ask for a lock check when the file size is set. ksmbd
> already did it for clients without the POSIX extensions. Is it intended
> that these cases now fail on Linux clients too?
I don't think we should extend the existing byte-range lock check to
the cases you described. [MS-FSA] sections 2.1.5.15.1 and 2.1.5.15.5
do not describe a byte-range lock check for FileAllocationInformation
or FileEndOfFileInformation.

Yonghun, could you leave ksmbd_vfs_truncate() unchanged in v3?
I think we should consider removing the existing byte-range lock check
in a separate patch.

Thanks!
>
> Thanks,
> Ian
