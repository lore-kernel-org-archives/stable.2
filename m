Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254280;
	b=LLPthhwA2+UffBJfJJwU+qri3pxCRMbPSik4SJSbXCB2pE2OjaIq2IlSsdmpXScLqzK+
	 S6qsZ97f2jM60FvfmsfABtUbxqmJJgOdvc/s1kEBPpam8uRdjom8/CQJ7GC1B/bRLf9Lr
	 r06PKklJab5c0YuSZY+ABe1f7OKe5AVACnHHbAXb798DKvBR3beS5Xq4VUSEl0yLITjCN
	 Jn5l5S/FbCZiyI0+VQfVFa7bQNIocEwL69nfB1RLv/DAYcOD+5dlktenZKuTwg+TH+38e
	 TUtjrEeYBJRHh4dsNFRm6xXqBjMXmwSii402DWN9SKnCESK5OTq91Rm8qzYbt7wYhNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=;
	b=mFteJHulnFjqRtN8OmIAFg78Ye0hdwmiOfmXcJYW4vNSq87U1zZPUhiNpBLqBmzHu9Jt
	 UEyCn0rxy2KgiBS9EsZ0P3S03sf+utMkWMmuxCkzvMmK7+oA8SV4o5Icto8KD1C+vg6K/
	 Z5b+aCfgKENpoLSq9qcNgFIZRYJmgLPzy6vNyhhyIGi9QDJQrkeZ2N/Aq35j978wB9Wrp
	 K5Hpz8eSMgGUWBoCivhdAGAO9wKEb3Kd77vsfaDNIjGnFpcJ7UzvBy9pe7JSAOdfS3l59
	 qxBVy48+WzW3Jtml3CYwbKeKjYE9Eak/klbVh9NrEoPRYw49tQEYAIFFn59cza3/QrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=YpFMZECr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Qvk+TJag;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E4CE606A32C
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 23:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E4CE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=YpFMZECr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Qvk+TJag
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 9F7B81D0021E
	for <stable@vger.kernel.org>; Wed,  2 Dec 2026 18:31:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 18:31:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796254278; x=
	1796340678; bh=43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=; b=Y
	pFMZECrFnjf8+mW7YjRylxCGu1TbzUtEvjXhTzHSTSRfo7pyiFyEh0UX0uIh2hAs
	Tt4dJ1xma1OZQJdse3hVY448RdaBK/SPyrJ1nN21xf3vZYFXzmC3yd6akinfELVG
	80DC3rEj/S0DZAMyDTZV9JHbUzCaGTdKb2WogBZz474V6kACwxxBuGzB6jitV5Hk
	LIQxXE780VVUscPS5vokbAU7fQngFWiWENKm7L3sYZ3hqgKzl7Jovy6DUrysKR4d
	z/AFoS/eUsVR1hpA70l7FFHpR2QXtGFhFIbnhO3NGfDMkfoPpPmbHJS/hgrqV9sJ
	eUfl8KsBAKS5zTItXoqrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796254278; x=1796340678; bh=4
	3AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=; b=Qvk+TJagm1hMJ3tvm
	ph32FjruRwppJd1psVbkSO7GVMHQMqx30PlgQ7E5XJIdGHOKtY5XKqQl4V7VfmG9
	/2MpKcae/KHABLTSchQyaxCncyemA3aXRSedju1rT8bEhZgN3TgWsSDVVp7VYLK7
	Z8Q9hsjFQl0CnZAdMsCexzkfl7g2Mqu29r9tiWWKiAj0Z15ox/p7aT+5H03VJxPF
	AtPRl2Lj38VbU8NkkWFv0F+vzUl9lchxAMRkKFdIcPy4bxoHv2CjKK7LVoYkU14+
	GDEe2SWRfd3QNlKH0Uvn5J+0/299Bs0y3DgPns8U3NXxrEBisgQGwQza94+b1IAh
	crdPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796254278; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:uAjikx0h8ClSwgd4lnMMwASOc270wY0fb/Ah1i+xDkElQLy
	Wpp/lXjPQuZbbkaevopsyqUBzD6sIkPgr0e8LmWlGjOzsZarJhwdbp0uFC5k+aVa
	3tSDQaYjNkKxOnx/KV9H5/fbPB7nlCPQSXf6XofC/NmcBca4EZjYj3wNCs60QR6u
	93sSxOP8h+vTBxtTfzxcahnMVK84uMRycTHbaRIJUbjnG0tjj7t7uxJoqa/jd4Yl
	HWf1cY/nlqlBCgeuBn6kY4/PkCUbuH3zNOUTv9or0WKwFlJq/yL8RKjkNEJZKi6T
	nzXW2vkhE0YfWJtOuZr9LzpNI3iScG2lejPDlJA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SBI78RcQ/ayCKHRX8ih8yzhNUd5yETHOYPjni2yUjYY=:43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=;
X-ME-Sender: <xms:RaoQa9REE4y86PQ5VyzR2eiCyqw4G2kuVZurss7iy2txOOTjgl5TbA>
    <xme:RaoQa7t7B03EGjDxDiivK_9QgWc6y607mpq58CR-LUUondfshFEaWi9iRmoRneStB
    2aueASmlROBL4t7TTyEOcoGYQz-5J-_8fB0UiretrXpfuP5vx54Twx7>
X-ME-Received: <xmr:RaoQa3HgPUHdsQlTBOoW6M9jIh3_xJ_VUBVNUqiHFWE3febbymOCzLABaRU0Z_X3>
X-ME-Proxy-Cause: dmFkZTF/VJo43jVhFqLsWPUzL/y/xEw/VHi20Y+X5AfzplYq1OOQ6dJnayIpKcdC3gqWxI
    SQ30J73bbEqXpu9qgj1SJITCjJ3ee22Pb6UoaPpunY/S0IJhQoJiovEPfvPIhKTooZYhAi
    18pHnL626JnTE8PZsqILTJ66Pco+X8UelW4HCOC/nYKrzopPyDSTk/lmNcC61Vy/U3id3h
    oxyPrlI9qHydqavKLoBwFkokn1G43Yp1gFOzXJ4px3tsbD7s1HCXXuu399Mm23hYH1SvJF
    G50e8p+1oodbvYvxEg02pDOq7cw6shu7HMolgqC/8m8NggVDAI8FX2onxzel9VU6V+oQEv
    WmLLe2S/yPokPhdjgBv/2Ycy/9S57MRp1PHz+qxNUAsnvvzXbO0lUsAIcXs75UxEyHgNQx
    4lun5Mko/RqIuTroYwNTIoeol9DboLv09nF6Yu36pNuupO1VnQvmhb4uj1vOOSMT0k19D0
    iQ4UT7w1frf1z0d7qcs7y9KVE4N5qgN7KrDRt///D+3k8ZVZtvaLalGhWUHXl/RDa5cilr
    4EtZ2p7kQTMfeuDjukHW3o7Wd+DXGktfkcx8e4ofUo3cjrWoCuq8XRFZ5CCsVCUnGDI2v0
    eCb5bsRgumVkaKdc7xuqo2rnuWofe/oMVVfMRzBnj8eNEPzs90yd3qQQu11g
X-ME-Proxy: <xmx:RaoQa0zMy1aiFYXCtexJcgx4gScJCt6ook0rHzNIRJsbOTvDCEgGyQ>
    <xmx:RaoQa51AaRXCzy3320KmlsnAVEzDo4TPnVHPLxYDjG7N68wKVMt-7g>
    <xmx:RaoQa8p3ZdwcBK8ZlqtarYViT7BmL_2sDlycnqr8WgTron6pWXOTJQ>
    <xmx:RaoQa-W1sQ7bJzsW6DD2IWr8FxRugDSlT4_QIsed3tEquU32C3o5Lw>
    <xmx:RqoQa5Wlgm_8TUiu0OYdp82fcWnEq75wEbU3IG0ihBlKVbTo2rGMU70t>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:31:16 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: bobmcd@tuta.io
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	andreas@aclaesson.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: bound the FileId reads of an unvalidated compound request
Date: Wed,  2 Dec 2026 17:31:12 -0600
Message-ID: <20261202233112.2584223-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
References: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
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

Andreas Claesson posted a fix for the same check_conn_state() path:

https://lore.kernel.org/linux-cifs/20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com/

With it, __process_request() returns SERVER_HANDLER_ABORT when
check_conn_state() stops a command. The stopped command then never
reaches init_chained_smb2_rsp(), so that patch closes this read too.
The two patches apply together on ksmbd-for-next 030c481c019b.

I think this patch should go in as well. smb2_get_file_ids() reads
fixed offsets and trusts its callers to have checked the size of the
command. With the other patch that still holds only because every early
exit in __handle_ksmbd_work() and __process_request() stops a command
before it is chained. This patch makes the read safe on its own, so a
later change to those paths cannot bring the bug back.

A command with a FileId only gets past smb2_check_user_session() while
the connection is still good. So the state has to change between that
check and check_conn_state() in the same worker. I could not hit that
window in about 15000 tries with KASAN, on the base or with either
patch.

I tested this on ksmbd-for-next 030c481c019b on x86_64 with KASAN.
smbtorture gives the same results as on the base, and KASAN reported
nothing.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
