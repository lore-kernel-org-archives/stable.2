Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407780;
	b=h7rIhefs12BHjjjOtwD6DeL8zfDzcvh6iTa5M7iWlPmjYssfk2naWtd43md5qv5PGLqu
	 FrQOy6WXVeLrkcOQbmOQWDvHD+4AjyRXlshC4yls8H2Kfwt7NX2+/FLjO+IXehTZjyITC
	 ppD6xHRdgajRK3hjSGWvhMmYTc76JnfHeptKmvyqaGn6OLaoHW5/D6R/tSd7Z3h9zSh1s
	 m/T2bAi86Mn6Ipi+VTSLmyTKKHVaWRchHq3Ru+0jTYv8biX2WoPzm4c8jHNsdENT73NlJ
	 L1dHnG08c0rGmdAnkffzd4afS8m+DrsNqetZcGzm3aqYq41dzbbEl8kLkfJ2p+nIFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407780;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gyIeEjxw4QVhlpFGmECqWtdl5BTtUD3PzVwtnUrGCz0=;
	b=VrlUEFqFtUU+zqu0d6ze4a0FQKiOLePL87qxl1imNLOAGU5YN4YaOoldtHofplfzKzVn
	 abt5iNonIG1A2R2zcKL7LWePZXeW6AbqGZSPkxUMHr7dn9qgenTrStEkqXjm9BwxBYZFk
	 vowBQJc0Fa5uJLNimJGzRrrwgfFie7BnZyceIOvk2t/jRLDG7d8Vq3Bsxi6P2SaDJ60wX
	 6D2Qsp/5u6rAJJHOkyXiwpS4KGCKh2pS/aPU/3Ckp050NiMSfLdteBfeqJVHt1ei2OkUH
	 PXDSkq9HWH0Z86q3T2CTtMz1xIduXiyYzqWYi9h/VlnMK1KkK/XRLJBu3QlLYX7aDuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=lBCZhVxx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=okXt3iJp;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EBB6606A32A
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 21:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EBB6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=lBCZhVxx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=okXt3iJp
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 81A4A7A00E6
	for <stable@vger.kernel.org>; Sun, 27 Dec 2026 16:42:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Sun, 27 Dec 2026 16:42:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798407778; x=
	1798494178; bh=gyIeEjxw4QVhlpFGmECqWtdl5BTtUD3PzVwtnUrGCz0=; b=l
	BCZhVxx7gx/KSK0Q2QhCCYTUlVAGe7vocrHTaIZe4rLoTvtVacXrXKeXQHobgzR+
	7gAvt4wTqNC00M6MhMHlccHrM9ivcH4z1j6aj0Wy6GajHgdUHRrqunCS50Kf5i6W
	y76kvb76L8pOckPP0knA3/pgfxKph/xpmgOl6n85F43W3bgyH2LZZL7BDZH8syfa
	iNHDt/OYeNaP/8MMVMFK0GSXrGp320xK5P1TQQt9hnDcIbTHTtTRRK+paW1xz2NN
	hV6MxZ46r4X+1TUPGZoPyduQ5X90BwyjvHY9t/yzPcQtGeO4l6C5lMdnmRHym9dI
	2FFL3mcXGJHJJt6MQtL6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798407778; x=1798494178; bh=g
	yIeEjxw4QVhlpFGmECqWtdl5BTtUD3PzVwtnUrGCz0=; b=okXt3iJpq0arHG8A6
	ajxycovYU0toqBzvq/EZ1Zxugd9/raFNHcIPrIG6wjbmyh3wUvFy+KVS/fSDlC9F
	mp5xs9lKLdt/ppOhvPDfGcmOVjF9hfJsyShm3W4JDL2oW0eQEzKdCYFgY79xKSKC
	2sEC9EWGnhOL0IloEB332DiW9hqlx0h0p6696KOEiIJbptvLpz62YNJHKTY4sBm8
	d5VcRq8EGYe2BmA4yWATt681Crg/VlikjEaYYmjCddTke9dK6psjn0wM5pb9avW9
	daR69YoML+ZJ1Awe3OyEc6Qz+D1ndqL7QTsUpgOujuwXamhuYQiTZnhzOXnBxPRA
	DF+zw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798407778; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:euf71RR4w6ZDwc2jdAf/KnMEdQFJFMFVcWkmc7A1lQ9b2IU
	GHtrxlCeH+8JvsjeOydAA9762Ho5ZK9eniwBCeVeA8M6O58+5rVg5c6Kf7WJijiM
	xoWIoIBjRsUOdJPK/R4EG7r+7m2pWkopbRfuun4M+q7Gvw/WrUeaXnI49c/uEl92
	RwSsm4XCAIzpbnqOA2K/MtBWNoWpLkt4ChmnhZ44qJs/bDEWDK8qzgvpaALQN+PA
	EsQ/9Tfpf9ScqZPuplWTyQKXvJOXDGRVxiy7tDEe4M2D19rcsql6Sz/7AL5uIQIO
	80A4gWMkLmpKeeRMyg+7W4dckPK3YYMl0+Rs90A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:E+rGuCQlDVROuSQpzsBaZi15bxrz9KKbkbl7FjlRxOA=:s/it5tK6KPwJ8hfv4BpPHXV22fjPEAFHyhSvqU3w+8w=;
X-ME-Sender: <xms:YYYxa-Jw4plOvLkRQCpOInNY0609iGprYaNKEkgrnfsoJn-gH6--OQ>
    <xme:YYYxawI6FnisVwYrYG-t6SvnpRRkSuCXz-ppTbFFs3XWL5AK3T5mjz88TTg5ZxLvD
    mi-p0cYRC29xQcvtAqxx7Km6xLzgX_dKDKl57crFNPQVJ_5lMJZdyCnfQ>
X-ME-Received: <xmr:YYYxa1UNq3dt08WjAGgpH-BbVT71VDpvuYXC8WLWospFvZi7yiP0XZN5y-fllDqo>
X-ME-Proxy-Cause: dmFkZTFqO/Ak+EcTElqj+o8zF+tQOUYRlouknIqlmTCyrFnVO4xgrUFMCAZSH71D22tCz6
    cfVMyQ+PK/i19kuwGUa0rxDuVhRoDUgN0G9kvJIlrvDjzXcMYlWvi7+p84cuKzNApfH2UJ
    qRJRQZRr5ufmPgZQ3/4w78wfnGFietCyI4HFiyWsUhRb9gWF/v+pz8EK/8kXg1T7eJSest
    uqsplaepD1HSKqNCBvAkRfcNdJfMoXhYIGKdjjxXOJibrTTKIs2nHkvzI/ZFcK/uIBvWzq
    d8btoaIkD0Py9uZaVsC8jcTVQwz5cQC71/j797oNYdq+kooR0RNezl3vWRR/Y1IWsAGqaZ
    fq4HxHttKJmDNaFR+TeSZRYJK+csw/4/d81qVG+k2KI5iSz0dHGbeZdzDF6duIgjgJNeDY
    Sa+HZkCN1H/H+v4cMf9BLbi6167x+GFW4YfxNmlH+G3JCwdjeSyz0ihDcmauoM62kJwE35
    pVy1bk1B6wnti4BNcg5EAEHSt50JbiAGkeJG46uXnWh1DPnSDKOUxEmGDTuuUiVrkzc6sD
    AxVaZkVMGSS3LRubMLryOQGRL+XpRXDVrpdjh8cEmxRmtEkPxjjYXvMEPRb+my0tMXWhAF
    R1+EF4YBJCWy56pOTvN+RKThqZ/0tHFCjVYAk9MvyLEeeCkYWIdw74mN+p8g
X-ME-Proxy: <xmx:YYYxaxkJ44IM_wGKqfRloOgx1uCqIAUP8kMF-PNpJMrkVSDFY0Cbrg>
    <xmx:YYYxazmmpkhKPwOBuHGs27G-MNm5M6ljiASPaDFv2Y5iJpT8eeX6IQ>
    <xmx:YYYxa5bci4USbglKMyiunsShMwyNf0fQdkHm4QysRcPSLX3Z2cjssQ>
    <xmx:YYYxa9SEIXrdkpIfpCUN-NRd_DAQ4wVZvn1_w7txnLI9ZBS0SFuTFw>
    <xmx:YoYxa-8L68MsTKkSGm_BKpY4Q9MTpPkWb_SkqRKDklCuwKQse5AHlD3u>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 16:42:56 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: charge RDMA writes for the data they transfer
Date: Sun, 27 Dec 2026 15:42:49 -0600
Message-ID: <20261227214249.264877-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224011916.730-1-choam2426@78researchlab.com>
References: <20261224011916.730-1-choam2426@78researchlab.com>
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

On Thu, 24 Dec 2026 10:19:16 +0900, Yonghun Shin wrote:

> +	if (!h->Length &&
> +	    (h->Channel == SMB2_CHANNEL_RDMA_V1 ||
> +	     h->Channel == SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
> +	     h->Channel == SMB2_CHANNEL_RDMA_TRANSFORM))
> +		return le32_to_cpu(h->RemainingBytes);

An RDMA write that is refused here costs the client more than the write.
ksmbd_smb2_check_message() returns before smb2_check_sequence_number(),
and __handle_ksmbd_work() then skips smb2_set_rsp_credits(). The
MessageId is never consumed and the response grants no credits.

Each refused write costs the client a credit. The unused MessageId also
holds back the sequence window, so after about 8200 more requests the
client has no credits left. cifs.ko then has to reconnect. Without the
patch, no credits are lost.

The refusal also ends a compound. When the WRITE in a CREATE, WRITE and
CLOSE is refused, the CLOSE is neither executed nor answered, and the
file stays open. Without the patch, the CLOSE is executed even when the
WRITE fails.

An inline write with too small a CreditCharge already has both problems
without this patch. The patch adds RDMA writes to them.

Could the check be in smb2_write() instead? It already knows
is_rdma_channel and the length, and work->credit_charge holds the charge
until the handler has returned. Next to the existing test of length
against max_write_size, it would still run before smb2_write_rdma()
allocates the buffer:

	if (is_rdma_channel &&
	    length > (size_t)work->credit_charge * SMB2_MAX_BUFFER_SIZE) {
		err = -EINVAL;
		goto out;
	}

The client would get the same status, but the request would be completed
like any other failed write.

Moving the check would also settle a smaller thing. The response to a
write that is refused here is not signed, even on a signed session,
because __handle_ksmbd_work() leaves its loop before the signing.

Thanks,
Ian
