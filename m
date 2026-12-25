Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798237565;
	b=V/giv6iwCyELWt+uEoj95zHJU/UL2mGWHoq8Dfy4/Jcc6A4zPAwzlBEFOtk3ooT+BiWs
	 B4aLmvjyCiWNB5OnkO8l55Vz/vp0AErEJm9sQ35N/sbBEVkNCeXLFOZkh6VJGr5+Ao5qm
	 IT177NsIkITy6ghKcrVQLUTdGktGPlRVEhxGgAvRrlznqVMlrJ119ratA26LSMbgIuSpd
	 TcKW8PkfRENMuqN4ZygBxw/pCZsa8P89sZJP+UMeyi+MFNja2hHn4ur5XNKhNKWBjTe78
	 jZQkBOUl+wh4l8nLEyihCEFbJs1JNU/DYY8jX+AyLr/EcrqgMZ6bnlYvZKKaZD/ZgBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798237565;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6iX7ecfgc4Y3bhSokOcQMCiPoNb2CnPLws0ZGqkR67s=;
	b=BsXCTMlgUU0VK19dViVKHo3EZx49bLk7YtOIJ4/utzh+ZC+UkD57NaZRsmw2KNXP5c0x
	 /CFe0RcgZjcbdW7CcQU/iodHN7/Kuwo8leXYM5p4lpZNoHPD7dliVMgoAsWeiC5yJzWs8
	 IwU6phYvlQuW2yEndkUJ0qj+brIfFLVtMDbVojewW56rrWm/AoJzmdg+z6/NfGl4X36lz
	 ONKCbz0tSh6hChicmY3CAxIjXD6iIpGGFhN1vANASOT8nAaQXMX8I0gpcKmt6lfuUqFwY
	 O53r7xGlAq1p/oKfhMIPoRLleB3CCWiFza13l1nHutZzGP/S1M04WcqHX5LDlRZcLWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hc3/zju0";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A0B0606A31A;
	Fri, 25 Dec 2026 22:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hc3/zju0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5AA51F000D9;
	Fri, 25 Dec 2026 22:26:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798237564;
	bh=6iX7ecfgc4Y3bhSokOcQMCiPoNb2CnPLws0ZGqkR67s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hc3/zju0CVf17G5Nt2Ps+Kw2RI502Hh2jCfZWFsi6RjZLY6GN3sSmXHEds9ht6moI
	 ySPlaBcTdNUw2op5a5vwq6X9NijfMZTHVf8jjjSXD6mCRMPa+jzDk7LtEMWml2YLni
	 QoH41tf5psHTQTC3lUY1Mo1lvaRdHTQZSQ9yHvSYUxTq3aiAVTaXKFQonK87PJocuS
	 u0FfSVINDr2iv8TCJW9JP239GmgnhraJ7fZfpOGXXVx0icL/ZyD0oLgoR5T5lSPHAu
	 Iw34ZTcMTYjv7p13Zxi9jb+Yg/Bkim2uS4WrGZkGQGlwG3CZQkmwdXc82jzVmAuDMy
	 KCxfeEfV3YiZQ==
From: Sasha Levin <sashal@kernel.org>
To: =?UTF-8?q?=E4=BB=8A=E4=BA=95=E5=AF=9B=E5=A4=A7?= <kimai@floating-gate.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	regressions@lists.linux.dev,
	linux-sunxi@lists.linux.dev,
	linux-gpio@vger.kernel.org,
	pmazzini@gmail.com,
	linusw@kernel.org
Subject: Re: [REGRESSION] Linux 7.3.11 boot failure on Radxa Cubie A5E due to missing pinctrl fix
Date: Fri, 25 Dec 2026 17:25:52 -0500
Message-ID: <2026-12-25-1-daily-reply-r2-0005@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
References: <CAANDXbVamja++QricUuL7fNHOD-D94rSNts_WhssHwABtrNMow@mail.gmail.com>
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

On Fri, Dec 25, 2026 at 02:56:53PM +0900, 今井寛大 wrote:
> Could e7876aaca263 be reverted in 7.3.y until the corresponding
> pinctrl fix can be backported?

Queued the revert for 7.3 and 6.18, thanks. 6.18.y has the same commit,
as Pablo pointed out.

-- 
Thanks,
Sasha
