Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588481;
	b=Id5IjtHtxrVQZBaDzkC08VIfVHlbgWx2z2K48fSJtNB6S1RaxWZ9WQiMhbd+VM9KIGtV
	 fY+R2sFVIh9nFk3VSVOFvyyHgGg3sXL36zJDHp7eC/Ao+Zzn6lPE0LGrRKz3Yp/8Rm66s
	 9paGhgycfnZ+49w8xTG2crbAm8TrGR4pV0WJNGtN6M0fQrmG0Sz3+Wg8PCMUPzJ9b+hTH
	 9amPgMUfmK67t0EarwbhbStL031XFx5y6lznowHAN73M7227/NXdORwTmd8zVtS8CWt1X
	 2H1pbMoQyh162UgjUVx4xqQ0lIDMIn1QIra6icBEwgNvR/EUq+f8fn+ISyuHR6ZFJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588481;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EdjkLj3ZfsWRKbJ4ZacGL/Fx0LRjstqSopiy1zh12DM=;
	b=sY1UbfX/TaXvqJ7tIzWHs0LgDdnPd6CziFtAxDkPkywvZDv9mczTAkC3qONIwut9gjAb
	 K+DZnJwsLwje+7KDBUdgs6dzoQdb2GHdgSnfmkBep0iuqn83kXPktiTPfcRhqO6R+jj5A
	 DaR4ovHCy2bNYLDgv7hDHLNVPYhSRLJsai0CX1Uq1u8oGKsgBsPtiqVH36l6Q7AU5TpHB
	 gjiPKFvT0/iY9lOcKZnBlM700NXGkYG14OtMmvt06wvb71bTBeEz33z8BDQvVDXZiLxh5
	 UDOyYnCx0bsdeHkcBZBsGTgSv4gRglkp7+2aRnUJiFjHUjCv0jS1wBw16dRQlEbXfaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn3j2zBg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0AD3606A32D;
	Fri, 18 Dec 2026 10:08:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yn3j2zBg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C830E1F000D9;
	Fri, 18 Dec 2026 10:07:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797588481;
	bh=EdjkLj3ZfsWRKbJ4ZacGL/Fx0LRjstqSopiy1zh12DM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=Yn3j2zBg14/1qqz+y8vkFOrlkSWVstc/sTrRxHIqBtnS3vf/mlhKW25IzZgrBfiLf
	 6DTh0HpQbusGNEHWKqWeK/zzpRiRtSIA7NPVQ591AbcleFRyg2KCIEpfjPVaOHeV7n
	 vKG11pHq5xNcL2yYkGNgIOua2JvWyFLK22UU7HSvCKptOCkhSKNeKM4WSllch2VLER
	 up+oGFb68lKSI/7/CF0O11QTj4XeKFNq5AS+AsdSvo/pxeSueRvIiXMKnxJpyYIGBE
	 m72u3emGpR2k0HHy5YW9sYIXCzrDmY2khomtbBbgApOhz/YPUFwoN9oUhHJHBy4bUL
	 qbO3pBSOsqWQQ==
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
Subject: Re: [PATCH 01/10] tee: qcomtee: Validate all parameters for
 TEE_OBJREF_NULL credentials
From: Sumit Garg <sumit.garg@kernel.org>
To: Lee Jones <lee@kernel.org>
Cc: Amirreza Zarrabi <amirreza.zarrabi@oss.qualcomm.com>, 
 Jens Wiklander <jenswi@kernel.org>, Sumit Garg <sumit.garg@kernel.org>, 
 linux-arm-msm@vger.kernel.org, op-tee@lists.trustedfirmware.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <20261211104200.3403178-2-lee@kernel.org>
References: <20261211104200.3403178-1-lee@kernel.org>
 <20261211104200.3403178-2-lee@kernel.org>
Date: Fri, 18 Dec 2026 15:37:47 +0530
Message-Id: <179758846734.13118.8308294436420697910.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=874; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=22qvUdt9ZFYsnG3xL1/D0JUSiI5WSScb7vl/iRPQIUU=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVWb/3Lg6wSDp5SWrLohttTuurWr742ex9WHnYjIPHM
 cJHS1O/o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZyUIDhvytjX+Pe9udZTLsc
 WO7avfofuL/lycUo30k/9L4u7OM4t4/hn5LY7Ew16z02X+Ym1x0PPJXSMSN+fcEc9u9hOb/nbzp
 TxwkA
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C

> qcomtee_root_object_check() only rejects TEE_OBJREF_NULL on
> QCOMTEE_ROOT_OP_REG_WITH_CREDENTIALS when num_params == 2 and the input
> and output object references appear in params[0] and params[1]
> respectively.  Because qcomtee_prepare_msg() groups parameters by type
> regardless of slot order, user space can bypass the check by reordering
> the parameters or appending an extra parameter and register as a
> privileged QTEE client.
> 
> Scan all num_params entries and reject any input object reference with
> id == TEE_OBJREF_NULL.
> 
> Fixes: d6e290837e50 ("tee: add Qualcomm TEE driver")
> Closes: https://sashiko.dev/#/bug/linux-c6fcee36-b47f-4110-a829-00e9a88dbc17
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>
