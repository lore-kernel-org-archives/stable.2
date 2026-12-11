Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988951;
	b=ZxSMhjESlZsmjMPWMO7GyCOcmKyLSIKyV11D9yygGdmY8O4BdFNAB3Pzr2komv+oy0jR
	 CZSNUCboAeBJAWfXqRIVII/Eu4Rr2mTU4KhTPgcu3kewpqnL/jg8nt27K8zjQnxURHMF/
	 iKVsc9Z34DNuEyiQlrPrfzkM6TtgsWnsgKCAq+VRgtFIhKVGytBWulgYrsNXFbZ9BzD/C
	 LiI+anBSisy2ACLBPAPx2opceHxsG+QlwXSDUbrejE1hmmCjAwBonTFwQSq1PMONGQhM/
	 wjNfxUPKhNec01Bgo+yQ5ApyPcoDB8MVx6RuogO9RxJGYS4qs6UWphmwHCd9BPafJbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988951;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zmRWDDc+D/BjqKHWRKX12VDDyjqnPVEdwZSzFTGjajM=;
	b=pTls6cWHsaNrPuiZ8MmVUtjx9yTejyeA0wU6TGI2TbZILS3Dt5LKaPZASFQxQByumhJn
	 zWqcIJxUPtkpO8h+1vi0nOXMG9QlqFcWKOMn9JUtlQKMIzDhlcIbRBMWNd5ouu04AGUZV
	 elUc6ANUuJm1M1jNOjRRiQTtn/Afy47xgExBf9HHr10qWqipsiK/+mpZetQdcvdPWF8gS
	 YV/DLT35rIuXU+h54xwIZPS6s0bDJKYHJYgVcBi/NaIYN3rWRgkPNuuuddKavUaS7ZM+C
	 481ewJ+h2rYSub61Qh+szpaT99lSQodC3Zp5man9Ey+ts+fdFbT/t45vKLtjkVYW3YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT5DKtKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82938606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QT5DKtKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 143191F00A04
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796988951;
	bh=zmRWDDc+D/BjqKHWRKX12VDDyjqnPVEdwZSzFTGjajM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=QT5DKtKhhSdKkIWGvtMQzyTVuzTzzLvC4lfbLmChgDDekKIl9GifrW2AJqziQSM5Q
	 NOrV/vK16IX8FolXoTOakAip4emcYPFKcat8wRcoYD3RF5JiwuWxsIxu2a2LJ39J3l
	 bxLpkzuongtUcpzzwT0eoHHFDwDiFMA6TM5XyEhhP/UhWp53sfLTic3kaYC878poo5
	 7joaTESY0YI3Zao15RilkgutAir+KWnUDStgHibbGaYbUp/SjdNoEnnCmw6NCvBf7H
	 Vi1rvyqifOC5G2p5WNES9gsHvr+EobLPS11ydIReabK3SUvP5rB3/AmlzK/fjAo8PB
	 GpHQRKrL6i4VQ==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so942881a12.0
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 03:35:51 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG09umg0pc9awRMK0niptvLhdA/6/stG5Rb857i0I80EvFkUKgkU8xwvlnZT9RnvSvfTk3gtcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWiKBAE1CdSxuLZclthDKBQE1muQdigRb9N+I8XJ1UAHN4O4+i
	ZSd8DefwktTmMo5N8RNnJ9JCSuZumVRrfE1WMs2ZKQa63A3XvXRzNVFv/jY2ay+huMD6U9rxedL
	bU4Xe3CRmks9shV4dfS3WKTZLWr3zxdg=
X-Received: by 2002:a05:6402:249a:b0:6b7:221c:beb with SMTP id
 4fb4d7f45d1cf-6c165cc3c4emr1419562a12.0.1796988949692; Fri, 11 Dec 2026
 03:35:49 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
In-Reply-To: <20261211-b4-ntfs-extent-flags-v1-1-0d6ae579fe23@proton.me>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 11 Dec 2026 20:35:37 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8e0AN1N51nTOqAmQyPKbTGb8u-2G9SeBu6hivRY6dgNA@mail.gmail.com>
X-Gm-Features: Aa3M54rRZv6ijO0Rtt6UFwosFh3tbhmmU2p2Sk_E-rDQg9o-aRNHr_ypeSZ22Hc
Message-ID: <CAKYAXd8e0AN1N51nTOqAmQyPKbTGb8u-2G9SeBu6hivRY6dgNA@mail.gmail.com>
Subject: Re: [PATCH] ntfs: give new attribute extents the flags of their attribute
To: ernest.borowski.git@proton.me
Cc: Hyunchul Lee <hyc.lee@gmail.com>, Baolin Liu <liubaolin12138@163.com>, ntfs@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 9:49=E2=80=AFAM Ernest Borowski via B4 Relay
<devnull+ernest.borowski.git.proton.me@kernel.org> wrote:
>
> From: Ernest Borowski <ernest.borowski.git@proton.me>
>
> When the mapping pairs of a non-resident attribute no longer fit
> in the records it already has, __ntfs_attr_update_mapping_pairs() moves
> the rest into new extent records, creating each with flags 0.
> For a sparse, compressed or encrypted attribute the new extents
> therefore look like extents of a normal attribute. ntfs-3g and ntfs3
> both copy the attribute's flags into a new extent.
>
> ntfs3 validates each extent by its own flags. Since commit 20fd9f64c005
> ("fs/ntfs3: reject out-of-range evcn in mi_enum_attr()") it refuses
> an extent of a normal attribute whose last vcn lies past the end
> of the volume. When the mapping pairs of a sparse file written by this
> driver fill more than one MFT record and its last extent ends past
> the end of the volume, ntfs3 therefore marks the file bad:
>
>   ntfs3(loop0): ino=3D1b, mi_enum_attr
>
> and cannot be read, although this driver, ntfs-3g and ntfsck accept it.
>
> Pass the compression, sparse and encryption flags of the attribute
> to ntfs_non_resident_attr_record_add() for new extents. Make that
> function add the compressed_size field and set a non-zero compression
> unit only for the first extent (lowest vcn 0), so a later extent still
> has neither. Readers take the compression unit from the first extent,
> and ntfs3 refuses a non-zero value in a later one, so storing it there
> would make compressed files extended by this driver unreadable
> for ntfs3. ntfs3 writes later extents the same way. Extents created
> before the attribute became sparse are not updated, as with ntfs-3g.
>
> Reproduced on a 40 MiB volume with 512-byte clusters and fragmented free
> space. A 52 MiB sparse file written by this driver ends up in three MFT
> records, the last extent ending at vcn 106494 of 81919 clusters.
>
> A backport needs commit 8deea344965f ("ntfs: only require compressed
> size on first extent"). Without it this driver refuses sparse extents
> that have no compressed_size field, which includes every sparse
> or compressed extent this patch creates after the first.
>
> Fixes: 495e90fa3348 ("ntfs: update attrib operations")
> Cc: stable@vger.kernel.org # 7.3.x: 8deea344965f: ntfs: only require comp=
ressed size on first extent
> Cc: stable@vger.kernel.org # 7.3.x
> Signed-off-by: Ernest Borowski <ernest.borowski.git@proton.me>
Applied it to #ntfs-next.
Thanks!
