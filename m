Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.226
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082343;
	b=Da8+y9rfiAujjkvuBX/hmwsvcaoork1Qr0a2dfi/EtSTDKw0FArCVOWVI1UDRyZAAAO1
	 CT4nFZSg5cg3ZZQpE5bqtAXr5YVwds1HKTkV+STWl5zZycK8i99Dw1RsoHCkdrx0p+3ri
	 gauvR4oyBZxQ96vTVChkwToZ5Jv45GbOM4VuUDPixo0V3dzW2eqj21FMijdhYr5XWWUOB
	 9mzh55mjmANXipC0g7p9caQF7cvx0ztAuovllcjdoIQdsRrxSscdZ8HFkpnQfMRYKISZb
	 a9UWd8NH1J1PyxzcODgzo4tnzuaEGkm2Vss2CmOIlfKMNRxMWy7OXEtb3Ro57LHTMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
	b=KTzcM0yyNEe42TTYAnJIGAt7bm8FCsXIsyCNVQ29q3PUVQBd5COnqeSu81/KkKwOfbY+
	 VM0fuHr0V8WlsSZcDmm+uQHQq866oAhAXqxEiRhoLez66evkmUQSrvOTeBraj2gb+nqNv
	 FYObuI0BLd27D+GS76YNVVwzvGRbxLKiF7jWeanOA67RzXgaLRPusvOm4c8XDDBUExlb0
	 qpuQfXlnDCO6Zct1y7c3Iro4qKHmn9tXNHKiyu00jIZwFBpJLd8v1gbTZj+lV1Uezc5AG
	 hj6XVsRi2ZlAQjf/8nQ53Qh1TX9b50U03X8SyUhs8tMPUTiYE6v+afeRbLoPLsNACYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=SLScOAKE;
	arc=none smtp.remote-ip=74.125.82.226
Received: from mail-dy1-f226.google.com (mail-dy1-f226.google.com [74.125.82.226])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E89A606A31A
	for <stable@vger.kernel.org>; Sat, 12 Dec 2026 13:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E89A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=SLScOAKE
Received: by mail-dy1-f226.google.com with SMTP id 5a478bee46e88-386d1859e1cso1386635eec.0
        for <stable@vger.kernel.org>; Sat, 12 Dec 2026 05:32:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797082341; x=1797687141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
        b=SLScOAKEtEea8R7rE5iauFte4XSiercM7AVzu67ftGkoFI8tuG4E44sNVjyaVUGlv5
         KVCK+78KxhRZ7QYpHikgAH+6wra10SllTi7WSdU2CVqGyeag2Kmdz4E99DXWTh7p7Bin
         2isn5XglsK5nY47RJfHhn4rv5lG71mG84wRRy9HOyzq1YmELckxPoaQ3FSRuxH3Foxff
         ReBrfIIM7lBai0ADhU8hoFTCuoh+tUoCVt9BFUeNGucShF/H1oVaKr2mhc3WLMGSDQLK
         0tBDldxnumU5L1kXRZ6+PLKv9ErCfcluOMYf1W8bt1Kj3ffBr+OgPGTPc+iPOSEOsq3t
         Jhaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797082341; x=1797687141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ncq0wekzJRBzq8BdthTscqgTmA4ppW65RyaYZxio/s=;
        b=iZRVFcGG+vEs1+jG2Ji+BTkjCpSd6ywq7pPm/m8DzUTQlAaOzdBpazsXRkB8hcuLfk
         bCm5RVnfi7NuwSKmiNcmCbX3295k0mKJEg42WIzf1dM1nMlnoQaMwnwgAbh2X/SWj0n5
         aUDvFI7lxVAq4ouG/1l8rAJiJxJ2Z2XGbLuTUbQIeKlWDnzOXcW5ziA8ma32zaP5aMmh
         Q69oKY6v0yZ9ZRL36ZgB4a5hULNzeHw7MOICp8/Qp77TwFNsmdKK/Fsxrl6JiocrW/hv
         E1wXN8oLlDsp6C4Rt/BHdMj9A1LXnoklIgvSw38wAP5TtBxeOge3FIYY+LTc/NfME51l
         n+oA==
X-Forwarded-Encrypted: i=1; AL+hErEDUE5Kf/vPVVte0V2aNOgXOFSV/F8xqJdFhFIs+yMFJP6p1sADv0hqY3wcVE8c4QI7VuxSNVA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEa03rrpzwE+Dd9trP/AqraOMEcw8KoWStduStels81GMkQQlwJ
	hiaXiwY4Y1wh5vdxXVAVgESeAYSwdgV8d+g9XvscghHylcR7ji8u4NQKAgRdu7UWwX42YQARzhd
	liaSMBiQNi7Pm3zWZ9ohfza6T598EFkEycYMo
X-Gm-Gg: AZFdTZdKPyZDUetuGVtXsb5MdKztBiM8DQb2NqH2UbqWIGG7fo4IqOiQPFBDqKG1sea
	mBalLFxtUVsbryxkxySK98aBTDhTIC8aLbWAF0uomGUd29/2S1HGh8/VJewyxuyFWezUwLjwaCC
	Z7smqgPKFLIyGLLWkR/LLFIKjkp9jjAiIaCJF3i39VlrxGhoeDR4RJMtzoZoaHmD1MhuhM4cXXK
	j4rINhlOc2HSJEXcoaMeDPVlwWYSXB5Zxt9t3rDgjZjDfdzR0E7r6BKbBt/O5dxm/Nd7PPuNi8i
	KyOC6g8x2L1zQFDU8yiS9A0SrVqeYlBtKVlCXAsfTkd2PLB11XjDg6xdYryY5s/0HxBi0vrPHd5
	hd9ZYudxIlYa17/o8b98te8B+/HQVvxF4WZUnQcA=
X-Received: by 2002:a05:7300:d706:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389f4bf0131mr2518347eec.3.1797082341122;
        Sat, 12 Dec 2026 05:32:21 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-389f76de544sm228232eec.20.2026.12.12.05.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 05:32:21 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id C21E43400CE;
	Sat, 12 Dec 2026 05:31:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: jlayton@kernel.org
Cc: anna@kernel.org,
	ebadger@everpuredata.com,
	hch@lst.de,
	jcurley@everpuredata.com,
	linux-nfs@vger.kernel.org,
	slingappa@everpuredata.com,
	stable@vger.kernel.org,
	tmenninger@everpuredata.com,
	trondmy@kernel.org
Subject: Re: [PATCH] NFS: count write congestion in pages, not folios
Date: Sat, 12 Dec 2026 13:31:49 +0000
Message-ID: <20261212133149.1932275-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d22c19de7ff052a5aee41d2ed534a9df546dc75a.camel@kernel.org>
References: <d22c19de7ff052a5aee41d2ed534a9df546dc75a.camel@kernel.org>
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

> You may want to take a look at the patchset I sent earlier today. It
> fixes several problems with congestion handling, including this one.
> 
> See:
> 
>     https://lore.kernel.org/linux-nfs/20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org/
> 
> Review is definitely welcome!

Oh, perfect. I found this while poking at write congestion myself. I'll
definitely take a look.

Trond, Anna - my patch here can be dropped.
