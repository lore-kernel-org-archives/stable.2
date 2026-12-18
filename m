Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582164;
	b=HXDsJKGHATIAqqrDCBIGBEOvscWlwQeotfAeN/AcrmDxftDX2niUao63HQAF/ce1osru
	 ib7f4ZZ2fHfpqAH5gE94gm8BQld5uhOcroOXCywYk6U2Cwh0Rf0Bkj0HekNUYqapYUG6k
	 AqjwYIW18ipc1B4NbPyB6KgIjZ7wnKF2oNK7Cje2q7+Mdatvej7iWutiN+Bc//g2UVjC1
	 W0Cd0SLURikkOcjBSvWWpYLEEpr8Nj6iQPCzxf3pIRkRn8hTQ5jv4PITtlX27L/uVO1Be
	 ydtJsYE1gPBpWEFhEzTKbXGNrfw3CNZli+tw2GGFRWzgRbc5lGSVE/pxih7nJNjIVrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582164;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=okV+MWVCcAbI7GYvNVIoJrR3vElZ3IqAI5wCvA8hio4=;
	b=U0vnzuk4arGnYWTIx52NKTsqwjXt3aa/H8YDlcmowq8gmGQRysXFVXfh5W4u4qKHWJCv
	 owW3pImW45/Nzz58bwo9dA4MTkzNk9ZSlfxuiDDpjcx3+KtthohRh35P8c2MqsDHhrCO2
	 VluoFyej87spm7A7Q2FkhvIW5Ol2Eylp8svWVO1DHuAv4FmJa69Tz1zLhttZfdeLLdXx0
	 adh5DI2dKMgFeU3PFI5iIEX/gqtIQRGvUp5fVHtgoJNuS3QcIl698Buurg7xQQje/+wPR
	 VGWwxcckl/yDE8za4sVVMloZgWmUqlV4Cz4NQNDT3J6Dkz5k1FnTwI9dNSZbkxMijoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=UBjqqrha;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eNQR3BDf;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDA30606A338
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 08:22:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDA30606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=UBjqqrha;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eNQR3BDf
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5B9B11400208
	for <stable@vger.kernel.org>; Fri, 18 Dec 2026 03:22:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 03:22:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797582162;
	 x=1797668562; bh=okV+MWVCcAbI7GYvNVIoJrR3vElZ3IqAI5wCvA8hio4=; b=
	UBjqqrhauOJB2PIM/lkKWl+4IOXGmU3NrJD6U4yxfJRbfcUYyl9Ddq3fopRcJk/i
	zf0eBxF3+aU9DWRwoETOzoRkBb/gUuYNemTShJiTxmMCtPMFtF/BoXlgx8EWUcPy
	dCGWOoCbH1zTNILHCEZjSaoi5oget9bkgoSEx4leDItVI7zU1W1QntwrAOR0gedz
	lc06wL68YbwzH6gZKBr843q5x+KOIw5HBe2o7sY3QiZPKPyXU6oz0Rc055DtbVsr
	tygbiVxbBtb9YfwnItlYkzPqRnlTMk5xIu3rJVuUTAJYlFWD/dWd90R57qdyZqTe
	94Atry4O19CnUtTie4wdfg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582162; x=
	1797668562; bh=okV+MWVCcAbI7GYvNVIoJrR3vElZ3IqAI5wCvA8hio4=; b=e
	NQR3BDfGbgJZpFqcsH7PpWsJsjWNXjqp4BcxtFdVNYXj+nVQg+V5zGnqqiPe1O3N
	H+AUAZeogNxF7o5l6d7LwP/xhrZ2mSGZBMvzXoDMxG8cVbVFIVZXV0644Hhzi8Gq
	Nnvstt59eLuEuctnZJatqQO0e27haQHjP0a9jVvoaDs7NQ1ptfPR0eoubWM8dreN
	ge22cIS7gYTomQFxoRSqOHktM4BPEH/4fIVna+y5eD+ZFTBrJgUd0h0Ypni4IVGF
	nOaN7EVQtTOMlV3ciyBPbnds/JFFRKUCZc3Whxm/JOLfUQLfYA48H1FiZGTiqlW+
	OSW9MN4orJygXT5Hrb9ig==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582162; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmRAcmFnbmF0ZWNoLnNlPg==;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:exBUUMTTq9jwvEPqdqPL0JktxxndGt/F/Z2u6HwpX7+wxVR
	oGgbdomld1kIsIyMfjlMqCi4hd1Sq8LhyTd9Mx7Tvmic+Nwz/B/ALfIR4nurGT+h
	RLh1uFPKhPmZqtccHkRezH4epMhdZMtT3ycYPELr1iVC786ijPVdZ+yNDa5cqS2A
	0KYW1kIZanYZ0F8urSIIiKjJV4b1G2xg1C2B1fK/33m7QMgu9qQxOcSznHFYe73d
	VGZ35RKAcFX6L/txdhHkZENDrXRRzMvjnBpflkzbzDFB9ba7lqkTzXuqGR4GI3AM
	foKsB4q2SQvPWNtTO56yYBeV2fSSj7NpLWQ3U7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:DUj+dxmDThZUqGHQfr88h/sMwT+NAQ7bqh3CyJMnS1Q=:2uXzAo+TtniJmBiZQNz3/GbPJKa5mNzwpvyfrbJzGIc=;
X-ME-Sender: <xms:Uu0kaxnoWBGbqix4yg_vU9s0JCrFoxGxVjD4pjk15Z_Hfme2Xt3vow>
    <xme:Uu0ka_YoIRtHnznM24h1eMiKvueIAaPt_NoQyterMVfa-HQZ5AocKEUG7FMOLzR7C
    ucx195v1fuGcLX3g6kgexcw74GpFR3wBAmJ9IlevtojYbDSsLaz49nl>
X-ME-Received: <xmr:Uu0ka7RJ0fUMVTi9gTM-dXaFjdeo97yHX_tIQs7lVAp3E0FozTGFSzLT7W0zeF30q1i6uSHX1cYJZRdxhm3-Qm0PPKeP5nk>
X-ME-Proxy-Cause: dmFkZTFcyAqExHtnpX25iaIE/X39BrpFdc/zumL7/6O/R5bg9CY8CmK/44eoRL90mr6+i6
    soaOQZqCoIlHiz4bqdMeUCx8qBCs6r0BNSSIr5ojmfhRzN/DE8MNGRL6h1sWZZoc4wVm6E
    /I7gjB4GPlAlkCYxsI+d3Py9Ylt3rpBSyTRY3fa2Ab2ZRffS5NXgEEh/pNBRKqrDDWHHrX
    7rCABIsE+qiNb4s3Ox7C5hWM4cZz85Lm237gzFnC1zTs1PrQIc33ZTiTPfJj4ytga31oQe
    XGJooxvak9G1BZvYd2TZ+qtYYi9O1yx0m30PlrslPu9wWkCDwisZke5lCazwUfoVw8K3DR
    0WFL+lnaqYHHHtlJkDdW84xOK9jF038V+PuwsRnMAcjQy74ZPuyzm+zmqifPTbA38Fms3B
    Fh9o7fL8Zwk6u/DFcS4jF/sZgHbKlgPjon4qEz/uq+VU78wM01KuDB43RLSHXme7JOKTBM
    y316Q5op3jE2oWyage6gpwUhyIbWRm/Bok3YG4UivkW8E0b+2H7l8/Dl2jVZCH1Mtb7Juy
    tDTfi0jqZb4Aa2BOAnbp2AKmzb+3wVoBOXhUf72k/RaDWrJOJk42xPxfHuRvv0Ydlqfm/S
    7QkxkovL9yrXDLXcqaNoHk2+b9KjudtPuUM5V3zzVDAzv0f4OrsMWS7Ox4Xw
X-ME-Proxy: <xmx:Uu0kaxvP0Mk4KI6NIoYPdTPTC2ztTnl7Cv7raCVAGTyj-cA69cL-JQ>
    <xmx:Uu0ka1GgXmB34zgIsMDJX_uPbM-Ul-YGcprxeR2ujauwiaq7e6D61A>
    <xmx:Uu0ka6y-oCZdr5qia1eL8i-fnwVe4b4fJ-ZOjtbgSfUjTOgbhfUAbA>
    <xmx:Uu0ka32zVpUH7eDIRGwcyWUJ6bw1Whn3U_YKtzdV7vHfwNKUBawXyQ>
    <xmx:Uu0ka7lDqBcR3KHzOD9t8mtNIMD26NPRN5KBvDwwJbry75B_X4neaxuP>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:22:41 -0500 (EST)
Date: Fri, 18 Dec 2026 09:22:40 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>
To: Hyeonjun Hong <hyeonjunhong330@gmail.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>, linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/3] media: rcar-isp: Use the ConfigDMA pair size in
 the job prepare check
Message-ID: <20261218082240.GG1104229@ragnatech.se>
References: <20261218004914.72493-1-hyeonjunhong330@gmail.com>
 <20261218004914.72493-3-hyeonjunhong330@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261218004914.72493-3-hyeonjunhong330@gmail.com>

Hi Hyeonjun,

Thanks for your work.

On 2026-12-18 09:49:13 +0900, Hyeonjun Hong wrote:
> risp_core_job_prepare() limits the number of address/value pairs in a
> parameters buffer to (RISP_IO_PARAMS_BUF_SIZE - 8) / 16, counting 16
> bytes for each pair. A pair is two 32-bit words, 8 bytes, which is what
> risp_conf_dma_prepare() writes and what the VSPX transfer size is
> computed from. A buffer holding 1024 to 2047 pairs is therefore accepted
> when it is prepared and rejected with -EINVAL when the job is prepared.
> 
> Use RISP_IO_PARAMS_MAX_PAIRS so that both checks agree.
> 
> Fixes: 2151350f60d1 ("media: rcar-isp: Add support for ISPCORE")
> Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

Reviewed-by: Niklas Söderlund <niklas.soderlund+renesas@ragnatech.se>

> ---
>  drivers/media/platform/renesas/rcar-isp/core.c | 8 ++------
>  1 file changed, 2 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/renesas/rcar-isp/core.c b/drivers/media/platform/renesas/rcar-isp/core.c
> index 586a5adbedfa..d62bbbdd8847 100644
> --- a/drivers/media/platform/renesas/rcar-isp/core.c
> +++ b/drivers/media/platform/renesas/rcar-isp/core.c
> @@ -274,12 +274,8 @@ int risp_core_job_prepare(struct rcar_isp_core *core)
>  			u32 *params_buf = (u32 *)buf->vsp_buffer.cpu_addr;
>  			u32 pairs = params_buf[0];
>  
> -			/*
> -			 * Check config pairs not larger then buffer.
> -			 *
> -			 * Remove 8 byte header and each pair is 16 bytes.
> -			 */
> -			if (pairs > (RISP_IO_PARAMS_BUF_SIZE - 8) / 16) {
> +			/* Check config pairs not larger then buffer. */
> +			if (pairs > RISP_IO_PARAMS_MAX_PAIRS) {
>  				ret = -EINVAL;
>  				goto error_return_buffers;
>  			}
> -- 
> 2.34.1
> 
> 

-- 
Kind Regards,
Niklas Söderlund
