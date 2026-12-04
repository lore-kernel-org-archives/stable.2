Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382642;
	b=CapF+HO6lcXobTmR9DbiXedMDIjJgh+PIZsOYyjDJ3ym97PaxWxCoSishDZWx3FLmodl
	 Nendg5GYWgJo+jO8Sipsna1S8rn8rj9VV9CjKtl3o6oMIugVeS9uHohcqHSERfnAnmeJq
	 YMYR5dbjpYLiTn+g5foDeZvE1poVXfnnI6ClwpCKRljWQ4H2KHOgXm9F8u19WJL0NZ+ST
	 p+QNtFN5a9g+iAqV2CTujRJgY10TSOYksggtVtJ88W9fpiW/1IXup82rI8eN/L5Ii86Dn
	 vJVWsz164NNb5wUll+PsPVn3gx2azRzGUlI9XRTNkGsHfF5hAHDdk12YOVuOFxFuxEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
	b=sEO43FRUzI1UduYW+fi57mSlkzQ4e9zRB6tGHK9OOv67Qr4GUOf4ArbOm1hacuC7kFH5
	 V27zazPPNL7/nwqdU0t9bSpkDywBZld8rJ1PpmKZR37a9+hLIz12RGWqC2f5EyWv53+sM
	 rGiV1w+pEPzXIDljw01VJayqzlN1cB9idQ1jJF6qs1Cg+qwfMjfK0JInt6EQn/GVbzlyw
	 ZSFwFoYszcsMnHFTp6oi5p84x4LqFLGarqcq5zZVFBoo7jhkfsHiUh29S+cdHbro24jfx
	 GND3Oh88H/C0SZJIycQYcv6/Q4xF4Y1c47a18aiKqt0XBcIHHK23MaA8UBOoRQry5ew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08437606A330
	for <stable@vger.kernel.org>; Fri,  4 Dec 2026 11:10:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08437606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=IbgNoRRn
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5235be7be9so125113566b.2
        for <stable@vger.kernel.org>; Fri, 04 Dec 2026 03:10:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382639; cv=none;
        d=google.com; s=arc-20260327;
        b=NuxtGbVCVFIHETkndUgvVT0qszfJU76C2Set9zQfUB07T7c4AtbQPDadmU+oYrYatu
         q0k9SwfGfJuDVhanuqI5JBda8tgDgwRxOEMN07mCQ/IfvsFHo/Om1mdfNAXjq9hQoz2b
         R6mqTIqfpmx854ZuCZfHEnv2xNn+pcaXXMRMKY47lj9ffg4X25CUjwpR+vhTEh4F5AoZ
         rw7zr2DpQi/9qrC0XyOY05+QkkaFx+Wrd7Hv+/lQ3Ebfx3ouosloqsd1iuEazoeTbsTL
         axeC88AOyi4voTeCJe56c8UOZCl3JVs767uNqQOSYL5TdIupHVcin6g4VEuv9YF9dCi5
         GHEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        fh=PBS+SsHeFfyRP9EF2clPPP3oHgqPydLk6J4UOt5nCdc=;
        b=oJkzpMjFaHp4giKNOUFOiXviZKz1yEBShJWMtWeSpD9y3Lfmx4+nJE2n4aVMsERkI+
         PI7Z1SsUg0Jg8UxvQoaCe5cshW31IS5qHltTr+qOMN6IzcBs/W4tgz38v8SD2SoGpgWB
         zeDgSmTK4uGsQ0O1hbP/H4EwJbZVYz/FGTQMlKkayg36/HY5DogNRABQRmvHW3qsb+Hr
         wCe5KDcGQOkTMiUyzmLnrV7BzuF2uIJoSS97zCQMG/pXXEFhZHnb1mF5iNMC3NtqaHG6
         qeD2w1AN7YfElCMsi8gUHmhc+XCDjQGOyduzok/TvV2SoK4u56JNfe9PInOKV7rVtGin
         ti6A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796382639; x=1796987439; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=IbgNoRRnSlVt4SAAN/xDjZbvNTRuF4rM3d+LEz5ohykPFQHL4ApiEhczg0qpUYUyYc
         /uWpn8qV/uDpKgq+lrPDrrxvzmQvCGHcjv0i/VpgYlqADCNEaZONqwRogRKCXzCIVn0j
         h0ZPq2yOIZZAavpkzk0wYxYaJ26FISRXj6LoCHQ7YSIPiOc+1k36GONHxCFLGdLhl0DW
         /rVmzC+kfH+bn9534VwqEBOs0e9Z/wtB1DSswTXgKh+bhmb/3TPSHEyW5TAZaUWrENEz
         MnnzhlMVN6n7pNgIwK7yNVK2yT0JzZNi2lMsr4PlBAUWzpYKS/xLKbnoLvG9+XlpK8ry
         SIOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382639; x=1796987439;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RBdLXmEbQRvZsq8GZKkBmOmAetE6kUwpM2EcOcCOt1w=;
        b=JRprhMLOIb7rhiGYITRwNf+BCDMXrmV1mYHfO2D2kDKdRT8fq0ZkQsL4j1PCF/LdxS
         CrcFZDZpisxlNZT3qMMMtbq7HyGOwcApJBTTaLE4Eggvf7kVHIuf0ZuerC8ALf7eyzOd
         +yiL50hXfRREFqXSupu+wYfeuUZWiHeDSg2V+75yTKpzTlxQs6+FKm3lO8RfmgfGT4Nw
         MVwQ+iLkWbEL/isAFUi0UcPVN9gqQ5k7D/TvaglLpYq8WbLT6Luv9S/lu/2oIcECTyqr
         UB8ZFfgy/2CoWFDo0p2fOKu7zTt/D2GxnkkGT7mdfRSXGyo2wJLY0WJQTrQur8ktBt3Z
         /gvw==
X-Forwarded-Encrypted: i=1; AL+hErHkY/8pOlOa4h76F1U8GScGcpypSZtNFJAXmP59KNRT2tO23vktTJaZqTiJ67IdFsktMcFWla4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+As/+aPYw7AzMvkaNaEHsrgMdYDR2bcvL7nc9RYj6Vg+urjO9k
	1TZXHS/JtNUQO2wGwFE3asa62IU85fynDcOjO6XlNggP5294LHBT+N/OItNq2uIZbGd9kltPNZw
	lN3Fg/FqpeB3980g9qOM5ix7lW+2G73vZXVw2l+xrIQ==
X-Gm-Gg: AZFdTZdL2KFnCKg/4fiyE9dOAGzZVdob9od4s4PKrkfKhooOnO175VvVTHJOU93ZqjO
	cVaXyl/f09B8oRSmy3+ZG7WNPdbnoEdNbO5eHEVxN8M0F2DZWCM/sCpUAqGhf4mqVnRq58EA1mB
	5MHC3nKPn2KkU1tenfm6KqNZn1YW95FDGljY9sIWCKyZwCcHUXP1ZDyZ1Pd6dqR4N02HpDBriuN
	gwofIhFdGTFYEW1XvBGhqsp6EDukxD3gaYxpr2tpeXwl322rfirHrk5m+3vGxxSid1dUVhiRq+O
	LbrQMj/FqipEGQ1v7XmKExysx7VZQrU1FzMSiXdY4J8jO7Xgmv4CMxQXBjyBZNJc34OikGiU5pE
	PZuj8bQp0ofO5Mvf4dEVsFtk9T1s3+rhmcW1ioGL5Zd1/e1lr9nDuiR1bc3sbbKUshlu67jUK9b
	HM/NItuR7cShef6Hv8tOe+bMyoFj8=
X-Received: by 2002:a17:907:1b21:b0:c50:5545:b66f with SMTP id
 a640c23a62f3a-c52624b80b2mr114451566b.23.1796382639203; Fri, 04 Dec 2026
 03:10:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-ceph-msgr2-authnone-secure-v1-1-c1cd2150b13b@jamessawyer.co.uk>
 <CAOJNxRLgLTC=vLMFiTGE8u6hp=RxViobMDqtu4UJPf6mOBB=Ng@mail.gmail.com> <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
In-Reply-To: <tEUtAkqXuOjvuDo2Y9-4OuFTiZnZtJa4wFDDunoX4GGR_pKGPynk_UakxnwhT8Y2-88af8SNxVHPCs7--Si1elYTlPrfL36dgMTg4iBvN_o=@protonmail.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 4 Dec 2026 12:10:27 +0100
X-Gm-Features: Aa3M54rTtWsglYQBS606JfC3IEYrVKBdase3gUfC4Ydi2JGBkeSQ0vBWlJMVBVU
Message-ID: <CAOJNxRJshMe6tJOqbiFS9O8nXV+XDakcB-x-vb-3B=pdjpYV5g@mail.gmail.com>
Subject: Re: [PATCH] libceph: reject secure mode without a session key
To: James Sawyer <jamessawyer@protonmail.com>
Cc: james@jamessawyer.co.uk, Ilya Dryomov <idryomov@gmail.com>, 
	Alex Markuze <amarkuze@redhat.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi James,

No worries. I think you are not in that mail list.

Thanks,
Xiubo

On Fri, 4 Dec 2026 at 12:07, James Sawyer <jamessawyer@protonmail.com> wrote:
>
> Hi Xiubo,
>
> Thanks for testing it, and for telling me.
>
> I did not know about Georgi's report. Please drop my patch in favour of his series; I will not send a v2.
>
> James
>
> On Friday, 4 December 2026 at 12:55 AM, Xiubo Li <xiubo.li@clyso.com> wrote:
>
> > Hi James,
> >
> > Thanks for your great work.
> >
> > I tested this on top of ceph-client testing in a KASAN
> > VM with a fake msgr2 monitor.  The unpatched client oopses in
> > gcm_crypt() as described; with the patch, crc, secure and prefer-crc
> > clients all fail with "con_mode 2 without a session key", with no WARN
> > or KASAN report.  rbd I/O against a real cluster, with cephx in every
> > ms_mode and with auth none, behaves the same as before.
> >
> > While an equivalent fix was already reported to security@kernel.org by
> > Georgi Steffenhagen earlier, as part of a larger series that is still being
> > handled there.  That series also covers the case your notes leave out,
> > a con_mode the client did not offer.
> >
> > Thanks,
> > Xiubo
> >
> >
> > On Thu, 3 Dec 2026 at 22:11, James Sawyer via B4 Relay
> > <devnull+james.jamessawyer.co.uk@kernel.org> wrote:
> > >
> > > From: James Sawyer <james@jamessawyer.co.uk>
> > >
> > > process_auth_done() takes con_mode from the peer's AUTH_DONE frame and
> > > passes it to setup_crypto(). With auth_none there is no session key and
> > > no connection secret, and setup_crypto() only warns if the peer chose
> > > secure mode anyway:
> > >
> > >         if (!session_key_len) {
> > >                 WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > >                 WARN_ON(con_secret_len);
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > > The connection then carries on in secure mode with no AEAD transform.
> > > The first frame it encrypts, the AUTH_SIGNATURE that process_auth_done()
> > > prepares straight away, dereferences the NULL gcm_req:
> > >
> > >         WARNING: net/ceph/messenger_v2.c:720 at setup_crypto+0x264/0x290 [libceph]
> > >         BUG: kernel NULL pointer dereference, address: 0000000000000030
> > >         Oops: 0002 [#1] SMP PTI
> > >         RIP: 0010:gcm_crypt+0x1b/0xd0 [libceph]
> > >          prepare_head_secure_small+0x8b/0xd0 [libceph]
> > >          __prepare_control+0xdb/0x1a0 [libceph]
> > >          process_auth_done+0x2d5/0x3d0 [libceph]
> > >
> > > This was reproduced on 7.0 with a monitor that answers a keyless client
> > > (name=admin, no secret) with AUTH_DONE and con_mode = SECURE. The client
> > > crashes whether it asked for ms_mode=secure or ms_mode=crc, because
> > > nothing checks the mode the peer picked against the ones the client
> > > offered. A client with a cephx key is not affected: it offers only cephx
> > > and refuses to be steered to another protocol.
> > >
> > > Make the condition the WARN_ONs describe an error, so that the
> > > connection fails instead.
> > >
> > > This is a different path from the one closed by the fix for
> > > CVE-2026-22992 (mon_handle_auth_done() now returns the auth handler's
> > > error). With auth_none the handler succeeds, so that fix does not apply,
> > > and the crash above was reproduced on a kernel that already has it.
> > >
> > > The problem was found, reproduced and fixed with the help of an AI
> > > coding assistant (Claude). The reproducer, a fake msgr2 monitor in
> > > Python, and the before/after tests ran on the author's lab machines:
> > > stock 7.0.0-43 oopses, and with this patch the connection is refused with
> > > "con_mode 2 without a session key". Built with W=1 on 7.4-rc1 with no
> > > warnings; checkpatch clean.
> > >
> > > Fixes: cd1a677cad99 ("libceph, ceph: implement msgr2.1 protocol (crc and secure modes)")
> > > Cc: stable@vger.kernel.org
> > > Signed-off-by: James Sawyer <james@jamessawyer.co.uk>
> > > ---
> > > A monitor can answer a keyless (auth_none) msgr2 client's AUTH_DONE
> > > with con_mode = SECURE, and setup_crypto() only warns and carries on
> > > with no AEAD set up, so the client oopses in gcm_crypt(). Reproduced
> > > on 7.0 with a fake monitor, for both ms_mode=crc and ms_mode=secure
> > > clients. Clients with a cephx key are not affected.
> > >
> > > Notes for reviewers:
> > > - This is not the path fixed for CVE-2026-22992; that fix is present
> > >   in the kernel that crashed.
> > > - With the patch, the client re-handshakes about 400 times a second
> > >   while hunting after the rejection. Stock libceph does the same for its
> > >   existing "bad con_mode" -EINVAL (measured 14,137 against 15,030
> > >   handshakes over the same window), so the lack of backoff predates this
> > >   change.
> > > - The client could also reject a con_mode it did not offer. That is
> > >   left out here.
> > > ---
> > >  net/ceph/messenger_v2.c | 12 ++++++++++--
> > >  1 file changed, 10 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/net/ceph/messenger_v2.c b/net/ceph/messenger_v2.c
> > > index b323b61e7023..85132360a2c4 100644
> > > --- a/net/ceph/messenger_v2.c
> > > +++ b/net/ceph/messenger_v2.c
> > > @@ -716,8 +716,16 @@ static int setup_crypto(struct ceph_connection *con,
> > >         }
> > >
> > >         if (!session_key_len) {
> > > -               WARN_ON(con->v2.con_mode != CEPH_CON_MODE_CRC);
> > > -               WARN_ON(con_secret_len);
> > > +               /*
> > > +                * auth_none yields no session key and no connection secret,
> > > +                * so there is nothing to set up secure mode with.  The peer
> > > +                * picks con_mode, so reject anything but crc mode here.
> > > +                */
> > > +               if (con->v2.con_mode != CEPH_CON_MODE_CRC || con_secret_len) {
> > > +                       pr_err("con_mode %d without a session key\n",
> > > +                              con->v2.con_mode);
> > > +                       return -EINVAL;
> > > +               }
> > >                 return 0;  /* auth_none */
> > >         }
> > >
> > >
> > > ---
> > > base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> > > change-id: 20261203-ceph-msgr2-authnone-secure-acd58760af48
> > >
> > > Best regards,
> > > --
> > > James Sawyer <james@jamessawyer.co.uk>
> > >
> > >
> >
