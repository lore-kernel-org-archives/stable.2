Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796050706;
	b=FUVu0lW9HXEfPrYKaee1+GLEmjK1coL/S7xj86VX9Wj0w9ZnkUksHoyg4wm0etuO+71G
	 SKijsKGH8eRHWo/3rTZppJjBBh/nIdedCPIjiHW/Hp7Pe2imENOwjTYX5jEuIOaCsY4vP
	 /mXK7Al1jo3U6Xm4OySFawJJalKAtzYw1NS/Sk5guUIlkMChgjCU+dh4EddAOugN4h1AV
	 yw6F9vwIBEwLOCUInof8myivChCHNLkCOoxk2ExBgXkOMYPcNu9YeLu1RpKbtC4kEPCVa
	 7fipBQEFf+8CYoJJPVrs16qXxP+RM0P8D/rws+FWUTxNEOSeR53OtHHs57U61BAMMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796050706;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EnbL6AhQukIh2PkbFdLyaTe2J41pzAH27/9uWKDgJ00=;
	b=WfTw+yZXNqjpj2qvMhQaL5qMpSLEr5jpvCET6jGzEE62vLSMqAt3/4s6oXt51f7oHdio
	 6V8dLiWrdWc07F+dee5CIyaQ7aMk8gAcgTCEIfi+q6KohCrC9fptsnLz5BfDq0oeF9Rns
	 Fm0GeqUTBqIU1aEpu5rMdPHHG0pk3uARriVBi24xx4A7d8nEomsfDHUsuP0CPq5CXXve0
	 h6xjZUa9TKXMF11IhsFQ4t8oigjXaE+/goyidSlikohavnF3DaCyZqxzuqL2BwDIkFkv4
	 z9aR/hpcXAaf5shVOarWhvxv4IMhC8TfC1HbNxe8f+/uv8+rYiMgM4g4R8BLkSGHzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAgdNsD8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 924FE606A31C;
	Mon, 30 Nov 2026 14:58:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EAgdNsD8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A821F00897;
	Mon, 30 Nov 2026 14:58:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796050706;
	bh=EnbL6AhQukIh2PkbFdLyaTe2J41pzAH27/9uWKDgJ00=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=EAgdNsD8PVIzdHxX5uHg+8OIukOm53Md86W22roAzwVjlpzGfzEGj/qcsYQddeamN
	 Gv7sQz71L4CTMSqF73v/kDKMtnoR3l8fpCf2uciPU99xyTY1FGDZaUgcqLptNnqczD
	 HELvj7KyVsYE6EQELEtGBIVanzBj2EjibZATuR/jzsf+ofleiTeIuYaBr6ZDztam3J
	 nKLmyFBvXIBnUJ7fbf49OVC51u+Qk65FFOINvLVlEdtxqvrSLx2DGXr2IvMZUyEi8S
	 U1731JWyQ2ScZEmiGijaR7YsGDg6wJ4o6zj0SllaL3CiZ8QdoSIlrHyG18BKzi11lQ
	 rMQ6q6yWQXI8w==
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
Subject: Re: [PATCH] media: venus: hfi: check the write index against the
 queue size
From: bod@kernel.org
To: Maoyi Xie <maoyixie.tju@gmail.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, 
 Bryan O'Donoghue <bod@kernel.org>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Stanimir Varbanov <stanimir.k.varbanov@gmail.com>, 
 Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <20261119123552.1378131-1-maoyixie.tju@gmail.com>
References: <20261119123552.1378131-1-maoyixie.tju@gmail.com>
Date: Mon, 30 Nov 2026 14:58:21 +0000
Message-Id: <179605070171.1329975.17834121289726128251.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135; i=bod@kernel.org;
 h=from:subject:message-id; bh=9pV2ptrUqMeaUgyC3Qk0x5iSSccGm2rCwEIgIni6xL4=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDY8N1BueksSa4L/QrU6SEIPs7JNuVQ6UZG41R
 Hwltm6JpkWJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw2PDQAKCRAicTuzoY3I
 Ogn9D/9DmAQ+Mz+lRw0kQW93vjtqUOkxTU1dWgi45A2GpFPQrTP9UyhtdfVfJEZua8juQRjVVBh
 iGzwG6WW4MB8VVVKMgGmsPyppTuNuQ2cUb6OA6Ph5WWYslpSfutfk01yqx8mn/Z/3t9mkyycEPt
 trn4rwnVZMlGL4Hk4v973Oj4lJJbWFedtQzGdsdmsiRK+3kHeP/EXusrGiKy7gSTFtHGa28rNJ2
 vOmJnPZqTBjMCtLN9HgxnMVJNkslNjS3g+03OKibkT2/Gx8fhj9arUK4QLx/ptcT3mzZ9R8swLm
 FnePTKcnIQgA9hecZEP0f6huRl8YzwUKja7nVsFxwjcDwuWLU9cGyHF5VfJ/F7pQaqI59Zj9v+2
 MTEIQtmdr0oP196DgU5PWouHw/J0DMDH9HqKhL4P38ObXKEZYUCDQPMM9sg8+GePV6vCsrjcKTW
 p7WlX4z6FZUopj/s1ybogJMbhHvi3qJMBL88YGcPWDWor53Gf7er+Baf25cI/4kkfZG8Uzc1m5W
 uywXs7FXXftklJMLpAJwMeu7Vu0SMV97JHvAynI/8XkOwuol5yetyhP0pIkRMG/9u8RZE3ycH5k
 a1lPM8pTIuSi/egDLEbencleXlDGdkybIjpqNKcxhumHi/zwwM8sdi6HQP95U4k0b88q1lbhFiA
 LoMVr6gQrWhNASw==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-19 20:35 +0800, Maoyi Xie wrote:
> venus_write_queue() takes read_idx, write_idx and q_size from the queue
> header in memory that the firmware also writes. It checks q_size and the
> write pointer against the queue memory size, but not write_idx against
> q_size.
> 
> If q_size is below write_idx, len in the wrap branch underflows, so
> memcpy() is asked to copy almost 4 GiB. It reads past the end of the
> packet.
> 
> Return -EINVAL when write_idx is not below q_size.
> 
> Found with a CodeQL-based static analysis tool that we are developing.
> Reproduced in a userspace harness under AddressSanitizer, which reports
> nothing with this patch. Not tested on hardware, only compile-tested
> with W=1 on next-20261116.
> 
> Fixes: d96d3f30c0f2 ("[media] media: venus: hfi: add Venus HFI files")
> Cc: stable@vger.kernel.org
> Co-developed-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>
> Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
---
bod

