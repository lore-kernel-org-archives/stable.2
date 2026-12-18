Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797629163;
	b=17fapCoLtZraKj8RQKzkDAjK3WsDlGNib6X0hVAB336PfbgIBEWQwa2R9+BMPM5XzG4D
	 oVbZXiGKbK5DWuWDKQrfPshEpZak1Qo1t6rugnEezbxknyRIJoUADtujWsvle+okgG385
	 VxvAQbz+iUhYOerhNcDo3s9HKTqDFDv2v7ehp1vEQui+XmojXxpUXUBAlj5MyXcGAeG9z
	 MxZ8YtrfRx86476rpBW+laNbPcOIQa76kzctdFjiUz2dNly4UHBXUHcGweRGzY9p6DNXT
	 qGhPF4Z//ybHttGPduoO8SdWeGzBcR7Ds7rln4juGJx9+i7Ugbjzp2ssux9d0L/o+fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797629163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
	b=DV0jG8LvfHSSSuDSOmCHcs30OGnYr5xSqyowYN41ZcYiP2S5RxEBh21sSt7VqAFtc1B7
	 rbZ5OOm+8hbFwQCw7ODTqtKwCFs1Zq8azEqRDFb6hIlJ4yknIWmF6vTQPfhdYlUevw2Ke
	 jQ46aQJdGrF5S0aT+leTf5CL9fsAk3+yBmBv7kra3jbmc8CIAXi6wlpVgGNS56/nsiNqO
	 M21vBIe0fG39KQls3lkLrulBj4eDG+Muh7dXAvSGL8wjCprtcqLlO2C6JDGeNRyzQql3y
	 Kd598PZtyRDBwsnaa5VqJtrx8gY4WRZsBFW5NkQ/qagD1eL1Dt1UELe0KQBHFP0i1xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3ZgXPR7;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B70606A32E
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 21:26:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B70606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b3ZgXPR7
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so818447f8f.3
        for <stable@vger.kernel.org>; Fri, 18 Dec 2026 13:26:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797629161; x=1798233961; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
        b=b3ZgXPR7FIRQvOIciyHKdP3U4HHL+3HWFmCkW9pOyu3miafp4Dt3UxPfozMkV0mk5D
         CZU8cY1yZXS9Nd5/5/WnL/QiEdnj0fL6yw9uv7DgwotPrvS0fjjOztOYbTm7qEKvl7sy
         QO10285An8V3Ii4O68Oo0offTe27DNBOc91sfQg7wOwFkb0ItQ/kOeJqKiV4OaetY6lj
         w9ZqWHsnNcz4F6S/sJ0FfDG+vRl4toCpw3f7jzZw5U5P3jJplLbDbiYVemjlJOW0h6Zy
         T5Z+D61fgYskRDK3TEUmlWYP3xvOHsya9VTZWPtM4tJuKCjySyZ/7FjJm1fDUTgAuLqN
         W3sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797629161; x=1798233961;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z56T1D9kP2JLMfvNxEr4V+ibcqW0jS7urOD+VJDmFW8=;
        b=bDslcmJf8zCSmW+HJWshAU36Ap1BElrlk+D6r532u0h8JO2Fhcb/ZeyCouQzvcCFqG
         L5YnKi8qoyDdUALRppFKFtHbCLyj+Om0PEDHZHZYbGKBExBEyDigFLg05qToEVm/lLQV
         1G2haOJZB78eKvdJpVxTkwdTtO22FgSZcN+t5pG1XTlbR/UfSM2TCaf80SylNyB2cwP2
         cpXaJbsU0Zat8z5hkDw9rK4AXiczPpqsmjy8JXYvGRHUy/projiXDxGjNv8tNHA22HSv
         PimQ1LJFFsmIAc7bXBNg27y/SvYM2mgX1RwrAe0FSQENF7Alrk4q3MrDL+30ttsdkiVy
         yT+Q==
X-Forwarded-Encrypted: i=1; AL+hErH1AFK72rZZgBL3xoHoT/IFfuX3ituCqTrV773XshmdyfvkZCGI1GpZdvJGzT2JeUpc7AgG1Nw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8WFLN6evMFiWem7z+vfh6UB8I40wIim7SwzAPpg9ac+NQkVK/
	/h4pKx4jC7Nwp7MoOieajxszZ6BNmtMYZKtmltdzJbrCZYFvSiPIBo0=
X-Gm-Gg: AZFdTZdWp3QwWslHTeNa4znw0cSnw8DzAkXV4e6fyo+MZEK1RwSPANnqjC3NlENT1ij
	Ja1H+JfiYFi/PTKVC+tB7qApc2owrNnEfISLPGILs9fkDQp3joOMV/NDHUf2bz5ks/XPEEK5qjn
	ZvJuIjhzV4VS0qpzgAyPxfWe3/dWQcJw4wD+NP3mKMGOPSF3q1aJ3+EpUGTpATzGPZgzvao9jAz
	4qtaabhuTxHxzYtv4ZfbaP2GRyu+BGpn/+UsozTA1pG5GQ+C50R/84Fnb5hmnjxUIp6+jSEJYS9
	hTAezk9vdsS97srv+QwVNmG0XPjKXDOh17KZsMdZTD0SsqExV9HHDbFgX90vczBKBymQZIJ3vGD
	Q0EWk2/Lal14sc7GpLfRhxpj+/La8Q+mw1bjR82EQU+x/cxEYth5MXfP/Pt238UNltozjv+qsYn
	qgZ+2rIaHBhSDddaIIYjXwqwxbaZi0LedVX3EnsYm1TUMS/VH9MlWs39gbCvQ/C2C0tTF4ntTfS
	bTFa/vgl0TLRSdxtUqsO8HizUVAuvpH7TAARKB7974bcb+rVUDB4waYZILCCUCF1iV3qXp/eKa4
	/pfs7iltLSxMViGUHDUZnWb//uf4zDlshyFg
X-Received: by 2002:a05:6000:4911:b0:4ec:39f6:ade3 with SMTP id ffacd0b85a97d-4ec39f6aedbmr12452904f8f.37.1797629161127;
        Fri, 18 Dec 2026 13:26:01 -0800 (PST)
Received: from localhost.localdomain ([2001:41d0:303:db6b::])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3280b0sm24142292f8f.39.2026.12.18.13.26.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 13:26:00 -0800 (PST)
From: Tristan Madani <tristmd@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	andrew+netdev@lunn.ch,
	maheshb@google.com,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	tristan@talencesecurity.com
Subject: Re: [PATCH] net: fix xmit recursion stack overflow on 32-bit
Date: Fri, 18 Dec 2026 21:25:52 +0000
Message-ID: <20261218212552.2933964-1-tristmd@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261218101649.6c67eb23@pumpkin>
References: <20261217152434.3619277-1-tristmd@gmail.com> <20261218101649.6c67eb23@pumpkin>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi David,

Agreed, stack-remaining would be better. The recursion count
does not catch cases where you enter xmit already deep in the
stack.

The ~1.4K/level in the commit message is from call chain
analysis, not instrumented ESP measurements. But the overflow
itself is real: on i386 QEMU (Debian 12.15, 8K stacks, no
VMAP_STACK) the kernel panics with "corrupted stack end
detected inside scheduler".

I think lowering the limit for 8K stacks is the right minimal
fix for stable. A stack_not_used() approach could replace the
whole XMIT_RECURSION_LIMIT mechanism but that is a bigger
change.

Tristan
