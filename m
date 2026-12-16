Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441350;
	b=4WNDq8tpyzvSFYUwIOyp1uaLfYN0n+F12isdYciiwY9Sm5PjvLJjY9JW/qySP2n3JLJb
	 hfI0dq44Hm70OaJ1i/LVAqv5DgI30prXiwGDV9ksBev8j14pwZEzLWXhD30mW5rRpHdNE
	 dZmi/yZAm9uFs6Mk0YxyOO9zord5O/B87oXOcJN613BhacHaghu3dIe8WdqN6vK2YQZFt
	 Qnl5KpKHY7wOfhbQyj35/fmXbwriMag6FfqAoYmrm6cNLIX4FIm81fB1UTyPBvj06r9+l
	 Rt67rlTDW6h7rTlIQs2ry2wAsVFxkAQrmUsrKR/2oBOwZJLr115DQ0WXp2Se84hEXXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441350;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=y0JyLeAlsyBsXA4glgblv10B8XA2fDvl617cBSdtqTJqP5Qhj4IE0BUyvqzgqXj/SUyJ
	 M0V8g4weCD28zTj71Afa6EMQRu/1ZSj4kuSDc61cI7XDLqphghSZFj0n7qsmUjSazpgsM
	 Pnmggzvm1ZQuiyoDAxoASRoQ1KsbIsWd/7IngrXshbHk41L2OTvCRQHTnh1UuwVXamkWE
	 JFgBwItw9FA6djxCn5bH5B97zc+zYM7C2duwmu5qrfrP06Oh4vj+7FVPpBY3JIJob4z9g
	 WJUU+jQcR4EDY1SiJ2Tnx4ryCGu2ccWslRaizNFX/qOrFmRyPpuIpCzc+2pybWn1qCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ddL9ytX5;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D3AD606A31D
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 17:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D3AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ddL9ytX5;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rbcrWbaC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797441348;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
	b=ddL9ytX5STUO+dDtBmm/+nRgZlal1iEUdn6gVRMbpw+SGILjRUFxnzvVFs4wtSSxc3zF2Z
	FFPBVkEB4FAOjSptKt5AYEiC/qpOF8LUE1dFXpJn0cxZ4QcJiJsrlTuGxcnX8mAyTNl3T1
	TnsJf0u223mKnInKgiSAWCW5zFlS3vk=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-116-o2qskdIuP5CL8zp8so6RBQ-1; Wed, 16 Dec 2026 17:15:46 +0000
X-MC-Unique: o2qskdIuP5CL8zp8so6RBQ-1
X-Mimecast-MFC-AGG-ID: o2qskdIuP5CL8zp8so6RBQ_1797441346
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94c92342b0dso356122285a.2
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 09:15:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797441346; x=1798046146; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=rbcrWbaCvZ4soAX5hCL489dNBbmtYuqq8eIsmFaL0w9gwfLrKhrXcqDSCx1rDn8OUI
         Sh5hM9ZJD/aqbHoEHR6a7W1MTCiJkN1tMKjhyy2cwX8H8F8ZZmwZDscdiOngh2iIW6Nk
         daf3wmGRVBwMz3tJEFLno6YhZo+UtWENnEf+iNsGGpLQfkC6vVjQu0D14CaVBasBpEZ4
         lBAZDQEojqP7qV0JMcfyRZoonL+vrDttQSZHr5WvcrmQwVWjcCkdQRbjyhQN2FSX87z/
         sAwFP833LqKqc1+NRGbK4NtHJEJ3Zd46D3+EarcA5rrqrxD59223qYpGspCrQ3hptIk8
         cZow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797441346; x=1798046146;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gie5a8v79RvL9vtvmsaZHSsF+J54sUUY2kr6Ddg+7zM=;
        b=WHCZU6r+r68Oml5RwqKKrd6RyeGj/6HJSO81IBYoI0YXdBo50ziFcDxMptQm8w00i6
         yg+Li5EeU7Sa5QuBh48k/kawud9uNA2uU+jsQm1ixigP8+1EBLxUtNPJUez+PfK8dIg2
         yBc+ag6m+qpIZnwCIfxUQn0xzlxpBGaXMzP4eE/OVM2iA4ST2LqickwCi0UM+uT2HccS
         fopGHFyPfpnnMxqzerxUYWS/78vdJaHRwk9Lr+glZhLlqMl1UgakkYH5rpwfZ9qZRbLT
         QX2ARVpFl6XfFUG5ZfJ+mHdTRUVHvRSBhJWdLZmEH+QYRl3doj2mgrA58V1yJXn5lAF+
         kAyA==
X-Forwarded-Encrypted: i=1; AL+hErFI7SNLhfFDwIJbt8yiTCdTfWcgaxp7f4aqD5CEOYGyTNqL1O4YiKTrwugA3e89dgyDq8RTkxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3CXV9frIIz5fLIoWL7APItK4qjbR6GxRiTkwsLSSiGf/4wQ1s
	mzAZGXEdlDbOiaOk9+0sSjNIKCPu0ChfGVqQ+Aw06mq73Jozkqqt4n72p1QRtZ2Ydm+L47YiTqN
	KuwK0FdyunPDNegcsaU154nz4fDFjwfP7GpOWXE13GnjQsSr6PL9WFBc4Cg==
X-Gm-Gg: AZFdTZdf8G5DHCLge5z/Ce19qxkMAL5FF2lgr3nbfjFkSGYIcUX5uFRAA4IaFpAzEZt
	R6QRJrMrh9tBQIJOCKbuzvrrbjcard26QV++LCHIa2QW66sVcyDeL7p7W9/meqwa/OfRBrTBq0o
	5i4yLSyQQsTmhu2Qp78RlXR4ZqG1X+08hyyKgpiLc06o9x/Bwgk5Cnv6JYtSx//4Mp647xRT1J4
	pggv06HI6xZ7b6nAvTxAqbNFWq+kVn3gVp45G5nH8EKr3/ZVKzcU/mQKMAYEPw1lAnWhXFvfacX
	arMGy+c/wCiuMUPo9wdvdvTu8BYai+g/jCA1Y15sYgMB7/TbceZaq+41jeGzPUJhNsFureOUeDm
	zGR98IzRRvF6b3FQcwRgcBg9QSj/T1MDXvJjM4prfk31RKcu7YE/qG2GMGOWzMzmccfezp3o51G
	Wg63Ujh12IfxVFgVnJf3a0JaZQ9nbZTDTrTprphhCtYz4h/KLIeuBa9lFF+VkYwpKBKgtu9ApjF
	hUHWZLhhQ==
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586186785a.53.1797441345686;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
X-Received: by 2002:a05:620a:31a6:b0:94a:b3de:28b7 with SMTP id af79cd13be357-94d807173dbmr586176185a.53.1797441345067;
        Wed, 16 Dec 2026 09:15:45 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3eb77cc8sm220081185a.27.2026.12.16.09.15.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:15:44 -0800 (PST)
Message-ID: <70dbe66e8a2ccee42853099e414aa8072636b47a.camel@redhat.com>
Subject: Re: [PATCH v2] scsi: scsi_debug: Reject FORMAT MEDIUM on non-tape
 devices
From: Laurence Oberman <loberman@redhat.com>
To: Bart Van Assche <bvanassche@acm.org>, Zhao Gongyi
 <zhaogongyi@bytedance.com>, 	mkp@kernel.org
Cc: James.Bottomley@HansenPartnership.com, Kai.Makisara@kolumbus.fi, 
	linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
Date: Wed, 16 Dec 2026 12:15:43 -0500
In-Reply-To: <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
References: <20261216035824.85032-1-zhaogongyi@bytedance.com>
	 <58f87014-321d-4f3c-b611-20f8e4355165@acm.org>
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

On Wed, 2026-12-16 at 08:33 -0800, Bart Van Assche wrote:
> On 12/16/26 11:58 AM, Zhao Gongyi wrote:
> =C2=A0> diff --git a/drivers/scsi/scsi_debug.c b/drivers/scsi/scsi_debug.=
c
> =C2=A0> index c5c4312e23aac..fa2dbbd48dfbe 100644
> =C2=A0> --- a/drivers/scsi/scsi_debug.c
> =C2=A0> +++ b/drivers/scsi/scsi_debug.c
> =C2=A0> @@ -3719,6 +3719,10 @@ static int resp_format_medium(struct
> scsi_cmnd=20
> *scp,
> =C2=A0>=C2=A0=C2=A0	int res =3D 0;
> =C2=A0>=C2=A0=C2=A0	unsigned char *cmd =3D scp->cmnd;
> =C2=A0>
> =C2=A0> +	if (scp->device->type !=3D TYPE_TAPE) {
> =C2=A0> +		mk_sense_invalid_opcode(scp);
> =C2=A0> +		return check_condition_result;
> =C2=A0> +	}
> =C2=A0>=C2=A0=C2=A0	if (cmd[2] > 2) {
> =C2=A0>=C2=A0=C2=A0		mk_sense_invalid_fld(scp, SDEB_IN_DATA, 2, -1);
> =C2=A0>=C2=A0=C2=A0		return check_condition_result;
>=20
> Limiting this check to resp_format_medium() leaves the root cause in
> scsi_debug_queuecommand() unfixed: when oip->num_attached =3D=3D 0,
> scsi_debug_queuecommand() still skips checking (devsel & oip-
> >devsel).
>=20
> As a result, the other DS_SSC leaf entries in opcode_info_arr[] are
> still dispatched on non-tape devices (where devip->tape_blocks[0] is
> NULL and devip->tape_eop[0] is 0), and three of them still hit NULL
> pointer dereferences:
>=20
> - WRITE FILEMARKS(6) (0x10) in resp_write_filemarks(): tape_eop[0] -
> 1
> =C2=A0=C2=A0 underflows to UINT_MAX, so (devip->tape_blocks[partition] + =
pos)-
> >fl_size
> =C2=A0=C2=A0 dereferences NULL (both when count > 0 and when count =3D=3D=
 0).
> - SPACE(6) (0x11) in resp_space(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size is dereferenced for code 0 (count >=
 0),
> =C2=A0=C2=A0 code 1 (count > 0), and code 3 (EOD).
> - ERASE(6) (0x19) in resp_erase(): blp =3D devip-
> >tape_blocks[partition] + pos
> =C2=A0=C2=A0 is NULL and blp->fl_size =3D TAPE_BLOCK_EOD_FLAG dereference=
s NULL.
>=20
> In addition, READ BLOCK LIMITS(6) (0x05), LOCATE(10) (0x2b), and
> REWIND (0x01) are still accepted on non-tape devices, and DS_NO_SSC
> leaf
> commands (e.g. READ CAPACITY(10), UNMAP, COMPARE AND WRITE, ATOMIC
> WRITE(16), and WRITE SCATTERED(16)) are still accepted on tapes, even
> though resp_rsup_opcodes() already filters leaf entries via oip-
> >devsel.
>=20
> Your v1 patch hit a LOG SENSE failure on tape drives only because
> SDEB_I_LOG_SENSE (0x4d) in opcode_info_arr[] was given DS_NO_SSC by
> commit eaa326f5a8e8 ("scsi: scsi_debug: Enable different command
> definitions for different device types"), even though LOG SENSE is
> also
> valid for tape devices (which currently causes REPORT SUPPORTED
> OPERATION CODES to omit 0x4d on tapes as well).
>=20
> For v3, could you please:
> 1. Restore the (devsel & oip->devsel) =3D=3D 0 check for leaf entries in
> =C2=A0=C2=A0=C2=A0 scsi_debug_queuecommand().
> 2. Change SDEB_I_LOG_SENSE in opcode_info_arr[] from DS_NO_SSC to
> DS_ALL
> =C2=A0=C2=A0=C2=A0 (and check whether SDEB_I_WRITE_BUFFER should also be =
DS_ALL).
> 3. Point the Fixes tag to commit eaa326f5a8e8 ("scsi: scsi_debug:
> =C2=A0=C2=A0=C2=A0 Enable different command definitions for different dev=
ice
> types").
>=20
> Thanks,
>=20
> Bart.

Hello

Agree with Bart that this belongs in scsi_debug_queuecommand() and not
in the individual resp_* handlers.

On WRITE BUFFER, yes, from the tape side it should be DS_ALL. It is an
SPC command and is how tape drive firmware is downloaded.
resp_write_buffer() only sets unit attentions, so there is nothing
disk specific in it. It works on an emulated tape today only because
the leaf check is missing, so restoring the check without changing the
mask would regress it.

I looked at the other DS_NO_SSC leaf entries, and LOG SENSE and
WRITE BUFFER are the only two I see that need to change for tape.

Please copy me on v3 and I will test it with ptype=3D1.

Regards
Laurence
