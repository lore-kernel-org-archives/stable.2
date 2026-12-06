Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796580518;
	b=LRMIwaFmeClYEeBNXarm/HiLHu9wDbkeMuhu6MP6w5IaIltqLT00h4/FanwE9QNfqfbi
	 melZoWc2ABcCjlsSGtyjWPgy5f56V3Y2YM+V5TWTcxw44A3xguYd96gOQswwPabDw0NCg
	 EQdrMnSfshODjrrteUo55rBpLhuZnAV0Og2EZ1IAL/j+hOVhpYgwWQQPsxPo0VJeeu4jp
	 iDjSsRuaZzkU0grdypPwZ1GFEUqR8CW6RLGK6CDfDoxw530QYHvDyVlcV2V7bk9HsKX3S
	 G0oU0Lp2Em+1m89DqOoS8JnoMEhwFqPHjS+lhwYuq+EsY02nc2J8ZqZSqZX6tkvgQAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796580518;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pWT4UkUIs7Si1NZFWWN7peVrxjU3yiTdLyyavq5xj8k=;
	b=J5ChmXWhV1Za7d9VhNYEe56xKbi/AcX45H4/5ckxBgv/K1zVXQW/TUNY6jUsDEMardXP
	 /RCCmIRKhtr9J/QSxjm6pWOy0a1OZ4IFJhs0ZXbyYNbVrRCN4yHpNRZFQFLRiDZyvC95M
	 agviNZZJ8nVUoUPQyOzJIX/1aGPA1E/zMVKvfnWxn7SNESCog+xYd9q7WRbsd9N+RaoRW
	 WVJweSeauC0Wzb0g/GoVqi7+pRAeMaos6KIKNO2OXrAHEOu4RlS8xnE2pLJ2W0lGuEKV7
	 hBwtKjV5mZz3+G5Q229mXhr3QJlduI9kKS2Bujya5iNHLYBiTVM0F4U7RUtxlMvm97A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=G+5yncad;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96CC4606A31F;
	Sun,  6 Dec 2026 18:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96CC4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=G+5yncad
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id BCAD740E0252;
	Sun,  6 Dec 2026 18:08:34 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id X7mBWEO5_Q_N; Sun,  6 Dec 2026 18:08:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796580511; bh=pWT4UkUIs7Si1NZFWWN7peVrxjU3yiTdLyyavq5xj8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=G+5yncaduap+8Ova1SY9+YvsJ7UZO9z2IyGihDgcrNZ8lx7QCHnqkQlj3q9WOUku7
	 16RxVcoD7zb9TJJMYjCV6h5UTY8c3sSWzwFOftbMrKmUurIJzqPFQXL10vtvNk41bu
	 s/Pnch0y/D2e8uFL5SNCGPFtQwogLWePg9aJ/4BIXaGZDsyyFKH3Pr2ePB9UdEUb2i
	 FtieXsi3mbQFcp7cu4DUNlM4UEpPNPOcRjuo7ly/PoejHYG7iZyh9m7dhajjKoUEX7
	 d3LNljdkLhQYahPc7qYobC3Dl0ks2t7CT2fmjFCQmQRFKnsrW62s3DqvUHWHKVqFZc
	 bWp+Abz8nK4yt18BXHgW9qNHnIC+pG3mbM7CTfYQ0n7S6Kd9rl/hMVQkZqzXan2+Es
	 9XvAunYBNfZEVcqZDphv4aoaBDOy0tnf75unu1Jc2QEnQdt2VSUGmSjn5yzMxtFAGx
	 95lHzzqPX70fPPemN4ChDgmQBnJJO2gcEj0L9bPb3QiKVHchKYsW6MajkUASQB3dsk
	 D3XiIYHRoi2dZgRqsBb1sSSJtN7yrW2td9GOzNQ+/nLWWqNKXWWsB033eMvovGMCkU
	 EXJEb9TKD5PokmkZK/y5YjI0QFAAXLaVgol5v+9lI9lDk7Dj7Iejj6PMXYRWjuFN3s
	 j8B9wJpr1gdW6f4NUKql4IWI=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 1928E40E0222;
	Sun,  6 Dec 2026 18:08:18 +0000 (UTC)
Date: Sun, 6 Dec 2026 10:08:11 -0800
From: Borislav Petkov <bp@alien8.de>
To: Jiaming Zhang <r772577952@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Eric Biggers <ebiggers@kernel.org>,
	"Chang S. Bae" <chang.seok.bae@intel.com>,
	Andrei Vagin <avagin@google.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] x86/fpu: Disable shadow stack when xstate support is
 missing
Message-ID: <20261206180811.GAaxWki8-41P9FTJ68@fat_crate.local>
References: <20261206045505.4051381-1-r772577952@gmail.com>
 <20261206052221.GDaxTxDWpaZvC_TQlg@fat_crate.local>
 <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <CANypQFZLOLsk0Y+SHmMvnD1gxNJvHa09mpkMqpb+DrVFU0y1oQ@mail.gmail.com>

On Mon, Dec 07, 2026 at 12:49:25AM +0800, Jiaming Zhang wrote:
> Just to clarify that I didn't use a contrived qemu CPU model. During
> the reproduction I ran qemu (8.2.2) vm on ubuntu 24.04 (linux
> 7.0.0-43-generic) with Intel i5-13600KF, and below is detail of qemu

Can you trigger this on baremetal?

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
