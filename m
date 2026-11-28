Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795905599;
	b=WAeURFoIa3gfHfo9/lEo/HE1POvH4iDiYU8+5VkMicbEnrmj+cCkaVdsGfE2fWkJElc/
	 SEB8mo8xI0gcU9XUYiUILV3QdFGgaYwVf73Dvwv0egJClkvI6Buydu0VMCwYI263TW1CP
	 EkYoyZcuCPX7wrDZUIlPnWc7dJxu8oI7eF7CGcxk/bfu4aXvUs1M9fIO4uANTQmJgTlem
	 1LztuIp9f4jGFK0fYxZBKXoODqEPYKrB8U18zOHOmgCPutxfWQmokLfE4tRaw4+xGO7HE
	 I1QNReZc2lNHMot3aQ3Eva7Hi4ItDp0af3Nc9P36k3SUgAexlMoldWV8pTWuDMsWbMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795905599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
	b=5DQ69yqCtIBWa5nZCcFXVXq+Gdc2LJr15m2w4xtkmbqVhIa4KbHmGg8bAiirESapRTWy
	 Y34JdXQMxVN+GojbYRlXGllng1O2hL6SGFryplBbF1upaomI+b0LuxIQXpxdUhOxSe5Dy
	 wd9/g1aa7qeeDlDIz76wUBDFo88qXHd6kdzGPK3DlaKFhZ4OZk09CtKkJ2FpSGhYnP6S8
	 yS6f0warUylMxMg9/K4UIhgUD0W081fPdXb2BqnuOadWC1M/iszzamWt1T/K/+RQmTGDC
	 sMFQU2gwjOmBU0Yguq6jUQbxsrfMcGgeDKajyM0hzRfqbyUXpGWU/TROmqS0a3fRLwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPDfavsJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15975606A321
	for <stable@vger.kernel.org>; Sat, 28 Nov 2026 22:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15975606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPDfavsJ
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so10851074a12.1
        for <stable@vger.kernel.org>; Sat, 28 Nov 2026 14:39:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795905596; cv=none;
        d=google.com; s=arc-20260327;
        b=f8wlEAlkSrQyo7c+pDXPprWhQKjqMXYRFYFnpcZHznLzwdTXMw5X8ssrAAS0IzDN3E
         aGyOaZkaBUb8+LFZzWuz3hDIEKGbm6Y7n7lgtnwoT21KxilM8BtvTRZnZ6UttzO8etQH
         MCsRwGqAM1LNFKMKtzWwVsGFjVaL9uHQQ31fWUVctreRWYvjOf37awNohlVsPyGHBgLX
         2LmtoZwQgSHlGE+X1hHL6KsacYwRHcmSpISYwCQKh1FyehvQnQZKh30LOWhX/uYVj/D+
         GGEC8fhVuZdywXXVEv7rQFYrC3OejEffAtE0CQ9r2XHV0FrfYCdUyfbaTOlFQa1Y7y4Q
         EDgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        fh=SnzQGnEt4ZXl9GMWF4jbYABYTkmwSEDA7yOWrftaa8Y=;
        b=QD8NcWh6143JglX1DPfkwT9IlEisaoJnCgj9EadovuRqOcaxQIDk13aes679gre6gi
         /7n97HJjL1uiRZOOtNQckqaMCpT2vj8QtjBMDz2poTqTbiNtKV+cg8lFKfHFgNR+Wrh3
         HiPZpo4l/LlO/7ShyouZM/JU6pVeJhNNwRqWDPPbTVa/yQ3NzlaJ7UOWnXBMluZCmhh5
         lVkBbxsncioS9LXy7GsnsOo+Ry9eSnsKQyiKekKkK/Qf/eVaep7+fw2LKAcpGnk+WGaT
         iePJ+/JMjH0S939S2b97Ot+6nL7Gw06QkAv5DDhNUi4VjE73dImecBXfdXMAqLQ4lBi5
         aNJQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795905596; x=1796510396; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        b=UPDfavsJVXfRDkPSz6rikIbunruxEq7a5l+mypQAtPs63khL/buUAV1RC2yHTnnpOm
         tByaneLm4eD3n3diPmeX4TWz0/zfQZlfX3M65IuzNfLQ0hwVtU1vJYpf9ir5AeoFk/TD
         HzFRQOsYpWKMVqsqdRGV/xk8uhDaXdfmbP+Vm9yvo4jB2mYXb4mRwegau8yufjDVFTcC
         EWhzeLK8bULpC3xT1r04GOZ6yrnQ1GO6UUmIq74TqHfuPaV/OeDrqwatj8er35R6PZqU
         YUbrPVFyxDkP4EMwDP54LTfZ3JRK8p1gunkVwL4Pj9N2kMfZeWsIPPRhxFVY7JHMBlVY
         n8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795905596; x=1796510396;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=59Tqav9un/jTCe1snp/YHnq4pu4C/P/Sjkwqvl2opY4=;
        b=YkYS+6F9vTNYTsC1b27ilIF6Gu+xKWPWwX8dscS1o/QJRr4AX9dbBGeRn8L4gsfppZ
         ZXCf0ZK7oOU270mP7DSfelgoYRNqDh8ogfw9i3LYKKfemTZ1bx0xd3tPoSrRmbb3o/SZ
         zDpbvUAOQFUr+kmjsjCkGMjrMLZB1oUQDoNPca2i/5jXSUeXPkXcbI2AsMeBF9SpjsuY
         604WdXkFTF7aE/b5tLk/xS5Lh2mopEdlwlbVvdER4MUz2ViTi1tBnz3z/jua044BwGda
         b1ttsb5K/ipc9j+DuIw08ScdkMnZtTYrILE4WqkwIluT6pAyAPI7hZyNqnfTIEmMTPwG
         JjrA==
X-Gm-Message-State: APuU4Z+5/nGHWYTbrcN76TW6Oi3E1exEaKV/8dT50sZPctX2wcedUh56
	BgDeqqEquHnSPcFX6nhJxRfE/vvlymugE8FVs2CK/O0JxKwdIivvSM6Cf1I8+9qGctPJb/b+Vem
	FvzmOLP62EjAKWlJYF50yyRqH5AtrZx8=
X-Gm-Gg: AZFdTZcMerK95XZg+Lkki/xFWcOnSgCe+YdjfFe39pmbij4AJFCZRo9ic3tq1P6XO/s
	zY7o+dY31j6m004P2lu5CZwiyUs14+ORPaeb/DCc/ueJZQxYVOsaZ55v97PfdYOxv2EMrhF9eo2
	gUAD8w0CYRDSTJqnY5WJRol9gqR60Hm5xGsZqp2ZfMs+fY/WOtgaGCXk3Oft5Uhr/ahRYEQW4JL
	XDZiQEqxGx06oYhSuopETE2Nov8y/t/7ioYdEjZMizuNJm0BSQHA26QhVwEDmWps/Urbwi/PEZO
	Q16kgzsEbynyw7Oth5Tf7J/o1mox0XkhtJx8ry1d4k3G3GbkeeVru5VBnPxXBZKqAWeyVvnfkTE
	ZGdwGZBNDOS5z2zQekxlgTIwa5PyHDpIeIBOtQAWlWXp/M57xkANMa+tmN3UMOwpqs7dMUw==
X-Received: by 2002:a05:6402:42c2:b0:6ba:b1ea:398f with SMTP id
 4fb4d7f45d1cf-6bab1ea3a36mr13840692a12.10.1795905595932; Sat, 28 Nov 2026
 14:39:55 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125143822.072087159@linuxfoundation.org> <20261125143831.890380138@linuxfoundation.org>
In-Reply-To: <20261125143831.890380138@linuxfoundation.org>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 28 Nov 2026 23:39:44 +0100
X-Gm-Features: Aa3M54rZ-2UkLwlhZSEsllVNlJgPms6Dv_0e_B8N_qhQzlbMf2Qi-iRvE-uuwYY
Message-ID: <CAOQ4uxivZ2RzuXePZdkXGzVT2Gs6wC-8uH4tz6eoYNJG1_mauQ@mail.gmail.com>
Subject: Re: [PATCH 6.18 418/990] ovl: allow idmapping overlay mounts
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Cc: stable@vger.kernel.org, patches@lists.linux.dev, 
	"Christian Brauner (Amutable)" <brauner@kernel.org>, Harshit Mogalapalli <harshit.m.mogalapalli@oracle.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 25, 2026 at 4:54=E2=80=AFPM Greg Kroah-Hartman
<gregkh@linuxfoundation.org> wrote:
>
> 6.18-stable review patch.  If anyone has any objections, please let me kn=
ow.
>
> ------------------
>
> From: Christian Brauner <brauner@kernel.org>
>
> [ Upstream commit adedb6a00a1e4c77b1de9ea1f63b5008ad0c21f5 ]
>
> Now that every overlay inode operation honors the overlay mount idmap,
> allow the merged overlay mount itself to be idmapped by setting
> FS_ALLOW_IDMAP on ovl_fs_type.  mount_setattr(MOUNT_ATTR_IDMAP) can
> then apply an idmapping to an overlay mount, exposing the merged tree
> under a different ownership view.
>
> The composition is clean because overlayfs already normalizes every
> underlying id through the relevant layer idmap when it copies
> attributes into the overlay inode (ovl_copyattr()); the overlay inode's
> i_{u,g}id are thus "overlay-final" ids.  The overlay mount idmap
> composes on top of that pivot: it is applied to (getattr) and removed
> from (setattr, create) those ids at the overlay-inode boundary -
> permission, getattr, setattr, ACL owner checks and inode_init_owner() -
> while the underlying layers keep being accessed with the mounter's
> credentials through their own, possibly idmapped, mounts.  The mount
> idmap therefore only changes how the caller sees the overlay inode and
> never widens the mounter's access to the layers.
>
> This is deliberately the final code patch of the series: only once
> every operation honors the mount idmap is it safe to make overlay
> mounts idmappable.
>
> Link: https://patch.msgid.link/20260615-work-idmapped-overlayfs-v1-6-7381=
632aa402@kernel.org
> Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> Stable-dep-of: cb6c084182d4 ("ovl: release the upperdir/workdir in-use lo=
cks before the umount sync")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
> ---
>  fs/overlayfs/super.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/overlayfs/super.c b/fs/overlayfs/super.c
> index 52d6f32a5a7c3..71ce12e203ea0 100644
> --- a/fs/overlayfs/super.c
> +++ b/fs/overlayfs/super.c
> @@ -1611,7 +1611,7 @@ struct file_system_type ovl_fs_type =3D {
>         .name                   =3D "overlay",
>         .init_fs_context        =3D ovl_init_fs_context,
>         .parameters             =3D ovl_parameter_spec,
> -       .fs_flags               =3D FS_USERNS_MOUNT,
> +       .fs_flags               =3D FS_USERNS_MOUNT | FS_ALLOW_IDMAP,
>         .kill_sb                =3D kill_anon_super,
>  };
>  MODULE_ALIAS_FS("overlay");
> --
> 2.53.0
>

Please drop this patch and teach the bot to never
backport an fs_flags change commit as Stable-dep

Thanks,
Amir.
