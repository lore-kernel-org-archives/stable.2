Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774811;
	b=XVKsxzsXoK4cTOZ3UaR+WIqAwUpPgjf+aEQDFyZ9gW4/phwf3ohUIBXfMKzdHBOX0zoz
	 45FgODCfb5GI+z2rFXmtHknqn6FsVEFwcbWf5eNchfkT6VK05nFED7DuD/YfvePkBQbFR
	 ol9tHxouATphIPliVq4fw3aqiw/hZluIJVRLxkSZmg93K+rYH5PNzvb/W23+duMH4bmHA
	 ysJAMDosGjtvkD7bhrvi3oW9UW8lIhghWfGCT9fYqfWja3HuYbx8sK7Z3Zxt1e+Qbzqwg
	 FS7r+G33JZI8iAvsaaKFsTetD3Fq3dmzcPhcHyaCnYWzHQjuNPRDQQWhYT8Y+AqHtsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
	b=NL9uUyhaHfVXDBKNEL9sjPXeoI4t/nuhOePOqoBv3LILYIu9w6UDFGOGR1i9u9Bc2JDa
	 k3QaFkiUTWt2g4nRC8ZMtvhnyshcffyZj2oQYJSWEohsFPoWSzHgN2f5NcfsWmzkkD79I
	 ExuTwH1KsmJvgEiWLc9ZxcbVK2rkBOsye6vidxeryB9AQwXPXcMDOKdfEFrYx2Whn3Nyb
	 h3nDLKgVfu1lqMqzo4u/giQBsx3ejVehFVJDB/24FBWRIBSqHs7DMaK2UWDbZFjgYWOEj
	 OBbKI6oa6BiX6btqFTgAtl1ZSDOQcgQiheyO4HeNvVXyeFPd6YklDLdhkXGpTqwEmgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3BJuLL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3AA7606A32D
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 00:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3AA7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jT3BJuLL
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b887ca9f5cso508798a12.0
        for <stable@vger.kernel.org>; Tue, 08 Dec 2026 16:06:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774809; cv=none;
        d=google.com; s=arc-20260327;
        b=NyeWQniNAapTBrxsSGn4E2eKHRLI+5Zh4acCvXovpApI5bklppYeDqtumMlUPrumt+
         7GUwNmKF3pxD6mt19NzafT+mC2ERaYLe/kCY92x67O8x1IqpBs90JKBATuSYs6TTlgj7
         CaDBt0EBbXrHAbIcDNsWTZRxJTvoMzmaWYmeBoqxozMPClzHgdbHpkkSOh8Zx/4BmJIY
         7GGvtTxp6feR/qBExqkrS1SS4qaNGRhnrefe5SWlwSWXdbtkeMQVu38fAL7SJpbKvngZ
         8X3LY82I+TAlr6hG7YBatlUksQDo44M0tXU7Bs1yjSXWamxBcN79pSYGf2woInCqdGbF
         Ylmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        fh=16n53kgcwpU9HECa+NQzA3FQ96BeqZt5n8otihLioOo=;
        b=M9LNAsS9L4EZLfUf0Rr6ynjgXBVVeTt94DxGZte02eepapbkt1Js8II6z+004C/D3K
         6pPvPo2znspeCZz+GBu0/Q8hTmmhBYxmMRoc+uAypzAMjmyVAWVlmKotDE8gwc4Em2FZ
         z6g6BqxfbURlbLZ3u7G+2PtLzIncLyCFlS3Qkh28oqtO0gi3lWW6ptumbPyHXlkzUr7K
         YomsuQaGVS17gWvzLsBZerImz1I54Us5p1zW16x6KVuczo63ZR8dP+0HbPLq95znerQh
         +hgsmCa0/uLk1N5Msv7zMXfVBNwFBGvj/0DHziMNmI2kWDo8c+/kWhubfAEo4iHapDMI
         3Zfg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796774809; x=1797379609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        b=jT3BJuLLEnzOX3EpuCTTt+hQ5KP6Tf3QhCmDGMfRICaaRwUcuR41ov8djz8IqUIJ5L
         HgLZWRCzYOASkH/UZEn7VI+qKkjTCEt1PzjGdDCts46ViTFFoTEn9jBJXsJ+44ZSVKKl
         sBY+L/QtQ5ADYASUDYCUmohQ+ChFIQVSVnVd1CWCahLYzTqQdFNmkri/Hyy9GZxkVvfy
         +mJ7UxAfNGd6GZobsBnYGLnxN0Ma18esONnjfaAapTkw2FHMvzkKbzPZgbZGqlakhpUU
         b3aN1CVpzksPRY6le4HXqg5k6NiMx0iayiK1UyPSu85jB5B99+h7Z+0PBYV9PPIR1o7v
         s7Bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774809; x=1797379609;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E5FqsQOn0R3XSl1lPJAoPC3YhYDRgrUh5+HdKsuT2I=;
        b=p2ZGLACh0IikKefytTg29NivssRE4FuotNa3CcEQOBUY9MAaZSalNEutIOjS87Z4dz
         VvBVWuMUHj3Q6e1y6KjPZ7LnPsI99zrPs5R4/bQhgIYSZDbAQNSgjd7D4G7/KuujgvIl
         U1Uab0qOZySEPF0pbfLQ0d3S6kNfvLZX7k90+mVNeqK2KUvVa8NRqnG87irCERQlYfWf
         Xz2k8AoSda2nX/w17jCiNCpz9VNW7iW5APQa+lplwJIWkAy4byLz5n3t8H/6ZbXzr3fV
         OPKsegyZ7gasM5UuCKUkqVXfslaoSZzhCIY7vYnfS/I2veNvdiuUAPnBDRqqtCN2ABX7
         7g/A==
X-Forwarded-Encrypted: i=1; AL+hErHLI5H+Si+xH+UD0Vb3fAfl7QCRNtFu1xcWAogLpoCu1ktmd4/9P1z/QI0jlM2hD5s/sEtwGMo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFlO1WH4xUCZPwNdGRYDu1XjorO3unjedij5YHUDmg08T5Fl/Gb
	K7lK3YSEOgoRWAxPXxvK4/ZMJkw9838dtYdJQmYPrVrb8yl5KfpxagWf/bPTFfAhHrtV3XInC7T
	9OID5SsK22c8FR2KhFxIzPIv/ykeZoW/SAoRataIH
X-Gm-Gg: AZFdTZdsJkbZMes8uQZc0pR01T9yZWeG4LlgDRqRTjo7IniPNAH4/oRr4Y46D+umgX9
	CauhcMyHxabSMWE2Tx2IDTY+CUNK0qA60HgJGW5zSRB9qnxLI5uy5YDsSJX6TzS7/RRh4zIYeq/
	SAtQGal3pIehXMT5tF/DBMKfPcP6PC2MKhmFJwU6QyyV1Cxu2W11ag09xc+b4YtFpaxzhSMdHmO
	MDKoP+VdzYpThLw95bdsMHd5sU5KAtPlPMVMtQUy8uAwXndt7ck34Dq/oIXLtO3rqo7xtqJpGMT
	tb2D3au+4liP2Q0hmWMgRPvpNidKeE9GpPnPPcQ3gUelqzCrQvKJTH9yWYMFZa+LVpJOBbbDjw7
	ozmvzlDQCmpQrLdcw+XunXgTh+QXxi9TXkBtpkAWGKGar9omYfvhTKjEO6KfyytnbWNuti9T5sf
	LVX6/p5CjS2K8qnx4X+R7z1nWREcjPA6MsdxVQqZooEo/S7nQ86kV5yixhtI+tBeKeRdkXF5QZY
	Mv4MGNehI5DzelRH5oJCxAalsBgmFKh
X-Received: by 2002:a05:6402:2807:b0:6b7:bffa:6f24 with SMTP id
 4fb4d7f45d1cf-6be5d5c83fdmr512885a12.0.1796774808795; Tue, 08 Dec 2026
 16:06:48 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208191945.2481980-1-jthoughton@google.com>
 <20261208191945.2481980-2-jthoughton@google.com> <20261208164257.39d9b859@shazbot.org>
In-Reply-To: <20261208164257.39d9b859@shazbot.org>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 19:06:11 -0500
X-Gm-Features: Aa3M54osJut5hUVz7r7PPj5KcsWF2db9DMLgmInIbAAlWNqm6h0HUgVRw3GTjUY
Message-ID: <CADrL8HXU_uYHGFtGv_iftJcQNWBwEBzJg-WnJw=BnUKhHFHkNA@mail.gmail.com>
Subject: Re: [PATCH 1/3] vfio/type1: Don't unpin pages on iommu_unmap()
 failure in vfio_iommu_replay()
To: Alex Williamson <alex@shazbot.org>
Cc: Cornelia Huck <cohuck@redhat.com>, Samiullah Khawaja <skhawaja@google.com>, kvm@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 6:43=E2=80=AFPM Alex Williamson <alex@shazbot.org> w=
rote:
>
> On Tue,  8 Dec 2026 19:19:43 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > In vfio_iommu_replay()'s error unwind path, iommu_unmap()'s return valu=
e
> > is ignored before calling vfio_unpin_pages_remote(). If iommu_unmap()
> > fails or only partially unmaps the range, pages that are still mapped i=
n
> > the IOMMU get unpinned (risking DMA UAF), and because pos is not
> > advanced when iommu_iova_to_phys() remains non-zero, the unwind loop
> > spins indefinitely and repeatedly unpins the same pages.
>
> But this is suggesting that there's a mapping that we can't unmap, is
> that really possible?

I think normally no, it isn't possible (unless there's a bug in one of
the IOMMU drivers). So I think I'll drop cc:stable from this patch
given that. (Let me know if you think I should also drop the Fixes:
tag.)

> > Only unpin the pages that were actually unmapped,
>
> I can get behind that.  We could probably even trust the IOMMU to
> advance pos by unmapped.
>
> > and WARN_ON_ONCE and
> > break out of the unwind loop if unmapped !=3D size, matching the error
> > handling pattern used in unmap_unpin_slow().
>
> But the existing code already handles unmapped < size.  We step through
> iova_to_phys, advancing pos, to the point where we find an entry and
> continue from there.  The WARN_ON+break at the first slightly
> unexpected unmap is actually reducing the robustness.
>
> Is the better WARN_ON+break condition (!unmapped)?  Thanks,

Yeah, you're right. I'll change the WARN_ON+break condition that
`!unmapped` and then advance `pos`. Thanks, Alex! I'll send a v2
tomorrow.
