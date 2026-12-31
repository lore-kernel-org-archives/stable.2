Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798729383;
	b=jKXD6oKOejRKnkd1GULvMZNqXVQ/n+qlac/JAAcOBkKInUiZ4YpxDWTVfEaxKQH97ppv
	 /xVoe2e7PQAKBdtebYXgjtQnoX1Abs3OXW+zp6iaGGOvn9fGHyf6xzI21RFzM48Gyzx5v
	 ng5MqGIG7Epo+f5f1AhuY3qkAGMp6SMeb9n9DI3AHiKp43LMeu1N4kmI5yFvaCp3BQQRX
	 xUXdsbCvqNwoCen1BxIjV6Uu/TERVRza3I+gDfh1tvFJnCkfp4oahe0L3O+CxEKC7NrYk
	 4RTdc9mQTVsrF7sxNFtEs5b3QK7MTOj9yaSnBC3x2NvFCH8fNERDmSzUhOY6uwC0sMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798729383;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
	b=1kgTLr8RwYAEyMItSTOJJfQWQjpfl0GPusU5Pzktb9pWKrgxU+NbcTc0drvRXphYeEkq
	 mI6Uufh82REyQRstCZ5XcmN1jGAM8plS+dv4OV4Wd82CjCOjJi6+C8UsDiNXQwtaFO9Yx
	 +U3i69fIh4vDRhSMckW2+arX0V6BIdAuq0QUZYiXZTHjRmNRTgtqkYLTcbAZ8XL+7RFAJ
	 vJgqN0isXiH6XWdtxs8SXy2jv+PZXt7NprDPDkp3ehqGU7Z6cNoAgu4QBwEIJkyZPguj9
	 yHG8xzbmj6RXa8xy1iMbbSHmvFnzaLkHyJvwO3C8XSohRk7dj1qJBxfXHiXtMQpXsvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Iz4UJ94C;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwWLzuyd;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F49A606A685
	for <stable@vger.kernel.org>; Thu, 31 Dec 2026 15:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F49A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Iz4UJ94C;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bwWLzuyd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798729382;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
	b=Iz4UJ94C5NcI3MtdWHFIE2YzzkW5UW/LtV4+MK32u70HF+q0sdTUefEAZuDn23psWn9njv
	1Ov+68JLQksWrZdUWhiiX8cm3qXIOs2yAw3lAeuKcaIj089hgSdvq5d9/xEYTST+ypPzyr
	SE/+iMqatr0wjBVpCYmG7yEnTHw8A7c=
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-156-TKZX8E8oNsC_YKC7Ejk6fw-1; Thu, 31 Dec 2026 15:02:59 +0000
X-MC-Unique: TKZX8E8oNsC_YKC7Ejk6fw-1
X-Mimecast-MFC-AGG-ID: TKZX8E8oNsC_YKC7Ejk6fw_1798729379
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9538d0fc59aso1602509785a.1
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 07:02:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798729379; x=1799334179; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
        b=bwWLzuydOVLWMMGRYuB5/z0+oaCBkjSfzLZubRqM/vlIeHCEBtxBpWiv1IFMxmauND
         TSg434aF69MTZOMP0vLrncIkSMoC5bLOZ45CTm/CA4RrkRUlRXumZHo+bBPJAKKHF/5L
         ehZWk5ZuoTetQutxgERTY87R8Xl73RLYXUZiGFcX3ERTTwOIsOKXGCDd+MknepjVaLEm
         EV3igCbBMBMkdbKalXH1GK62dmqaNdmF9BDTo/G/GRmsI/j/DV2pRiS/UcbSmgolICDb
         zLf0DUOnXlv4MFE3NESWm2lKx+Cp3pMTP92pikUcHKWN9REO9Y62Yc78fQkNv7SxBQF0
         MOHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798729379; x=1799334179;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dbuAM5i2DSFICYgMpXHcrtP/njZRmD2zWtShPaGD8oA=;
        b=sZMtYB0SqDVIvE9494jGGHDeUmJMdR4osOwy0aUsQYgsXIBQgfh/pseIT3QGls+X0f
         cdjy+xPSMuQ+UaG7VUUBYe/RknUxlp5kik2R3WNKQBhQxGYG12E3bQ5cOLeTpnBLiRBd
         p27vV5bxsZebgIplS6klNJPKCI2OfRycdzpnDgRCJ7TKI1l5lOvj3a85KeUuaOU14Prj
         kIn4I9+rTPXZeIE2BL2l3sMPEzDAVV8K1ja7gNukv0Zmp7/sz1Q0ylMCBqBfEO3bc7rq
         YBCOVu5RTbrgLjgEbuPzzggVHoyVFUEYwKgQc9IcWmd90kKE9TOGEtMoeca+/ATOtv3i
         p6cQ==
X-Forwarded-Encrypted: i=1; AL+hErEylnEuY2PrjhTBm59+BX6Yi642Hfs7siFwP9YNyPi3ovTJSN5xnhQsc7ElSb2yh31h+dtyJDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/mchY67X+0OUMTF9RD9s926oSZbVVMxnP0i8u8GSx1nHJc4b8
	ML2Zg3KPsTPnVU3vJUY2tnh+ysg5HJzpbsq5gLriCTeqKErOF9M2Ej6vpSPBLDw35yyBVKuyxdI
	vfuLBLcHFLOr9M/rD9Z1SI3eS4a56OPOo68z9IP5MrUWT8AFVSIyvnjx9jQ==
X-Gm-Gg: AZFdTZeeA+ExMVzlFdW/RQWXNQuyiNcaKc1V1+r3+oGBX3BWaNPjBXTYvfXw6O7eW/O
	shWLCdSfg1WjiQkxsgot343E85vOjTSA8UVtxjhWthwqZlKYwlvFZkoDDNNteQ6QnBOyoIsb2/L
	GD/k7XF2vPA2R0Zo71Do0rEP5YdyrH5A8i8dJ+eLrYD1EOLMpNiJejVD2SCdDXWvuX5nDcyDprN
	7eKaf57obm67VShMrgbrdKTUbxCu8CHOpDOHO5sOEuEKE61bMNFauWeJrJ/sozwQBqR0E4295Rx
	kWjTR3UGBfQ7mD+/uLkjPGPJx9QHFQVP+ufyZ4KSJ5PGbQ8h0Iko1SbURIQXal7Bynsaqdu94uJ
	ha6FPslxcRkAMZTqaeQSIxdiN+44FcCK9SnTjduKAgHOrBRQpZLUT4hU3wSovaFh2i7PjmaHSNY
	RMTpQ9uRG88uHfCX6WN5jqHFZ4cOJCWP82HrXWpPApeiqG3KupA1/6XzVaWIxe/n1R/wbS2zGw5
	/t8Cov9QKrWU3J1mjr5G9TqVfqFi44sKd8oGxmkJlgdlcDbitZGtxUgfO0=
X-Received: by 2002:a05:620a:1988:b0:96d:5a08:ae58 with SMTP id af79cd13be357-96d5a08afcbmr538260685a.4.1798729378578;
        Thu, 31 Dec 2026 07:02:58 -0800 (PST)
X-Received: by 2002:a05:620a:1988:b0:96d:5a08:ae58 with SMTP id af79cd13be357-96d5a08afcbmr538253185a.4.1798729378021;
        Thu, 31 Dec 2026 07:02:58 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951def4cfb0sm2825865085a.13.2026.12.31.07.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:02:56 -0800 (PST)
Message-ID: <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
Subject: Re: [PATCH v3] scsi: st: validate EOM sense residual against
 transfer blocks
From: Laurence Oberman <loberman@redhat.com>
To: Junlin Li <junlin_0118@163.com>, jmeneghi@redhat.com, 
	James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Thu, 31 Dec 2026 10:02:55 -0500
In-Reply-To: <20261231093134.2932018-1-junlin_0118@163.com>
References: <20261231093134.2932018-1-junlin_0118@163.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, 2026-12-31 at 17:31 +0800, Junlin Li wrote:
> In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
> set, cmdstatp->uremainder64 is cast to int and multiplied by
> STp->block_size without checking it against blks.
>=20
> In variable-block mode (STp->block_size =3D=3D 0), blks =3D=3D transfer =
=3D=3D
> do_count. A buggy or malicious target returning uremainder64 > blks
> makes undone exceed do_count and enter the fixed-block EOT retry
> branch. That branch passes negative (transfer - undone) to
> move_buffer_data() (OOB memmove()) and divides by STp->block_size =3D=3D
> 0.
> In fixed-block mode, large residuals can overflow int or byte counts.
>=20
> Check uremainder64 > blks inside the SENSE_EOM block and route
> out-of-range residuals straight to the ST_EOM_ERROR / -EIO lost-data
> path. Also restore count with count +=3D do_count instead of
> subtracting
> do_count a second time in the ST_EOM_ERROR branch, matching the non-
> EOM
> error path. Subtracting twice underflows size_t count on single-chunk
> writes and overwrites -EIO with positive (total - count) on multi-
> chunk
> writes.
>=20
> Found by LLM-assisted static analysis.
> Compile-tested with W=3D1 on x86_64; not tested on real tape hardware.
>=20
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Cc: stable@vger.kernel.org
> Signed-off-by: Junlin Li <junlin_0118@163.com>
> ---
> v2 -> v3:
> - Restore count with count +=3D do_count instead of subtracting
> do_count
> =C2=A0 a second time in the ST_EOM_ERROR branch, matching the non-EOM
> error
> =C2=A0 path (reported by Sashiko AI review).
>=20
> v1 -> v2:
> - Move the uremainder64 > blks check inside the SENSE_EOM block and
> route
> =C2=A0 out-of-range residuals to the ST_EOM_ERROR / -EIO path instead of
> =C2=A0 skipping SENSE_EOM handling (reported by Sashiko AI review).
>=20
> v2:
> https://lore.kernel.org/r/20261231091004.2926086-1-junlin_0118@163.com
> v1:
> https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com
> =C2=A0drivers/scsi/st.c | 13 ++++++++-----
> =C2=A01 file changed, 8 insertions(+), 5 deletions(-)
>=20
> diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> index e9d41e3cc2dd..441230b1c2ef 100644
> --- a/drivers/scsi/st.c
> +++ b/drivers/scsi/st.c
> @@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0			DEBC_printk(STp, "Error on write:\n");
> =C2=A0			if (cmdstatp->have_sense && (cmdstatp->flags
> & SENSE_EOM)) {
> =C2=A0				scode =3D cmdstatp-
> >sense_hdr.sense_key;
> -				if (cmdstatp->remainder_valid)
> +				if (cmdstatp->remainder_valid &&
> +				=C2=A0=C2=A0=C2=A0 cmdstatp->uremainder64 > blks)
> +					undone =3D -1;
> +				else if (cmdstatp->remainder_valid)
> =C2=A0					undone =3D (int)cmdstatp-
> >uremainder64;
> =C2=A0				else if (STp->block_size =3D=3D 0 &&
> =C2=A0					 scode =3D=3D VOLUME_OVERFLOW)
> =C2=A0					undone =3D transfer;
> =C2=A0				else
> =C2=A0					undone =3D 0;
> -				if (STp->block_size !=3D 0)
> +				if (undone >=3D 0 && STp->block_size
> !=3D 0)
> =C2=A0					undone *=3D STp->block_size;
> -				if (undone <=3D do_count) {
> +				if (undone >=3D 0 && undone <=3D
> do_count) {
> =C2=A0					/* Only data from this write
> is not written */
> =C2=A0					count +=3D undone;
> =C2=A0					b_point -=3D undone;
> @@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0				} else {
> =C2=A0					/* EOT within data buffered
> earlier (possible only
> =C2=A0					=C2=A0=C2=A0 in fixed block mode
> without direct i/o) */
> -					if (!retry_eot && !cmdstatp-
> >deferred &&
> +					if (undone >=3D 0 &&
> !retry_eot && !cmdstatp->deferred &&
> =C2=A0					=C2=A0=C2=A0=C2=A0 (scode =3D=3D NO_SENSE ||
> scode =3D=3D RECOVERED_ERROR)) {
> =C2=A0						move_buffer_data(STp
> ->buffer, transfer - undone);
> =C2=A0						retry_eot =3D 1;
> @@ -1875,7 +1878,7 @@ st_write(struct file *filp, const char __user
> *buf, size_t count, loff_t * ppos)
> =C2=A0					else {
> =C2=A0						/* Either error
> within data buffered by driver or
> =C2=A0						=C2=A0=C2=A0 failed retry */
> -						count -=3D do_count;
> +						count +=3D do_count;
> =C2=A0						blks =3D do_count =3D 0;
> =C2=A0						STps->eof =3D
> ST_EOM_ERROR;
> =C2=A0						STps->drv_block =3D (-
> 1); /* Too cautious? */
>=20
> base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3


Hi Junlin,

Thanks for the patch. Unlike the earlier EOM cleanup, this fixes a real
problem.

Initial testing of v3 looks good. Using scsi_debug on 7.4 in fixed
block mode, with a volume overflow inside previously buffered data, I
can reproduce the count problem. Without the patch, a 48K write returns
16384 although none of that write reached the tape. With v3 it returns
-EIO as it should.

The check of the residual against blks looks correct from review, but I
have not exercised it in testing.

I want to finish regression testing on a real LTO-5 drive, including
writing to the real end of tape, before I Ack this. No need for a new
version in the meantime.

I had AI assistance (Claude) with the review and the test script.

Regards,
Laurence
