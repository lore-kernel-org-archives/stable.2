Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944262;
	b=xdZiEzZi3lZXt+DIe4AJgneSvwzInRh3w0nKJ7lBBBO8meyKa1SBEVwlQPz1Tn/pdmQt
	 Lqkhxx0s6EFPWlK6wKqEVmoRUrer9mTHuRrer0EBzzjfgZ3db8k2HzLeObxMB0Y233q23
	 oOJ1w6atD9I/I9Vh8Aag6Iy3zMrZwv1vR4dMSt2DFfc2CPv8Ky6xbSBVBAF09n12p5xta
	 OBQ0QaFC1eb+uUHQte4OyQmNMCur+RMw5XLpukUtcgG83EMgT5dkeeDYeBJgvJt0NmiMB
	 HbyllY+8asEflzMsV0D8M2kEb4F0DUEA2ZWxTuye83FMoSey+4OUXuCjqkyQv/qXQFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944262;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=1OuYC/+v3LQ4JvjR7q9WCH5VRW3IrayeGe9+5OAQxuM=;
	b=osz9AhkXotUNuHBbOGycBMitd2oFp6dUTcV4G+IosAwyZj7MgmVRiEVGopSWQsUybdFc
	 oGHg5XgLlFseG8jYuxg7KecnInzhxceEsWjgcz35Lww3qdmakq855glbhaR2uNAmBPX5T
	 4/loWKOw3iDB31j72A7rtCSNss2lYLmlZ9QGjh+NjAj5NfsDqsvEn0HEB77gBlRNFaw0K
	 GjBOFvdzMegvTcuDQg69TAqQUV8LXpC8pRrp7oufdmoPs9zJkucV5xKMZNtT51FzMbwHI
	 80CLyliOvPQ6rJKYg56EL6Yo7jZuvvMxENNazsztUykQqBYWIhd3DQ4wThYm+9DmVgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=j3UiN1B+;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05117606A334;
	Tue, 22 Dec 2026 12:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05117606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key, unprotected) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=j3UiN1B+
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 4394940E0217;
	Tue, 22 Dec 2026 12:57:33 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id amZ4tiTZul2a; Tue, 22 Dec 2026 12:57:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1797944250; bh=1OuYC/+v3LQ4JvjR7q9WCH5VRW3IrayeGe9+5OAQxuM=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=j3UiN1B+1Kyzq58C4O5eeXUhkYV0g1ahydH0ufs+QsF50xW/clPHI7DxYaG5Z2qU9
	 BYQ+TKXxHZAe2mDRfqjSgkuG2mvwS8V1HhoH2euDTbbcXfHaskqnQTWLuhGYbVXlap
	 9XSxQglruYS5kJUZAn45BlOXe1O1sK4pEIvWLgcP1B0qtgb0Ss+7UGlZJ2MwFPMxUo
	 jVUltC3RyrMZ/wX3DSBrnehg8JtgYUnvOIV/x28jcojne/2qCtUonmMOsGqYjk2hdx
	 N9SVBwAjpk1rAhoOPD0xDniI8/3YNNzcFDpqyHHns5OqhyiUAGT1cfYCs6uzIwZSgN
	 gTnhPSyaEHITYVppu+pUTrAYs1ARaMRjwhI14a0z2VulxjRpAaSEaIxvGflTeiyS5A
	 w+2T/a7RxziTeCcJlrxLfyWMauHT7Zh49EBJfgcLkVvLLyOGJ/ZbUsrBepr6TTQliG
	 ewA08SaSzIfLJLKowbalJnmIv/5kOhCU5c/UN3HCIkbmBYlxp7vAssdEJ3yGhnvwuV
	 I9JSsHQlbBCdMv0JljF0C9ZWczyfcNjBKkGqjNAeQm8PN74hlVEgxyn5UUWM7NHQMr
	 5pfBCvWkSkJUoBvsAt4qfj+xv44tbijq9iqOzAMpSb1Hi7BjVxAv80mOROdXIrw3Bd
	 8WJ0rz8b4OeNkJeIB+/5BBW4=
Received: from ehlo.thunderbird.net (unknown [50.213.31.62])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2D12240E00DC;
	Tue, 22 Dec 2026 12:57:21 +0000 (UTC)
Date: Tue, 22 Dec 2026 12:57:14 +0000
From: Borislav Petkov <bp@alien8.de>
To: linux-edac@vger.kernel.org, Shuo Qin <23159100078@stu.xidian.edu.cn>,
 Tony Luck <tony.luck@intel.com>
CC: stable@vger.kernel.org, Bin Yu <byu@xidian.edu.cn>,
 XinCheng Wang <26031212453@stu.xidian.edu.cn>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] EDAC/x38: Keep the MMIO mapping in private data
User-Agent: Thunderbird for Android
In-Reply-To: <179792493703.12556.8004515287966239268@stu.xidian.edu.cn>
References: <179792493703.12556.8004515287966239268@stu.xidian.edu.cn>
Message-ID: <9A66D660-610E-4F47-AB8F-15BA402DDACE@alien8.de>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

On December 22, 2026 7:35:37 AM UTC, Shuo Qin <23159100078@stu=2Exidian=2Ee=
du=2Ecn> wrote:
>The X38 driver stores the MCHBAR mapping directly in mci->pvt_info=2E
>The EDAC core releases that field with kfree(), so normal removal
>passes an I/O mapping to the slab allocator after iounmap()=2E The
>edac_mc_add_mc() failure path has the same invalid free=2E
>
>Allocate private data through edac_mc_alloc() and store the mapping
>in a member instead=2E The driver continues to unmap the register
>window, while the EDAC core frees only the private allocation=2E This
>also preserves the existing probe failure cleanup=2E
>
>Fixes: 0bbb265f7089 ("EDAC/mc: Get rid of silly one-shot struct allocatio=
n in edac_mc_alloc()")
>Cc: stable@vger=2Ekernel=2Eorg
>Co-developed-by: Bin Yu <byu@xidian=2Eedu=2Ecn>
>Signed-off-by: Bin Yu <byu@xidian=2Eedu=2Ecn>
>Signed-off-by: Shuo Qin <23159100078@stu=2Exidian=2Eedu=2Ecn>
>---
>Built the patched x38_edac=2Eo and edac_mc=2Eo with W=3D1 using GCC 11=2E=
4
>in x86_64 modular and i386 built-in configurations on Linux v7=2E4=2E
>DEBUG_SPINLOCK and PROVE_LOCKING were enabled=2E Hardware testing and
>runtime validation on an X38 controller are still needed=2E

Driver is an orphan and you're wasting your time=2E

--=20
Small device=2E Typos and formatting crap
