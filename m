Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798585455;
	b=yrlYBApAfB7nhMM1rDplTFE/BCr4QzzeEfj8n4olBBL4YGlcL69RYRepE+i7cX2jH4C2
	 mhDTOGnfXe+DrbjSblMkZDRE20a4dEVwQzkizLLiIwypytE2KiYKC8pDMWP0NwY2Xk7uj
	 DVyLBEuXJY+RTkh4DMq5fHAQ8xTEwRGxd2yaRAjrMksWfCYYW/4c5gbnNY8iYAPkbvw6j
	 iS6RI0YXihHIqkFMf88GxRTgV8jwUa3cETDJ8TP2bWVtntTDZH0DpmRfoa+WQMM+DFTdc
	 g13ZBoFK290gUN7Vh/gzrzzV8eDu439Po7das3VAxsOTNj2DcDEkwqzvEbCISnxzrGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585455;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Date;
	bh=Ixw/VQ4R2B7jqi9POs9cdwnZI5GLScf4XAMcDug77nc=;
	b=bfsLzO5292nxxdpiOX++H1LmRPCfdEWau7AGJH0hWYEl+APrFXL3ms8E2tmbqLi1hM+U
	 5pcifezz8DA2ziS5C77uhvIOyPqO5/uMUQwvikQ17AhPiPXv0OxlDt7yXR5ZOVLOqb24q
	 UujAMyWmmOLwvT7lTdc0+JUPLJi0NwMQobnrzBcmxErPlFD6r7+e+YN1trM7Di0tmbX09
	 8WM7qa7ZRKDq4+gRjE4/90PW/GXNP5lQmW9Tq4L+SiAPw9vOh9GrON/+D+U9YyUe4FlNr
	 kbbgkvfy7Bxr3UiMwgIMJNaEtAaL4KwWgxKph/bhN7ayJgRsSm2tnhsD6kkk+ChL+Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Gu1oaqGj;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 049FF606A335;
	Tue, 29 Dec 2026 23:04:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049FF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=Gu1oaqGj
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 00F94C9313; Wed, 30 Dec 2026 08:04:13 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798585454;
	bh=mu6x4Zl/zFuf/3Byq0yQQND6GnlzIBa/+mblYEBAysQ=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=Gu1oaqGjCyM99nQ3FVcEFSkrpUtFed1CM7bPmXCVsGCHNNtbSRF1D/r8m6wZ0E8ah
	 /j5zKJg7LNMgYYiJoFI4PvWizY6Rh7fdgmQ8XD680oXrKBnnWw2pm+5UrIciHl2sZb
	 L47+Zd0j2hgruqgaBGQ2dJYIluuH3CF1PCcsLmyIRKHst28xwO8zdmvhfsQuO3RHWy
	 xjOnIY3R9zQ/aSXTWvugubf6NJNdeKdYqIjL0EnJJbeF2KUNSjmsiSx7WY6YewIRbD
	 eUdkcA2oCaOla/gW/wrf3F2opEsbJheFMUzrN9bk245AeTUR25TVU6tqla0jA2VpVB
	 uoz346X0LxWTw==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: Ernest Borowski <ernest.borowski.git@proton.me>
Cc: Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, Zhan Xusheng <zhanxusheng1024@gmail.com>, Joas Antonio dos Santos <joasantonio108@gmail.com>, ntfs3@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org, Showta Ishizaki <zakinko@snowrabbit.org>
Subject: Re: [PATCH v3 0/3] fs/ntfs3: accept later attribute segments written by ntfs-3g and ntfs
Message-ID: <20261229-ntfs3-re-extent-checks-1@snowrabbit.org>
In-Reply-To: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
References: <20261222-b4-ntfs3-extent-checks-v3-0-8e0b50817fc2@proton.me>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Date: Wed, 30 Dec 2026 08:04:13 +0900 (JST)

Hi Ernest,

I ran into the same EINVAL with a compressed file that ntfs-3g wrote,
and compared it with what Windows does.  Two results may be of use
for 3/3.

Windows Server 2025 writes 0 into the field.  On a volume that it
made, a compressed file with 5 segments, sparse files with 10 and 12
segments and a compressed named stream with 3 segments all have a
compression unit of 0 in every segment after the first.

Windows also takes the value that ntfs-3g writes.  I let ntfs-3g
write a compressed file of 300 frames onto a volume made by Windows.
Its $DATA has two segments, and the second one has a compression
unit of 4.  Windows Server 2025 read the file back with the SHA-256
of what was written, compact showed it as compressed at 5.3 to 1,
and chkdsk found no problems.  ntfs3 on the master, 1d02cfd37283,
fails the open with EINVAL in mi_enum_attr() and marks the volume
dirty.

I have not tried your patches yet.

Thanks,
Showta

