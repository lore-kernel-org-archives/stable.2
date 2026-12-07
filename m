Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638774;
	b=k0dYsq3dJShMM86STvKGr4tlqNdg+XM7V8+CeBz4RHqOk1tCbPWN5cwklzu6eXizMBut
	 HWZbBsmEMs1X2rlq0cvRSvJyPM2CN0VbZRGI3IrIi/P2BplwLxweCXoLVgyWAvAnrRxjV
	 zShrO9VJt5s06gAh8JYpvQbhTCyWcPuL2d3/3TR0csxHuQ3nrEnOk68F+JLKSfq2L1ujG
	 Hq8XILD5q4rSKkicedJ6p5pTe2zM9vUpCawfUO1reNvGBM0HDVcAfK0DlraQ/MDAu5HKr
	 Kn2UZDVgexYgISDcDtg2PdVct+ANhu0UutNVjMH+n/lF4ZTxATVHQ9j34uSSszPsu3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638774;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
	b=iADSNcsHE2riynIb0o9zae/OkQdGaJTd1F/69+asYXbD+ktu8hi9wrPTr5bnUhS8RDO/
	 16k5BgHi1PzFpu41Bpz69BmMd+E5OUMhqRE5pRYqO/Gma5DydiTuCpLOjn/LkbeZkpyEy
	 g8JQBMCFKdGwlNg3fbmPjbtZ9GR9Xu7pVsI4JXGYJGYvdhTKqUi7J4SNNURKZPXyYSQC/
	 MT9kSimb4N4MQ7cIpfDbLuGl0THD6Vo5OX+I3ECIMuvkP63dj1PkiwpsybcMYl/aAWjpN
	 yeWytQFAk6KNo2DhGM93pAvGDsN3RlpxYch6e6RnAIyoQR/lSVBTh60oeq6XaiAZn1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeWNEr01;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B861E606A31D
	for <stable@vger.kernel.org>; Mon,  7 Dec 2026 10:19:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B861E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KeWNEr01
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3873d290514so481494eec.1
        for <stable@vger.kernel.org>; Mon, 07 Dec 2026 02:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796638773; x=1797243573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
        b=KeWNEr01Jg/DnMbogbsIsiEKjhM16vFXI6SrPq/A6KsUEWS3/H4STD0fbcmBsBob7C
         aNFl88V6Nql1K9jBptJhKbKDVc0FqBnBfFwBfZ1CWhsvl63n29ERk91L76Ihmnl3a9uv
         7RdBYxWcsolBRG1rhYPQFDu77WEpvggPO7Zk9jo0g/DUbvGXTqRHDTm6KhyqWNF/OZFU
         Eqvda0fj50hh6sAddq9booc3nt3CxWFiA8XLX5ckr+qvnk223BSC5FrcBgQmMCBbw26O
         H8lNrCwMxFYCXA0Fezw8uUZeuKOAwZE8sf9ZZlSJs04Lmm0EkRuGhpp1mdZUZYcd2XDU
         kHow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638773; x=1797243573;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
        b=jZUdovzxDrqEbjsuFaPZFzWgsn/FjJjkbzKKN+op0sesPlGtptkeIwGCV3iz9z500h
         PdVmHsjlw3DBw0hBMgb4gKfJ5K678RVot0kDy8jpOTvWCKVeQFPIJe0CkMHCibnlhvgu
         wFXMGocahpA7VFN8x3TQ7AjsRcnvmcBYIBh1vvj4Kf4ULqkZhbCQ8DxkBfoTepwVUOOX
         zkvmgHTthap28ZlB3bUkXoO757Qa3jNNYuGaZfsoXYUIFh55qT09ST28isqFy/UE7cuo
         TLV6Wkc85Gn+iikAuZxoD+xLbTV4ubKqFYdEH/aKW6NA0uD1lQeaVHZi2DYYNUnJhuz+
         l1VQ==
X-Forwarded-Encrypted: i=1; AL+hErHtxUIZ+lKwd8BNohOZRPrVEuzksaw6f+BVdeMHQFTLJnKaFuC8wiVe5DZ7g4KXtZxGxuG/kH4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+8zgZ55dI24YSdgM0PWnLMvl38vnBJcyNef7AMt7FZrBxUiXKw
	94o5VKh9mIeyMLwQ+a14/msH66C2bxW365VjlJrdXCCIku61H+UqfCRm
X-Gm-Gg: AZFdTZdoB+LpV0kZ969HYyvyFB9CyQgGAlMnYqed2yo72W6K+OtrGt6FPQa/tVT2QFa
	WbT43ThXZSGRSHrxoU45kjsMBjXHF1FuUpSh3CbULh+ZVCkEYS53eKCXivYvZHf7xQsIjdhlbmt
	F8kMIh/fmw1/1qbJCBFwnF2g3mrtU3le3oWKTo5C0OxoTHaxWb4zAdymeFbode5RjGj7HxnemgS
	o83yLt7FQYjO9cUBpunV/7BFN9ewz0Ecd6o2/5qepVRvhKgsyq54sNHYmqD9Yz599YthLV4RuLJ
	ecAfiVmYQIIluM77oyBO1FsOS/FrXoQEKiDxogNTJXN+G+ovYF8AUjPZzDi0UK4UisM+8UrK1uc
	9pmjFdVxojScYO9Mwv8NiGmhfkOIHJMS8cs238m6s3vetAE8TISum7gtxzKQD695wzuWQp03dFi
	lVRl4SUYHwa+L5p88W+baBV7YfSqzkclA8ESlVKO96Xw2d6dWFdCL8H04GuEnAbI1HnRs5mLYit
	RjOa3vGjYeLiSSnO4tZZ2qMQj9OASURjHrwWhUeqFMk0hnrDh2972OiPi1NKKJOIw0V5NecVPLT
	HaZ2R1LVY1dngy1WTWg+nln9SZd0+f6qoEMH+WTKZt6TxplBppGWKQaQfUxF16UWlDrGr7hy6dz
	dl6Z/V+ymgliViAJ3m+VSUeBAOvZZlHIJBTaCJpE+BmBS0otPZjsyKuc+7bZ0jn9Bpy5LyrEs37
	e4tHiwzGrVM0N3GH+Pl4rYV3N8kWPadh0sl08Z35+f/ECdJBUcneOiea1oj6wqVMLc1KM4SAgJV
	Gl6zcn9Iws4EMBfVjZMB+G4
X-Received: by 2002:a05:7300:4718:b0:36d:5fbc:8c8d with SMTP id 5a478bee46e88-38760710baamr11040160eec.2.1796638772691;
        Mon, 07 Dec 2026 02:19:32 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1440:6287:3548:2f5:38c6:3cfb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm39615587eec.15.2026.12.07.02.19.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:19:32 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: ukw2d <kromerx@gmail.com>,
	=?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
	=?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
	Rodrigo Vivi <rodrigo.vivi@intel.com>,
	Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
	jani.nikula@intel.com,
	julia.filipchuk@intel.com,
	stuart.summers@intel.com,
	intel-xe@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	regressions@lists.linux.dev,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
Date: Mon,  7 Dec 2026 15:49:20 +0530
Message-ID: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
References: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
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

Hi Vlad,

That variant is already posted as a follow-up to d5b0bf3f37f1:

https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/

It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
so the CPU mapping is write-combined while the GGTT side stays uncached.
On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
Intel CI has not run on it.

It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
to ~0.3 s, a Tested-by on that thread would help.

#regzbot monitor: https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/
#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Navon
