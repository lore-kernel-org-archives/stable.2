Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798069275;
	b=RaFthEZdH9scjDZOEEyjLzEj4I2zsBRuSzyMOuNuMEVLpxkfuITExBfHKm0T9lb3hQP0
	 lWeGUsb968IYENkCpJzwuuWBpm5DuTb2IoO5I3GoBJEagydSTOzhjUnFZtJIPCQOt5gIe
	 fasHh/R/eCwVYbktBgripdiEqtRK+5nvHri2F9omqp9N1kM+q31ChWJ+4VMcRJzVBXzyQ
	 1KWECTeMBU8ohdNQJUNFWeMeg9PyRIJVG3edKxmxHQH56vPFXZXXIsT54k81LMMFoC/Q+
	 J+KVKu/GdZZJlWeNeu+0cDcuub4N4ERn02bGdQzH3hVKAD+S/K/5LPpHoitFfph6yzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798069275;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+QrfasquiXDcp5/SBXQoC2P0zva509xYvzqq01Zez+8=;
	b=r5pubeYtG6w/UXlwSc+/0FHb2SZ7px/o9pl/iTHOfCcY3+Jgu0WKcQCoeg5MUVhlrbHO
	 C1yYT4T+tou7wQa5v7AoC9MpfD3cLjZ8pbcuSmX5WWUM1rXeO1cjyRJGywi23PGrGXguG
	 dX7yFXWSQoqsvhXCPNrAsNtL4sjB4fEWlMs6SkadDoM3t2922YlLx/ZML9Yi8LadhqgR3
	 HfjuQ65xVGPekZTAxGLv7e/hnnnfzTeuLLPvOjOPl/WlrIE7/t6Td+dzJc8gEqpjSy4Gp
	 dnNSCHgFoqjJfMlRkXscqK6/pnRykoC755dJVwYaaviL2HQbPlJ8oK1iwHnb0kgSgmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXNXKzW3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825D7606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 23:41:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 825D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HXNXKzW3
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8f2468a852dso1168707b3a.3
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 15:41:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798069275; cv=none;
        d=google.com; s=arc-20260327;
        b=LW3ZjlDTWtw/ptQimVWAIlqx3MCD3NpsR6FIAz8BLMVLQTMM4UzwTzKWFm5HMkPcFb
         AfaO4i3c+gHrLCIStLmBbQEkW8eMO8eyjtLFtiiCyf6sX++jY8F8XGtY7PaB8Z2RdxGT
         Mr8gTukEJvRZ4Y9O+UCXlymA+iD4BuGUc0rA8MzpP3fIqokosFnY05BInwLDbwvKMKlJ
         fUz+Oqv1FMN2j31HR7yn6L4GkNqrfVRPhncz9A3DVGV623oIGzaG2lthO53U5jGzV3kx
         b/GVPybSqmWuh9XY6R/hzsiZcoUxx+IfPOTgH0tE6txWjTsDAKBDnTspgmIbnMZXb+mp
         kAVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+QrfasquiXDcp5/SBXQoC2P0zva509xYvzqq01Zez+8=;
        fh=lMQCY7WnS0RvjHDWSBPvU1SMvcdfFVdphg/71NPNDkM=;
        b=sqzFWlvK35xwbAjfM1Lqb9xVFR2F6DHQr5ajl2TmjyCgDuvLzMH7J3+ZhwL47P+u7E
         yMv7XHTmqr+cZtZGMiF1KcWXWgQc0yIE+0C6LSi7QlRGJWNADIUhJqBhe3QxLB+UYeGe
         4AssGC95hTp4/rWTAtQLVuikvoj1S4+aUfBmUkME+JXJ+ShCFRAQ05cxY7mtWNWxlTJn
         41Eg1RNdMUE5cTS4U9NfTOkIn/7ULsHTW+Y0iad9EtyCZIXCiA8DH267Ba31Wf1Lt0wc
         sa49D0DjSAXSZIwULfupLXOlI2pZG9mdEXbq8dc4lkWatNQ99nBafPFanuk3pIO4aieh
         x4Aw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798069275; x=1798674075; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+QrfasquiXDcp5/SBXQoC2P0zva509xYvzqq01Zez+8=;
        b=HXNXKzW3jwCW3vqYQ6GLBQaf1o+tAzo/IgTe7OgGfPYK8ea8RjLsn8xNhRQjRuRVah
         7b6DlfNIkCDFsNsRCMozI1YYQsCNAbmt/KuNR3El7hKPHitFecbWa+fEuA7GFomH4buN
         UNYlqFBCmw051CORtORMdSoFUi7ULoGQ+Dm8HLHTSYuJ5LgIFLm2f0zHVIZ36WkfOV7s
         lCQKVH6EgX6nE3ufYMAbllDBtKfi4y8d/kkHmwG+GuWqcxW8CraeLq0HNt9DTgfw2eYI
         rYSplMPtpxnt+EGPkFvZwkzA0mc5FX2qHxw22pRJ9fqSCsqWMx8hDKktOXKnZ8cj9yKf
         cEGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798069275; x=1798674075;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+QrfasquiXDcp5/SBXQoC2P0zva509xYvzqq01Zez+8=;
        b=uBlE92XYXOwsShfUBeUgY03jW+mRhbylsnYvPCzT3ZtIO1NMuG0l2lF49iufZO27aG
         W72f+IuupLsrufYO8EsXegSeXLTrHZ7artN65kGLB9R1I1HYqVZLooLtrehLD0Cj5loe
         FxYqUT5YPXAtzIttYBYgdSs14IbCIYpcm3bOTJf6V5VYxQK00z3KK7U/INTaP/rbTUOC
         BjljZ41/YV3HB5uShgA33WKgFG5lBFfGl7npiEF6+NQ17gx+FXDT81rzxfYwQXUeiJqH
         jqV+d08lMyShal2COWH94g8XWR82x0Ob+8rUvMxaLA6G2gGTtbtkqZhbHrF2NJ1xdcJD
         zAKg==
X-Forwarded-Encrypted: i=1; AL+hErFlW5gpQku/vp5VjYwA8j12OFH+NgpsGaTHnrRdYEK1KyfYX/ctzuWmPVtzYhzU6aArwljAH5E=@vger.kernel.org
X-Gm-Message-State: AB4q+uFf66Op+oIuYXotjVeNnz0ay1XGbQU4r6/B/1WIAx/9MaI6X78P
	IA6Z3BfHrK0vjFAt3qOaD0XuLVveI0MJMOtC0eohGcg3zJGPU+C8rSzwG5Lmcvj9b40GqcUWcfh
	XppsXFrFJwdokUQEPkVqBpSUH6dOx5eM=
X-Gm-Gg: AZFdTZceBw7FefW6NrwDAgBZFcPjk0WUr19W1ORyUl0D6hFuGyUohgGclA2657dCIjr
	nddVOMy8LayWRjYa144AIckaJlmqButLbjJQGtvVqpUSE9t6G7It1PmwvpwDRQFPhdEWn/b8NHH
	Y5V+yIYC6I5i7nigKsw8fv45X4l1T5aUVtndI/t6JByMxfUNBdg2D2iAjU8xzm/F7jf3OJAzENA
	UVRErOYnTFhx2BtdzvjeHxRYq6noPivFq1IDnpfUoOKUdxPnueIyvamIrRv6nmjs87KzxDpXu3u
	gW3ygLAqG+Ju8JBT8QEen04ObgcoVPAGPQ4mnRh2Esk8kLifa5ItQl84beDOR14d5Vx/pOagZeH
	5TcL/PJfCrcMOR563pxMvyZCeVCFcDS2e3eZ6RQS8dEu3559B0iHTMajzNA88Tu/LwyUjgxb9kZ
	RFTrGt5KrQtGBdJ3QU2No8JAkvuRbE33ZV0sFt7AtKiU99q9kIUrHFJQ==
X-Received: by 2002:a05:6a00:9504:b0:8f2:37db:3b78 with SMTP id
 d2e1a72fcca58-8f274ddc687mr5795573b3a.21.1798069274702; Wed, 23 Dec 2026
 15:41:14 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213141916.3880967-2-Jeremy.Jean@oss.cyber.gouv.fr> <179738044167.3136.17815725644617485927@kernel.org>
In-Reply-To: <179738044167.3136.17815725644617485927@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Wed, 23 Dec 2026 18:41:02 -0500
X-Gm-Features: Aa3M54rTTuMgW6SC1hJ3zaukZrmWbnn0VKPXCFhcF1bW1s-tbcSnfge-VSEWjQI
Message-ID: <CADvbK_fLGCnELSzgt30FqH7N=iyos9yEkA-EJxeYw-uDfTKN0g@mail.gmail.com>
Subject: Re: [PATCH net] sctp: auth: discard packet after delayed AUTH failure
To: netdev-bot+sashiko@kernel.org
Cc: Jeremy.Jean@oss.cyber.gouv.fr, marcelo.leitner@gmail.com, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	willemb@google.com, horms@kernel.org, linux-sctp@vger.kernel.org, 
	netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 7:20=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 4 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 2 =C2=B7 Low: 2
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [Medium] The fix leaves collision case 'C' unprotected.
> - [Medium] sctp: sctp_auth_chunk_verify() checks ep->auth_enable instead
>   of auth_capable
> - [Low] The first hunk switches the AUTH-capability test in
>   sctp_auth_chunk_verify() from net->sctp.auth_enable to=E2=80=A6
> - [Low] After this patch, sctp_auth_chunk_verify()
>   (net/sctp/sm_statefuns.c:640) no longer reads its `struct net *net`=E2=
=80=A6
>
> --
>
> sctp: auth: discard packet after delayed AUTH failure
>
> With this patch, the duplicate COOKIE ECHO handlers for actions A, B and
> D call sctp_sf_pdiscard() when the delayed AUTH check fails, so the rest
> of the packet is dropped. sctp_auth_chunk_verify() now checks
> asoc->ep->auth_enable instead of net->sctp.auth_enable.
>
> > diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
> > index 6a4205de0aa69..1d992be397550 100644
> > --- a/net/sctp/sm_statefuns.c
> > +++ b/net/sctp/sm_statefuns.c
> > @@ -653,7 +653,7 @@ static bool sctp_auth_chunk_verify(struct net *net,=
 struct sctp_chunk *chunk,
> >        */
> >
> >       /* Make sure that we and the peer are AUTH capable */
> > -     if (!net->sctp.auth_enable || !asoc->peer.auth_capable)
> > +     if (!asoc->ep->auth_enable || !asoc->peer.auth_capable)
> >               return false;
>
> [Severity: Medium]
> Can asoc->ep->auth_enable disagree with what was negotiated for an
> association that already exists?
>
> asoc->peer.auth_capable is only set in sctp_process_ext_param() when
> asoc->ep->auth_enable was set while the INIT or INIT ACK was processed.
> sctp_process_init() clears it again if the peer did not send RANDOM and
> HMAC-ALGO. So the endpoint test does not seem to add anything over the
> auth_capable test. There are, however, at least two ways for the
> endpoint bit to change after the association is up.
>
> On accept() and peeloff, sctp_clone_sock() gets a fresh endpoint from
> sctp_endpoint_new(), and sctp_endpoint_init() takes auth_enable from
> net->sctp.auth_enable. As far as I can see, neither sctp_clone_sock()
> nor sctp_sock_migrate() copies oldsp->ep->auth_enable. Then
> sctp_assoc_migrate() points asoc->ep at the new endpoint. A socket that
> enabled AUTH with SCTP_AUTH_SUPPORTED while the sysctl was 0 ends up
> with peer.auth_capable set but asoc->ep->auth_enable clear.
>
> On a one-to-many socket, setsockopt(SCTP_AUTH_SUPPORTED) with
> SCTP_FUTURE_ASSOC and a value of 0 clears ep->auth_enable in
> sctp_setsockopt_auth_supported(). Associations that already negotiated
> AUTH keep using it.
>
> In both cases, a correctly authenticated duplicate COOKIE ECHO handled
> by sctp_sf_do_dupcook_d() fails sctp_auth_chunk_verify(), because that
> path checks the existing asoc. With the new sctp_sf_pdiscard() call,
> any DATA or control chunks bundled after it are dropped as well. The
> second case worked before this patch, because net->sctp.auth_enable
> stayed at 1.
>
> sctp_sf_eat_auth() only checks asoc->peer.auth_capable for ordinary
> AUTH chunks. Would it be enough to do the same here and drop the
> auth_enable test, rather than switching it to the endpoint bit?
>
Yes, you can drop it and check asoc->peer.auth_capable only here.

> [Severity: Low]
> The commit message says "Use the endpoint AUTH setting for the delayed
> check". However, sctp_auth_chunk_verify() is also called from the
> first-time COOKIE ECHO path:
>
> net/sctp/sm_statefuns.c:sctp_sf_do_5_1D_ce() {
>     ...
>         if (!sctp_auth_chunk_verify(net, chunk, new_asoc)) {
>                 sctp_association_free(new_asoc);
>                 return sctp_sf_pdiscard(net, ep, asoc, type, arg, command=
s);
>         }
>     ...
> }
>
> Before this patch, this check always failed for a socket that turned on
> AUTH with SCTP_AUTH_SUPPORTED while the sysctl was 0, or whose sysctl
> was cleared later. The packet was then dropped. Now the HMAC is actually
> verified, both in the initial handshake and for duplicate cookies.
>
> The change itself looks correct. Could the commit message explain why it
> is needed? Is the reason that, without it, the new whole-packet discard
> would drop legitimate restart or collision packets in that setup?
>
> Since this is going to stable, could the message also say that
> sctp_sf_do_5_1D_ce() behaves differently now?
>
> [Severity: Low]
> This isn't a bug, but after this change sctp_auth_chunk_verify() no
> longer uses its net argument. Its four callers still pass it:
> sctp_sf_do_5_1D_ce(), sctp_sf_do_dupcook_a(), sctp_sf_do_dupcook_b() and
> sctp_sf_do_dupcook_d().
>
> Could the parameter be dropped, maybe in a follow-up cleanup so that the
> stable fix stays small?
>
> [ ... ]
>
> > @@ -2130,7 +2134,9 @@ static enum sctp_disposition sctp_sf_do_dupcook_d=
(
> >        */
> >
> >       if (!sctp_auth_chunk_verify(net, chunk, asoc))
> > -             return SCTP_DISPOSITION_DISCARD;
> > +             return sctp_sf_pdiscard(net, ep, asoc,
> > +                                     SCTP_ST_CHUNK(SCTP_CID_COOKIE_ECH=
O),
> > +                                     chunk, commands);
>
> [Severity: Medium]
> With A, B and D fixed, does collision case C still leave the packet
> marked as authenticated?
>
> When AUTH is followed by COOKIE ECHO, sctp_assoc_bh_rcv() sets
> chunk->auth before the HMAC is checked:
>
> net/sctp/associola.c:sctp_assoc_bh_rcv() {
>     ...
>                         if (next_hdr->type =3D=3D SCTP_CID_COOKIE_ECHO) {
>                                 chunk->auth_chunk =3D skb_clone(chunk->sk=
b,
>                                                               GFP_ATOMIC)=
;
>                                 ...
>                                 chunk->auth =3D 1;
>                                 continue;
>                         }
>     ...
> }
>
> sctp_inq_pop() clears chunk->auth only when a new packet starts. The flag
> therefore stays set for the rest of the packet unless pdiscard is set.
>
> sctp_sf_do_dupcook_c() never calls sctp_auth_chunk_verify() and never
> queues SCTP_CMD_DISCARD_PACKET:
>
> net/sctp/sm_statefuns.c:sctp_sf_do_dupcook_c() {
>         /* The cookie should be silently discarded.
>          * The endpoint SHOULD NOT change states and should leave
>          * any timers running.
>          */
>         return SCTP_DISPOSITION_DISCARD;
> }
>
> Deleting the temporary new_asoc at the end of sctp_sf_do_5_2_4_dupcook()
> doesn't set pdiscard either. At that point the interpreter's asoc is
> new_asoc, not chunk->asoc:
>
> net/sctp/sm_sideeffect.c:sctp_cmd_interpreter() {
>     ...
>                 case SCTP_CMD_DELETE_TCB:
>                         ...
>                         if (event_type =3D=3D SCTP_EVENT_T_CHUNK &&
>                             chunk->asoc =3D=3D asoc)
>                                 chunk->pdiscard =3D 1;
>     ...
> }
>
> So chunks bundled after a case C COOKIE ECHO would get past this check
> in sctp_assoc_bh_rcv() without a verified HMAC:
>
>                 if (sctp_auth_recv_cid(subtype.chunk, asoc) && !chunk->au=
th)
>                         continue;
>
> sctp_unpack_cookie() requires the packet vtag to match the cookie's
> my_vtag, and case C requires that value to differ from asoc->c.my_vtag.
> Because of this, the per-chunk sctp_vtag_verify() checks in the handlers
> for protected chunks seem to drop these chunks today.
>
> That vtag check would be the only protection left, though, and the
> commit message says this kind of hole is closed.
>
> Could the delayed check be done once in sctp_sf_do_5_2_4_dupcook()
> before the switch on action? Alternatively, sctp_sf_do_dupcook_c() could
> call sctp_sf_pdiscard() when chunk->auth_chunk is set.
>
You can move sctp_sf_pdiscard() into sctp_sf_do_5_2_4_dupcook() for
all A, B, C, D cases, something like:

diff --git a/net/sctp/sm_statefuns.c b/net/sctp/sm_statefuns.c
index 4755bd69d9da..f9e262beee37 100644
--- a/net/sctp/sm_statefuns.c
+++ b/net/sctp/sm_statefuns.c
@@ -2365,7 +2365,7 @@ enum sctp_disposition sctp_sf_do_5_2_4_dupcook(
                break;

        default: /* Discard packet for all others. */
-               retval =3D sctp_sf_pdiscard(net, ep, asoc, type, arg, comma=
nds);
+               retval =3D SCTP_DISPOSITION_DISCARD;
                break;
        }

@@ -2379,6 +2379,9 @@ enum sctp_disposition sctp_sf_do_5_2_4_dupcook(
        sctp_add_cmd_sf(commands, SCTP_CMD_SET_ASOC,
                         SCTP_ASOC((struct sctp_association *)asoc));

+       if (retval =3D=3D SCTP_DISPOSITION_DISCARD)
+               retval =3D sctp_sf_pdiscard(net, ep, asoc, type, arg, comma=
nds);
+
        return retval;

Thanks.

pw-bot: cr
