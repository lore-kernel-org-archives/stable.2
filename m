Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797378523;
	b=XHNkh0NqxRtyd18sTGqwY39GTzk68dwvksYAd4kX61JO/C0vQCpERtgQSMEVCgFOBVTp
	 hsOW4vD9mK0wYKk5KYr3UvAGfyHBP+JIARfR75W1rlhzAfmqMoCpnbT7XXfCZNgly7UV8
	 2MhjbL+USR4f505VhFtsRqoDokAHxQ8ACzHn/y98cahWAsfNGVYf2PzLve0O8mVEph90c
	 3sbYpOOPNZxm0TD8Sb1nfc7Nl786BbewnmOwHJcf1Lo3MnseC9DFU3rhNGSWtWDUHOmEU
	 e49IUXhkd9Zoxrx5yIG942sXHJqEd800ivy8O+jDvSSv2cCQ6BcTKRDmzm+Asd+88ig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797378523;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
	b=u/SRYrXVhCivEc8pPQGU/ZZC9/8ksgCJ5dPa8rzC+Ug8GPsJdOX2uOrH64N/Txz/N1Bv
	 2lihkFDy6vENdufluzPd9HsaJk/4PQrLf9tzAbwEcMznWVtzlrc1OzdWvmpZ04TtBE2ZO
	 33LCGWcWL+LXIDGXKEHVL7WzRadublSS3QxiEag6J73wHYywI7iHKBNT4z2h0Vk4REt4p
	 Ix9a7lpiv8ZZ3nV1i3k4XXdpGN1+ysmO4Lwr/N8bz9It1gpEbtSerwW2DkgKPTsAFwYpO
	 sX2Q/MxszaUK2g+fIpPq8p7wnLVk4a2dS8D4NocehwZS6yyG+HNOyvOjNzc2a2A7Pcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX+MnfoI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C94606A334
	for <stable@vger.kernel.org>; Tue, 15 Dec 2026 23:48:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C94606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fX+MnfoI
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1192471f8f.0
        for <stable@vger.kernel.org>; Tue, 15 Dec 2026 15:48:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797378522; cv=none;
        d=google.com; s=arc-20260327;
        b=BDBIvVFRwQ+gb5gyuZVadlnzYvu2WrxYnaYgHLgCDsVPkZ8G0BXpUKsMXU41qeK8em
         vQxVgdkBNSGyJ8hCFjhvIa/sOrp+xhTqm6s38e2m5TEMFG/ozrg//8rWoSyfz0jviJHe
         iARnlhMJnlz2PcDpdnEZni8rI7NAaY6OtboU3MEW+fKC1dJoXC/5IDt4zftqihmlTSTO
         GIa+qgtOKzhGTYkouOaHX1imOr4/cPk/OEAd6qhNU5yZIOuKOSmhWfVCpZbgPIKFf65j
         O/PdTZK29lxUh0Cb0vHqeyVfBpICOHhWYdFsv8CYvNA77drJW5ecCpqCks1OGognHAas
         H6BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        fh=S1LP0TAMzIqLK/7OhQbllMw7PNse1Fk3peKvV6JrmgE=;
        b=LKOaRTPygpRcmtAIv1MVZeuHvDL8dsCE8Va8yhCpDPgwGo5VyKF2P7mq78mz8XwPmy
         ND6LmtQ1uyMeaUZI6pjAB4ppD3GQhfgfPG+PyUDcFg4MbQ6PNclLZQZx+C73Z5X1uVRj
         3pn54kdV4UXwOtCnZ5MSYmTSkgRtbJRyutwQK9+bZQEmDYyepten4mkJqSMFeFbGqoro
         0DeK1YcUGBMmaL3kWZZcgcMWFOhRaUEMT3pIcDXcxeNYwUn76fXIIsuwvNhjDL8xBtPF
         qc7/h8FXoUW17cxIg4qt6rVDAo0XATFXQEShSRBexd2+LNiNcuC06nCobeWdqsn7YWVS
         ogag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797378522; x=1797983322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        b=fX+MnfoIwHOwZXU5WeKwu+4liBSbRwa9XiCBjCiMnsRPXHsJsG1lnOVDLJX6ZVYP7f
         FTjG+9lRL8dV9TlvVfun4a85NgJfLltlcwrDeLfzHdXX2dXAeBdn41JiSMaUeBrM6wjZ
         07BszG27jYV353S9g0Mz05VrJ/6upsUrOSpGFD9WSx9getOmeKvEf/pzFXVMxLMGR8UB
         ZgZc5/Z14l5cUdmbtC5fu+6AfDzF7cmGOAAYyM9GpJbx8+qlfuDJUK8OxExCE1LKVphV
         k1tyv3bWEnygWQWgFcBnvak3PoKM6UbmaCa7UPhXhJXLcpPJqvn0Ki9pf/pniFVoRVZ4
         rfLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378522; x=1797983322;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AwLS5GHeUZ5dykTqVRpiDjROrao0cjU956GwXTOYJ34=;
        b=uXOV3OvC5V1RXOT54AK7N6hkdbFAN4U51+dxpj7CmjBqObxceEu+vOSWIKCOO6MSkv
         +bfcCMw2U/WWFD7JIvSVOQLbq2Yb8jALinUtaj0K1cyMiK+tEdwSDSPuL/TyxAOf1C6m
         Td3Dlhk1ML+sN9V2Nz4903+Mz7iKJaxC7uk7j/yowsy1sHqvBsSFgLVvlPaBs6+Ezh1C
         rwttym/gVtkNYFIQJfBG+ycOYDRTsYnD/i/Fz71WyREqBlvytpNDjldtm4/oMmIFGXPs
         +k9DZ5k9qWfmdv2bqESI2xFQmeq9DqFNbSpjS8h+/L+tIlbBznX/5OL8+AdVIhKoRdMP
         OKng==
X-Forwarded-Encrypted: i=1; AL+hErGgXMDs+toYeW3iVeyq+SwSRt+ZRUFCqA9UXOr/EM+cvAgIYj+Z3T80OOJ0QW3RpxcZHptKgW0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGCiCy1uzw/p9fdeBOpw5nNYJEZrs8fxoBKa2vEUz+o4hAxOMkJ
	q8qWZXsaVTvYSxlxCsrwhgg4UumyPQzH8/P1yte0DyjZ9lQTno4Bu4iGMFBKQvwrslbLXMMwFtz
	d0cbt4RE0iSL4rJErtatmTbA1WY9lLQE=
X-Gm-Gg: AZFdTZe0y5aqSqbSkxwvjp0438SQIozisUrPuEHvGxe6rpaCpz3raqUffHzvIZ9bL0d
	l95XHhA55ftvMCNDj2oboYMoGP8o9mi8DndIsA02zGshC8MqTkrIUu17VPpKUYxZuqWHxg3PwPi
	m6fA/i4xqllHS+rusYdFk7+bA7GqcWK4swhYRo+xulCyPffo7Ve2/uIwGaDDMr2P65uYlAhpANS
	OpmpTnkSJLNZJGX3SSff6iMm5A3iv4McJrWNknhDuoB7vMBRa0SpySK8ixW1WiJ8x9HTUxRgZBw
	UrDaLYSdy7XogH9EeTwn2CM1aBgxUfTWO1PMBRekQLC3/1iIYwProvbeDtLJTF6EuyILqndTWVi
	6xJ1u51BteqrT9Ua9xuF6SEremd7OywR3cJvlxdW7e3av1Gzov/DGioU4vWBC1K9ZzJI8+Wufig
	b14S0vDb8eyPl4zxG3BY4=
X-Received: by 2002:a05:600c:698e:b0:4bc:1cc8:9500 with SMTP id
 5b1f17b1804b1-4bd936aba30mr10312345e9.15.1797378521789; Tue, 15 Dec 2026
 15:48:41 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-b4-fuse-wt-eof-v2-0-9d4e15c43dae@exe.dev> <20261210-b4-fuse-wt-eof-v2-1-9d4e15c43dae@exe.dev>
In-Reply-To: <20261210-b4-fuse-wt-eof-v2-1-9d4e15c43dae@exe.dev>
From: Joanne Koong <joannelkoong@gmail.com>
Date: Tue, 15 Dec 2026 15:48:29 -0800
X-Gm-Features: Aa3M54pgnnjP5kmUa4PhIk5lDqahqVl4Vjbjo-NBXHwAZVZ-TpyJYfmviu4gbHg
Message-ID: <CAJnrk1bC9aVCUceP2FQ=K=GsbdJ50O3+AGqh1t7pnqKr9dCDpA@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] fuse: update i_size before unlocking the EOF folio
 in write-through writes
To: david@exe.dev
Cc: Miklos Szeredi <miklos@szeredi.hu>, "Darrick J. Wong" <djwong@kernel.org>, 
	Christian Brauner <brauner@kernel.org>, Shuah Khan <shuah@kernel.org>, fuse-devel@lists.linux.dev, 
	linux-kselftest@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	regressions@lists.linux.dev, Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 10:21=E2=80=AFPM David Crawshaw via B4 Relay
<devnull+david.exe.dev@kernel.org> wrote:
>
> From: David Crawshaw <david@exe.dev>
>
> Since FUSE writeback was converted to iomap, a write-through write
> that extends the file within the folio holding the current EOF can
> lose its data if writeback of that folio starts while the FUSE_WRITE
> request is in flight.
>
> fuse_perform_write() copies the data into the page cache folio, unlocks
> it in fuse_fill_write_pages(), sends FUSE_WRITE, and only updates
> i_size after the reply has arrived.  If the folio is dirty, writeback
> can lock it in between, and iomap_writeback_handle_eof() zeroes the
> folio from the old i_size to its end.
>
> Depending on timing:
>
>  - the page cache is left with zeroes where the write's data should be,
>  - the FUSE_WRITE request itself carries zeroes, as its pages are the
>    page cache folios and are only copied when the server reads the
>    request, so the server stores zeroes,
>  - a later writeback of the zeroed folio overwrites the server data.
>
> In each case the write returns success.  Before iomap, FUSE writeback
> never modified the folio and cropped the request to i_size at send time,
> so this window was harmless.  iomap, on the other hand, expects i_size
> to cover the data in a folio before the folio is unlocked, as
> iomap_write_iter() does for the writeback cache path.
>
> Fix it the same way for write-through writes: keep a folio that
> straddles i_size locked over the request when the write extends the
> file within it and update i_size from fuse_send_write_pages() before
> the folios are unlocked.
>
> The locked folio must be the only folio of its request.  The earlier
> folios of a request are unlocked, and fuse_send_write_pages() waits
> for their writeback with the locked folio held; writeback locks the
> folios in order and does not send a batch until it has the next folio,
> so with a big_writes request spanning a dirty folio below i_size and
> the EOF folio, the two would wait for each other.  So a request stops
> before such a folio when it already holds some, and the folio starts
> the next one.
>
> Reproducer: a thread repeatedly stores into the EOF page through a
> shared mapping and calls sync_file_range(SYNC_FILE_RANGE_WRITE) on it,
> while another thread pwrite()s a few bytes past EOF within that page;
> with a server that delays FUSE_WRITE by 200us the data was lost in
> 493/500 runs (the selftest added in the next patch fails reliably), and i=
n
> 0/3000 runs with this patch.
>
> This patch written with an AI coding assistant (Shelley using Opus 5.5).
> I reviewed and tested it.
>
> Fixes: ef7e7cbb323f ("fuse: use iomap for writeback")
> Cc: stable@vger.kernel.org # v6.17+
> Signed-off-by: David Crawshaw <david@exe.dev>
> ---
>  fs/fuse/file.c | 37 ++++++++++++++++++++++++++++++++++++-
>  1 file changed, 36 insertions(+), 1 deletion(-)
>
> diff --git a/fs/fuse/file.c b/fs/fuse/file.c
> index 993a1d2b315..6bf9bbda623 100644
> --- a/fs/fuse/file.c
> +++ b/fs/fuse/file.c
> @@ -1287,6 +1287,15 @@ static ssize_t fuse_send_write_pages(struct fuse_i=
o_args *ia,
>         if (!err && ia->write.out.size > count)
>                 err =3D -EIO;
>
> +       /*
> +        * Extend i_size before unlocking the last folio, so that writeba=
ck
> +        * cannot see the newly written data beyond i_size and zero it.  =
See
> +        * fuse_fill_write_pages().
> +        */
> +       if (!err)
> +               fuse_write_update_attr(inode, pos + ia->write.out.size,
> +                                      ia->write.out.size);
> +
>         for (i =3D 0; i < ap->num_folios; i++) {
>                 struct folio *folio =3D ap->folios[i];
>
> @@ -1305,6 +1314,7 @@ static ssize_t fuse_fill_write_pages(struct fuse_io=
_args *ia,
>  {
>         struct fuse_args_pages *ap =3D &ia->ap;
>         struct fuse_conn *fc =3D get_fuse_conn(mapping->host);
> +       loff_t isize =3D i_size_read(mapping->host);
>         size_t count =3D 0;
>         unsigned int num;
>         int err =3D 0;
> @@ -1334,6 +1344,22 @@ static ssize_t fuse_fill_write_pages(struct fuse_i=
o_args *ia,
>                 folio_offset =3D offset_in_folio(folio, pos);
>                 bytes =3D min(folio_size(folio) - folio_offset, num);
>
> +               /*
> +                * A folio that straddles i_size and that this write exte=
nds
> +                * the file within is kept locked over the request (see
> +                * below).  It must then be the only folio of the request=
:
> +                * the earlier folios of a request are unlocked, and
> +                * fuse_send_write_pages() waits for their writeback with=
 the
> +                * locked folio held, while writeback locks the folios in
> +                * order and does not send a batch until it has the next =
one.
> +                */
> +               if (ap->num_folios && folio_pos(folio) < isize &&
> +                   pos + bytes > isize) {
> +                       folio_unlock(folio);
> +                       folio_put(folio);
> +                       break;
> +               }
> +
>                 tmp =3D copy_folio_from_iter_atomic(folio, folio_offset, =
bytes, ii);
>                 flush_dcache_folio(folio);
>
> @@ -1366,7 +1392,16 @@ static ssize_t fuse_fill_write_pages(struct fuse_i=
o_args *ia,
>                 if (tmp =3D=3D folio_size(folio))
>                         iomap_folio_mark_uptodate(folio);
>
> -               if (folio_test_uptodate(folio)) {
> +               /*
> +                * Keep the folio locked until the reply if it is not upt=
odate,
> +                * or if it straddles i_size and this write extends the f=
ile
> +                * within it: writeback zeroes a folio beyond i_size
> +                * (iomap_writeback_handle_eof()), which would wipe the d=
ata
> +                * just copied, both in the page cache and in the request=
,
> +                * while i_size has not yet been updated.
> +                */
> +               if (folio_test_uptodate(folio) &&
> +                   !(folio_pos(folio) < isize && pos > isize)) {
>                         folio_unlock(folio);
>                 } else {
>                         ia->write.folio_locked =3D true;
>

I think ideally we want to limit how long a folio stays locked,
especially across server round trips and especially with large folios.
The EOF folio having to be alone in its request also adds an extra
FUSE_WRITE server round-trip for writes that extend beyond it, which
if we could avoid having to do that, would be preferable.

imo the cleaner fix is to have iomap skip the zeroing for fuse. afaict
iomap zeroes the EOF folio beyond i_size because block filesystems
write whole blocks and anything past EOF in that block would otherwise
end up on disk but that doesn't apply to fuse, as FUSE_WRITE is byte
granular and writeback already guarantees nothing past EOF reaches the
server.

Or another option I see is to just update i_size in
fuse_fill_write_pages() before the folio is unlocked and roll it back
if the server fails or shortens the write.

WDYT?

Thanks,
Joanne
