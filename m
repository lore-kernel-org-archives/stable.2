Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509165;
	b=v3aIATUi+IJao3V+PXOIrj3CUVS8s/0diyo3sVF/ViVAensjEneAFgIQX+GZ8ECUzF/j
	 EDi6Mh9Vfe4VpJN4ORtIsMINtW/r5f2/V+QStqCeHQmBPTiGzuwUuQXmDXfVy90Bq9jDr
	 sRp4FwvPQ4QyGcsGMeXDxxPYCgRV0eByrPOBg7oECywMPUlSp19ANuTnWr6O+hpbPiRbo
	 1QFyiui21uR5PX+5sCLj5R43E4ky2aCZaZg7rppZBue6I7d72gN7O5QTBLUJM3R2zO2j0
	 ahPFnlM7xg8fATvDqaeAOmCRXFqvLIYwqSMoeptfsLr7RSjazX20MkjeDMuZW2vYhpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509165;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=61rli7PBSV0EFcTc6V/W3C0LoY6P4cZyArXfVoZCj2M=;
	b=dopMQpfao3yGhZCSvXzekyzEaL6iepCVqb2ZixxE3S72xJ3PU8xqiQxye/feaiXeHsIQ
	 tHxxOrJKqKKoWpcnTwjU3yclUztBviK1cRSJ8rLFz1JKUPuN1fBSmDmcyHEDSWAZ4l36k
	 UqjRo/ALtCdicZnFfKXDQgZ4HqzDvgCOdYSi2q7jYZeLAzsz3s7352r47HQLKfTuXqOGx
	 PqYfeZx+FRAy5ODk16do55tdyk0FVjfv5D5y5KqUMyQcwclgb5Y89YL0CoWtJ3Maq8y94
	 U/dpLhJCn9skBFU0OBgqlOYKnjKaX4gHVedM4G20d5MYGm1KAo1+gWS9QhbXn5uTINg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VDrS3gQ2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z03XVink;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEB72606A335
	for <stable@vger.kernel.org>; Tue, 29 Dec 2026 01:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEB72606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VDrS3gQ2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z03XVink
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7D5C27A00E1
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 20:52:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Mon, 28 Dec 2026 20:52:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798509163; x=
	1798595563; bh=61rli7PBSV0EFcTc6V/W3C0LoY6P4cZyArXfVoZCj2M=; b=V
	DrS3gQ2oO68OSMjnJrnfd739Qp1YPyU4sd9XfPZyD0+fcVFOdCYRFyJ5h0FUIQXE
	/AoyX62si03DSXK4QKQ9w5uifjUB9lq/uWd4jLXzwdyA4U5aQ7QdOdyGDmF6zSM0
	31o6zjF1M5NaLIQMygyHUWO5HnyLQ4PxlZFpAFUCPY1uwhgjj408oZAOh8I3wxVk
	K1AdrpsXX5jtvRzdaYkbDcWm291SXHdY862g+Qz5ZssdkPTulwhULEMJCQXk+HVd
	V89eMajImP7kM4+aP/AX4473b1gPzb43i4Hasq3JHfob0s9L6Pznad+K2tJA3f87
	9ys8t5rpjlf7QbyBE5lKg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798509163; x=1798595563; bh=6
	1rli7PBSV0EFcTc6V/W3C0LoY6P4cZyArXfVoZCj2M=; b=z03XVink/mA2jyexr
	asEWSE2ULBpNtXLhV/tqqwiOIUkVZ2/ONnTBx121pxMxMmAj+Zau66bWJvpJjtkD
	WiHG/oENd2E1PC78yMEn8dUlaGZ4zmWerb37bb/+SnIl+6QiUmYSFekQSUHfY3A4
	y6YzUKTCw/6bYoulg9sibz08zjDWQ5+IvR9dWYPG8DfzRhkwvozAfumYYo1Ln6OF
	lwetpFjXDzpt18hJt4zN52qGoHDoxi4sTyB5AwNkvu7klTtcljA1B9VcLBOCI8F2
	Q2PtySRN7ITp5cTufTmZABCGrY8H2Wq8SZqQptbuDXSjj1jdumsBhbz/b1tkaWS9
	1IaWw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798509163; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:RjTd220cvtSjDonT0WCXxApcmxqzavyo8MH2MyTBDE2WJSJ
	qVhgzmrLVVhAl27Xsy1cefpOzU1MqzLr1TbwCkb7056h4CAZ6XZKe5DEPz6v77mv
	GB9+sfp2LfDgiaeuGXwFOywAkBbPYgEQATFz+1U1PJao18IH39RJtWlg/VDqHV/H
	Oqb/sLXsKPV33H9YwoCv+7/oKb4WNadCEswqT2OfBXEZ+XC5+6JKygNm9e2Hyuf0
	VUjsWUbygfY5cI1jVizUjH1orIiDMz64sSy8tvS6o87ba3vCuDIaQe6qDuLq99N2
	kvIJvRh9ttihcsWPAGUshsfJB0VD5/yhe1BdaPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gXSAUW0OZjZpPVXunVTRgxfFUMOIzChAd3bV+7CFM1k=:61rli7PBSV0EFcTc6V/W3C0LoY6P4cZyArXfVoZCj2M=;
X-ME-Sender: <xms:ahIza2BoUIiQs64oXa-wUM2u7yc_wns2UGt8p2Wb_Vhx_nnr-Cb7Aw>
    <xme:ahIza6jOazVRfd0vnamZdgzNHi5HV_znHhVUBl6XkRFzD6OfBndxrY72HOLnnQgFY
    xN8TkbgBtIVfAlKDijXja-4pdBo9sY1ZmPZwo1HXppmYn2j70gberME>
X-ME-Received: <xmr:ahIzawN8sPVSVGXufqLmzn75KW2wH-ZC1gA46s_J97Ude09xqerFQVOqWxXsSSOs>
X-ME-Proxy-Cause: dmFkZTEeMqHMStlp0JX32BnJy+p7A3SpIcQqw4y5Eni8/31Bl9lsNWR2D6Fewf3NXuOGO7
    WETD9/dLu8sVeYcEboFp62zkWm81N3EFV76Fkd6ljhMdoUHZFKYVD9Iwo0Owj0TAX+aXNe
    q2hrvVc9B7ezSzXtOiX+B1kzspY4JjKF+lXGuM5CcLgzBu6H/jb6Ey9KehYUmQCIB994ci
    tqGUhx/o7xQQwnZwOgHeKFqbPLOksLsoMqRg3ARlYW8/3pw5VHeTVSRRSUenkQOvesE15G
    qzGu2a99cI1nEm/KEo+CsAxPpAErSoahmbRsm3ROMpKYolF2JFJwRh2WbTI2VgQsjloTIx
    GurD87ydM8IaoX8X2L/TbZoNLHsSiSIWF+ttp3ypg2wc5Sqgi0urf2OEUIouoh7C1+OdEJ
    MO8q3gBWQGh2gSsOgP5/jYecbnC4YFt6BEtY2cRAvFNVdSAiVnKtvwtLOsWVMDTh3ryVUm
    Naql6tKZKlkUDbkGvyco71Wg5XwvD62eAMCpQzGZhS7zh4e+bfVZR9DBSnz/b/ogIORZwE
    Ll/30Ofyo89DPaLwNUz/i5igofHNoLvcO0O8XvhYGHYWVNWUC61GaLgEe0E6ei4Vj6jLZF
    NRyTJ4IG42bh+KmgUdKY+S8k4R6CY66Me52dD6VmkhxN2wrU1SFoUbbHcIhw
X-ME-Proxy: <xmx:ahIzay99C_n6L7WJZHUq9-wJYM2BC-mZPVog6HQ3TuNvPgH1eByirw>
    <xmx:ahIza5fXcwhHPXUYzmA1ILW74QoQkmvzjydAixDZq-5pWC9mye2FIA>
    <xmx:ahIza5xV7JCbpFbjeA5jakCxADvcGGccGDTmJnQuIhiWHsJPx_Giiw>
    <xmx:ahIza2JweMTnkiNxzSlM4LuhIIxegtElTtz9JLyD2i-34FvHakfT6w>
    <xmx:axIza502kRW19Nkv6PqbE87jeUT4b69RTGYTSDUnejwvkmwQihjH18R6>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 20:52:41 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Yonghun Shin <choam2426@78researchlab.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v3] ksmbd: check byte-range locks per open in zero data, trim and copychunk
Date: Mon, 28 Dec 2026 19:52:36 -0600
Message-ID: <20261229015236.789434-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261228105636.447-1-choam2426@78researchlab.com>
References: <20261228105636.447-1-choam2426@78researchlab.com>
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

I tested ksmbd-for-next 5e79ab209b4b with and without the patch on a
KASAN kernel. The tests cover zero data, trim, and copychunk under a
lock, the stream copies, and my three ftruncate() cases on a cifs.ko
mount.

The patch causes one regression for Linux clients that mount without the
"posix" option. fallocate() with FALLOC_FL_INSERT_RANGE can now fail and
leave the file changed. On a 256 KiB file, with another client holding a
lock on the last 64 KiB, I inserted 64 KiB at offset 64 KiB. Without the
patch this works. With the patch it fails with -EACCES, but the file has
grown to 320 KiB and its data has not moved.

I believe the ksmbd refusal is correct and the cause is in the client,
so I do not think it should hold up this patch. smb3_insert_range() in
the client sets the new file size before it sends the copychunk, and it
does not restore the old size when the copychunk fails. The same already
happens on trees without the POSIX extensions.

This review was performed with LLM-assistance.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
