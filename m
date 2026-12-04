Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=65.109.113.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796407875;
	b=Jz3wMrZItDm1BiLkA/2uXxot2ik32fWQThNrSiwdE75uzaHSJvQcMTeK53MoMhHKsaJA
	 TggHgd/1QzpEbl5hTRkrwEBxikkrz9yrs71sj41PqN4HKR7wKIfl5dJ8J+4nHtYKy63yg
	 CfUJLyHH/6eLtNGFKVPNQShakbW/DGfueiPNQoDjgswP/xEdWgVmOjBwaBYIA3EYTkYBn
	 ZRtlWoJ2YmBUp89Qw4bOIecu/ehrpT+/moKRKAy0F3nfY+IRkPHUWoH1B7prI5AxEoEX+
	 JWyFBTX5GMpf/d3iRsh48zC2OFPR/t/9SJK3+khZNyvf15G9dWkgpEOfYJyYYeEQ6Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796407875;
	h=DMARC-Filter:Received:X-Virus-Scanned:Received:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=WuAuDwk9XzKghiVdyx+R9sJ14VhXscMzWH8iSaSpauA=;
	b=qqPvAKi53qs4UjX9Qcjv4QqqZ81lHN5d9yQQvrwLx1hdAlNMx+MHHOJjkYECqHh//HiR
	 A3hJuAv1GmCcBTAjI5WdZpmJL1nLWhkJlR7s57Yw4VNlEUWYySCGOOa/g5qwdYxLIubhU
	 jMwpYjmfcSh4C+ESWuX5iLrprZDt1xZ5CsYA5dym/OiwbZDzod/dgRZO8YR/HQAbaRyaj
	 EAI0b5/uLr08GVCXUbG7iDbAPoBEUSZoJqJLQJdG0oU//AgW2DfBP9X5XcvbXiHDyv6DA
	 4TB168SUXR10P1xJaEdorHwraj9Qeva3vtCc0MgMwirkDrNj+Urmec0YSFtU9y79bng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=alien8.de;
	spf=pass smtp.mailfrom=alien8.de;
	dkim=pass header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=QHCJRYwN;
	arc=none smtp.remote-ip=65.109.113.108
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 520DA606A322;
	Fri,  4 Dec 2026 18:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 520DA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=alien8.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=alien8.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=QHCJRYwN
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 9439F40E0219;
	Fri,  4 Dec 2026 18:11:11 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Authentication-Results: mail.alien8.de (amavisd-new); dkim=pass (4096-bit key)
	header.d=alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id 7vcbNV8YAq-K; Fri,  4 Dec 2026 18:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796407868; bh=WuAuDwk9XzKghiVdyx+R9sJ14VhXscMzWH8iSaSpauA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=QHCJRYwNzct9msSUUO5rvonvRVG+Q7R5Dgh9FILKlu8I9+YRT/cG5jqU7u9pkiC9m
	 a0c7FWO//lTRNJctLyK1mUwMdMwT5Dd64nDX+yeb8a4xAbX+jspS7dOmLSL2H42wjI
	 xtJBSSAtjhKoHiMW6vdVVmje3linyRbp3BAMMQS5yLq+SaUQToG5NKk7RzdtALYm4r
	 /G2aG3kTU84YBhMEnWNUnvswPELTEeib+cwbKPyZme6PsebTGShSa5ikIjGdS0t6b3
	 eWV5QMuBYtBhmHHXx7U1bsmcCqARZR0a6DCILlgR0r9dmHPmNnssPl/LDqWKA68eMw
	 Tv1Lr9/cnf2TICxq6prv0GI/jp4rfW03b7T4zheU0yUdc5LJ+KXm+fSgOF8t1M71Bg
	 9Eigm5roj1avPNYoPUlLB8QcHG164Wx05p9aOo7TBC2voq/i8Iiy/GoVWsFmAoYeZX
	 ka7E6LEcbYkvfAJXlwWzbFli2gbY1qTS3PWLBeod/qCjRhmzcAnXCMU2fKfkEZi3L0
	 qtEWQG6sOt6Wm6NvQQOtzfxHQc1r5xSk632G0cbdkqKedxpPGNTC8TIvtWFCo7K98P
	 g+/kPhaq1OH49u13fmZLOi4hInHDDiaq6hiMmL57qtTn8ANsrqFDyPMuo9ScNgvdzn
	 6gzIx/onbZAkDxxNVKzGhI2s=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 2478D40E0149;
	Fri,  4 Dec 2026 18:10:59 +0000 (UTC)
Date: Fri, 4 Dec 2026 10:10:56 -0800
From: Borislav Petkov <bp@alien8.de>
To: Xingyuan Mo <hdthky0@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"maintainer:X86 ARCHITECTURE (32-BIT AND 64-BIT)" <x86@kernel.org>,
	"H. Peter Anvin" <hpa@zytor.com>,
	"open list:X86 ARCHITECTURE (32-BIT AND 64-BIT)" <linux-kernel@vger.kernel.org>,
	stable@vger.kernel.org
Subject: Re: [PATCH] x86/microcode/AMD: Validate the equivalence table size
 on Zen and newer
Message-ID: <20261204181056.GAaxMCMDElIHxWClay@fat_crate.local>
References: <20261204093907.2319771-1-hdthky0@gmail.com>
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
In-Reply-To: <20261204093907.2319771-1-hdthky0@gmail.com>

On Fri, Dec 04, 2026 at 05:39:21PM +0800, Xingyuan Mo wrote:
> A container whose hdr[2] is larger than the file therefore underflows the
> size_t and makes the loader parse memory past the end of the buffer. On
> a Zen system a crafted kernel/x86/microcode/AuthenticAMD.bin in the

Eh, if someone can craft the blob, then you have bigger problems than this.

Lemme guess: you've been staring at the code and thought there's a verif hole
there? Or were you having an LLM poke at the code?

Or is this a real issue? If that, I would be very interested in the details...

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette
