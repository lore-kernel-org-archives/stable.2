Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797017295;
	b=SoPlvga+WVHdYo6dkrg191pwRgowfcZLxMt8jnFddwL8AcPPBGLfDy5GECtMJFvytsrg
	 RmeBA0HfckdL5tVHmTwxcOF7YVFEptA7R1jpF4fXmUMzQ0NJRweHof0C/P7yikjqUocn2
	 SjmmPzF0PIrOmqz8XZxrLubHTr3YC3GCGAE6uE/duydj6+/ivaWpTs1gNxnDzLuRB1Tgj
	 fn67ZaC88dFTv+dq/fXI7DON6TA1arT+tkMJdlmHHV/WFhA1nD5c39I6D54uSu3oqIdY3
	 elJg3QcP1mTfIuRHqkILE4q9x22MG9fknDgbMroLTHXjv8Trs9ghFJ88+7j2CCtLOAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017295;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=fRqAzNpVjM0ze5Y+i88T6bBlnqfr7paRLS+kVEnIzAx90sFREvsfO5Y/dVhQT78BUBsg
	 XxLRRMmuKUxfcAfWMAu+nXrKx9oqnNpXW8260D8Tbx5Vd8ud01ceyTVRDtHP7cbHjHA1i
	 G3FCICLdNU14PAgMZrqumn1n/ZnyDe4xsPUZRCn80YsV+z4f4m8pkrsAm+vniiTXWF2t0
	 uEiV6h9/JmPQMEeiJaRvbGs/e9RTRFoZeod+Nnb7D5YMgokr0VtIaGlTf+RP5L0WKN9L7
	 +d2rTtdlbk/BcMN0JIlSgTvptJgHY2WSr1d8MogiIzbQrK0uEehDJ5VFqE9wyy0iS0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ix5u+dYx;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rm0nKyeE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB72606A325
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 19:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB72606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ix5u+dYx;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=Rm0nKyeE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797017294;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
	b=ix5u+dYxIHX0mEUOLyvjTWw5402vybHgYlTUJ3jHgKOBwoKQpZYf2onz6HbrtnnfQYvdkJ
	U/rC3vkODUylwQMZ6Y3Px7ezIcB2HcKBDpeVUiBkIG7QAHVHiGf5LLaoW4KThMihd68X5K
	OTk9rXIFQdaRSs8k750NtagoUqmpMYg=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-584-ND4ZWtTmM9Stes9eE0z5sw-1; Fri, 11 Dec 2026 19:28:12 +0000
X-MC-Unique: ND4ZWtTmM9Stes9eE0z5sw-1
X-Mimecast-MFC-AGG-ID: ND4ZWtTmM9Stes9eE0z5sw_1797017291
Received: by mail-yx1-f69.google.com with SMTP id 956f58d0204a3-67dad09be07so1020514d50.3
        for <stable@vger.kernel.org>; Fri, 11 Dec 2026 11:28:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797017291; cv=none;
        d=google.com; s=arc-20260327;
        b=mJc7v0Wa/bkKKpleiGG1SnfIr6OY3ldKX+Yggymp/MsdimDJ4EQSnF+zVjNYeum7Q5
         aNXIF/htCYgqpZTL/NgIL6Eb6ccCxDEoJSHVivJNC3q4EAzfpf1V6iZfliqXzaaotmx7
         iayc86dmnYb0QbtEbxlJ26J8VMsIdOtUAR8HhGuef7386f/ixcQtnWvsucXDtOjxbEeW
         OkO6NZnzabpZ+VpSPEuVbF8OZuejoQMvF5G4bnziYAb4l/BGujsFDsPxhxHh1YirTmOe
         P3oLlT9fSieGyUCHND/ujk0fYMibeU4PUXgfqHnmtW2Zer6/ljZqItNGX0g1wN5C5V1J
         f0Fg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        fh=kGOVdsyMISs1NM/LQBCc5bP/9KTMlEhm0ka3sB2s9k8=;
        b=XAWCSawVh6xzPJR2t9wO33zgOOBokpmI7Py8bDOgNwapXQHomIxJhTiayKQZvHmmlg
         P53w4JfseWqu+UaN89GIH1/g0AXFddRh4DowNphgzak40ugmWWzGq4qmfaFXecIi8qQk
         46vfrW43IEDQbntJQg6moibVmTb0UAB+Sl516X0krgBufMRA5tD8XbfMYVX+u5OxjpFY
         YcdzN3eL5dXcMM37M8N5JYkxlW801q3YVkWf91I//SGj9ec0Rm1AvSnxo4RutTE2Jb/T
         BObm0r3+mlpepFclMBIXJY9VqxZr/POCOev+qihGvDj13jNU5DnYusOEPBC2EzwQZgbS
         jj1g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797017291; x=1797622091; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        b=Rm0nKyeEqpOYo/ilIYqkCIMMqGWfXsGTj/dLKGYN+ADTC845qd9Sy65mTFA/u5PRQY
         NTvpYAJLdiB9cRBIJRyV2FcVgubQzm5Rq+6CuuMxWzNDjPF3LG9R7O4OTS6hp8pIIO13
         9R4Wh2o+1s2rn/C9Zx+qGF8mxPFUG+I6fCYuCzwoOvHMEznjWAVYJ/bsnauXb72qGHlv
         F1e5TZBhGHJRr8b8PWFfN2WJlNRWa6UikjhO+v6EmYIU3wt8xokMkxyHiWriqV+14MWp
         03YpxdTXRBPYq+eqOtHYr8tvK93g5X4M/dDZKWbvybTXLvz8iIGBXJpo2qZptgJjr8zz
         12JQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797017291; x=1797622091;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pV6aYt9AMi02jE3nhWIdmMdaqwddXN5CGoMXow0/ar8=;
        b=1W4/hP9Yc+HrsNFl3xgIeiVObpCbjsGokQeylVblLl5u1+ld805kwdzM6xsp4fMR/+
         sjefurmzDYNg0edtbzHzEm0nLH0WeIl8cGSMRKZY3wJULAWpBxZZb3w0VoBr3EVfzv/O
         I3yhAyNNs6yBxn50Zo5+w3bCX9EId1sQlZkNiG5jVFGi52frDZRb71lVmh7vkPX9LJ/0
         NxaY6v6bXWdi/cKkeOZjIFx743VHFxDXLtW33AArE79wPwBmvnRQGg8lb+e+d+UqQFX3
         6EOYtXaMKXvYoTfwWC/Mpewj3b7F4jMnvaxqWRSEyVP22JGFY5MavtdH1gb7pTmGAhTV
         fxSQ==
X-Forwarded-Encrypted: i=1; AL+hErGiBGxHWkhQKDLxHtw7fwl6iQRY8h5pUw8cJiiiOmnEjTi4+5SV2X5RBvzTAOkwLfO+FB+vGNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGMrW7m5bzcsU3CNiwas1uSzCF0PEUOxL5VoMspldOvMUa0GpEs
	3vnTPeLrUowgcVKZ/j2pPEIe3w/JASd5OsMwySrDCMtrme7Zl65+I86W3JpRwNvDpxcSO1Gp/VR
	0R0VTFjk4BywzHhNqlJB+WtLRHTB+pMbFjNjpd6SGa9KFK2Mq5ayAYAuNG0Ob8pdbDLchaMOdOk
	LcGPCPr/OwqbsFI0Pqro1ldbiG4P4hHZiA
X-Gm-Gg: AZFdTZezvVzg3DvmyU0WQecx051yncCOdqx1vYW5EL73chzcCyxViEQ/Y2qgLtTKoiP
	qB5HpwrONW9JVhXsZsMR+w44eqk44cTLp45zoPzWOxQ6HNc/cyijaEe6qw1yrITbk7Ve0w72Nt2
	2A3HejRqf+p4gKBolcHVFTpp/EWb7XQMxfu3tOveCfIcMX66cSKm1gt3c4
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id 956f58d0204a3-6805018d261mr1646403d50.77.1797017291217;
        Fri, 11 Dec 2026 11:28:11 -0800 (PST)
X-Received: by 2002:a05:690e:4814:b0:67d:c700:5481 with SMTP id
 956f58d0204a3-6805018d261mr1646391d50.77.1797017290799; Fri, 11 Dec 2026
 11:28:10 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207020409.1423117-1-xuehaolin@uniontech.com>
In-Reply-To: <20261207020409.1423117-1-xuehaolin@uniontech.com>
From: Alexander Aring <aahringo@redhat.com>
Date: Fri, 11 Dec 2026 14:27:55 -0500
X-Gm-Features: Aa3M54ogTdtJMP-1KY2htykXGzQ-ezwIcMjUkxxQcMFNhg5_AZUjzifsgMAFacM
Message-ID: <CAK-6q+j5_sHc=YYJ1rHWZXZHp4kt=dKXwf1ZhbCb3Po0buHP=Q@mail.gmail.com>
Subject: Re: [PATCH v3] dlm: fix out-of-bounds read triggered by short rcom messages
To: xuehaolin@uniontech.com
Cc: teigland@redhat.com, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

On Sun, Dec 6, 2026 at 9:10=E2=80=AFPM <xuehaolin@uniontech.com> wrote:
>
> From: xuehaolin <xuehaolin@uniontech.com>
>
> The dlm_validate_incoming_buffer() in midcomms.c only checks that
> received messages are at least sizeof(struct dlm_header) (16 bytes).
> It does not verify that rcom messages meet the sizeof(struct dlm_rcom)
> (48 bytes) minimum.  A malicious cluster member can send a DLM_RCOM_LOOKU=
P
> or DLM_RCOM_NAMES message with h_length set to 16, causing the payload
> length calculation in receive_rcom_lookup() / receive_rcom_names():
>
>   len =3D le16_to_cpu(rc_in->rc_header.h_length) - sizeof(struct dlm_rcom=
);
>
> to produce a negative value (16 - 48 =3D -32).  In the LOOKUP path, the
> negative len is passed to dlm_master_lookup() -> _dlm_master_lookup(),
> where the signed comparison "len > DLM_RESNAME_MAXLEN" (-32 > 64)
> evaluates to false, allowing the negative length to reach
> jhash(name, len, 0); promoted to unsigned for jhash it becomes
> approximately 4 GB, triggering an out-of-bounds read and kernel
> oops/panic (CWE-125, remote DoS).  In the NAMES path, the negative
> inlen reaches dlm_copy_master_names(), where the signed "inlen > 1"
> check misroutes it =E2=80=94 a logic bug rather than an out-of-bounds acc=
ess.
>
> Fix this by restoring the sizeof(struct dlm_rcom) length check in
> dlm_midcomms_receive_buffer_3_1() and adding it to the DLM_RCOM case of
> dlm_midcomms_receive_buffer_3_2() before the rcom type is read: the
> DLM_MSG case validates its message size, but the DLM_RCOM cases lost
> this check when the midcomms receive path was restructured, leaving
> only a stale "length already checked" comment.  Without it, short rcom
> messages reach dlm_receive_buffer() and the recovery layer, where
> fields beyond the validated header are read and, in the lockspace
> not-ready path, echoed back to the peer.  Additionally, guard the
> entry of dlm_receive_rcom() with the same check as defense-in-depth
> covering all rcom entry paths, using a rejection log that references
> only the validated header fields, and harden _dlm_master_lookup() in
> lock.c by adding a "len < 0" guard to the existing bounds check, in
> case other call paths bypass the rcom dispatch validation.
>
> Found by an internal automated security research pipeline (static
> analysis scan with automated triage and audit).  The fix was drafted
> within the same pipeline and is submitted after review by the human
> signer.  Reproduction was confirmed on a test VM with a kernel module
> demonstrating the out-of-bounds read.
>
> Fixes: 63e711b08160 ("fs: dlm: create midcomms nodes when configure")
> Signed-off-by: xuehaolin <xuehaolin@uniontech.com>
> ---
> Resent to gfs2@lists.linux.dev (previous submissions were not delivered
> due to not being subscribed).
>
>  fs/dlm/lock.c     |  2 +-
>  fs/dlm/midcomms.c | 15 ++++++++++++---
>  fs/dlm/rcom.c     |  6 ++++++
>  3 files changed, 19 insertions(+), 4 deletions(-)
>
> Changes in v3:
>  - also restore the sizeof(struct dlm_rcom) check in the DLM_RCOM case
>    of dlm_midcomms_receive_buffer_3_2(): 63e711b08160 dropped the check
>    for both protocol versions, and a short 3.2 rcom message reaches the
>    same stale-commented rc_type read; it can also reach the lockspace
>    not-ready path in dlm_send_ls_not_ready(), which reads rc_id/rc_seq
>    past the packet and echoes them back to the peer
>  - drop the stale "length already checked" comment it replaced
>
> Changes in v2:
>  - restore the sizeof(struct dlm_rcom) length check in
>    dlm_midcomms_receive_buffer_3_1(); the DLM_MSG case kept its check
>    when the midcomms receive path was restructured, the DLM_RCOM case
>    lost it, leaving a stale "length already checked" comment
>  - stop dereferencing rc->rc_type in the short-message rejection path
>    of dlm_receive_rcom(); the guard now logs the validated h_length
>    only, since rc_type sits beyond the 16 bytes that
>    dlm_validate_incoming_buffer() guarantees
>  - point Fixes at 63e711b08160, the commit that dropped the midcomms
>    length check, instead of the original DLM import
>
> diff --git a/fs/dlm/lock.c b/fs/dlm/lock.c
> index c715e171bab7..56ec68e28f93 100644
> --- a/fs/dlm/lock.c
> +++ b/fs/dlm/lock.c
> @@ -1270,7 +1270,7 @@ static int _dlm_master_lookup(struct dlm_ls *ls, in=
t from_nodeid, const char *na
>         int our_nodeid =3D dlm_our_nodeid();
>         int dir_nodeid, error;
>
> -       if (len > DLM_RESNAME_MAXLEN)
> +       if (len < 0 || len > DLM_RESNAME_MAXLEN)
>                 return -EINVAL;
>

make the len to unsigned int instead.

- Alex
