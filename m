Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798767748;
	b=CjcGtLk3yF3Pgg6BF8X/mq4IrqNMFKCiOVHqeYWSngEGoofd6zAt2fW8pE33tRcF7vf3
	 fptp7ZHupX1Y7aeV/DHoyWy5XfDywS5Bm1b83PpqM21nFvpHhiHzsikworyOZFMUOxvHk
	 hVKfD/Roc203emjlBIUkS7YpnusYY0wXAmVMWlIpttwuwYDJO9WGTuF3IlF5np5vax0Ft
	 To6jvrfa9x0L/qZOUrDWBGL/97mGGmbn3ocMyAGyZcL8crdZWdbEURztRq7jXaw5LQilo
	 bNRkQLf640yP1Fo0Vdd6tLb2j0n0M/oGJUbor5VfkcOEvJGnJrFIKyxhIG589xvmvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798767748;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
	b=JbEN+Fh3/s7032paLZsF+wald5zwbKGGZx51Iz+uFfDmEvU84hXIAX/oK6Df0TkvLWxX
	 dH44zT2w9udAid8xiLWIK9X6o5OanB1GGMzUlVj1h83E31dhjxJNcRsx7UZVcFQKo4kD2
	 D6GvFWhaeEVcxqjkq/R4Kg9SVsBhyxij3beb9eVESXLI4CYBUAAQq7HunTOnalAx8+0q3
	 FlC3QOSMFaeKx645In4y/3L89FIMhuZrRHMyMoR1ZxfX/557+IFpgV5TYft1LBo6DQIvY
	 5ESgH3CQBlaY2Z5NHSzqSVRg8Bl9cBHST8ugoGbO8C4ee1QvhBt7U9dWkINavolHKIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq3AOvn9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NXL1J7eL;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CDDB606A683
	for <stable@vger.kernel.org>; Fri,  1 Jan 2027 01:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CDDB606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gq3AOvn9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=NXL1J7eL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798767747;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
	b=Gq3AOvn9gPGux7MlPpn6rRHmL+gQm26SWW3SzAwr5HIjuaCMUIhNqcmXahiSMz4xOQM1Zz
	ZD0wn6bB328eumYxC32iKMBRUfxu2DT/ljpFdDQZ/pP6aiUpDS//hw7L+atbXqiD/bSOXQ
	vGXmxed+J3c7mzKjd6z5Fw4yQ6rKtwU=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-595-ZG-lVsb3OUmazW0s__W2dQ-1; Fri, 1 Jan 2027 01:42:25 +0000
X-MC-Unique: ZG-lVsb3OUmazW0s__W2dQ-1
X-Mimecast-MFC-AGG-ID: ZG-lVsb3OUmazW0s__W2dQ_1798767745
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9264e56e7ecso125915226d6.3
        for <stable@vger.kernel.org>; Thu, 31 Dec 2026 17:42:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798767745; x=1799372545; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
        b=NXL1J7eLbtOOqmsy4dnSxKkJIbDvGIrYKi0cB7nkMoBiUuekcZ9uDzv1ZWtX+JfXLg
         RlZo0sebsl5LJWe6UYAwigTWuswtEuZoHT2SFjne560e+iy9nJmo4LM1CsJaMUGmC1EE
         gZkhPtuKzvi06p8pZAIhkm3lKde1IUC51hRbhzimmFPsFxNp4tboXxj2vt6ixTXgJIRz
         6v7/gTGCkMVlI584T17I7v7sIG6FFL+0tl77merxZqmEtnIQUOJUzY4a5WnqTPutsxvt
         JL5GuTPtBCise/UedZmu3OhvF/7EUPFSPbUAyQ4hXgQ/TMUa97emYnLjWMAeC963B+UC
         4GuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798767745; x=1799372545;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jlyeGa9A261sivnn29LKiXy9nYIJZPExiyVmHihXXDc=;
        b=s7ItQhoL9PhszhTDJcwteCZo/onvVSOvI64d41UiV9i9hjuRKkMw/8fAINaxWJjHZx
         1BHKgQI7knimEiuvh2itlcITJSI+9AUmZaNUIkUbnYxeiZiC/4c2jt6CVrg7Lq916N8V
         i7IyFtOtbeNN+XHZEbFFtXmfNpe9SaJBgB9L97Q4knJAgvx2qcSrJF1UTLGTXTnx3xAr
         dlBA5rrfqC1LOSnXEDG00mqwTdWzKFnXzW9CPvR1ORu/xsZFAzuGnnEYIAmdKz7u5132
         vb8u/KISnRYtQ5tkQt2y400FndJofR0McJy6OY0Svv7mhXq+MtaDbghjoHKY1ZNAv1DC
         fY3w==
X-Forwarded-Encrypted: i=1; AL+hErGxoPTQG7sVkeffLCdd8wjmyfmI74Ma13yUepOrRyrGiGiqpg3sH5MHITbb1YPAWRC51S++7/k=@vger.kernel.org
X-Gm-Message-State: AB4q+uEwaU+vYTUBg2qQTTX+NkSjNCoBtEL7DTC8s57yxvPzXP7TDhOT
	e2ESVFpCp3pY/Dn+IBGiODwiLdhHlUQmMvYzOAyaZoxAywHe7aII+E2ghRo+CMoOvl6MZNQ37IC
	WhForzCnhwDvU3ExHiMOXTxX4Pm1b2mDNRVq96U9jEhPlsCFnnwM3Ckksog==
X-Gm-Gg: AZFdTZdl0G0P1/e1HRA4x34i9KfMip7txMhGx6ehkJ407z3WOXQBIwzT9EjWL8qdBzG
	3m/RKBB/jrP1gAw7J+eo8ayY7T88SpIzHeu0wOsygUi0/Otu0yCg1pMO2UcK1n9LoTFF2+9ZzvO
	2ZoD4Y+bOno4kD5BYyKLPwF3yS1fdai1bGraZBEUmaNOyRWjoQ/Q9UWnK+Sq/GQsusbojNfIMbu
	q/I8cH6NRylDT5oGetzUNimC/oryQy+SlXyZpDtl273ptA1R3hgtxcCupGYqOKKcMK3LUgzoIyN
	gz0WCqDw8elanD4YW/X5v13IeUFzwDI04E8fh8tVprhLFOQIMlzt84/s0wU8z2CIg7lkKKh/1J0
	Jnu0fWRsPC26Y0mLgzPx4X/69rm6Rq3m4YkNX7kKXLMCeNI6xamQYiHlVnTV2ozezUl5O2TJ2xg
	rMw4lMf6J6tfQnW94t+xlQyIUI7Oc26gd6dnsNRe5xxqLwfH2pL8RGNEYqWK8/Kx3wmooz9yhS0
	pl8EZK+CaeT0wcx5TG1uNMPfvHNKxvyEVyfsouwRT7/MVyYHK1p2TgLDyU=
X-Received: by 2002:a05:6214:224d:b0:923:e168:5e46 with SMTP id 6a1803df08f44-9249fd368ffmr581741806d6.12.1798767744752;
        Thu, 31 Dec 2026 17:42:24 -0800 (PST)
X-Received: by 2002:a05:6214:224d:b0:923:e168:5e46 with SMTP id 6a1803df08f44-9249fd368ffmr581741426d6.12.1798767744204;
        Thu, 31 Dec 2026 17:42:24 -0800 (PST)
Received: from loberman-thinkpadp1gen5.rmtusma.csb ([47.14.99.77])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm317921926d6.5.2026.12.31.17.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:42:23 -0800 (PST)
Message-ID: <7c4cda611c0935f1e007745fa644f2defae785ee.camel@redhat.com>
Subject: Re: [PATCH v3] scsi: st: validate EOM sense residual against
 transfer blocks
From: Laurence Oberman <loberman@redhat.com>
To: Junlin Li <junlin_0118@163.com>, jmeneghi@redhat.com, 
	James.Bottomley@HansenPartnership.com, mkp@kernel.org
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Thu, 31 Dec 2026 20:42:21 -0500
In-Reply-To: <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
References: <20261231093134.2932018-1-junlin_0118@163.com>
	 <f11c6c863a15207a80efd60a5685ec46ea4aafbe.camel@redhat.com>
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

On Thu, 2026-12-31 at 10:02 -0500, Laurence Oberman wrote:
> On Thu, 2026-12-31 at 17:31 +0800, Junlin Li wrote:
> > In st_write(), when WRITE(6) returns SENSE_EOM with remainder_valid
> > set, cmdstatp->uremainder64 is cast to int and multiplied by
> > STp->block_size without checking it against blks.
> >=20
> > In variable-block mode (STp->block_size =3D=3D 0), blks =3D=3D transfer=
 =3D=3D
> > do_count. A buggy or malicious target returning uremainder64 > blks
> > makes undone exceed do_count and enter the fixed-block EOT retry
> > branch. That branch passes negative (transfer - undone) to
> > move_buffer_data() (OOB memmove()) and divides by STp->block_size
> > =3D=3D
> > 0.
> > In fixed-block mode, large residuals can overflow int or byte
> > counts.
> >=20
> > Check uremainder64 > blks inside the SENSE_EOM block and route
> > out-of-range residuals straight to the ST_EOM_ERROR / -EIO lost-
> > data
> > path. Also restore count with count +=3D do_count instead of
> > subtracting
> > do_count a second time in the ST_EOM_ERROR branch, matching the
> > non-
> > EOM
> > error path. Subtracting twice underflows size_t count on single-
> > chunk
> > writes and overwrites -EIO with positive (total - count) on multi-
> > chunk
> > writes.
> >=20
> > Found by LLM-assisted static analysis.
> > Compile-tested with W=3D1 on x86_64; not tested on real tape
> > hardware.
> >=20
> > Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Junlin Li <junlin_0118@163.com>
> > ---
> > v2 -> v3:
> > - Restore count with count +=3D do_count instead of subtracting
> > do_count
> > =C2=A0 a second time in the ST_EOM_ERROR branch, matching the non-EOM
> > error
> > =C2=A0 path (reported by Sashiko AI review).
> >=20
> > v1 -> v2:
> > - Move the uremainder64 > blks check inside the SENSE_EOM block and
> > route
> > =C2=A0 out-of-range residuals to the ST_EOM_ERROR / -EIO path instead o=
f
> > =C2=A0 skipping SENSE_EOM handling (reported by Sashiko AI review).
> >=20
> > v2:
> > https://lore.kernel.org/r/20261231091004.2926086-1-junlin_0118@163.com
> > v1:
> > https://lore.kernel.org/r/20261230140348.2653192-1-junlin_0118@163.com
> > =C2=A0drivers/scsi/st.c | 13 ++++++++-----
> > =C2=A01 file changed, 8 insertions(+), 5 deletions(-)
> >=20
> > diff --git a/drivers/scsi/st.c b/drivers/scsi/st.c
> > index e9d41e3cc2dd..441230b1c2ef 100644
> > --- a/drivers/scsi/st.c
> > +++ b/drivers/scsi/st.c
> > @@ -1827,16 +1827,19 @@ st_write(struct file *filp, const char
> > __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0			DEBC_printk(STp, "Error on write:\n");
> > =C2=A0			if (cmdstatp->have_sense && (cmdstatp-
> > >flags
> > & SENSE_EOM)) {
> > =C2=A0				scode =3D cmdstatp-
> > > sense_hdr.sense_key;
> > -				if (cmdstatp->remainder_valid)
> > +				if (cmdstatp->remainder_valid &&
> > +				=C2=A0=C2=A0=C2=A0 cmdstatp->uremainder64 > blks)
> > +					undone =3D -1;
> > +				else if (cmdstatp-
> > >remainder_valid)
> > =C2=A0					undone =3D (int)cmdstatp-
> > > uremainder64;
> > =C2=A0				else if (STp->block_size =3D=3D 0 &&
> > =C2=A0					 scode =3D=3D VOLUME_OVERFLOW)
> > =C2=A0					undone =3D transfer;
> > =C2=A0				else
> > =C2=A0					undone =3D 0;
> > -				if (STp->block_size !=3D 0)
> > +				if (undone >=3D 0 && STp->block_size
> > !=3D 0)
> > =C2=A0					undone *=3D STp->block_size;
> > -				if (undone <=3D do_count) {
> > +				if (undone >=3D 0 && undone <=3D
> > do_count) {
> > =C2=A0					/* Only data from this
> > write
> > is not written */
> > =C2=A0					count +=3D undone;
> > =C2=A0					b_point -=3D undone;
> > @@ -1857,7 +1860,7 @@ st_write(struct file *filp, const char __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0				} else {
> > =C2=A0					/* EOT within data
> > buffered
> > earlier (possible only
> > =C2=A0					=C2=A0=C2=A0 in fixed block mode
> > without direct i/o) */
> > -					if (!retry_eot &&
> > !cmdstatp-
> > > deferred &&
> > +					if (undone >=3D 0 &&
> > !retry_eot && !cmdstatp->deferred &&
> > =C2=A0					=C2=A0=C2=A0=C2=A0 (scode =3D=3D NO_SENSE ||
> > scode =3D=3D RECOVERED_ERROR)) {
> > =C2=A0						move_buffer_data(S
> > Tp
> > ->buffer, transfer - undone);
> > =C2=A0						retry_eot =3D 1;
> > @@ -1875,7 +1878,7 @@ st_write(struct file *filp, const char __user
> > *buf, size_t count, loff_t * ppos)
> > =C2=A0					else {
> > =C2=A0						/* Either error
> > within data buffered by driver or
> > =C2=A0						=C2=A0=C2=A0 failed retry */
> > -						count -=3D do_count;
> > +						count +=3D do_count;
> > =C2=A0						blks =3D do_count =3D
> > 0;
> > =C2=A0						STps->eof =3D
> > ST_EOM_ERROR;
> > =C2=A0						STps->drv_block =3D
> > (-
> > 1); /* Too cautious? */
> >=20
> > base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
>=20
>=20
> Hi Junlin,
>=20
> Thanks for the patch. Unlike the earlier EOM cleanup, this fixes a
> real
> problem.
>=20
> Initial testing of v3 looks good. Using scsi_debug on 7.4 in fixed
> block mode, with a volume overflow inside previously buffered data, I
> can reproduce the count problem. Without the patch, a 48K write
> returns
> 16384 although none of that write reached the tape. With v3 it
> returns
> -EIO as it should.
>=20
> The check of the residual against blks looks correct from review, but
> I
> have not exercised it in testing.
>=20
> I want to finish regression testing on a real LTO-5 drive, including
> writing to the real end of tape, before I Ack this. No need for a new
> version in the meantime.
>=20
> I had AI assistance (Claude) with the review and the test script.
>=20
> Regards,
> Laurence
>=20
>=20
Hi Junlin,

I have finished testing v3 on 7.4 and it looks good.

- scsi_debug, fixed block mode, volume overflow inside previously
  buffered data: without the patch a 48K write returns 16384 although
  none of it reached the tape. With v3 it returns -EIO.
- Our tape test suite on scsi_debug, with and without direct I/O: same
  results with and without the patch.
- The same suite on an HP LTO-5 drive with v3: no failures.
- Writing to the real end of tape on the LTO-5 (1.5 TB, variable block
  mode): early warning is reported as -ENOSPC, and all the data st
  accepted reads back correctly.

The check for a residual larger than the transfer is reviewed only, as
I have no target that returns one.

Tested-by: Laurence Oberman <loberman@redhat.com>
Acked-by: Laurence Oberman <loberman@redhat.com>

Regards,
Laurence
