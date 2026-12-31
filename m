Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798676387;
	b=YLZxAEebnEZM0iDEeOZYtw+Fg74vExbnnW5iH4G3xzaQHEF2sicIeJN0sGu74LdYhpSe
	 U48MFHqSrJ6jtr1+821ykeCAaPtpCQ4uWBtM6Ntlz/5EKxTxx3nriuoOTAsQjluzdUaqk
	 /pMf512w5lEliZa2ZKU9NRiGGzc4j6iDf65ciFUwwnhlRDmH9wyERhrMLhXTX9XaaoNPR
	 mvRYPUY1zV2SOiq3LmQ9BlMsH4Z0k1/z/LDTiQ27cPCB0ty68lAyyq9dCxIv+6pbXMqml
	 NhF3N/zfUQZZowiBd5kP2i6Lp2NnQoSQoJCVYWuUnVye7uhqdAgjCvzFyqZ8kf1GMDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798676387;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NXCQOMpF5id0Wue5GSN9Uny3dJfk5Dz0B2gmyHXk1Rk=;
	b=KcDIOY/DB80L/r64Eu4q4psCsUnXPewr8QwQIgTs+Dnktxwmcn1FuiyLIfdXyQGEkZ40
	 2nuweDK8DR+ekgqCjoF22bu8FtzooKLKP8acAIByLHB9lBhE9ShyYjT74Bq+/paU89zrO
	 JGKC1CelqR0zU0tjy8T/01OcJlN27MD+9uRi2HT8e4DULxhA6yxzCDFg75/b7sam4Sq/3
	 RLWZeaJTnn0jK8ZqNAkCfhk+oSQYOHyjxs9cAX6csnesobNxq9ndJ8HfwUXdy1YougFsN
	 vtMe8RvKL8QWIQrrESLoYBY/MBiM0y9cSQD0p1yWorlLLjPqTeTdSoH2wv/sYjsEI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBRBpDxs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF418606A687
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:19:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBRBpDxs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928781F000DC
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 00:19:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798676386;
	bh=NXCQOMpF5id0Wue5GSN9Uny3dJfk5Dz0B2gmyHXk1Rk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=oBRBpDxsP6BQhzfsbybYICtSngbTL8WEKRH81YLeP3SJNJBUAoq8zCU4ceFyV09w8
	 pHOnEF/oYFWcuPDpX/A1ddKbI4MaCXW8i3K44sYplAl3YDNp2HKqf+6gJI1/MPtX+9
	 xYnkOzfZyjg83xy6FrKSVE8KTGY+oG/xmk1yNpjeBII5KS9pm2omfQKEmavHG1iy6j
	 a/Ehvviv8wGJIcy07Dc2frl1/iDuIIhuomT4qJR0WEaN4gmOUX/ndcXG2n2YwAlKoj
	 Zhi7ytj0Go6hAJOowEY6u06cBB4sDTxg+STphmGoh2/JJNYd+UNNK/Jj1HzBfzyz01
	 qLnPguWURjSkQ==
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so6809926a12.3
        for <stable@vger.kernel.org>; Wed, 30 Dec 2026 16:19:46 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGTVS6PDLiLXsMP3U5Mj6yE8ChFjuIqz0EAnI1l9FUvYW0A9vNnAabbF+xtO11ogFChWU0O6T4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgHQTnKw1jf3tayngX1kCFjRlhAPHnq3XGfdXtgoTG0Nf/sIW4
	Lj8Vy62lz1Pgenha5cidXogshWsgDaw0VBBAnoINrr9iyrPjKdXRsy2tU0ZoHvQLLP625lUWTke
	zabt7fW5xRElC2pbnOBoMlsytgO4ZhZk=
X-Received: by 2002:a05:6402:c509:20b0:6bc:a8dc:54eb with SMTP id
 4fb4d7f45d1cf-6d2fcc61492mr9595336a12.1.1798676385313; Wed, 30 Dec 2026
 16:19:45 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230205649.870791-1-icb@fastmail.org>
In-Reply-To: <20261230205649.870791-1-icb@fastmail.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 09:19:31 +0900
X-Gmail-Original-Message-ID: <CAKYAXd__Aoy_dYKj9NWrbq2t+yiZ7djE4w758C71P3BnnY91Lw@mail.gmail.com>
X-Gm-Features: Aa3M54pjzUEkYST45o4PQqzBS6lPwLkHlU1GtTsn1bM55o1Pei8vEyESfnZgg-g
Message-ID: <CAKYAXd__Aoy_dYKj9NWrbq2t+yiZ7djE4w758C71P3BnnY91Lw@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: do not extend a named stream by a write of no data
To: Ian Bridges <icb@fastmail.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 5:56=E2=80=AFAM Ian Bridges <icb@fastmail.org> wrot=
e:
>
> An SMB2 WRITE can have a length of 0. For a named stream,
> ksmbd_vfs_stream_write() does not treat this as a special case. It reads
> the stream, extends it to the end of the write if that is beyond the end =
of
> the stream, and stores the result. The end of a write of no data is its
> offset, so such a write at offset 50 turns a stream of 10 bytes into one =
of
> 50 bytes, with zeroes at the end. If the file system cannot store an xatt=
r
> of that size, the write fails with STATUS_DISK_FULL. At an offset of 64 K=
iB
> or more, which includes the end of a stream of the maximum size, it fails
> with STATUS_INVALID_PARAMETER.
>
> According to MS-FSA 2.1.5.4, a write of no data succeeds before any of th=
is
> is looked at, and changes nothing. Handle it at the start of the function=
,
> and only check that the stream still exists. If it was deleted, the write
> fails with STATUS_FILE_CLOSED as before, like a write of data.
>
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>
Applied it to #ksmbd-for-next.
Thanks!
