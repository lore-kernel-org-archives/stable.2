Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764507;
	b=iWugBo67GLgn7n6S4mZCuv/gydvDTZkCeMknhaYvfkGeASEET10aHZTaVWoeSdHB3HwY
	 ALJSvq7sggy/Wauo3QVct4fxy5ndNLkGyuM0xYV1D+9uUaws1ODByYlETvvqB5V9XLuqL
	 2xB+FYpbGpTtcy25HjAcv6tMJxFlD0Vv5VW+H7Rdslb38HixFN2Drc/zR9e92yLvogw6w
	 zuVsWpOlgU/OG1QCu4u0lIMSxeAFFH3d9rI2O1Zq7YP1/QG+z4cJfAsXdoAJJjKmo+6Fs
	 lvoRI/Cw0e0X7bg7b6Vj9P5FvhExyXYoRXiB4TMSHGMpr4KoR9bWj1GP/x+bhK8p4gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764507;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=DfEJAn1s5S9NjkzCtrw+2hMF93bjcpbKwJMN0qu4/jU=;
	b=1MuoWErTbfiRak+D4AIsFPDS6gojJ0PSDPobVgCNgnJqKfTZ3+iprCXlf9mVnF+NU/k4
	 9RBA2MpRE5GIqaOUs+j2YIsbHJ4H+zCXB5ox9rHtiWw1aBux5hqWFPPb7r4w0ARVBNE+i
	 qf6mGkBx9YofRmPj8RXKPXF5FukrdwWBWsK3zYjOhozuK7Z/K97ujdudQGCaFMZ0QBjP4
	 GKAqeLwMBVUgzWg+3IlzfmxJ8imfiv4z61pLIui5eNrQSRAjri1BvAgdcYJudU1eRtene
	 Lq/6Hr2WnYJlo7LkvOkdxo0Ip1xxO+HRc1u8pNR1QKRrovd/Jg97Dvtla0QhNl7ELlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhLzyC5w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 409BE606A31F
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhLzyC5w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF3D61F000D3
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 00:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764506;
	bh=DfEJAn1s5S9NjkzCtrw+2hMF93bjcpbKwJMN0qu4/jU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RhLzyC5w5DG2Pqf5LObvlesZ1SioS6a+QG1l/m4aAbGHRhXb2FQHUWxeR6EGy5DkN
	 6lOnsrYl0dCwTnOU6c6VU6RqIbKJW3Cq3GN42ICyS0+I2ojvXoDHlr1NdYqTgbKKQN
	 ABzLLlron3d42NvYrLZtu7KEj1dSJUt8r21BwA6jcFi+ecdAeJeLs6lY4epRKScah4
	 dDrfU9X+70Mhf3HecH3PV+mmaCV8aLlaa9TiVujjCNAoTsW7EBUIQh5BPrlfmU8gzc
	 S1TEqzY3m4WpNjcjgni5Xh8xjCssUAf+7R/NIod9WSg1oWg58xBn4gfA629vk+0u4a
	 LXHEWTWMlWORQ==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so13431256a12.0
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 16:48:26 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF1N6iXuf8U1ipeLs2FtznAkE5MO80bNq8gPvWvf59tmTwzLZdAMv5Q0UjcwT6o+M5JT2nnX0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1dgjvCBfb0FFJzPonouL3x0ZQtjhg8np2wqNpohaKar75K1hM
	97NcCRGxdKqoSXiq3zKGSCh4O1v8tqaW4g4tGGj74Bd8SH0DeMk6Qv7G1efzdJqiLbDQzCMgWIV
	5mQ+Sky22io9NAgUasH2P7e88F0VwyOc=
X-Received: by 2002:a17:907:608a:b0:c59:8c12:1ccc with SMTP id
 a640c23a62f3a-c59ea82c386mr1898973566b.36.1798764505390; Thu, 31 Dec 2026
 16:48:25 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
In-Reply-To: <20261231-ntfs-metadata-folio-nofs-v8-0-03cc4734122a@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 1 Jan 2027 09:48:12 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
X-Gm-Features: Aa3M54on38cmlzkIXBVf-d2u0OgjYf_Pp0n9wGrVznpX_ZIr9txqEbQCcOL9lDI
Message-ID: <CAKYAXd9Mz7n_L5P-5c7tF9=6BXgKHe+AXYsN_n4sQVr4ds8cfg@mail.gmail.com>
Subject: Re: [PATCH v8 0/9] ntfs: keep allocations under mrec_lock out of
 filesystem reclaim
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	stable@vger.kernel.org, Baolin Liu <liubaolin@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 1, 2027 at 4:21=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> Reclaim takes the mrec_lock of an inode that it evicts with a dirty mft
> record, so an allocation under an mrec_lock must not enter filesystem
> reclaim. Patches 1 to 3 fix three paths that did: metadata folio reads,
> attribute writes and readdir.
>
> Patches 4 to 9 fix ntfs_readdir(). It skips names when the next entry
> is deleted between two getdents64() calls, it can deadlock with
> the eviction of a reparse point, and up to v7.4 with fsync() when
> the user buffer maps a file in the same directory. It also reports
> a directory as complete that it cannot read completely, or that has
> an empty index block. A damaged index can keep it busy for hours.
>
> The series applies to ntfs-next 2a9ce7ebcb9. The linux-ntfs tests [1]
> show no regression.
Thanks for the updates.
If you're willing to fix the two issues raised by Sashiko on patches 5
and 9 in follow-up patches, I'd like to apply v8 as is to ntfs-next.
Thanks.
