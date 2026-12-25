Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798171515;
	b=BuT0ICj7HHlTrXsJBB2NZrOJs1HhBSGGDK+9ArsC2scp636wdzlZ2k8Dna5lYg8Vh0cO
	 2OdTYXIxhEuHLSbL/mnfmH1gC6aQpkcOa5zt2LXmER8oez0ywjObHEGaBIG4vuTkmspd3
	 ef/eVAJAPzFrcJ46Ko4WZaY0gEKuyNOPXqiyGVJdTJrDnHQeXX1t2jjjjxvG4VMXp9Lf2
	 5e40woqsM/LW6mme2qWLZxrbNBoF2ZQ6MyXXZ4/RyC4pch5ND5WcXaVUIM968yAMkXPYG
	 qMIgQ69PHt4bSHQOZ1wfHPqm3/XSQr+KNMFbdl77Yj/zzeXjOxZIrJIXEJx3QRfUIWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798171515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
	b=LDLaB7P5mjHsRg/VmQWA0Pu8AH0tTOHEEWAUQ/YDfE/lK2jGGOHpKzoFY1ZujGlHBWk8
	 39zzTkfija99prFCPELwyw/mBrdX/q3A8LmvGCUsbXz5L1aXJe0dLaePJ/FqHjUSBAQeS
	 QqQyucJOytqd59PEw/EjXCkMO3zJJKTjdz/dTkY9w/RXGZM7XrGKlLR0EPLQFKPBp6c4U
	 ZsLE6nW6Rrbt+gz/PEHkUCDOeYISgGEu97vLVDjyuclwwhnzhkocbuKJDw95kewHnkBUS
	 /GfwIdfleLqwdlNXtuKqcFrBta82EtccS8dYGz82vLcnOl50B+FPa749n22eMT7rBcA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7kiTUNN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.53
Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 770D4606A31A
	for <stable@vger.kernel.org>; Fri, 25 Dec 2026 04:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 770D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7kiTUNN
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-681ed1a6cf0so3093051d50.0
        for <stable@vger.kernel.org>; Thu, 24 Dec 2026 20:05:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798171514; cv=none;
        d=google.com; s=arc-20260327;
        b=oFo3jcwNbuOEYTfNJ2EiJm+bFMYFAV+IQ/UNAnwM10E+yZGcdwr8NiX53pyObTkcGm
         rm+jyz8R3AA3J4/u43g1WOHh6EHgU2ftq5Z3rh8wmimBrtjr/h4MxL2XGYu3Trss6WoE
         hUYOyl3y8wkjl3Py5UymTA0eFFrJqvec/3cS6r8HrEd4Gu9Bc39E5JzmLGDU8PK43UM0
         rs/6vcj4dZ+jdcHWBPg+vMsdoRnkdsbhTeem0Uo+jI1ZuMKu+bnpZUdwRHk0FmBpeoU9
         vH+j1g5vUJdZfQpxLmosFmMtUfLNZSfKFXjP/YUXspSQkTFnECWcYnTJiS6iw/kkrqlU
         S4VA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        fh=7pT/SMyVH6ApsiM3rr3PEc/IxXSM7zJT0TMdfCOVbaU=;
        b=WAij5gp5MFEZR6yLmtH3hMjF/vrtQ9vfq+Y7b8iXIgu3Mld5l6anqjxo9L7JvJRfYx
         +zRSmFqzv3/m/4R4NRgj3s21piX9XCk8uubR88bEDPJ7wG5SeUN+EXXvAenYCHikv+MB
         XLieSNQwdM1fhvzsbPksA4seHeehi/a13Er5cX+i0pE1YlCJPnBHdofBiIHKgir0TZyO
         8C4NjCAT+bgNYMkxH7BeIrvQSnt50tH7fWMXyOukwus3Sryr+SYBt1I6j5GmlaQloTbH
         SK8Z76qTMrd9kWFBCLy14KXwo0Yd3+JtFXgahPpH7Bm5lhis3lGVHArsYtXZ1p3dHStG
         gr5g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798171514; x=1798776314; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        b=T7kiTUNNK+FIZIZuXPYXAqfMJae5m/OYyLZUEu5j+tVAg6hl93Tkq5Ig5WYeRtI5I2
         p2x/w9Pe12aeuwYCCuubkXFCQMhHod4WPeR/3a8NRxIQ9o3rQ6LgkZkuwfddih2S+w+t
         jOUIRjCEONeNMmQKtTPz/gFkXE+smVIVv1kep72G3R3B9hQa8VAQtc0MztxZ7pOiEbZ3
         q4H4eHFBBN4oFRq03VwrUHJG7aOOP7GMxPdqICBiFTjqGojQRDyxm/3F8WQ0moByVOB0
         cxHRfWOdxXpNZe9cxCjcMkKjj5tH29viAOPxfrfQUUFlM2yMPya2vaqhLkvST4fSYbeJ
         3iJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798171514; x=1798776314;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lK6Ncx3JyYO53jH+4h2muyB12n+GS7RwYqKBk9lOdtI=;
        b=USdZkrRkb7MVLpaKCnPtKGEzdWqrKbY9QX7bnp5xM0dUV3RJ7TVMC2xi+jumOf5ciM
         B7POcvK0hwWXBYDHcFGvd0ypuIFiRzjIvbDz/5oeQBlvdmGog2y/6S85+NdLTj2kUrIx
         uKroZ7PEoptbZq8JSvb+QgOumk2EZAbXvFsaMgW/y/M0mmXSFrnZU9VNLQrLAwaKHcmV
         TZEaP5ocSEtq2Zw1VCiN2GLkD8la/EpNhL11oQp5W3crSH1NOmGAw24zOgGNwwzyAltW
         UnVAcFeRy5RSAP9BCMJs9T6e9489EfUVtz/ikbOIpOLs+98S4zqj+SxCewNrWljmJGZp
         RPdQ==
X-Forwarded-Encrypted: i=1; AL+hErGBJWoB/FKyKYfsW5zEUGeOw9YFGHAaIUhINi5w7fkp6iO2+RBDNx2141tfFYggv7Ey1RzXa44=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiOTrjAt7M2t0krp0cNrnMnnhD4B8fznj0QInnWmpFsT8KIicY
	RtJ9beZ3MhzncvEauASshFM+ZcgpqqFFz7VPPV/S9YxGsvU0EYu4DpGCWIoaTJF4b3Q62B9EWIV
	EY+IZot4yqqZNVS29yUoykgMnfivkW4A=
X-Gm-Gg: AZFdTZdVAFsdlxxa/yJELeHo0TxxXUXpNeeEN6IBtrOoJdIq3bgIfEfiKV+EFEEwqBA
	5tt3ysgm9n8OJFmlH99manJPF4mAzrj8CWuqJT/zxKPTHPoK5hkctwZmCypIO5hXFogkwrjIJBD
	OQTtW49w6x+xW95ZV6XmRq1mRxaMh7MvYwsuQAGxOTLbIPqRT+8l25RHsdjpj10GGTm12gX/3lG
	hmlKvqII5SVwQjChVePXwBet/1Vcvkai6eqpd/l2ZWSZNQMmabDnooeYXO8+ROx+IpUyfaVPeFW
	svFfIsybs7YDlpRPZ7GGvs/YW5oMWKG/eQoUduzlJjIVDTkcgHa+Fyxkg1DRYu8qOjkOw0FIGOi
	vl8oY6qQWE/EpjMZR8aGKgK13yZjRQ/YrK1tXrv//QLXQyY6cYiEIvSr4VYSwahbDmGPc586RlG
	Ox0K+NZsLvu7scLoVxON59IwemT54HjS9djDx7Cw==
X-Received: by 2002:a05:690e:1918:b0:680:5a73:a1a1 with SMTP id
 956f58d0204a3-6820ebc7503mr2276049d50.106.1798171514538; Thu, 24 Dec 2026
 20:05:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Thu, 24 Dec 2026 23:05:04 -0500
X-Gm-Features: Aa3M54o3fT1WMFq2ZJtlud3SqxdxzuA4_vR5Niynehe13i3yAZAb6fJAK-1DBug
Message-ID: <CADM8ODaO8s0-8v0OV8Re1p_CSTC97f7G9G61FBPi5TaXAE8QkA@mail.gmail.com>
Subject: s390/pkey: does 6.1.y need two more EP11_AES fixes? (sysfs keys since 6.1.53)
To: dengler@linux.ibm.com, freude@linux.ibm.com
Cc: linux-s390@vger.kernel.org, stable@vger.kernel.org, sashal@kernel.org, 
	hca@linux.ibm.com, gor@linux.ibm.com, agordeev@linux.ibm.com
Content-Type: text/plain; charset="UTF-8"

Hi,

From reading the code, I think EP11 keys generated through the pkey
sysfs attributes cannot be verified or converted on 6.1.y since
v6.1.53. I have no Crypto Express adapter and have not run this. Could
you confirm?

6.1.y took b9352e4b9b9e ("s390/pkey: fix PKEY_TYPE_EP11_AES handling
for sysfs attributes", f326e37a210e in 6.1), so the attributes now
return PKEY_TYPE_EP11_AES blobs instead of PKEY_TYPE_EP11. It did not
take these two from the same series, which make the driver accept that
type:

  745742dbca11 s390/pkey: fix PKEY_TYPE_EP11_AES handling in
               PKEY_VERIFYKEY2 IOCTL
  d1fdfb0b2f33 s390/pkey: fix PKEY_TYPE_EP11_AES handling in
               PKEY_KBLOB2PROTK[23]

What I see in v6.1.196, drivers/s390/crypto/pkey_api.c:

- pkey_verifykey2() has no branch for TOKVER_EP11_AES_WITH_HEADER and
returns -EINVAL.
- pkey_nonccatok2pkey() skips the header and calls
pkey_ep11key2pkey(), which passes kb->head.len as the key length. For
this type those bytes belong to the session field, so the length is
wrong. The in-kernel callers of pkey_keyblob2pkey() take this path
too.

6.6.y has both fixes. If I read this correctly, either they should go
to 6.1.y as well (they need adapting), or f326e37a210e could be
reverted there. The revert is clean on v6.1.196 and
drivers/s390/crypto builds with it, but I could not test it on
hardware.

I found this by reading the code, while studying stable backports that
miss a prerequisite patch. Claude Opus 5.6 (an AI model) assisted with
the analysis. It has not been confirmed by a test.

If it is a real bug and leads to a fix, I would appreciate being
credited in the commit:

Reported-by: Suryansh Sijwali <suryanshss1011@gmail.com>

Thanks,
Suryansh Sijwali
