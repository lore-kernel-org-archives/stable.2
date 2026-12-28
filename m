Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443216;
	b=zeCwRPDWssG1nguIl2S0UYi4dLYlLx4AGyeq5K6rwdv8Kurm5HOSSz325pblBRK5jmaN
	 /P+8RKzeUvFk1WvefSYPodMWdUJB2Ke7mMeS8QTcmNniMyTUO62yB1RFIDbjxUYcJfcx6
	 ZtqdIVmEaBslhT+M4M942HWhk8TFhudayQz8B1hfZxP+OcTB9u4oTXqpWy2iM1UDXAUYd
	 7t0AqhC3s4hTpmDU/toGIRqr3Apwd3BD5ifP6ZMtZkuCXLa1/5h9pUoU7t+yE5UlcDSK+
	 sMbO8RgzaXLK/iirMhr0tszbbjAwm+2G6boKcHaYOQQ0fc/Yr51KsmGoVIa+tk86LSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
	b=MM5nvWTHanSihnOdESo5xATWgPqIpiB1wQzQu8y3ykzbw5p+9GrRGIFKj126h0ZwUguB
	 Ew4EGJPzAXyxCN1xSr0LMB0D7Mv7qdgZl5RuRgnzmUV2WOGgyLDKoIc57DFevOkkbeMcu
	 yNkUs7A+ATb2uxGYbofQJdTnDKGA7MPF0L3nGqSuLyFYfjaVmm3n7oJLTjh/t9g5kW9AN
	 STkU+M9v3iYpJxW6W6OKeOgvn0WfUAvf54WW/OhqlQ+Lr2tdOOcowMfkzUeq4ATicY9tF
	 jD/j+HGtgmp6WH1+itROSvY7+PglFP8EnM/SpKtAutLlutfIw165eVuQw9tWysSVChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D57F606A682
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 07:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D57F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Om+GLlOQ
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f16f23042fso68254f8f.0
        for <stable@vger.kernel.org>; Sun, 27 Dec 2026 23:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798443209; x=1799048009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=Om+GLlOQJS9ab4ERmafqBdICyJAkBQ73zLCE8yX03rBni22fpbeMFM4hpvewggKn6o
         KzGx25r2HjMQqodF5ludiztgSmqQ0mhS+wa6WPqCir9eHaMkKxmJAQm+yyOCd95WUnP0
         Lb3sTHrtyqgFhSxEDmc8UkG0o8mepcM41Hp5/kQnoMPK7bhNAUjzCvBsS7znPLGYQ/hW
         OSSqvmjU5E1p7e/jIL43Fui7RdYpHaO1vuNZ9/CmFdU755KK5fSUiPiPlNym3DIvLN6X
         a/uxegnbRF8qCeAMFZv8VpWTmzhFyqMTlV+25cEkT+GYmxz5ab6X+F28f/UMeIMF/tvx
         UmjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443209; x=1799048009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8eCVPjacsUVhx08t+UTyGBt/CmAZSXi5SjLtEF2Nedg=;
        b=JDz73Mw9BWJjwpWcmutF6YCatJA4vfHLmKSbZ/AQm5yX8Ro3zYp4mVXgdsLoeZpOZZ
         Vrb2k/38I3JZ+Gbx8uSgwmaJ1t1YX2buehRxpfSlFzB8Lxps8bzNz45kD5+dtsL+GkMc
         ZwcPKoLTmagHov56dZrCwd2vGe1inJXuWtlNAghB5e9Nxy6o3Lb/d4Ir+0m6qOQAow1a
         amxZ1R2dvAmqgmYBhypNrHT+8rgqmos7zv+Z6jEuo4QWBupNFZVe9zj09mqbxtGNvFQG
         6FTlXQJIKT7obXZymHt5E21q1Bhk9Pk97qZeOf6cUS02477kddnY6WwwVluIPeQ/8cuS
         0v+Q==
X-Gm-Message-State: AB4q+uFAZSbx5DkopBaoQDSFEtBOqlK6fGQmN42CuWGeC9+tOAa8lLff
	a+dozWJ2ESoxCGFI4OHwdRzyu9vW06Eb6zGX8IAgnFI+K/s6KC6GW+6bc6VXRShMkmQ=
X-Gm-Gg: AZFdTZeDQm6Wxh3ANC0homnQmt1IGLltk1k2bNGZ5qHYXL+sODToSZSSABwNCeA+nxX
	U1fUxsZyXK5b90LWh88jXrascOFf0bdh/zHgX3XFqXslnYrPoilvZXj1W6gUP0ONuewixRrd1Ve
	DC/aCMeZcLdPFQTmrb17vhOLvdQzapt5EWWzCUNy8QaL7lAdtPB7qFNpcOTDHnWmEc9dnaQ4bNm
	Ctw61cG7xFCs414B8ES615kl7+1bl3YJGQU44IwcQnPTvdpPuRMcxysa0dEN4Be3L0zPn9DjtQp
	//ER06M+Qa9sYPM52AwNY9ONrN9/xfpmnPq1J8BdW4Q4Ir4NIgTq9C6xNSA3OcgDLXHXpxRKLu9
	M/iV+PurZET93PHQXUzAN5/YPB4PombDwIm91IoGkxScoGeqlyBkFa/VScHP1xxDHtwLER3ABAK
	cZbumCGVM6SHyt/F9MMnSOu+XP507mVBDp5nhgzzJyOZHr0fEA1HOpMAsIRPfMO7n2FgFk3IFaR
	0cLVqlBUjvNhx5Yn1Hj2n8An+898z0Bhl4l2ZbyK6TT3U/c2/GxdwEPNf62BMqPki5SnUPTvnoc
	d+lGgjI2i1yFnLxmZl/n3mdaZw99CqljxKP4QT3IpCgxHGTU9xMR1ZwsGC/4k8QnBO5P1zCDcIn
	J7etrtjpMoc55YyiJyo5//Alo5Eg69+BXNDepBsmWsHo9mZxXQylmpkbPPiLIygwZhlhWeiGtjS
	1TX87md0h1iIPnS+wJn9HVcTO10im1f4a+VAf+CYJNIMyEPSL7V1+K88irdjNGBgafFBBHMAU1t
	SnxWtSFMWt4YDTFdEYJlS8=
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr31730108f8f.32.1798443209388;
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f135d086desm36545219f8f.32.2026.12.27.23.33.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 23:33:29 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org,
	patches@lists.linux.dev,
	Nicholas Dudar <main.kalliope@gmail.com>,
	Johan Almbladh <johan.almbladh@anyfinetworks.com>,
	Alexei Starovoitov <ast@kernel.org>,
	daniel@iogearbox.net,
	andrii@kernel.org,
	paulburton@kernel.org,
	tsbogend@alpha.franken.de,
	bpf@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH AUTOSEL 7.3-6.1] bpf, mips: Add JIT support for unconditional BSWAP
Date: Mon, 28 Dec 2026 08:33:27 +0100
Message-ID: <20261228073327.52639-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261221171316.1184659-170-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-170-sashal@kernel.org>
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

On Mon, Dec 21, 2026 at 11:51:25AM -0500, Sasha Levin wrote:
> [ Upstream commit 89d8e19811f2b18c273fe4056d193e82afaa6e1a ]

Hi Sasha,

could you please queue these five commits for 6.6 and newer, in this
order, before this patch and "bpf, mips: Add JIT support for JMP32_JA"?

a2710072ddec ("bpf, mips: Factor out div/mod emission helpers")
668508db5ecb ("MIPS: uasm: Add signed div/mod and sign-extension emitters")
47c26a8570d1 ("bpf, mips: Add support for BPF_SDIV and BPF_SMOD")
86187bd3cd5a ("bpf, mips: Factor register moves into helpers")
07ebb8c386d3 ("bpf, mips: Add support for BPF_MOVSX in the JITs")

The MIPS JIT silently emits unsigned operations for SDIV/SMOD and
plain moves for MOVSX, producing wrong results.

All seven patches apply cleanly to 6.6.166, 6.12.123, 6.18.71 and 7.3.11.

I ran test_bpf with the JIT enabled on 6.6.159, 6.12.122, 6.18.68 and
7.3.10 in QEMU (Malta, 32-bit BE and 64-bit LE). Without these five
commits, 11 to 19 tests returned wrong results. With all seven, none did.

On 6.6, I used lib/test_bpf.c from 6.12 with the missing macros added.
Three MEMSX tests still fail due to the lack of interpreter fallback
for unsupported instructions on 6.6.

Thanks,
Josef
