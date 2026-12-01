Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.215.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796164120;
	b=QpWXMGEpFepWdnB3qnQAvmkpgXazaBJnbYAMUgbCtZ7X7OuTFE1AJlqH58/RpW7frTKd
	 CdSjfwGLilTgoeQ5HxvBHLCYUR6dss2eBNKpm85h44tZTTi6rAbzxOQiSqe3xQNAyvfUQ
	 JGwNUnNPK2XPfnAVWibZ5FBKt6JKCZtMfeuLI9/1SuNW6PHuPTqMfWHg0yOhWVEV2PtGZ
	 JQ+uphtdIJFMgidzRVYGKokFSRA3OTY18rtCpNzPBPSXYBtBveTF5PlFMg5oFA2WMa5h2
	 WY38nmb+nRhDHAoXfdWtdoIXte0xckpkenghirTaUfZoeJpDiL6XKrBKfgemrjqEkEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
	b=x0GXDJibiisKl3OOdW1VSxyxy7djHtD5V1+TEyQ93RCdb/yXYhPXWfZhEpl7kHDYVBgQ
	 yMC2FB2hWOnZZx/jgV50E4uFftCe1pTdEFAVPepJwbJfgk6OoMHG9nzc41K2eACPznMXu
	 CtSoRy5lrUzZt1gZVHvCZ/SSiuxJvP203+0il+h3rXoDW2Vxxt6EbTiZWoypfH3BpA5x/
	 EZkVNmfyB5rlJ51MrvPkcw15+Jby/jWrz0Nk45RS0PPuL3Hf6EDCgPlj718oXfAAT64eA
	 g5VvAEncJouX5wlFK1I2+GWGieDup/nDkcrd9yTZsMZoQx1dMTJbS7ewqDSvr/ReqNA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF;
	arc=fail smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53E73606A31A
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 22:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53E73606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WFklkOmF
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ccca948203aso8531108a12.3
        for <stable@vger.kernel.org>; Tue, 01 Dec 2026 14:28:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164119; cv=none;
        d=google.com; s=arc-20260327;
        b=hRLI8tXrMTQE7cM05nKbGQKPGsfXYakcKUc1u5K197M6DMqM23RlCDamvhGlFaMPAl
         yVXi4taDfLdXLWAiA4wEC0Ni8243ds/M/ZRsIUmCZqeoQj3vwDnDou+Y9gICSXGH5tOO
         dlOrtadUofRRaQL11kogZb6J7EmD8d2V3aZR3zL2Qu+OV0o/JgqJAydiE4kWnL4F8hhJ
         5O8eO0E+fWh65RFMFI4giIj732iDeIJaPMkRlLMVF7TP9gMLigZsEo9EgMIBhHgtfZDO
         il9Yo8lofWTntsGmmQ9ujgkETEW6rlv/dehHYzfIdliQK3LPMKGU3vV7UfeSuiE+fqR3
         iFaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        fh=LoDAzCoiRy7FmaHhJIBRyE52l+R00KnZ93zq/RmcnqM=;
        b=pC7VWt6I2uo6pyu09bywHcmCZ8czSazVtSu7Rdm2TH8601/C5lrYsDAA+3O8V3wUUQ
         MkSeNbxugknUXWXwQmjvX/QG/jU1CU/EyTzDF6I/8wXpttFAnrkjXa0Uoq/1XyUJHP5g
         b3zQCFzpCxSBF89jxvQNDInG4PHYmDnCt/lk2qMIt5bvnH10Px+oi7nuo+vLawuSjhJS
         H+4pRz0Q3KFJHurrBG+EC5S6wPJCwMIby7Wf0/xOCxdSbXOSOoPNG4GDDbDzsIGKK0Fu
         zfPUAAwfPLYmxRZ3vqwX3EOOf12HTyXxzhvTEyTQ8x5iy8QpF5WfojPF3AZS2+tWVP7y
         +7LQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164119; x=1796768919; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=WFklkOmFEUfdF7t6e6bLZ0G41Wq1b+qzWpvjr8/i2HTUbhiSWlv+QINbeIqIuSV3/3
         DVfn9eYGOCOLOwxG40T7I2EdlrvYDapUH2um2gMl+Hp9y9sefsnwAyZDZdjLCplXI85x
         FtUbg9iekYXp5xQI1f2jnS+imMyz5PYnJSwe7YSsUnllFGVIM2lJ1oJ6DryGe28DjRd6
         Av1N0tJYWToXxoMFwBuy1XwjKma9/8+PLNws+GKe6W+BVos4TK/QdBZcSRhFDu/yYCPK
         CLK1yLRWx4pHiol0QmWYKOA2cpPP8DJMLftQJOS3vwUGijgDuVnmvvC4qnMkBO1ieRiA
         6l5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164119; x=1796768919;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=W8YxsV6c9ZqqlECMexsqg/JoqMOkgfs92DDy3F2xywc=;
        b=ODqVyIfo8Sh58oMpQcx2JqnnjA3I0HWX2YQ+Op/y9AJ19HzCLbRlTbHj8VZnRrx6jr
         1FPFeu80cLSHhBvVpHsAh0Srw7xKGHUifVGbQJ7qaz2Ajw9Zq7hSXbo5GWNQi7GKyPNb
         Tm3oucI9BSIfdfSa9gBYVgSviotWLQGe9FKoK/d8WmbjkOVZNtyi+B08Ivg82loZwLMX
         Gyi4e8W5Zcj4GpfHnoZFF/d+DP/3K4I4K14A802H3QfsgHLVr2W7RudoK44Uw+L7FKNF
         aZE+GxVoJB0GmVG7LIOM+MSIjX0BRGzzMut5sTjZhwNuttiY6lBFvFAB6qlqg4KTqf4u
         kObg==
X-Forwarded-Encrypted: i=1; AL+hErGMDk09ZUQcTbUxeJK3jIhIlMipOjik2cwODZKTlAdXfJnGiFcpB+LiRFYyKPQUdhg8uT31Myk=@vger.kernel.org
X-Gm-Message-State: APuU4Z93NUjqjWoCcpDTaTaxatbWNQrrBYGztnnPd5wjsaEZJUcFALfX
	fP+yAMd9Tj17pRuTZx3bUZmaouDffyWLBIMLj83mDeehYk+zJ61ApcsvsyfTmDHJQN0IP5rlYkY
	V+7gmEq1gg2l+XN4wVySCDpPh5P6v4GY=
X-Gm-Gg: AZFdTZcjH7aOJtU0csn281OYdSYy+ydRMcPri1bda9d4NbAee46sb7/Sc2E4TYulazL
	+LG1E7PBVsEE06WHsQSbKktHwJ7fVtOdSYgTam6HKnKtB1zMdoo4CTXU6y56knkiC7+ACWVliXS
	Zi0r1xCjC4rNmQ5BU6H6dyYUFiWY3VFDTYF9UOIR3+2kwVkl2Aki14DL06rK6fcmEUuI4SOr99Z
	29F5YH4UAOB42G3CFB+cdlstICL6qC60Fce/4087OY3DzPBGoU/ADacokQ/xOivw6ya8xojC+1e
	V8sac0igNrk40NeIFGx6bpXVlIKXBASxeDJJN+ShAJ19DafAjmj2aetBwsR8SNNZAFC+y3P1VyO
	chWqzqsHM6sJNRVCOsQf4RH5IMeNeyAp9x7WY3bFvfXy3ks6YTaJjXEl3ruph1cdan1DSRPWhfT
	4bUUy7wEH9KtUC0o4sqlkX3HOfQIoS9KNkWwQ=
X-Received: by 2002:a05:6a20:b208:b0:408:3c1f:586b with SMTP id
 adf61e73a8af0-4083c1f5a97mr19157977637.68.1796164119401; Tue, 01 Dec 2026
 14:28:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127065017.2922776-1-bsdhenrymartin@gmail.com> <179585217768.3135.9630756221208198819@kernel.org>
In-Reply-To: <179585217768.3135.9630756221208198819@kernel.org>
From: Xin Long <lucien.xin@gmail.com>
Date: Tue, 1 Dec 2026 17:28:27 -0500
X-Gm-Features: Aa3M54qSawIB8XiaoSPQsufam4tGk2BonyPYaq5orWz05I5P0R1tZVZWcSM0eRY
Message-ID: <CADvbK_eeeRC7ufjsXE6KaabW71DkomZR6vG_-pkde0B-ptjikA@mail.gmail.com>
Subject: Re: [PATCH net] sctp: don't count pending-deleted addresses as
 survivors on bindx del
To: netdev-bot+sashiko@kernel.org
Cc: bsdhenrymartin@gmail.com, marcelo.leitner@gmail.com, 
	vladislav.yasevich@hp.com, davem@davemloft.net, kuba@kernel.org, 
	pabeni@redhat.com, edumazet@kernel.org, horms@kernel.org, 
	linux-sctp@vger.kernel.org, netdev@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 2:49=E2=80=AFAM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 3 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 =C2=B7 Medium: 1 =C2=B7 Low: 1
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The patch only partly closes the bug class it claims to fix.
> - [Medium] The patch sends a second delete into the keep-last branch of
>   sctp_send_asconf_del_ip() (net/sctp/socket.c:863-896) while the first=
=E2=80=A6
> - [Low] Two comments no longer match the patched code: - The header
>   comment of sctp_find_unmatch_addr() (net/sctp/bind_addr.c:429-431)=E2=
=80=A6
>
> --
>
> sctp: don't count pending-deleted addresses as survivors on bindx del
>
> This patch makes sctp_find_unmatch_addr() skip entries that are already
> marked SCTP_ADDR_DEL. Two bindx deletes in a row, with unacknowledged
> ASCONFs, should then no longer be able to empty the association's bind
> address list. When no undeleted survivor is left, the keep-last handling
> in sctp_send_asconf_del_ip() is used instead.
>
> > diff --git a/net/sctp/bind_addr.c b/net/sctp/bind_addr.c
> > index 31737f144c7f0..e20006b9f12e4 100644
> > --- a/net/sctp/bind_addr.c
> > +++ b/net/sctp/bind_addr.c
> > @@ -445,6 +445,12 @@ union sctp_addr *sctp_find_unmatch_addr(struct sct=
p_bind_addr    *bp,
> >        * can't change.
> >        */
> >       list_for_each_entry(laddr, &bp->address_list, list) {
> > +             /* An address already being deleted cannot serve as the
> > +              * one remaining address.
> > +              */
> > +             if (laddr->state =3D=3D SCTP_ADDR_DEL)
> > +                     continue;
>
> [Severity: High]
> Can the SCTP_ADDR_DEL mark be overwritten while its delete is still
> queued?
>
> The new check relies only on laddr->state. However,
> sctp_asconf_param_success() sets the state back to SRC on a successful
> ADD_IP ack, without checking the current state:
>
> net/sctp/sm_make_chunk.c:sctp_asconf_param_success() {
>     ...
>         case SCTP_PARAM_ADD_IP:
>                 ...
>                 list_for_each_entry(saddr, &bp->address_list, list) {
>                         if (sctp_cmp_addr_exact(&saddr->a, &addr))
>                                 saddr->state =3D SCTP_ADDR_SRC;
>                 }
>     ...
> }
>
> Take an association whose list is only A(SRC). The endpoint also holds a
> third address D, which is needed to pass the endpoint-level check in
> sctp_bindx_rem(). The reproducer in the commit message needs the same
> thing.
>
>   bindx ADD B
>     B is SCTP_ADDR_NEW, ASCONF1 (ADD B) sent
>   bindx DEL B
>     sctp_find_unmatch_addr() returns A
>     ASCONF2 (DEL B) queued behind ASCONF1, B marked SCTP_ADDR_DEL
>   peer acks ASCONF1
>     sctp_asconf_param_success() sets B back to SCTP_ADDR_SRC
>     ASCONF2 sent, peer holds the ack
>   bindx DEL A
>     B is SRC, so the new check doesn't skip it; B returned as survivor
>     keep-last branch skipped, ASCONF3 (DEL A) queued, A marked DEL
>   peer acks ASCONF2 and ASCONF3
>     sctp_del_bind_addr() runs for B and A, asoc list is now empty
>
> sctp_sf_do_asconf_ack() matches acks by serial number only.
>
> The next bindx ADD then reaches sctp_send_asconf_add_ip(). It takes the
> first entry without checking whether the list is empty:
>
> net/sctp/socket.c:sctp_send_asconf_add_ip() {
>     ...
>                 bp =3D &asoc->base.bind_addr;
>                 p =3D bp->address_list.next;
>                 laddr =3D list_entry(p, struct sctp_sockaddr_entry, list)=
;
>                 chunk =3D sctp_make_asconf_update_ip(asoc, &laddr->a, add=
rs,
>     ...
> }
>
> Wouldn't this hit the same NULL af dereference in sctp_make_asconf(), and
> the same diag leak, that the commit message describes?
>
> Could pending deletes be tracked in a way the ADD-ack path can't reset?
> For example, sctp_asconf_param_success() could skip entries that are
> SCTP_ADDR_DEL. Or the survivor check could look at the queued and
> outstanding DEL params.
>

This looks a legit one and makes your fix incomplete,
please confirm and maybe fix it by adding the check:

                list_for_each_entry(saddr, &bp->address_list, list) {
-                       if (sctp_cmp_addr_exact(&saddr->a, &addr))
+                       if (sctp_cmp_addr_exact(&saddr->a, &addr) &&
+                           saddr->state !=3D SCTP_ADDR_DEL)
                                saddr->state =3D SCTP_ADDR_SRC;
                }

in sctp_asconf_param_success(), as suggested.

> [Severity: Medium]
> Is the keep-last branch really the same as the single-address case here?
>
> With this change, a second delete issued while the first DEL ASCONF is
> still outstanding goes into the keep-last branch of
> sctp_send_asconf_del_ip(), which does:
>
>                         asoc->src_out_of_asoc_ok =3D 1;
>                         stored =3D 1;
>                         goto skip_mkasconf;
>
> sctp_process_asconf_ack() clears that flag on any error-free ack, even if
> asconf_addr_del_pending is still set:
>
> net/sctp/sm_make_chunk.c:sctp_process_asconf_ack() {
>     ...
>         if (no_err && asoc->src_out_of_asoc_ok) {
>                 asoc->src_out_of_asoc_ok =3D 0;
>                 sctp_transport_immediate_rtx(asoc->peer.primary_path);
>         }
>     ...
> }
>
> Take an association with [A(SRC), B(SRC)]:
>
>   bindx DEL A
>     ASCONF(DEL A) sent, A marked DEL
>   bindx DEL B
>     patched sctp_find_unmatch_addr() skips A, returns NULL
>     keep-last: pending =3D B, src_out_of_asoc_ok =3D 1, B marked DEL
>   peer acks DEL A, delayed only by normal RTT
>     A removed, pending B kept (no match), src_out_of_asoc_ok cleared
>
> That leaves the association with [B(DEL)] and src_out_of_asoc_ok =3D=3D 0=
.
>
> sctp_v4_get_dst() then rejects every candidate source address, and the
> IPv6 version does the same:
>
>                         if (!laddr->valid || (laddr->state =3D=3D SCTP_AD=
DR_DEL) ||
>                             (laddr->state !=3D SCTP_ADDR_SRC &&
>                             !asoc->src_out_of_asoc_ok))
>                                 continue;
>
> sctp_packet_transmit() drops packets when tp->dst is NULL.
>
> Keep-last relies on a later bindx ADD C to recover, by sending
> ASCONF(ADD C, DEL B). That ASCONF doesn't look like it can be sent
> either:
>
>   - C is SCTP_ADDR_NEW, so it can't be a source address without
>     src_out_of_asoc_ok.
>   - The transport reset block in sctp_send_asconf_add_ip() runs only when
>     asoc->src_out_of_asoc_ok is set, so it is skipped.
>
> Can the association do anything other than stall until the
> retransmission limits abort it?
>
> The clear-on-any-ack logic is older than this patch. Still, the commit
> message's "same as it already does for a single-address delete" relies on
> it.

asoc->src_out_of_asoc_ok must not be cleared if there's still a del-pending
address. As there's no available src address, sctp_v4_get_dst() must use
the new adding addr, clearing asoc->src_out_of_asoc_ok will cause that
src addr (f) not to be used due to the check:

                        if (!laddr->valid || (laddr->state =3D=3D SCTP_ADDR=
_DEL) ||
                            (laddr->state !=3D SCTP_ADDR_SRC &&
                            !asoc->src_out_of_asoc_ok))
                                continue;

Please fix it by clearing it only when asoc->asconf_addr_del_pending is NUL=
L
in sctp_process_asconf_ack(), like:

-       if (no_err && asoc->src_out_of_asoc_ok) {
+       if (no_err && asoc->src_out_of_asoc_ok &&
+           !asoc->asconf_addr_del_pending) {
                asoc->src_out_of_asoc_ok =3D 0;
                sctp_transport_immediate_rtx(asoc->peer.primary_path);
        }

Thanks.

pw-bot: cr

> [Severity: Low]
> This isn't a bug, but the header comment of sctp_find_unmatch_addr() stil=
l
> says:
>
> /* Find the first address in the bind address list that is not present in
>  * the addrs packed array.
>  */
>
> With this change the function also skips SCTP_ADDR_DEL entries. It can
> return NULL even when an unmatched address exists.
>
> Should this comment be updated? The same applies to the "Find one address
> in the association's bind address list that is not in the packed array of
> addresses" comment in sctp_send_asconf_del_ip().
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261127065017.2922776-1-bsdhenrymartin%40gmail.com
