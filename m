Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997313;
	b=xuCN+hdQU9SPozrNaeuwAxU/iSLFAHoGoFs33RwZgmmzCLeZBAMMMlGsfVoiB5UAte6N
	 5inJI/8m4Xh+zJUN13RYAyloi3bPXXi/6eWpRu8I07E4S8/a3mslOJxyVkNfAPRq7SFio
	 4kg7u2az2KPQRPwRtpk7kJUCs+GsVpYX1ixYSi1PQDDEn5pqFeAKjOmQbmINelqG3+kVT
	 u4vbkraBrpCspsjBvPnJEu7Z4bhL6nI8SPyQCR6FXWAwiRX4ASkdoK/v9bGK2u+johLYM
	 pVRldXqOTexShyOWMybpR73qNqoPeSpyG1LaIb0ATdNNx61xTEs81/pzGaS8Xp/nq+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997313;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vn1mqGjgCyXftT4OyenQiF8mpNXizKT8r0Z6taJ4sEA=;
	b=Zs6yOvhkVB8Y9u3IMlM+dczHOFD0uXr69K2Zbhbm2dXbZrpap0yxbhvJccBiU+4bEyIZ
	 ZYraeufUWsf6vSbA4Y/RADNPj9u+JTqWqU6l5QeNPE3+cAMQJW5OP1oioT7eXnXJ0Kgoi
	 kWDgeJIh1qzOrS7PeM6kXsREyxK3GBh+dhGmUMiHLFYNu47UaatWyHAatHHPYdiZo3xoj
	 YtaTXOf3k01ODg6fWN4wl8FbquTXBwk5y/wFZ0U2jl8JyLf0litoWG7oht18t79OFNgCm
	 xNo7BGCKJ9UhTENgLfiSmKlPKNRvgzL5rJU8JI+cL31RuaDH7pGc/JaN/WKT2kw3M2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=seanlyon.dev;
	spf=pass smtp.mailfrom=seanlyon.dev;
	dkim=pass header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=Z7HvnySz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3hn2yKE;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E14D606A680
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 03:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E14D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=seanlyon.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=seanlyon.dev header.i=@seanlyon.dev header.a=rsa-sha256 header.s=fm2 header.b=Z7HvnySz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j3hn2yKE
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 9E38FEC0398
	for <stable@vger.kernel.org>; Tue, 22 Dec 2026 22:41:51 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 22:41:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=seanlyon.dev; h=
	cc:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1797997311; x=1798083711; bh=vn1mqGjgCy
	XftT4OyenQiF8mpNXizKT8r0Z6taJ4sEA=; b=Z7HvnySzo4+/lo3Gm/qpnmO5+b
	ZXXNTwXIotVBlwtPlrVnAs/Nbo992Z2f/Wyj5fip8PYDZnDWXLLvMCcz2JAeOgpD
	3flH2f9zFF2Nt4iC7B7nTnUCUxTJOp0e+iG0UtI1VmwEDiEiOolTGMGlGJ2XEgUT
	uhuVYuT4MdRTA3cp6FDmiZP7EUQTyXKMFRk2gk1kXsb/NzcN15drhBqb6Dt5aZdy
	kPMY6+gieSspUVTwOh7eQLFijeVSO+wNfEC4gMoEUe9+AQoGer2ZNt084dDE2c6T
	IU3Jg6lVTQIdDtPFrVfh/egAGpSRe8v6Xi86kz9e4+YVToD9zWuEa8NItNxQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797997311; x=1798083711; bh=vn1mqGjgCyXftT4OyenQiF8mpNXizKT8r0Z
	6taJ4sEA=; b=j3hn2yKEnfj5NIUYWq5/+OoX5ms+bALvPV5RH5Boj6Qv7V/0IzA
	qL34pdq9r09rzLrhUPoTW0rMU5NXK1HRFtaNMtVsTp7EBPFei5I31CFEm0ekDGxh
	7d45UmMOF+n9yatqhXQr853jiQ0iF8Pec0fQ35KpYa0S3Fm189PzeJigcF9yVNDU
	UZzt3jJBjyPdxm7gVb2qGEzwmqSh4kLfdHrh6eaXQQniD4jUnsGrvSHXJXXqiGLv
	5zMoPkBlYKaIJFjmq5h3yyhsD74sjoBiH41E/iAJYRTWJPFxH1Tzt5W2re94B2v0
	9KVwupgqPlERN/QoasvBDwzvdeOJerJ/sbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=seanlyon.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797997311; d=seanlyon.dev;
	mf=PHNlYW5Ac2Vhbmx5b24uZGV2Pg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:bhte74zU38UTlDwbyT5K+lz4mFufCvLjeAgcQg1f1u8fO1h
	qGwcom+d342aqjtOQEo9PpPkKDrGl+++MWE53WtCskCl5tCNY0M0ybFnUx60PD1A
	n5j/8ZY6AogpVO+F/LYUBJDu67nj+dvh/qxFPDqWDS/L6Xpk9X5iFFJpoxmPnEHg
	BbgnmItO1FWTiqZEbnCzDx4Zyu7zatc0jN018qdKal3Fco0sIW0s041RChej1g3W
	SvcrbAeL+HIZyRt9OhNoiQhrwD3DE8IFy+vKRUgU37yNQPv5Y0Og9na9ZRcxNYy5
	mc2xSMV/RglEtWFqN8cAshUS7nFLTmzvxWd5vkA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PbRET+G7JL+x5xLIOEvWsZcFodrnR39FEyXlb0Tq6CA=:cW1/wFgq2mYml6JuoAQ4XCSFG7cOJQtWOtBZbWwQ0RQ=;
X-ME-Sender: <xms:_0Ira7E4PjHSKQWJOD93oa9MeP1NYl1dWKI0unuLuuJ5CAIHCsIPEQ>
    <xme:_0Ira0N4nHuBUo2Bgddj-updE_u-stwLG_pkUhiy2ugDIJA_PxA6asqoW9o9tu_1F
    SoXej64ydbnPw7yz81qNiKt5EJQsvTw5wxL6IH15ajGuhI3jfMnrV0>
X-ME-Received: <xmr:_0Ira4pNgzaOJ2H_oUTajeGwHZxuK7hS-7rHA1RcX4ejjwKqs9-s6rqloOuMJ9J9XQVVHRGZ3gtZXRQBub3o-rahGO1xmeWXf9RNznOv8kedo3NY>
X-ME-Proxy-Cause: dmFkZTFqTLdMujE5uE5mki62TnfqhobgD3nDd/LFZSajZolC8OT8uePydBFCXuv62mhUfX
    Vi51ciWThwabpQipJKn5mjnjYeZ4ZfVgrlJKJKvOWk8dJbE8JrIGxfXHOz/lGOUOdK5agF
    E3hMUG+BT77HirhhD3VcPseHRjHzeQZESb0blH/l8j6TXYmiChdrfauofDNvGqhRRzyisz
    gRVRXxg55zvK1apCWbAWdOQzHT7LEQErvlHE53HZluBa5sm5tBTm0XXyyEplcc5pEm+Nyv
    QmB4hkGxqGkq+v5AMjCOVS4U9Wi/Z/ul3Aeu7VouXT+CExmQJxWmnXPBzBXd3orKoOwbB4
    m2ThzIPbU7z01pLj6vo5RWyFO47zApV9ojDBA9cgNLCYQrk6uZcXPRKENT2kub5Uz72F2i
    YGlO8wda1II2oEqZ3wVpATqg0XWZsd34lEoItI9a7rB0iSBE5r/4iNopRr/W39a28OhSmx
    KsBG2prDwieNju4lGO4smSlk/CPKD0cmiu7EW3DHqx6wThMC55QwPMxHfG5Agg1qxEkVST
    u32UE/SW/Cv7yCv0GeVZc+HsPJy3pxX6qQMsr0yOB/6b9WuaxZ9Szm+yw3G7HLVT8vW5os
    PHAFNKE95mRcIsfB5POcIYdLYEmtOI8/tt5W2LNSUWzVtTI1exj3bSSggJ5g
X-ME-Proxy: <xmx:_0Ira9DpPKh9PotdhkpHgucukPUdNzPCPfTU9byDHR0UWGBjUnzDrg>
    <xmx:_0Ira5MmLMMC8YQBAymGt-Aueg7Fgm2h9vJAEsHTShn5NpkHcpBwXQ>
    <xmx:_0IrazAVVI4fwTHcvj5-XyvNBN03LkLsevoUz5Z_-Z_CfUEwpukFgg>
    <xmx:_0Ira_9G4FaOAnw__pchj1VCKJjkqSfACME2dFkSxVvcOXvA3D6J-Q>
    <xmx:_0Ira2poZ4lL5Jtw-9b3L3Vmut0EFkPvNY-1idd1m5n5pWlI5TFUmfMk>
Feedback-ID: i07c64b5b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 22:41:50 -0500 (EST)
Date: Tue, 22 Dec 2026 22:41:50 -0500
From: Sean Lyon <sean@seanlyon.dev>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev,
	linux-kernel@vger.kernel.org, torvalds@linux-foundation.org,
	akpm@linux-foundation.org, linux@roeck-us.net, shuah@kernel.org,
	patches@kernelci.org, lkft-triage@lists.linaro.org,
	pavel@nabladev.com, jonathanh@nvidia.com, f.fainelli@gmail.com,
	sudipm.mukherjee@gmail.com, rwarsow@gmx.de, conor@kernel.org,
	hargar@microsoft.com, broonie@kernel.org, achill@achill.org,
	sr@sladewatkins.com
Subject: Re: [PATCH 7.3 000/359] 7.3.11-rc1 review
Message-ID: <aytC_uyhKjJ-9UF_@ncase>
References: <20261221155105.993400613@linuxfoundation.org>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>

On Mon, Dec 21, 2026 at 04:48:20PM +0100, Greg Kroah-Hartman wrote:
> This is the start of the stable review cycle for the 7.3.11 release.
> There are 359 patches in this series, all will be posted as a response
> to this one.  If anyone has any issues with these being applied, please
> let me know.

Built, booted, and tested on hardware for x86_64:

- AMD Ryzen 9 5900X, Nvidia RTX 3080 (nouveau)
- Intel N100

No regressions found.

Tested-by: Sean Lyon <sean@seanlyon.dev>

Thanks!
Sean
