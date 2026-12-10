Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796908371;
	b=wF/wwv53A5VIPd2kuqFIuSZmU289Rg69PZ+FOtORVjfMc9x+KzBL/XbVToFYAXQ2qHT/
	 f81NeqoXiENQSIskncnTajVDb9oQ/NGKhTEen13QCR0KHjLXR55m3H45shQOQYEbKkw+l
	 AqhSog47/Ch9k9SBPf/ck/03kifp12HrM696mC4JcTz2B2ttVcoHLFiVh814OO85jB2th
	 ibKYJiatO632fSKvkqlzLeK4dpF8rgEqjOfn9xA5HazmyrRafIgHpJUR3i78AnlPgWWAF
	 M8bNkvwH56e8eOxNM17c6o512FSGHMPV+Mp+pMSNNvUQrUt8GIhNcmcsvQvkikdS6Dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908371;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=9/q70IRlBkmrMhaEo3UWB0yRwno0JoVuvWZBR+E+UYQ=;
	b=DBfGGpGY4x/Ao5nSRaA0QFIxf2p1rZiv/Oc8kkUMwWWgLacmSO1ZU9lOxL26Blto7VGi
	 CrsmZOmBj4J2nrNhfos0BV8+sR8xFtm+RoR+NOiaVvqJ2L70yOFeoOLYPhujPmiQtqI0m
	 8kB/613PsspD3LI3D8LxR07oUY6McYQlRlGion4EFjWu+G3oIwLwQ7AdRyUdIy3B75CA/
	 04BOCkicAjG8fA5wRZHr3SAjW7tcRiVYGqy6atuuPq25mVkFcRA2XSc5NWoOwTd6Y8jNC
	 ruO/gr0OS84CyZRkEutJiHwRMt7cyzvPDkEl9mz7eYooz9OiXewwSh/Tol8ybRdOrww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="FK/QcX4B";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7749606A334;
	Thu, 10 Dec 2026 13:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7749606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FK/QcX4B
Received: from [IPv6:2a0a:edc0:0:900:1d::4e] (lupine.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::4e])
	(Authenticated sender: pza@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A5860205C6E;
	Thu, 10 Dec 2026 14:12:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796908367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9/q70IRlBkmrMhaEo3UWB0yRwno0JoVuvWZBR+E+UYQ=;
	b=FK/QcX4BhAtCMtiJ5HQtm8PSKWs1yQM2X/zWhMctYV3xtfiEMyfyi5zUun12wTqt476ZFB
	imLisStM+YQGrQsliXccEL7Q50ZtnpOs+oxj7SsdgtFs7E7isYFXSQ6mMDgAyMVouuwDCr
	bquF48C+fgyI0KUiwnjQBC+PsdB/t6oMfWIoU5lwMz4dJXCnOEgr4Lz58wXOx7hLLlQou1
	hxfGHTQx2LuEAuRbamQ85kGx1ZuGyA4LTfx/ZJ9TKDYTRx+5uCGJWss5fiXEaFMDzihuEC
	uSs1IqWtzp7v3ftHyWncG6FxB5j4IXh/9qrdHsp2/XgfzjDRMWzN6Y3bXBICPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796908367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9/q70IRlBkmrMhaEo3UWB0yRwno0JoVuvWZBR+E+UYQ=;
	b=OB4+0E7WyxPPa1I6uczVM1qDylbpIhQ8BmkJDKJw+s2lYJ/7PL2N781aKLxrUcUhKtuSMg
	CRVUaVKRMld4MvxtTxlpUmNx41sXa7HSFDOI2mRKCOimJnsqUrXetJDmCBHqj3+VRmXOBx
	lzNg3sKPsqND9bUnaaO0P5/uCU6yhBaxRP9xcHOp/qQ0YImvVseisNSlv4LyrZECDPhHss
	A9V3z8v+QgYwM+WCu+q7VEeZDFqNGn3Xsz6y9RAO/SNCD7fillnZVE8sw0HuAORHfq/7Oe
	eiJjXi7j6jRst8jNAbGmTjII7WnJ5Uch1I7UiVedXKWuB69nmEMhHCtVS80cxQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=pza@pengutronix.de smtp.mailfrom=p.zabel@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796908367; a=rsa-sha256;
	cv=none;
	b=AqgAKkGrI6JDiAPGM+kbsL/V6DXr/QWjfPpewwrnoeagDSEjV2vQYaIF9SgS1FOBkrpqC5
	T23joSVnLWt8ikDDr5iYAolrGXZ02uNNis2n5lAefKSIVgKBGoSSosZdwu/fqfrPxrqD9V
	uztPx1II/+Oz0rwEdngl+9bwTnlfS9NLQxFH1KpWyP82augPVmt2yEN4VOaoZVt9C0MopI
	0HqSjU+jrExHsCI4rwHtVN+YFEBMoIF6nkY6s3zLxxmgPZUMbxDRowrpyTskMU8MiNQ9SR
	0WO6Fi1YaT1Qg6F2MW+KB4wkXfcpzOABOlpENE4MaKadabk6tEULo7FrtuCNNw==
Message-ID: <23f9b006bb01af85903268446b69fd0bf6d554a7.camel@pengutronix.de>
Subject: Re: [PATCH] media: coda: remove debugfs entry on coda_open() failure
From: Philipp Zabel <p.zabel@pengutronix.de>
To: Manuel Traut <manuel.traut@mt.com>, linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, Kamil Debski	
 <k.debski@samsung.com>, linux-media@vger.kernel.org, stable@vger.kernel.org
Date: Thu, 10 Dec 2026 14:12:47 +0100
In-Reply-To: <20261210121252.1434599-1-manuel.traut@mt.com>
References: <20261210121252.1434599-1-manuel.traut@mt.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Do, 2026-12-10 at 13:12 +0100, Manuel Traut wrote:
> coda_open() creates a per-context debugfs directory right after
> allocating the context index, but the error paths that jump to
> err_pm_get only free the context and never remove that directory.
> coda_release() does remove it, but release is only reached when open
> succeeds, so every failed open leaks the dentry, its inode, and the
> debugfs mount reference taken by debugfs_create_dir().
>=20
> The leaked directory also keeps the "contextN" name occupied. Since the
> index is returned to the ida, a later open can be assigned the same
> index, and debugfs_create_dir() then fails with -EEXIST. That context
> ends up without a debugfs directory for its whole lifetime, so its
> auxiliary buffers are no longer exported.
>=20
> Remove the directory in the error path, in reverse order of creation.
>=20
> Fixes: f61c0b148cb4 ("[media] coda: export auxiliary buffers via debugfs"=
)
> Signed-off-by: Manuel Traut <manuel.traut@mt.com>

Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>

regards
Philipp
