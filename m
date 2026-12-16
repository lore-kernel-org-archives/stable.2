Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411433;
	b=ggLBaIKYQ6B00cIMbElJcRREMsTM5r+vd0i34ysE0q2owA3G/Va7wKI4eQ0Jewr9Lhh5
	 +BwuSoqsMcGfFJKgpQ8QYgYXbP3HKfvMv8bV4p0lTmKu+QReGo5vq1EwJG9kNzQ7K/OZt
	 OiY6K+3xjPoh/g0i0Y4WGDOGTT0KBPG98IOJQVSSoqr0l/8pUL0MJsWA7FccIzO1WDQt5
	 6V/xQVrLzW/DekEha7CH6Amyp8oT2KViT1yqRtUAX5YniCJJFmdmus3wvuRiSVkx7Pm8x
	 HIE3jHwyBJ2NNmswyt12A/+U7+g4mpwCpRG+Edp3v4ZbaCYNvWZurmH2pGEebOUFVtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411433;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
	b=E9BysEWkQjwkgvLXW6Ku6Hlbg+7Wpjgpr6VoQb06IB7gSn7Sx4Z8rjv9Y9QW+aCsafmE
	 symnPDQgqwBh1aHQbIJgvFNLtj23WvRA4PmKnKILeOGVcs6j1fGZkaTwIm16zyZgi3T/x
	 SlRBezIYlcMV7ILLnQrhXylpOqfsVaW8v66MobvTe3/+YXoTWHy/EQFn3o658w8Z4jgIa
	 FGKyxZqrloaIIqXS2Qg2dIwEqEB4vQ1oNM/q1XYObqvKj2Q0HY3mRAE/NbsHFmd4BYXwx
	 jsRYHbIOndc1X/7gESa7eiZd9jd8nsM13QSV3g8+hgpOzxLpTuAOvkdEApVqByRQx6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk1fMb0u;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D10606A321
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:57:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86D10606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wk1fMb0u
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c566eb60272so134980066b.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:57:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411432; cv=none;
        d=google.com; s=arc-20260327;
        b=Y1GwjVBEShaRebnI9mjquEo4JZRglyUI9r/n4o5VDBHgEI7KpRkFd4t5LkApd7whJx
         M6HlvFO50WpGkFxEgpOgyaiQe0z63QW7dxn2tjSaryu1k+swJshw54DV4UT5olMEf+dL
         UNeB54vEd2iaRMyNoDITUvkv2AgSqcgohuTkgSUTnyI9bDm6pcCc2ItzyPM02riEtLgg
         r0eYmXcNRfW1WpRwviULUfUBFEHJV7Z4Lyv8zahuaV/YQWyS4wMCx8OaLmK/svpyJ5bN
         3GnEpDlD9rKl4oVoSe/L4G3Il4KP4Hq8zrqnuti/bDlJplZ2dxmu+HrbcL3G2bAv1W8r
         yFZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        fh=iYJgyyay8kBKAgEVl+NNQlT9/vjeF2VqHsd55wm2aA8=;
        b=BViRoMKWOMekdTG6OsSkzyahEi1G0bQhMHWBpi1FaFimK+tQzK/gSqH4vuP0aXeEtR
         jdB14wkEfjFrSzD3TwtFuPncCtBo6M64CiZx//MGDmYrzDWk8ZXNLl4gy3uMK4HSC/T8
         bE1NSJjWKQcyL3KQmSwBH263w8CQ7c5nss/6TOdon8nLIHNc18HU5/zR6AW5p2I5FZOT
         v7Xos5qwqQlSl5EhQBonpTbEQpVrjf3k/OG4MM2QsnmF6pl9kcne8/wzzrjlAfkIrilo
         ThmJ0f3JLnL8f8OFgqQTtbjsUNkUzci2Kd4CE1E1hSoDdhnwmmt/riD5KT4j33gvO/QH
         YwWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411432; x=1798016232; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        b=Wk1fMb0uC5iJ4DYdwSHcKMr73GRRln8LoWmr2qaKdc3e5g+b8OHJDJgICNk7TA6Kth
         GaEOgK453iL06GSJ/SYyleXr39hj6fhPiMi4+14od6dj9Z4zVlzRNYgy88cKfOZBzYQd
         CStvCOtEZqtm/BENgYx73fghiPD9eplxNpCIVReXWRM7BKX+1o1gpuKgYTjQREhO0nM4
         Re1M/GPL1lytf+oIwXZAm+7EsSoKrlwKZbJMBhzLo1G8ze5OGjH5k2pRpyDyA5JxF6c8
         ovViC9qi+JIKlSpeVEEbdhRoGb8zHoeZ5UMlyZ1skM/mhE6HRQZIJzns3VPmo3OEI/qM
         bh0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411432; x=1798016232;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hoWg7yiqGM3CfTmz+Jo74Q6VdII3MIoAetZxNo5gf0=;
        b=KwZbRB400w9ol9+/kM0TyaOxmiCTg7pS8zYTYK8BV6TC/oPaaqA1X4w9cNoNTs8pez
         XsJUZeXCnSIYoXLa+dWY2PIPbIPvpmzEQ46v9IsH/y8SxM8HLxaZhAnI3bDBlwtN+32R
         Yk1yz/BXIBKbzllfS0RoeSzGMb+eL19b5JnTB65Xh2VCfmtpNbYdJ/y/Avy+5ldmGyVL
         Gu/QLaJ/Dmx/DF26e46rx44HKh0cqpU20ESajgcnUDxQvQFMXx7fczJnzhRz3YuiAGso
         XjsWKnzC7817lliMZ7RyqL5PYS4l5NPcFPCqHVwNEUyu+wGabm4HVvmPCIpX6LECuKpv
         RE2g==
X-Forwarded-Encrypted: i=1; AL+hErHCMF/HdG+OD5Q+WA8tTlvrxle/EyCZzl1VdLM/hEFiwGEvLminrdl7Cm3ffnsbjR1bJbHzoXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgXd0bfYw36OC9P1CmeRyjNqOsiM5XwcmaQVcGr+rCH7hktzfC
	7chif83E9LT268C0gfFrqx4C8z9qWefdPGBYw6sAPvRu+95vk6fOBKtUHCip/aJrJOGhIbECizF
	QSCEhUQ8RggZf1dHZc64BcripnHtzLNo=
X-Gm-Gg: AZFdTZeLIsekglyRl9/X7kwvpoE2gDIgPfJPgDu4pcg6ISu2XyENHTQC26BVNwsnOmt
	PCGg25FXQYUEHCh1rDKNstIhp3J8tDKdMB4DdNjqt4ZvOIgUKokqBx8cDfKDZYSWVXz4jc7bJAD
	9FQ+PW8AJJSmeeTHLfiNcj9UIcI/gPlUWbMvlgA0pHMAZ1W4yWSYTWR48PkXxXelPix6mB92yMx
	AUGiThoJmMuJQgDfj59RR/Z3Bdj3wy/bvL2y0UtANUMj5SYHq/aGe05udUoJDVAJDGePGHYO9QG
	yNfiuKbn08eDOD3UMnGVwbHEmEeTCqxMmUZa1O0RBNJKlFWmua8nYNZPNOBZZyxmAgUBpo6rgfA
	2wzLYzur/szliLyLnFUl29xCUP6CdaaSC4Ee21jFmAguUPSB7izndaM88ID0=
X-Received: by 2002:a17:906:7952:b0:c55:71c3:b7a5 with SMTP id
 a640c23a62f3a-c567517cb8fmr115250266b.32.1797411431533; Wed, 16 Dec 2026
 00:57:11 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
In-Reply-To: <20261215-nvme-hbs-passthru-v1-1-31c798fbf08e@micron.com>
From: K <coshi036@gmail.com>
Date: Wed, 16 Dec 2026 03:57:00 -0500
X-Gm-Features: Aa3M54pYtUGcWJY102HTrv08YSMLHfrMlkHneL9Bni5MsdgaPmjEWJW7hUgeZzc
Message-ID: <CACd_6n3UYYbXSuYk6u_xU5StK7JcbY5LWgTYTFrYjkxVeZJ2CA@mail.gmail.com>
Subject: Re: [PATCH] nvme: allow Host Behavior Support Set Features
 passthrough again
To: bbusacker@micron.com
Cc: Keith Busch <kbusch@kernel.org>, Jens Axboe <axboe@kernel.dk>, Christoph Hellwig <hch@lst.de>, 
	Sagi Grimberg <sagi@grimberg.me>, Weidong Zhu <weizhu@fiu.edu>, Sungwoo Kim <iam@sung-woo.kim>, 
	Dave Tian <daveti@purdue.edu>, linux-nvme@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 04:19:34PM -0700, Brandon Busacker wrote:
> The Set HBS column is from a direct "nvme set-feature". nvme-cli 2.13
> "telemetry-log -d 4" exits 0 on all four kernels, because it ignores a
> failed ETDAS set.

Thanks for your work, I checked nvme-cli v2.13 and could not find any
ETDAS code in
telemetry-log (get_telemetry_log() in nvme.c), so I was wondering
where "it ignores a failed ETDAS set" comes from?

Thanks,
Chao

On Tue, Dec 15, 2026 at 6:19=E2=80=AFPM Brandon Busacker via B4 Relay
<devnull+bbusacker.micron.com@kernel.org> wrote:
>
> From: Brandon Busacker <bbusacker@micron.com>
>
> Commit 1161be71d1ec ("nvme: reject passthrough of driver-managed Set
> Features") rejects admin passthrough of Set Features for Host Behavior
> Support (FID 16h) unconditionally, before the CAP_SYS_ADMIN check, so
> even root now gets -EACCES.
>
> That breaks existing userspace. The Extended Telemetry Data Area 4
> Supported (ETDAS) field lives in the Host Behavior Support data
> structure, and a host must set it before a controller will report
> Telemetry Data Area 4. libnvme's libnvme_set_etdas() and
> libnvme_clear_etdas() do a Get Features, flip only the ETDAS byte and
> issue Set Features, and nvme-cli uses them to bracket Data Area 4
> retrieval in "nvme telemetry-log --data-area=3D4" and in the ocp,
> samsung and sandisk plugins. Since that commit the Set Features
> fails with -EACCES even as root: nvme-cli 3.x then aborts Data Area 4
> retrieval with "Failed to set ETDAS bit", and nvme-cli 2.x ignores the
> error and reads the log without ETDAS set.
>
> The driver does not track ETDAS, and nothing in the driver depends on
> it. The fields the driver does set in this feature, ACRE and LBAFEE,
> are written again by nvme_configure_host_options() on every controller
> init and reset, and libnvme preserves them via read-modify-write. A
> privileged user who clears them deliberately is in no different a
> position than with the other state-changing admin commands that
> CAP_SYS_ADMIN already permits.
>
> Drop NVME_FEAT_HOST_BEHAVIOR from the reject list so that it goes back
> to the CAP_SYS_ADMIN check, and note why in the comment. The other
> features that commit rejects (KATO on non-fabrics, Host Memory
> Buffer, Number of Queues, APST) are unchanged.
>
> Tested in QEMU 8.2.2 (emulated nvme controller, which implements Host
> Behavior Support and sets CTRATT.ELBAS) by running, as root, the same
> Get/modify/Set sequence libnvme uses:
>
>                                   base           patched
>   Set HBS etdas=3D1                 -EACCES        ok, Get: etdas=3D1 lba=
fee=3D1
>   Set HBS etdas=3D0                 -EACCES        ok, Get: etdas=3D0 lba=
fee=3D1
>   Set APST (still rejected)       -EACCES        -EACCES
>   etdas=3D1, then NVME_IOCTL_RESET  n/a            Get: etdas=3D0 lbafee=
=3D1
>
> Also tested on hardware: a Micron 7500 PRO (MTFDKCC3T8TGP, LPA bit 6
> set) passed through to an Amazon Linux 2023 guest. As root, with
> "nvme set-feature -f 0x16" and "nvme telemetry-log -d 4" (nvme-cli
> 2.13):
>
>   AL2023 kernel 6.1.190 (no backport)     Set HBS ok, DA4 pulled
>   AL2023 kernel6.12 6.12.114              Set HBS -EACCES
>   amazon-6.12.y 6.12.116 built as-is      Set HBS -EACCES
>   same tree + this patch                  Set HBS ok, Get: etdas=3D1,
>                                           restore ok, DA4 pulled
>
> The Set HBS column is from a direct "nvme set-feature". nvme-cli 2.13
> "telemetry-log -d 4" exits 0 on all four kernels, because it ignores a
> failed ETDAS set.
>
> This patch, its changelog and the tests were drafted with an AI
> coding assistant (Claude Opus 5.5) and reviewed by the submitter.
>
> Fixes: 1161be71d1ec ("nvme: reject passthrough of driver-managed Set Feat=
ures")
> Cc: stable@vger.kernel.org
> Cc: Chao Shi <coshi036@gmail.com>
> Signed-off-by: Brandon Busacker <bbusacker@micron.com>
> ---
> Found while helping a customer pull Telemetry Data Area 4 on an Amazon
> Linux 2023 kernel6.12 host: nvme-cli 3.x fails with "Failed to set
> ETDAS bit" on kernels carrying 1161be71d1ec (stable 6.6.157+,
> 6.12.110+, 6.18.52+, 7.2.6+, mainline 7.3+). Test details are in the
> changelog. The hunk applies unchanged to linux-next 20261215 and to
> amazon-6.12.y.
> ---
>  drivers/nvme/host/ioctl.c | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/nvme/host/ioctl.c b/drivers/nvme/host/ioctl.c
> index a87c9ca9d..022e7947e 100644
> --- a/drivers/nvme/host/ioctl.c
> +++ b/drivers/nvme/host/ioctl.c
> @@ -41,13 +41,17 @@ static bool nvme_admin_cmd_allowed(struct nvme_ctrl *=
ctrl,
>                  * userspace leaves it unable to react correctly. Keep Al=
ive is
>                  * only armed for fabrics - on other transports it has no
>                  * reserved tag and harms idle power states.
> +                *
> +                * Host Behavior Support is intentionally not rejected: u=
serspace
> +                * toggles its ETDAS field around Telemetry Data Area 4 r=
etrieval,
> +                * which the driver does not manage. The fields the drive=
r does
> +                * set (ACRE, LBAFEE) are written again on every controll=
er init.
>                  */
>                 switch (le32_to_cpu(c->features.fid) & 0xff) {
>                 case NVME_FEAT_KATO:
>                         if (ctrl->ops->flags & NVME_F_FABRICS)
>                                 break;
>                         fallthrough;
> -               case NVME_FEAT_HOST_BEHAVIOR:
>                 case NVME_FEAT_HOST_MEM_BUF:
>                 case NVME_FEAT_NUM_QUEUES:
>                 case NVME_FEAT_AUTO_PST:
>
> ---
> base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
> change-id: 20261215-nvme-hbs-passthru-5591415218de
>
> Best regards,
> --
> Brandon Busacker <bbusacker@micron.com>
>
>
