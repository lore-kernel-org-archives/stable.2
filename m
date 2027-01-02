Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798890919;
	b=IFhJ8+qXLfZFuxTqtWgRn49TnTr3lRcEUXYtmHVnEB08YlkpnGyu1uhjCafeIbmg4KE/
	 MqCpfXBk/1BZ92cfw1Ur2vAcHP7sSANgqerybmbF6soeBZOLbwTnxIH/kMhLi/VjUu4RP
	 orJ/JrZG8d2pI/LEkPdgrR3QRHdTmCzI/U/9XoXMcEsPyM+qJNqghO9IjFdW0KdPK0sl/
	 aBKrZ4TKJHbijGtoL21/tORKr7EbWIWd1qVS2TRcnzHNH8oTibwvno4pA115BrO5+l11H
	 /PBTfPpb8wQ3QM7jOFSlFplU0wnNoEEhfNLc7Mz4eX2P+5rvGXm4Ip3scd4puaL55TQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798890919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
	b=cXCsIqlmyNydjjvPctT5NZX+5akXosOKDqA9bew3n7PYe/aJLS7CK6QLn347xyTZho0K
	 LhawaD5D+NqCpcXlyrRUhfF6sano5fgBss+7KiKA2I0pzGZk2O00+kQMxhkO1xh83KtD/
	 GG2UrVQvv6p8CHEGKgNEP8AiGD36u+kyM4ErTLCbAPqp8aIR6CAMrl8c2zSoNAlUZvItd
	 68evbpSkJTQuj888v5TizdqdKldRFsEheZry+B/NjcP4R+UhX82u501lfG3Mk+7lZaqxj
	 y0OzPDJsCWKfK7wmGbRANgF6QPdEM/woEmX/4r8ZPk/T0Z3NAxpdm0odOnqu0OVzwkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iapzZwAt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53FAD606A683
	for <stable@vger.kernel.org>; Sat,  2 Jan 2027 11:55:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53FAD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iapzZwAt
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bf379eea15so32703125e9.2
        for <stable@vger.kernel.org>; Sat, 02 Jan 2027 03:55:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798890918; cv=none;
        d=google.com; s=arc-20260327;
        b=W3E+bq2KHOXEdTaxT0hS87TBymH3v99bAMbA2Kj8SBh735Kl9goVllkqGLHRHjQfVZ
         GCZZf6NEVLl9p3732HkUhGvLyu0gC5MPCLAdaEsPHXNVxnYQ7gq1xIZG7EqzKP+i5zwq
         ktzZpnNKrAj51caAs0ZG8o9gKI404j5rOEu8HIpx90tNl90Pebt9cJjmjohvlTzPpN9e
         KXo6SCMkfpf6R4LhVSP13oPB6w2R/FsYLWVImV9zmfs4BdGNCpSJu1aW1e+3IfCm3DCC
         Hi1YZtu9ZXBOpekOOcmAYP83iJw/Fs74RRVP9LvplRCWjpFxQqFJGeWF+3p4SyCcQ4/Q
         k8zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        fh=6tTJ1518uoQDdgta1NmD5r9N2vR19a5YWmDXvEbb2Ps=;
        b=h3aihBmotizabZSVHSPjdUvJlzzDYFaaYUhYTB4LosQ5CmHhpDBjB/eBICJywHtFBc
         I2EUo/XhBcli3RbhxvZTDXpUoIfXlGwSTeOAG3mkvCv98A8U7Rih303bmGGf5XSg+sVM
         iCWOolOWdeQYLb6q3dZuf6CCKU8j9qRKSE3gx5ac3afDnmQhsWm1dBGsnD/4Pe5iriyT
         wkFMJizmGuYQLFbw2qkgGAWY/y+D5Qy65dw7LsxX0w5znrhjGynOR4XQ2HmMWI+v2eZg
         gAMjGwZME2AMvTW50a9smqE3bMuGqWRZk+PKsClsnzhS7pJz1ApwjmYxsBnQRZTWkfdt
         IbSw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798890918; x=1799495718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        b=iapzZwAtpfIy1bA0oD2Ox36AWk/4TdW1325iyFmVUIklQbtk/wK+rYIzwYWjF6WPlt
         YCfIdVG0xAT13d2eLdWA61rDAR42pKNlNFtozOuSwdsyjjoak+JlX1l4V8gvgN0+OeVg
         ARamPeZ3XBvEapWmBFpODs6PgWnqUij5EJYaEujhekpm9f8BYATHliHlgV5/2Vn8a7Yo
         GClupPfIiyikhZitGy4P+QLo3cWv71XuT4MRpRoKtUQKTCHoYUgIDICsDE6QajPmesnH
         eFbfj3tpic6Zj6ZIsNl5T1sIZZJ2sc6HTLKaZv55bKDhNz0sj6zF8srYHuHJcq04zNse
         1jjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798890918; x=1799495718;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2DlGbpacISb2Rxwbqbe0T7Qc+DlljmpjmBIWFV4y+aA=;
        b=UQ6szBFokZP7lY7/o8UQ8Q0O29ATJ+TgmPmMKDeLAx6bJtNZNJZmhgZNPDFfuVvHpZ
         /BNJTloH5q46S1SdBEdvQ8XKu7Wh3VZvP1qqjrybYVgTmiSlw43XAdPZyuwY9I5RbdWs
         /u5cmQeORnLS+S8MjFfysL34Y0OUPQynGe7nd3IWLyWaC/yflotswlAPeK0FRZCB8bBP
         AsdCQCLNCb3Xo0jV3sIf0aue+jMe+09OdUgPjoV1d7GIi1EWUF3vBmTp5qSNYb9KJzMr
         4lrE8yUym3sDHcpWCKXaLvs92ubX5rlH+j7a12AVJuRQutDu2SjdTCm07qePrXv07f0Z
         GKrA==
X-Forwarded-Encrypted: i=1; AL+hErFQ1dnZyKjnMIIDdBLpWX8DBo2aQ3Gq0QhlzesxiU4vUZPAhlHoPjHrxzZWeaom/Yt4Epx0qKg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzUWFXUFTKPZaOEU0Mc0bBYdi1vz5dD6h+3O2jK76xDsYmvjmV
	uBIBEHaigJRU4x8KlV5DxwBEM7xTMd6emi7hy+ug5miICtdypxT47W1F0aZDgPkOwtZpxxJg1pP
	35GlUej2VeX3ZkkHM8NbWk4gg3TPPzDc=
X-Gm-Gg: AZFdTZcFEYHthpLTbl2c6wAV6XENkCLfdV62v33tItoyagsKi20DH0dC3xdViPid54/
	090TwTEL0Vd+DsB8eJwieK2SPH+EBOgKWfvIbsQiy6xKGzTYldTZw2Qx9a3fzt9pGltvYSAPweH
	X82lv+lbeZleF27e/x93KUPQDZ9e7boHjUp8oJAHItzfkKlQR+HsSfN00gE2MF43n7/1wasG5lN
	1pALUliwPk+7tsdxcxLmK5hr0UZSrhyrA0AMCao4EyZmcZm+wtr+KrEknm6kpOzhI9YctgECIGq
	h3wZY3sXWnBdB4JNjR8NPQfjOPBDNChr8fsNIWFtJ15XeW3F/+gI1my/7JUf8m2w57IIsCYacDN
	vsnJ1SL5FGwgtvtQaksvuaCBx3um0r991xLbcJUpgkwxzX1Ku9ToOFrGTNYo=
X-Received: by 2002:a05:600c:4e86:b0:4bb:741d:ea0 with SMTP id
 5b1f17b1804b1-4bdcf8aa528mr590940715e9.17.1798890917535; Sat, 02 Jan 2027
 03:55:17 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <tencent_56AD485144CCCD09A6C766AF0FC46F590005@qq.com> <8431633F-3B9D-464A-ACB7-96C567CA4264@ndaal.eu>
In-Reply-To: <8431633F-3B9D-464A-ACB7-96C567CA4264@ndaal.eu>
From: Ryusuke Konishi <konishi.ryusuke@gmail.com>
Date: Sat, 2 Jan 2027 20:55:00 +0900
X-Gm-Features: Aa3M54pc1s2u1ZD2tSdBDFs0cB1iVrEvI8f-ASVRxKh3zKUtk_LCZKrLj-gWNxs
Message-ID: <CAKFNMo=oeJvdrmvDjjLqvP168mPw+U_Wvss-0xGsFM3Ek9rUNw@mail.gmail.com>
Subject: Re: [PATCH v2] nilfs2: fix lost mmap write
To: Wang Jianjian <wangjianjian0@foxmail.com>
Cc: "Pierre Gronau ndaal.eu" <pierre.gronau@ndaal.eu>, slava@dubeyko.com, linux-nilfs@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 8:17=E2=80=AFPM Pierre Gronau ndaal.eu wrote:
>
> Hello Jianjian, hello Ryusuke,
>
> Thank you for the v2 and for the review.
>
> The first results for v2 are good. The reproducer from the GitHub issue
> was run with an AI assistant (Claude) in User Mode Linux on x86_64. The
> base is nilfs2 for-next, 124a4904ee3a. Runs with lost data:
>
>                                    without    with
>
>                                    patch      v2
>
> one msync() in the middle 6 of 6 0 of 6
> concurrent fsync() on other file 6 of 6 0 of 6
> same, syncfs() as the final flush 3 of 3 0 of 3
> 1 KiB blocks, one msync() 3 of 3 0 of 3
> 1 KiB blocks, concurrent fsync() 3 of 3 0 of 3
> no msync() in the middle 0 of 3 0 of 3
> sparse file, one msync() 0 of 3 0 of 3
>
> I have one question about the patch:
>
>    if (folio_test_mappedtodisk(folio)) {
>
>        bh =3D head;
>
>        do {
>
>            map_bh(bh, inode->i_sb, 0);
>
> This block also runs for folios that already had buffers, and then sets
> the block number of buffers that are already mapped to 0. Ryusuke asked
> to do this right after create_empty_buffers(). Should it be inside
> "if (!head)", so that only the new buffers are changed? I have not seen
> a failure from this.
>
> I will test the final version on the Debian 13 VM where we found the
> problem, and send my Tested-by after that.
>
> I also have an xfstests test for this bug. It fails without the patch
> and passes with v2. I will send it to fstests and Cc this list.
>
> Best regards,
> Pierre
>
>
> Am 02.01.2027 um 03:08 schrieb Wang Jianjian <wangjianjian0@foxmail.com>:
>
> =EF=BB=BFPierre Gronau reported a silent data lost even after msync(2). I=
t
> happened as below:
>
> 1. mpage_read_folio() try its best to use page read so no buffer heads
>   attached and set folio as mappedtodisk if no holes.
>
> 2. In the first page fault, for the particular lost page,
>   nilfs_page_mkwrite() takes mappedtodisk shortcut and mark folio dirty
>   and nilfs_dirty_folio() takes no buffer head path and add file to dirty
>   list.
>
> 3. msync(2) trigger log writer and nilfs_lookup_dirty_data_buffers()
>   creates buffer heads if folio doesn't have but not set buffer heads
>   mapped.
>
> 4. If write this folio again, nilfs_page_mkwrite() still takes
>   mappedtodisk path but at this time, nilfs_dirty_folio() takes the
>   buffer head path but they are not mapped so nr_dirty =3D 0 and file won=
't
>   be added to dirty list, then the write lost.
>
> To fix this, after nilfs_lookup_dirty_data_buffers() creates buffer
> heads, if folio is mappedtodisk, then call map_bh to set all buffers as
> mapped.
>
> Cc: stable@vger.kernel.org
> Fixes: 136e8770cd5d ("nilfs2: fix issue of nilfs_set_page_dirty() for pag=
e at EOF boundary")
> Reported-by: Pierre Gronau <pierre.gronau@ndaal.eu>
> Link: https://github.com/nilfs-dev/nilfs2/issues/180
> Signed-off-by: Wang Jianjian <wangjianjian0@foxmail.com>
> ---

Hi Wang Jianjian,

As Pierre Gronau pointed out, the new block that checks
folio_test_mappedtodisk() and calls map_bh() runs even when buffer
heads are already attached to the folio.  This block is only needed
for newly created buffer heads right after create_empty_buffers().

Could you move that block inside the if (!head) branch, enclosing
both create_empty_buffers() and the new block in braces?

Thanks,
Ryusuke Konishi

> fs/nilfs2/segment.c | 12 ++++++++++++
> 1 file changed, 12 insertions(+)
>
> diff --git a/fs/nilfs2/segment.c b/fs/nilfs2/segment.c
> index 34016804af14..b7e238ee3081 100644
> --- a/fs/nilfs2/segment.c
> +++ b/fs/nilfs2/segment.c
> @@ -751,6 +751,18 @@ static size_t nilfs_lookup_dirty_data_buffers(struct=
 inode *inode,
>            head =3D create_empty_buffers(folio,
>                    i_blocksize(inode), 0);
>
> +        /*
> +         * if folio is fully mapped, mark all buffers as mapped and
> +         * pass 0 as block number is fine since log writer will assign
> +         * real block number later.
> +         */
> +        if (folio_test_mappedtodisk(folio)) {
> +            bh =3D head;
> +            do {
> +                map_bh(bh, inode->i_sb, 0);
> +            } while (bh =3D bh->b_this_page, bh !=3D head);
> +        }
> +
>        bh =3D head;
>        do {
>            if (!buffer_dirty(bh) || buffer_async_write(bh))
> --
> 2.47.3
>
