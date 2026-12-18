Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588484;
	b=fdMdCymwB+ZejHsBwsFbTeo72AQPUw/jJV9ykyczU0e+AHG2QxyqUkkJFplGe3U4dwNE
	 9zZKDKZLqmD1SSY9Ya88wdPDKgBnq3dpT/4uSBXCgjSv3DSyCLfjDmx+GxfxxV5vfnML/
	 tZAcyzQHlTgDMH4FvLbxV7dYyq06LSbq51wVqK5Orz7elBgRECaKrKEbN4DKPy9EUO61l
	 ovWbzdSduZhzo/9f2RX/N4My/CtD5RJV/t4vzVZBo/aeHAore6Xv5aS0Lqgj5q4kAGXmK
	 bMgluLYlVWJN0ST4EoEPI8/RI664J80jbI5xSK/UpHnm3gne7oovC6gagV8A0DxGjkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588484;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fMroyFe+TjhGbOBQPm+FFj94Da4NxSPXEtYSHpPomD0=;
	b=zQBE/hGW3ieztjaKlJGM2Fagn/N6wwe85DXbA1vX+St67BtXUsG4Fwht45mYC/LOVQpv
	 5HbuA/VbxtIsfV2shue5BmVxfqSSJQgX+XwIxf8DLHxfeo/a9++dsNK6uESz2ji1mn0Vy
	 1PDI70gFldnG6KEaCUFUm7P9vtbQzFnT9hxuVu+C1bKuUgM4uJuMrLcLGymEBJOPtIv8E
	 AsW9x4dAAJiGUVD8phQ1/L9Hu9NTjodcIZEeWPLZq+pJb+c3xkx6b8+THrwWLnCw7RRHv
	 JBoDAD8bssLYym/dHEsyebvulzNiMFBnOeKVZWoxsN8ohp/hVjHwTISqzL35I9wNhnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV3oKY0C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D15F6606A32F;
	Fri, 18 Dec 2026 10:08:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PV3oKY0C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E90CA1F000D9;
	Fri, 18 Dec 2026 10:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588484;
	bh=fMroyFe+TjhGbOBQPm+FFj94Da4NxSPXEtYSHpPomD0=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=PV3oKY0C1AOGiFoQdimUtFz02q0wrDih7w4rNPoXN6tebMovJLmOl9MC0VL8tCf1S
	 Z966pHjvbaoopzY/3KAJBG5MCS8VgKQlcpeZhbzj92+1F+JrIv94EyqFgxcEGxeR9Z
	 pN/UlkOTzIMKaaIi04XKv09a8DHw7X44l4DcNk9VcxPBmdh++GST42Trz2G313nUQC
	 l+GkouGrANhN4YrsRTHadaPgv447GlQ/ApX5dSfc4POBkOXMQp0sTDcLmeJOJ7eAYv
	 pt1kWjmr4C39ZN5JZm/7jo6cwT0tjJGaf1FYSOsLzWeET3X9kaghmBe3JnUmXVwCTr
	 qPIiSC8XrHo3A==
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 02/10] tee: qcomtee: Release input objects rather than
 input buffers on error
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-3-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-3-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846735.13118.9967122855252386520.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=768; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=fw1Akl1sNEJWXLzcAmwaHfOV91pL+Qinr5i93bv6HuI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWX8zKtxpuuK4Wcfph25B47rMZc2ltdds1742mSEkF
 lN9LeBtRykLgxgXg6yYIkvq12/Ttgn9qw21OsEDM4eVCWQIAxenAEzkYDDDX+mUGudQnajN0Uvz
 V0xfIZdrk39uSZLNlRk1bx9dUZSo2MXIsKvSdP2r6VXXfXcUdi87dDeB08FT5eD27PDlrsebyo9
 VsgMA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> When qcomtee_prepare_args() fails inside qcomtee_cb_object_invoke(),
> the error path intends to drop references on input objects but uses
> qcomtee_arg_for_each_input_buffer() instead of
> qcomtee_arg_for_each_input_object().  Because struct qcomtee_arg stores
> buffers and objects in a union, this passes buffer pointers to
> qcomtee_object_put() and leaks any input objects.
> 
> Use qcomtee_arg_for_each_input_object() instead.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-72f448a2-7ab4-432a-94c1-5a2820c737f5
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
