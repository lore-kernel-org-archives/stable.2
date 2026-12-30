Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798663516;
	b=ZtECXOM96YE3D0nnPEjLaqfZ+ariYrhgxJZ+BDyvhXXsFLia0lUfKrhb6NZCwazZomFy
	 VZjaY/VZie91L7Y6HQz99jgHCNcFd3nV1mUfCkBsoBEZtCmIfhk3MFBriZ7u8OX+De+Ym
	 peB/LEhkrNPnMUHYoWug5eMQMImHjUZxej/Bg541OZinQu6zR682Uux0EQZkBPy/40nU+
	 ZJEXbFsqv8wCr1oA99LUihfthWz+TcpF4aByi/5yefsfiO7uqc136x2dmepNtOYxofAH8
	 1pXmOkC7IB+5BRDMIO1uM401OjFBQPO8WbrsCOmAbOAtQSJpke1gFOTHIJeRBcESz4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798663516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=My3+wz1IEV32WDK7kdvHG3TpGC279+qAs3kkxfcHRq4=;
	b=FT5KaYXxN4F++CwxSsLDgOvrH2rhgivtLQDW5JaFubTrAnEIGUO5j2bnJNe/YaMzYIk+
	 HsQ3id/xVyVl8eBJS30+/KMQSr4MLkE72KgwT3MZXsPU4Gxi7Hga77FB+cE6H1SWsngU1
	 ETL7AtWHgcBkN5bBmEylBOjICjfp0+399fA17AUABIy0c0qaGHBMenjmc00yenvcGIbyH
	 7PTcY753YBa/8Pdu1nSMnoGdZevELvMc/sy/Ar2fJCgTblRGhbpNYpdwEkiTygx3xMdFu
	 J81nx4Lf+gxpAxtL2SevUbJ0MdYDDJUPP3b2xj92MfywwKRTjhzQjtARxfv82YICidw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHiOhLgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4343606A688;
	Wed, 30 Dec 2026 20:45:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dHiOhLgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29821F000DA;
	Wed, 30 Dec 2026 20:45:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798663515;
	bh=My3+wz1IEV32WDK7kdvHG3TpGC279+qAs3kkxfcHRq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHiOhLgR6wVjzT27opRz8liOg7BpQTbY0cL2rQ49JdkmBfBOadZ6l3fksY9FcI5Lz
	 1iQmJqOv9j7cKaYy7fFKqkeWqbu5jnIOQHjdrVDP9T+8V79FIYxRIWdrM1vCcKyjLi
	 RNcf1KOYxZPapRvE0zu3Ha409+EibIS9H/3lMrXai0ea3YN3QhVaOpUpsOZtknXdFK
	 RAngokIo2vB0pa9soFhzow1pHfxREVVtbXLXTxzYR15uhNawTujXflgbSG6Kl6k2bP
	 9QnWcN4A3p2XhpT4cmoZ156/f8Z8rrv9Zmn5j5+1lC5ZXoQBzikXCxQ0jvaqTpT5zm
	 gxd7GFrghquyQ==
From: Sasha Levin <sashal@kernel.org>
To: liu1298662399@gmail.com,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	gregkh@linuxfoundation.org,
	linux-staging@lists.linux.dev,
	me@cipherat.com,
	luka.gejak@linux.dev
Subject: Re: [PATCH 6.1.y] staging: rtl8723bs: fix buffer over-read in rtw_update_protection
Date: Wed, 30 Dec 2026 15:44:43 -0500
Message-ID: <2026-12-30-1-daily-reply-0011@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com>
References: <nh-e48c101b-64a9-4c00-8db7-4697b4a5e73f@google.com>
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

On Mon, Dec 28, 2026 at 12:01:12PM -0500, Jiawen Liu wrote:
> Fixes: e945c43df60b ("Staging: rtl8723bs: Delete dead code from
> update_current_network()")
[...]
> diff --git a/drivers/staging/rtl8723bs/core/rtw_mlme.c
> b/drivers/staging/rtl8723bs/core/rtw_mlme.c

Your mailer wrapped the long lines: these, the other Fixes: tag, both hunk
headers and more, ten in all. Git can't parse the patch.

The change itself is right for 6.1. Could you resend it with git
send-email, unwrapped?

-- 
Thanks,
Sasha
