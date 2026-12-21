Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797848040;
	b=oFGhmmggN3O0opXp6ApdWsH7p82ioUjNKWJ7XxfvhHLddlhZqhn16JyQw8SRzEB7op7i
	 5Ienkvui7wc2YFAmysA/FtBjqKJG713Cadm4Cw01YfcnMDv9tlc8ns5lbGMhD9okDxV1A
	 IXGAPpa+30/NuFUTExfceLGQi44qSwNR/ISydNYmHio/2uJcXWMYU6LhnnpNJEIdC0uIy
	 lH9pDpqMQA/rhEU/4MbbKG5bxvjl2+dj6is7abVx7YMbFhgwlPK7NTre4ERGUKG58Kbra
	 CAhtmFwXMqI8pShLG8LtWXHeBR6PME6N8San9Nrcbv8zUU8ARvI4gtspwkx5jBldFkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
	b=TWCUhXaLJphi9ekaiMLqpXjYNmQFfMXVIzUdxAoljNVMx4pm6dpW2MH4KBerHALVWI00
	 YYsNsX59XDN5lxvR+LTh5++rNkx4cCPGLhZkaYwsgDO83w+HLalSF4Z+c0vClkaQZKDPi
	 Odcxo1Wo7upnD5ucSfiOWKle7HGUHnbuC805o5Vihuhc5vWtcYW9anEGXHaKVKle5+mtM
	 hfSFhPSw8ImL3tCrhEGqqlhFGJys0iU739qdd/Z0Yj98E2Vu7Lximuffpi+Jt7xO1mrQf
	 +BAHDCNVUhKePFEQ5MAct0ym/LN3d37rQK/mqfVNmFqhReNgJB4mJCohztNXFPAGAxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fCy1/suw";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.41
Received: from mail-lf1-f41.google.com (mail-lf1-f41.google.com [209.85.167.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CEBD606A337
	for <stable@vger.kernel.org>; Mon, 21 Dec 2026 10:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CEBD606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fCy1/suw
Received: by mail-lf1-f41.google.com with SMTP id 2adb3069b0e04-5c3a0d969c4so2896293e87.0
        for <stable@vger.kernel.org>; Mon, 21 Dec 2026 02:13:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797848038; cv=none;
        d=google.com; s=arc-20260327;
        b=DTCWEgVnUe839bW1DrsyizcP2AsVw/lvZkggwfeTmzoZde90l5nExegsfee7kzl0rN
         d1n85cZdyeMWl5XqIocR9tCZNPkl6L16wKuP20J1clxpiUAWIYD8W/r0gZ6sIVSIErDE
         X6JJGDd/nxuzwexGlXq2RdBh6aqzaoyejhiOQza/HdPH9yfTMA8n6r7NCf+IUqLlgAh7
         cVlCC97COaf1F4bxVNKuRlu6obesk5cgg5eA18Friwk7EqUXt6VQrcmI9cGXK2nzYBOo
         Houtq0UBtv/QMZgupYhojAYgkAhZYjB1GJpE5TG0IcztDn66+7nUKAMUvmHRWjW2zoyl
         SFEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        fh=pbv+UsvCJuuWIDFEzAW9FQq92zeJOofgmGZgdjgvuIU=;
        b=cA67ItNQhF0Xivf8rwcHJGwI0fOAPn3iqa+qZWZoAJJVLBGlc3dqCautOAyMETJIVC
         Daw1QatwY3OV2TmZqdzttTSI8ZVuHL7qyI0HuJpcemvqEyCwNvjoSOYm+limjT83FHZ5
         sF/7MEL/fcvTMcZJq/3HDkVmupKf6zQb3SgdeP0vMdmpWqcnsAx7N2Ratk6cOvruIAyh
         784euZUs8apyGUicf3GR0VETLaWScgtCTN8ropBc78xvq+VMbB9NeMODXVHEvevScfz3
         gBGjDL378On7sbFn2YVoHee5RLE9Jt/vi9NnH5qWDozW5x7kauOMkMazxnYkMZ7ADu6B
         cRmw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848038; x=1798452838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=fCy1/suwQiUWJhZ7fEWuBfdDB0/emgTrY/TZR5bx0ciM+nHmRQQT0DfStjkME8Pdo6
         BRfr30oYF9Wqwb4OaGDZ2xwBSNxvF714TykCdmMk2qZUc+kzZ6ChD3s+kPkstVUEFwZY
         DLZnrvUguB5mEvpuYGfMwCinsNTWAC6DULSXKoVGdBeyeEz9qPaHTC6TVRm4rhCAscgM
         L5CaKclhJRGjEviJdn63lcStFcUI0zPrtYXmTqtfkQKC2FgkxD9bN4P4yMMqiwcnYj6X
         rMB/gBXSU/2yo+jHdZTbNC+7cI5i9ww94I2FqFyp0P58YyeQ75voZf5vCgvjJF7iy3H5
         CnWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848038; x=1798452838;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQ98fyWmEer91K6MBnEhAs3ZmwvCz9SBDnHCN11mpo=;
        b=Kc8KItPWWYzMNLxsrSazsRLbUaPdUkgTvSrxiCwR6TBgFKEGSKjduj6I+bMS1bV/Zg
         /8N4ssMMVuEU1iipFMuf4T2SG0H8RL1PXXJpHQW3Q6aZDGTs/IRvXlTVqKv3I8CpCxcZ
         hj7U65cLdtH2T4T9qmtrUqOuJB2Kf9mGemOHPb78OJiJt6r1Z0bcKagENwSMyLu88zkZ
         +1u/LiaYSPTV+ZWnYP1Tw7prv8gAfxLhkZyumGPGPpnHZQx3KpWCLhyOLVxZTgWvz7fK
         RMhokCyD0JRfRw5y1bFEqbrjQbRSGr2g2md+UzHnG8oPsCn2SCVgy7pSEtUTZngkN5Wb
         VxRw==
X-Forwarded-Encrypted: i=1; AL+hErH/C6UqubbjBu6p16N5527SgQ8adxPYIiNSk9TuYxEUwxjbvtlZBuS97oj7bnMwnC+7VnODmjc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7zELGHvbfQjER5WE1hQHV+se5UWlCzjGY5HHFed9bNyOi9+Nr
	qixkOChNf83QsrQwvCAgnUa7w+NN59YeG/qW2Y7/U2MEIuBCskApY5KDnKhoJbXemkiZ8uQlzA4
	TRLvWA+/eFFftpxNnrc/XZ8XSYb5IZX0=
X-Gm-Gg: AZFdTZcIzPkAyx2LOTUMCR2zod8XrASV+NX3KxzGlpnubUmOvKpuB1Qaar6FPHp7i8I
	9IBUvzZ/DCToFQdaFjhyQsUXMuCwDiouq/KcpPaDbPQQ0yikE70rQZXtVaCjMhz9fgidEoibd4p
	HDOHmYlsiUaPfNr4H1X3TN+9T6jM2tV0zE1wbcoZrwAkvhqOnZgU6/+EMQo6/nE3zIKdAxIRS2C
	oLtFCHqr2hHavVGG9g0V+a6Py8Eh4eHR6zbp+1CkCQC3tqOYIiHG7bbEl4YzMqPAJ3+8R8cjmu7
	+lxsWnoj6HfdK3xD/4yKy8fZqRD67V72oAUKgYJLuWHOpsvVSM7mnKUlUWu+NIDg2/F2PbXjazb
	lah8XyaO9Rrml+ffP7RTkpVi3ASZQnj+SwyrMZ+IYOb9kjcvtUypwRcWWX/w7nW/jckFhKqeDC+
	t6bWbwVuy3RYg=
X-Received: by 2002:a05:6512:10d6:b0:5c3:a38e:cb0d with SMTP id
 2adb3069b0e04-5c580a69143mr1355580e87.58.1797848037504; Mon, 21 Dec 2026
 02:13:57 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220064108.9457-1-wujianyue000@gmail.com> <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
In-Reply-To: <CAGsJ_4xUEJp2Cz0iprEHgh3eZrGwPWKOu6jfqyCDc2+XBiyagA@mail.gmail.com>
From: Jianyue Wu <wujianyue000@gmail.com>
Date: Mon, 21 Dec 2026 18:13:43 +0800
X-Gm-Features: Aa3M54o0MeIakhULIyWP-XjzbPMGcrAwqv3ZgMe_NNp__cwLWLxPqOVi8qo1AMY
Message-ID: <CAJxJ_jjNJGObJnVLMwy5rzvXrMdT11YW8cUZYKb9T9gM66OpWA@mail.gmail.com>
Subject: Re: [PATCH] mm/swap: skip swap areas without a block device for hibernation
To: Barry Song <baohua@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Chris Li <chrisl@kernel.org>, 
	Kairui Song <kasong@tencent.com>, Kemeng Shi <shikemeng@huaweicloud.com>, 
	Nhat Pham <nphamcs@gmail.com>, Baoquan He <baoquan.he@linux.dev>, 
	Youngjun Park <youngjun.park@lge.com>, "Rafael J. Wysocki" <rafael@kernel.org>, 
	Pavel Machek <pavel@kernel.org>, linux-mm@kvack.org, linux-pm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:49=E2=80=AFAM Barry Song <baohua@kernel.org> wrot=
e:
>
> On Sun, Dec 20, 2026 at 2:41=E2=80=AFPM Jianyue Wu <wujianyue000@gmail.co=
m> wrote:
> >
> > Attempting to hibernate a system with an active swapfile on a network
> > filesystem (such as NFS or SMB) crashes the kernel with a NULL pointer
> > dereference.
> >
> > Network-backed swapfiles have no underlying block device, so
> > claim_swapfile() leaves sis->bdev as NULL. Both find_first_swap() and
> > __find_hibernation_swap_type() dereference sis->bdev->bd_dev for every
> > SWP_WRITEOK swap area. With an active NFSv4 swapfile on an unpatched
> > kernel, automatic hibernation crashes in find_first_swap() and
> > SNAPSHOT_SET_SWAP_AREA crashes in __find_hibernation_swap_type() when
> > the NFS swapfile precedes a valid block swap device:
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:find_first_swap+0x64/0x80
> >
> >   BUG: kernel NULL pointer dereference, address: 0000000000000034
> >   RIP: 0010:__find_hibernation_swap_type.part.0+0x2e/0x70
> >
> > Skip active swap areas with sis->bdev =3D=3D NULL in both lookup helper=
s.
> > Regular swapfiles on block-backed filesystems remain eligible because
> > their sis->bdev is non-NULL.
> >
> > Verified with an in-kernel loopback NFSv4 swapfile:
> > - NFS swapfile only: automatic test_resume returns -ENODEV without oops=
.
> > - NFS swapfile before /dev/vda: SNAPSHOT_SET_SWAP_AREA succeeds on
> >   /dev/vda, and automatic test_resume skips the NFS swapfile and comple=
tes
> >   snapshot write and restore on /dev/vda.
> >
> > Fixes: 21bd900572f3 ("mm: split swap_type_of")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Jianyue Wu <wujianyue000@gmail.com>
> > ---
>
> Reviewed-by: Barry Song <baohua@kernel.org>
>
> I'm also curious what would happen if the hibernation device were
> zram, which is a block device but not persistent storage.

Hello Barry,

Thanks for the comments.

claim_swapfile() sets a non-NULL sis->bdev for zram, so it does not
trigger this NULL pointer dereference.

However, hibernation does not check whether a block device is persistent.
If hibernation selects zram as the target device, it writes the image
into RAM. Even with a zram backing device, zram_write_page() stores new
writes in RAM and the slot table is lost on power off. The write can fail
under memory pressure, or finish and lose the image after power off. This
is existing behavior before this patch.

The block layer has no flag for non-persistent devices. We cannot reuse
BLK_FEAT_SYNCHRONOUS because persistent pmem and btt devices also set it.
Can we add a new BLK_FEAT_NON_PERSISTENT flag in a separate follow-up?
zram, brd, and null_blk can set it so hibernation does not pick them as
the image target. Hibernation can then use another persistent swap device
if one exists, or fail cleanly instead of losing the image.

Thanks,
Jianyue
