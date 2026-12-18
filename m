Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580250;
	b=eYug2/Lt3Slluki4oGIFVX3uYdoG6kYUImltJPTjASxVquyurN2PVj8AI/P+8OSgNMcW
	 9TtQtgPOnkhboKKW2/1TAdsGhcJw+bvlgzuOfoybBsYbfLMP0TO7IxPr+a12mIMBKoEsp
	 4zNJ1LIBjEbPzDD0hO5/UVUtQuDeuEWPcaYAiYBmls6Kh1854/JmrbpQ3uMN7CYF4IwIJ
	 NGPRS84kcmfA6XbJ1QPg4izK6psgZWD3Oq+8ay6wdwlDlDx/Y7KZSMlAvb+fh5HpNEOoU
	 LOh5cskuHqDUXOv7KPrl+Kwa96ty/PNCpyt3NYSc+ORMJ6G6PMqx/bNH9Zzl2lUyqGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580250;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QdhWaZVuoxhkXMlmQHBZ6eLJso5GjWRfTd2xxcCK9Tw=;
	b=uKIo9akseacLqZyMcan6lSIfMPlva1I/VUs3aq713WxHq+Pd3iGGVTvVGaXuwkdGKpZO
	 vm698a3+/RIE0ikxM10U4g6uns2vltOohuclwitrugHaE2gEdzTibep7vVJt7kFw+5yWI
	 98YpD9PFiI4MSkjk404ath32nAd8mY7ji2ANVSILFSC3ahX8HfxkwVFXwXk/DsIok0KZ9
	 IvzO2SmwghBdQGl6hACKsvFl9/ASkx9qrabQaUEhfryorV3bmb3WB3u6WTZgZqy4pXvXd
	 JP8H9hrPm7tqGzbW3WYn+1h7imcm8/UkdhSTvYxW6G/zzSbb4ya/8oL931xqHNCM51A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohb7sOuJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA97D606A339;
	Fri, 18 Dec 2026 07:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ohb7sOuJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380331F000DA;
	Fri, 18 Dec 2026 07:50:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797580249;
	bh=QdhWaZVuoxhkXMlmQHBZ6eLJso5GjWRfTd2xxcCK9Tw=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Ohb7sOuJEjQBop09OFBxf5WISUEb523o0Xe2R3pmBl2tXHs6LI18kb0Zurc/Y4uPA
	 HCRyBrN8jqGGnEUcnjXkYF7zyc+wFzV1ahBDcy7/UFBBCyuZeTyRH6wP1TreoEydKe
	 bpNyWgbt4QkrSFvdO8uRnCkYpPvt6NizUAuNw4k5+44jq/i4vVOfz0nL3ARs4wa9P0
	 mlrYpGPizWGFSVqPm5BDc9IJfgTmMRz29Z16W8Vakwj+4Gj2OurlMXwyoS+S54hKUl
	 RExu5L97YQMf1JvYsSbBqs4RPitksP44TkQActdaIlEsPIRf0lUxNlbZc/yQA1gAzl
	 lKzM8W0UtmwSQ==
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
Subject: Re: [PATCH v2] tee: shm: don't warn on oversized request in
 tee_dyn_shm_alloc_helper()
From: Sumit Garg <sumit.garg@kernel.org>
To: Georgiy Osokin <g.osokin@auroraos.dev>
Cc: Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 op-tee@lists.trustedfirmware.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, lvc-project@linuxtesting.org
In-Reply-To: <20261026150345.284404-1-g.osokin@auroraos.dev>
References: <20261026150345.284404-1-g.osokin@auroraos.dev>
Date: Fri, 18 Dec 2026 13:20:43 +0530
Message-Id: <179758024384.13118.14309209785173048720.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=774; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=gljB9pxC3sAzvYTV2zNDVPKJXrghiVYMDoP+s5Uh/10=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVnl6L6f/X/V13Rlxg+bFFzB58MuKJX/k2yl+/4Pn4m
 k3VN9kZHaUsDGJcDLJiiiypX79N2yb0rzbU6gQPzBxWJpAhDFycAjCRPm5Ghu/x2k+sv3z23LGw
 3sE24mG6jtKWyw+frPk1c9YB96hXexUY/qfk21YfNjS+qPxY1e1r/OyNf57ce/vy4uul7lPPNnR
 cvsQIAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> tee_dyn_shm_alloc_helper() passes the size from TEE_IOC_SHM_ALLOC to
> alloc_pages_exact(), which needs one physically contiguous block. A size
> above 4 MiB (MAX_PAGE_ORDER with 4 KiB pages) is more than the page
> allocator can serve, so it trips its order warning; on a panic_on_warn
> kernel that is a panic.
> 
> The size comes from userspace and the request fails with -ENOMEM anyway,
> so pass __GFP_NOWARN.
> 
> Fixes: abd135ba215c ("tee: optee: add optee-specific shared pool implementation")
> Cc: stable@vger.kernel.org
> Cc: lvc-project@linuxtesting.org
> Signed-off-by: Georgiy Osokin <g.osokin@auroraos.dev>

Yeah, feel free to add:

Reviewed-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
