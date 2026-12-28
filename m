Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798484689;
	b=UpHC4944iRT1bOToFWGk5/ZUztXYDzRsw+7ENNDhdT7MDKXDtMG2jNmuXKgGBxa/YaCb
	 eB+HVUT9xBJuHYtIQQ34LukI1AOBn0RyddgJRCZk07YSpiHktCTnN9FxERj8oU3LkwD1D
	 tm4QhTC/CToGopK07DywtYUGIMdVGCwNtxfShdgJr+qiAVdv7cPSh9gsKV/WqtAjjKPzF
	 /hopbyxVwMnqIXW9ClNlvtEwEpE6IZPFnelapSTXXHvN7Ixg0ja8t4lhkZV21H5WAp2aF
	 VvmVgnU3nt35lGsnMYuqqR8USik36REEAartQF5zJ9lsGTx2SEZhHuYuz7QSNIW4CDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798484689;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
	b=B/wuS3R99qAuuBecYNAVBXNwW7bgk7VhsGA72uY4arnJvQumqirZsY+sEtBpUiz3qqmY
	 Pi48+VE7YJ1i4BLaczsBu1Ym44qx2JifXc6dZkIuplaSAtPoJNjJ15DjEVZikN8dd8+b+
	 EQXHC6lVY/qCLl146+vtAb2hhlWyo0Ccv2xukehkfqHnG/dNt7zERNoxuumHcFVwWjStZ
	 KH149UtCjT10vmBMNsDTfnn95/l02DDfFsjOzL63nw15S2xa4mrsnrPqHBU4ZQ+oi2uCs
	 KUqux5eQU5KneoUcpr3jwSTxi7UdbKvHcGPFtQTqOKsHlgHaayi90Omox7Fhbf1fspQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="uhG/gcnG";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C491C606A31F
	for <stable@vger.kernel.org>; Mon, 28 Dec 2026 19:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C491C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uhG/gcnG
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-68264140deeso905798d50.3
        for <stable@vger.kernel.org>; Mon, 28 Dec 2026 11:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798484688; cv=none;
        d=google.com; s=arc-20260327;
        b=AIBBscMLR08DjN6+9emxMlbSTfC3FMkqPD8OGdX1aENXQIoXUaU9UjePCmeyaK7e0Y
         g7uiaTo+Cr20rVUXsGdhs7KuRfEWXgVTiAetERvwyfdEmLvZ4Gs/wVSG9OLsjD9XlcnN
         R0r9Flw+VzQv4/J18SUHCOtwXCXQK6YOpxYBUOEq15qvkWqWGl6K9t8PRvA/xYcM7ZqA
         8og5MiJW02cdfXAl12lCyVgDO8M/Zxg7v4ObjqbuLuBTQFJWiQ1QKINunAYwjZYlkwXc
         iOWSZbgPakgb659t6+k0TNcEnOfQiOXCSZlYccMRIjm/XeJi7vRnn1zL/SMfxjo3baTM
         R6gw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        fh=h5ukbho5cQp3UVIRHfuj/Ozt+vYScT1yGUrznVEoeRM=;
        b=LQgVlJY6J0dxpSlWwWUeVp6wYxvtxQAkTuAOBGPhDkbWpckWq0Fr3l8eJpomaJ4ZP7
         p4ZkftoIRZ9ywA38yFwvsQq0eVZAjv2F3YJ0yjMeOQcYdAAaQCesIZr6qzBl2dozFeYZ
         Iyg8CznWJO31sJ7eqFyhW9G9HBCB9ga9d9mC+l+fW4IjBRneHS8si0VqzXQZT4nx+bZe
         Rt1ftCAeD6Pm7Lrg1VbNezZ1uH5INagY+EU+6rU7BSsEBEJZpU5Yoz5v4g2zEv7zkTgd
         meTkBQc92sv6u3SddyRi9V+7lfyEv/b7gSJ8Opdkpi9X2vG0SceombtSF/wObq/poWFj
         O37w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798484688; x=1799089488; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        b=uhG/gcnGtYOQwtPNzj4c7G8C9WdfK26ysc3kg+8WYCYj2W0cemjG6rlvJAE4t1aHw0
         7WQ3uNDjyjraXcL1HplCJ1H6DrcrttO1j/rbJUuZZ9K0V08dlCxfbN8w64HmtLHKQ7J+
         GRZtE2S1ec5pogamGtw8OtCiu4Genwo2Z8LBJCNLO8QHCGvchMaOWWfCKDQ/RlpGjDwH
         oj0+MKTKkX0dLdK617nj1aeqXW+Zs+vkbJfqjU6v8J0YMGCZPu+UbCTOPiTB7HuHcf4j
         5TJiwuwhdZAxYh2AZKDRzeg4/Qdj4U1/6xmvqWjPYSYujbQlLvmEcXuSHoNcYW87+boG
         od0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798484688; x=1799089488;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+mFBkNVK0+1VxGSy4axot5b569pmjLGYnSaY9Y+Yo8o=;
        b=TmWh1doJ92cNUZn9uo3kmKR5V6Ah7uAeIUZFay4KEFk5fyzRN9rKCIl5om15ou+uWW
         rQmgNRkSRPq0DbFFuT4Q11ca7C1KBrUg56zAGI9rQzzc9n64hNGnPTH9f7hW+xfjBBB1
         sejaHCclDLRc3csAFABeyfoVLAsNsGs5kebXxghh/rJ4raWJeBPky62DOez4AyEwacOB
         TgXLbV2tVaEQvEvT9SyJwWyErIP+N+ldW8cCYnmYE9dtU0vMvnbIy1LT440Rp3ED9Fnb
         prfZh8cB6IcAZD4K3cP++tXIewniJC1RxMqUntaFbP05tOpdyo0wUBzdtFzQel3M/RyG
         TXIg==
X-Forwarded-Encrypted: i=1; AL+hErE/8gUgPZi96gxoIUyR9ipaqbnNkbW2PyEUkcAhM0QwKYjfYtBRoFVAwl+Q7+s3m5Qrzt04aeI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFS4r1nNxumCA7pfMRMX8llqHPrhq759s0uzCOHORKq8pZMaWph
	4cv3BP5NXVDAZ+xNafNl4xqmbanjfuKQe8EGX7H0oFkZ1sNuwmI7NNuS/82ShiHOz+CrPHo84Ys
	367rV2Ts771bxCXwnwWk8+YZzhJdjCdI=
X-Gm-Gg: AZFdTZdcDRFXhnOF/So4j3EW53v+sqPF/lRO5NPbRq2a/uf9BF+rIiwKTRIG/RJlzMX
	+bGQ13TaleRzCHZZvVOezVRKMGezbclAQauDTIZ1oOEgW7BqQDN4FPpMG1fpsABPqkwwGYj9boT
	vxQRwMnrIftzhJT2q+ottvY3nsL77gBNHC2eADlhCynZSYe/DoIopzQVMdtqUnlzggIrayYBsCG
	pfJYygF0cm5OyEKgrcfRP6N1mySg78WH0fTp3o5z1qb9+DHkpUWq72X4kWmahD7U3oSY5+SR1GM
	/6ZpjFQ52mbUsU5h6yaIRVNCzNr4p7pVGmPkhE0bADyz2Rw8CcLIU2VfAgBENRaDipTkl7/LJHg
	9bEXrCVtQTBCc9hPoniWq8Y6wEmeGmt+bzVKg2UCa+U+3CT92+areRlVtahR4VrYyElENp6hLze
	1HdICdnilX/7y1bpGUxAhPvuw7F6WhbDUFjYc9xTePWnv+GlQ=
X-Received: by 2002:a05:690e:1207:b0:681:f1a3:91b6 with SMTP id
 956f58d0204a3-6820eb2cb45mr6769795d50.29.1798484687696; Mon, 28 Dec 2026
 11:04:47 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-nvmem-size-revert-v1-1-09925cb1cbdd@collabora.com>
 <2026122413-flavored-hurt-ba39@gregkh> <20261228023558.1283886-1-sanman.pradhan@hpe.com>
In-Reply-To: <20261228023558.1283886-1-sanman.pradhan@hpe.com>
From: Chia-I Wu <olvaffe@gmail.com>
Date: Mon, 28 Dec 2026 11:04:36 -0800
X-Gm-Features: Aa3M54r-yIV_U_CgBBeiiLvHz7z1r9MUZKyjwX43E4nx_YEe8PNOYzG_oCazAuw
Message-ID: <CAPaKu7RKqMG49rrpunGrzHvGSO56TSX9ggJkc=An5C7+fgG5+A@mail.gmail.com>
Subject: Re: [PATCH] nvmem: core: allow reads and writes beyond the device size
To: "Pradhan, Sanman" <sanman.pradhan@hpe.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, Srinivas Kandagatla <srini@kernel.org>, 
	"venkat.yadlapati@yahoo.com" <venkat.yadlapati@yahoo.com>, Sasha Levin <sashal@kernel.org>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-arm-msm@vger.kernel.org" <linux-arm-msm@vger.kernel.org>, 
	"kernel@collabora.com" <kernel@collabora.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>, 
	Sanman Pradhan <psanman@juniper.net>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 27, 2026 at 6:36=E2=80=AFPM Pradhan, Sanman <sanman.pradhan@hpe=
.com> wrote:
>
> On Thu, Dec 24, 2026 at 09:56:05AM +0100, Greg Kroah-Hartman wrote:
> > On Wed, Dec 23, 2026 at 07:01:30PM +0100, Nicolas Frattaroli wrote:
> > > This reverts Commit ae35ac13e1a5 ("nvmem: core: reject reads
> > > and writes beyond the device size")
> > >
> > > The device size is not equivalent to the size of the device's
> > > address space. A 128 byte ROM with the 8th bit of the address
> > > bus always needing to be high is still a 128 byte ROM, even
> > > if it has 256 bytes of address space.
> > >
> > > By specifying that nvmem devices aren't allowed to have holes at the
> > > start of their address space, drivers such as mtk-mfg-pmdomain.c are
> > > broken.
>
> I am the author of ae35ac13e1a5. Thanks for tracking this down,
> Nicolas. You are right, and I agree with the revert.
Since this is a pure revert and fixes a regression for mtk-mfg-pmdomain,

  Reviewed-by: Chia-I Wu <olvaffe@gmail.com>

However, I want to add that the nvmem core can still have unexpected
interactions with mtk-mfg-pmdomain. For example, if I read the nvmem
via sysfs, mtk-mfg-pmdomain happily reads from offset 0.

>
> mtk-mfg-pmdomain registers config.size =3D 4 and adds its cell at offset
> 0xd8 (GF_REG_SHADER_PRESENT), so the core check rejects the read with
> -ERANGE. qcom-spmi-sdam is a second case: it registers the size of its
> data area but takes register offsets (data from 0x40, PBS triggers at
> 0xe5 and 0xe6). Dmitry reported that one on 13 Dec:
>
> https://lore.kernel.org/all/20261213-qcom-sdam-v1-1-9ccdd9237454@oss.qual=
comm.com/
>
> Both providers bound the access in their own callbacks, so neither had
> a bug before my change. I assumed config.size was the size of the
> address space a provider accepts. That does not hold for these two, and
> I did not audit the providers for it. I am sorry for the breakage.
>
> > but without the check, can't you run past the size of the device as
> > well?  Where should this be checked?
>
> Yes, a provider that does not bound the access itself can be run past
> its end, as it could before ae35ac13e1a5. I think that is best fixed in
> the provider, since only the provider knows its address space; the two
> drivers above already check it there. The sysfs file is not affected;
> it is limited by the size of the binary attribute, with or without this
> check. A check in the core would first need every provider to register
> the size of its address space. I did not do that audit, and it seems
> more than a stable fix should carry.
>
> Some background on how the check got into the core, since it explains
> the one provider I know of that depends on it.
>
> This started as a fix for sprd_efuse_read(), which read one four-byte
> block into a stack variable and then copied the caller's full length
> out of it. v1 fixed the read and also added an offset/length check in
> the sprd driver:
>
> https://lore.kernel.org/all/20260904003815.462352-1-sanman.pradhan@hpe.co=
m/
>
> Following review, v2 moved the range check to the core and split the
> series in two. v3 is the rebase that was applied:
>
> https://lore.kernel.org/all/20261130162451.341453-1-sanman.pradhan@hpe.co=
m/
>
>   1/2  ae35ac13e1a5 nvmem: core: reject reads and writes beyond the
>        device size
>   2/2  7d30099b8b78 nvmem: sprd: fix out-of-bounds read in
>        sprd_efuse_read()
>
> Patch 2 kept only the read fix and dropped the driver's own check in
> favour of patch 1.
>
> Patch 2 is not touched by the revert, and I think it should stay. It
> fixes the stack over-read on its own, and it is in 7.4 and in the
> current 7.3, 6.18, 6.12, 6.6 and 6.1 stable releases. What it loses
> with the revert is its upper bound for in-kernel callers: a request
> beyond the eFuse area would make the new loop read blocks past it. The
> old code also read an out-of-range block in that case, so this is not
> new, but I would like to close it. Once the revert is agreed I will
> send a follow-up, with Cc: stable, that puts the range check back into
> sprd_efuse_read(), as v1 had it.
>
> > No cc: stable?
>
> Yes, please. The check is in 7.4, and it was released in 7.3.11 and
> 6.18.71. 7.3 has both affected drivers; 6.18 has qcom-spmi-sdam with
> the same size registration.
>
> Two notes for stable:
>
> - In 7.3.y and 6.18.y the check is in nvmem_reg_read() and
>   nvmem_reg_write(), not in nvmem_access_locked(), so this revert will
>   not apply there as is. The commits to revert are 90c6e1a2854d
>   (7.3.y) and 938f9d89866c (6.18.y).
>
> - I think the 6.12.y, 6.6.y and 6.1.y backports of ae35ac13e1a5 are in
>   the stable queue but not in a release yet (queue-6.12, queue-6.6 and
>   queue-6.1,
>   nvmem-core-reject-reads-and-writes-beyond-the-device.patch). Could
>   they be dropped, please?
>
> Dmitry, thank you for the report and the fix. With the revert it should
> no longer be needed for the regression; I will leave it to you and
> Srini whether to still take it.
>
> Acked-by: Sanman Pradhan <psanman@juniper.net>
>
> Thank you.
>
> Regards,
> Sanman Pradhan
