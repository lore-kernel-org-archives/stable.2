Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844723;
	b=pHnfOfHNEfR+kf9xmmO6VeOBOLydWjy63vZjWUOpE5XgcfP8/jg5nmT/EK1cH2wb9NAX
	 P+zdSbCOx7Yd9hmGdh8i8a7+cCFlsqZ5fmw+WkCLuJGZ+FhG3kw4lgdfqvXu8c+a9ixH7
	 ozQ+Eje1QsQc6L5ErKCzKGQQDNrPvr9n+vK3R7kDX5oFFVfoScEc2b0qhbz2Jss9c0+M5
	 Z87Uf3JTQv+MwkYia9kpyGZuRneiN/leX/rBhmbEjzLIIiUyMfhxPCY88BSdJpXiQU+pN
	 38e4O+R6OAOCa7jm3N/2aIIQqyc01QS3VaugSj07i/aJcOTRjA2QJxDKUDDwvcOEXuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844723;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:User-Agent:
	 MIME-Version;
	bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
	b=qhZ3geU17USMktC7AwPlbmJI9unaWdJKkg+xjvk+qghiryYsQil7yx1269mRNSObgnIE
	 DdXsbMMu79yBMeZpfd3L9GDWoTOlUnn9WguVFsoxqv+8xA9H37Ls3EtCIFwtfBCqgME+N
	 Th27gItU+/38KxwENQwXKWMyRc4MP8XLCBKC3vaIa7wwxBhqSRYH8SydVcLl/jgM/Vp7w
	 nTSdVBI7dFAkvgn3RnRVfARwZX8AblEqkOfb3aGW9Ot2/oLCwHYg4ijHB2GaGQpieoSDC
	 tIHIndyI5McPrmLTnkRB0KSAfskrIUZdwaunY8PKrCOA0vnu31tQ0GAtnDCUccN18Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="HJKP+/9Y";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQj7J9W2;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B1B8606A331
	for <stable@vger.kernel.org>; Wed,  9 Dec 2026 19:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B1B8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HJKP+/9Y;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EQj7J9W2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796844721;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
	b=HJKP+/9Y7FdL7gGNrqe+Lh4vrOzO/L3PhYlw5VDLXR+qya0YNQlB9el8ko4v2DLuC8o+dM
	0SMUvN4hMgwzKAFnYME2aMsLG1pDnPkpRNI4sxohjshs09olvOl0AwGmwNZHOmObGjoIjG
	vwTrwejY+Uy1VSDK4/LHJugn6Jl8feM=
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-490-ZoTsOR_1OsahvotOwzmp7w-1; Wed, 9 Dec 2026 19:31:57 +0000
X-MC-Unique: ZoTsOR_1OsahvotOwzmp7w-1
X-Mimecast-MFC-AGG-ID: ZoTsOR_1OsahvotOwzmp7w_1796844717
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f26dd2165so308141685a.3
        for <stable@vger.kernel.org>; Wed, 09 Dec 2026 11:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796844717; x=1797449517; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
        b=EQj7J9W2D58zdJLOszpF9iRfwnNuC+4JK5RUh6X8dNaEfjwMWIYJMpoBZ4zvo0FjbP
         wnLNvWrSIaTKRsy9pVUKFKJ358mau3oFhmiuoVwNMB0K2s/vEUGTCUiMUNtgYCEB0dFy
         kDGaAAQq+mfKKVghAt86AnRSi3tT+g+LhRYpOTv+dR84iRSyQvVtdRl2fyXbg/QjHfl2
         6uFwCjY3pSBfRcjyQlQdkwso2jmyLxUtOH2C8OamFt5XG9m2lr1ZZ7lDNxn0swOwHiMl
         EzcEBR2lkTsypJlwcawpFGL0J7NL6DJIWvP+Zea5DOCtalqdRhw0LZkPdo/9b+nYurvV
         XfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844717; x=1797449517;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UlfWD5qY1/UA5MEENQvoPifrqNjNBdDi7wBz0H2cRRA=;
        b=kKu4dopeZwGqIXeuH7rf34tRrSbCdfnxRUz7/E/x1Mdbru5IpIl9fZLQgQHtdiv36M
         av0F0IWEAwgsjREMQL6gCtFrpN9w1EI+ZK4PyyIhHXN5ZYLz7v++CSl9B5JHDFQeAjMv
         zbnlHNaLKI44hVTGvwLOcXGVkkTj1YcXOl6ldT2lf4lukrmsGWKEQ9mGQezdPOvZqTAT
         v498NeHcv6rWobipOX5e0JNDOUTOV2wbfcOnycxISN0qzvVO0VpGN40UIPIf9y9uXC2v
         Zw/y6HD5cYm9VtcUco9Q2SFLDsQr28+rz3t3ylZ1KBsRyYlVLgMg/jCOCHqQP1mzU0cf
         zyYA==
X-Forwarded-Encrypted: i=1; AL+hErHcE89oKnw8caZupre2DDsV4UPajAqf1cucSD3KncETTaZ6mIU2DVpaRb4WperQ/9GDECswE4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z9SY1om/gQFsL5xyDfgJnPSxvqmEYlyW8vAoF/i6kJW6UR8cQRY
	gBm2FvXjn0vZyXHgm3i+he1IwLGgcb/LjBEYz1uc0N5lM7BfJGbJrW0V2/hlChaPXHDqYkvPC0n
	hFrIA3jbkod9DdweFxpBTHfQ9JeyRtNiAdNDa4Y4jrW0x6FhofUCy6+7KAg==
X-Gm-Gg: AZFdTZd7W51trgetppzXviyDyOgLEV708imMe6be/iGF4Wkm3hL2jkVJ5EnFH7Np4km
	mv/L+pyLns4nEmg8jxwxBlbeP6GbRI9sKxedzEfAWSKetfPHbM6K2eQURBvMZXgJM8cfA1UnEAN
	JPAaT8QmV55QH7doiTdyQPOZKRKwfE9Eb4EAjwNcZvbczhMZrNKr6yFWaVwTi7VMmLnNzlrCSG1
	M4bYWj611Ovk89yjnhVBEK3Z0t0qyOmX42QXoFuwBw7ULVkSmRHwkWTtMS5/0/NMtoliOR442/j
	yNAknXnRQCRXOTUG+kS/rCCeDa1JOI42poJ5PnP2B+QprTxjbypQNbaOVVC41ZZ3CblP2U2Xxm9
	uuyc+v3eOy8xNxI5FbloWgqGnfW5g2yvPps3LovJqJf7EFu2lJslqH0u7qnoZmWINnCYYHsz8F4
	150na59tqHFq82TdJ8vCDu7ZzmcQEUGZhbK6DTiW38gT456gfexHE6aBcQjOuUg8aEQTLpE2I=
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr691905085a.67.1796844716921;
        Wed, 09 Dec 2026 11:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:1b94:b0:94a:b576:ee1e with SMTP id af79cd13be357-94ac2e80dc8mr691896585a.67.1796844716219;
        Wed, 09 Dec 2026 11:31:56 -0800 (PST)
Received: from loberman-thinkpadp16gen3.rmtusma.csb ([2600:6c65:2440:d8c:aa2b:ddff:fe88:da74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac441f01bsm252102085a.16.2026.12.09.11.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:31:55 -0800 (PST)
Message-ID: <8320d1b66f20fbeefda908fe0367e2c168925e4a.camel@redhat.com>
Subject: Re: [PATCH] scsi: core: Fix cdl_enable sysfs write reporting
 success on failure
From: Laurence Oberman <loberman@redhat.com>
To: Nick Spooner <nicholas.spooner@seagate.com>, "Martin K . Petersen"
	 <mkp@kernel.org>, "James E . J . Bottomley"
	 <James.Bottomley@HansenPartnership.com>, linux-scsi@vger.kernel.org
Cc: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>, 
 Hannes Reinecke
	 <hare@suse.de>, linux-ide@vger.kernel.org, stable@vger.kernel.org
Date: Wed, 09 Dec 2026 14:31:54 -0500
In-Reply-To: <20261209181739.10532-1-nicholas.spooner@seagate.com>
References: <20261209181739.10532-1-nicholas.spooner@seagate.com>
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

On Wed, 2026-12-09 at 11:17 -0700, Nick Spooner wrote:
> When the MODE SELECT command issued by scsi_cdl_enable() fails with a
> SCSI
> error, scsi_mode_select() still returns a positive SCSI result value
> and
> scsi_cdl_enable() passes it back to the caller unchanged. The
> positive SCSI
> result ends up being reported to user space as the number of bytes
> written
> since sdev_store_cdl_enable() returns any non-zero value it gets from
> scsi_cdl_enable(). Therefore, the write appears to succeed even
> though the
> CDL state of the device was not changed.
>=20
> For example, attempting to enable CDL on an ATA drive while NCQ
> priority is
> enabled gives a zero shell exit status and no error message:
>=20
> =C2=A0 # echo 1 > /sys/block/sda/device/ncq_prio_enable
> =C2=A0 # echo 1 > /sys/block/sda/device/cdl_enable
> =C2=A0 # echo $?
> =C2=A0 0
> =C2=A0 # cat /sys/block/sda/device/cdl_enable
> =C2=A0 0
>=20
> The failure is only visible in dmesg:
>=20
> =C2=A0 ata2.00: NCQ priority must be disabled to enable CDL
> =C2=A0 sd 1:0:0:0: [1:0:0:0] Sense Key : Illegal Request [current]
> =C2=A0 sd 1:0:0:0: [1:0:0:0] Add. Sense: Invalid field in parameter list
>=20
> Fix this by converting a positive return value of scsi_mode_select()
> into
> -EINVAL in scsi_cdl_enable(). Negative error codes are still returned
> unchanged. The only other caller, scsi_cdl_check(), ignores the
> return
> value and is not affected. With this change, the example now fails
> with
> "write error: Invalid argument" and a non-zero exit status.
>=20
> Fixes: 1b22cfb14142 ("scsi: core: Allow enabling and disabling
> command duration limits")
> Cc: stable@vger.kernel.org
> Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>
> ---
> =C2=A0drivers/scsi/scsi.c | 2 +-
> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/scsi/scsi.c b/drivers/scsi/scsi.c
> index 05232ab6366f..69a182c8bf42 100644
> --- a/drivers/scsi/scsi.c
> +++ b/drivers/scsi/scsi.c
> @@ -780,7 +780,7 @@ int scsi_cdl_enable(struct scsi_device *sdev,
> bool enable)
> =C2=A0			if (ret > 0 && scsi_sense_valid(&sshdr))
> =C2=A0				scsi_print_sense_hdr(sdev,
> =C2=A0					dev_name(&sdev-
> >sdev_gendev), &sshdr);
> -			return ret;
> +			return ret > 0 ? -EINVAL : ret;
> =C2=A0		}
> =C2=A0	}
> =C2=A0
>=20
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364


Looks good. scsi_cdl_enable() should only return 0 or -errno, and the
positive SCSI result was leaking out of the sysfs store as a byte
count. -EINVAL is consistent with the existing MODE SENSE failure path
in the same function.

Reviewed-by: Laurence Oberman <loberman@redhat.com>
