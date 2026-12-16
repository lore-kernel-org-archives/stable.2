Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797411222;
	b=pLCn2WbZa5/9PKKD74rm2FkqU1XQA4/8yxt5y40AfI9Yni7k41vbxju2+Y9UwbVAOeQp
	 /aAVEptBezes/R+T7Ab67B4hvpSmvlOMP94BL0YGRNE0koJ/YU8vhmV3wGdJF5lLL/w0A
	 DSItIiDSfwC7CwIbDRVqeLdkeDHRDSSjEgJxjBqpBUf7etyRRKySUgCepxkbP+o3uWmdw
	 U3Hqoh78PC314ljMisR9DlU+upvzkzvQh2x4ZFAjwtkBTbGHWzPmWClWBfGdEQMlULJ8b
	 3fBeiQjU8jwYfwGEKe3lTCdizrsw4gaKaeeRz63S3lGjzCzNj8H4l2I34A09YfkCvHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1bkZSBXs1KQucQuyqQykFhLReRpVTNZu+rmrrhBNy3E=;
	b=0kXr45cY+pKJy12NauXyi87GF6mXPvf4rojXITqlWsUTzl+zHkKCRJVsZxF9+P+K8qD7
	 6V/FJ3XAEgS5b/NcKTjmDFtbKQfSpBhCD0df8JNTITGcOclNxE4EUH8wOL2VnRz/K/fEW
	 EtThLktJeYas9/Y1uX/ZpuUkpjLADqaTvAYQR9Qaiox4VdO0QEyF3+yNWlKT82JEcFtrM
	 3jZ8JJyLpo1ir2qMcTPKRaMRrHhWylAigd3gssJ62t7NCPVNyeyB+pid2mTCDZKOa382r
	 NAjxNkul+XpnPzA974RHk9THyQyQOJCTZeXfo6CCUHajiJ9LAmLHmylq3UYLXbqs+Dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRgAu3JJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B845A606A31F
	for <stable@vger.kernel.org>; Wed, 16 Dec 2026 08:53:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B845A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kRgAu3JJ
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1317894f8f.1
        for <stable@vger.kernel.org>; Wed, 16 Dec 2026 00:53:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797411220; cv=none;
        d=google.com; s=arc-20260327;
        b=shlems/sO3b/hEFL1EEzbhLLwYFB+ADGG4HnAwML8DFAib4Zw32azAyOrYayVdmwps
         up0mmEMvFdy/KVo4DntDaBqA78kOXaygH5ZidJTAx5XGmrDxvtE3KMvleqHpLLIvAO6r
         6TA6h6dYId/NkTN/9dwha0gQ9rlIAl1yzcKY3ADCk7lCtVufKNter/eYP5HmDoNlJWmz
         EXuWK73AXExgWrsu+iVdntpwPsvZzk6xJBVWUK5WJF82tYQeuH8Ob1hPiV6+G3mntA+F
         qMH8JKh1N/ijLmVyTlHvlbDw0c7lF6u3wcPL4nLWTmZRdXTYWmwPxgi2NrDGeweRFMYI
         3dPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1bkZSBXs1KQucQuyqQykFhLReRpVTNZu+rmrrhBNy3E=;
        fh=4u/xPsac+vKZWWVvDBhdMIp+QbuIW+kFK+/RL3rFqqw=;
        b=U/hMdUwn5SnMrN8Hi6zA0zPHTonFoU4nWlk7BC5iDINJ6qFQj0zK0xXD5kHtowliX0
         yFVw24OtHPlP2Hy43v9O3B9Rj95HMC+wGKKQUnkRseVkm5QXy5fHdJrxutjhIigBphnn
         RdzNuko6AltA4TxKdiGajTzwvu134ORtCQQBnsbude/lEM6wEoPwXs38YWpAi4ElO4nF
         qh0DYXCTH+1h1GEZIjbHyaDrECi3HyW9PTibKc+ugtYFNb5VSiJC3CUThjsUKqb/op/M
         9irICzCsqwQpp0OUIqeTMIQwDBgTNtW1jmz1t95dtKdIphOeSehkQXXMhuwVHzF8ZK1W
         o8vA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797411220; x=1798016020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1bkZSBXs1KQucQuyqQykFhLReRpVTNZu+rmrrhBNy3E=;
        b=kRgAu3JJRWGobLKKUIPrAe+VdyPUNTW4QJx1uCpiD6F+6cvaP/ckQ2h0JF0tBfJsRs
         4OWAicZ4EnOyMV7EHunYZtp57/1D7TewHjFWmOgLz0SR79zLRFUH04I3YFY5TnkI2rtS
         f+1dZrx/JsCUklhrPDzPpeL8PY9IbylOLhAkz+4bQLGlvczzNFfPVYJKycDwCV2ojWCK
         32XgH0s78dyjwBAsSTgPzLjqT/x5RgXuZWXXShZrnUqP4fjIRIPO+UgYLusjBolUbgs4
         jc24n3iull8x8RA2Dbd9xlybnl91/ltkycqO2zOZAflAdlB+lGBLL0fTfpvLZ/MaIiwv
         Z1sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797411220; x=1798016020;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1bkZSBXs1KQucQuyqQykFhLReRpVTNZu+rmrrhBNy3E=;
        b=J7JRMKBcZ6h0z/5G+1vI3+m9+EfdnGWItLiIrRRrlwbag5dSum0+3z+sAybzoPqF4f
         Uz9VQ5AJ9+bn/xeInCQw9QeICqzmYuTjFaK5Nxzmn+KjeS53OX3LGn/L7/+3br7ppD8c
         DcpI1wyMhea4ez7ArV3J4rexWbfB7SJcop7+K++xPRxdP48TdDSdOxiwI8HP3BuQLLlA
         mQaZGJSUivDeuWCSl7uDsxjuIyzSMZYdhaFAqiR+9AAgIXvTBG2H/jmQI5meUIco6Ud9
         V6+CUcgxYz/yGT5dd7SULg0YDSfZ5Bj8nYDMr78jEJ92vtIB5Dx8KsQOQdMFkH8aMEmV
         eMoQ==
X-Forwarded-Encrypted: i=1; AL+hErHhPv4KJ+OSa8tgktJWgpRhVXgE017tBUp4wP1GUP/Fk1TLMIr18HenQZRsmQ0i4Hm3sxk86Rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGsJb4npNIQhPils6ue44BfuBZa/svFJUIq2n/ALaOEn3kIMtV/
	gZK27fBRVkFAhrgY5JS+iYI8NNeKmGEgD1mF4s3hjRn6lycHKAHjMccIskim5VF1mOjiwHgSDrY
	EKut+vlbZOwN+81oHeAos+uWX0S/Lb/yPRleA
X-Gm-Gg: AZFdTZe7/oB6x70j0Y48Aoz5NWo1hcYgIfiM9vf50mo2IOOuyLB7i1wLZ9cEAaudN3o
	BPeKVuUGyLzYPMOSXMNYycQnr03z8mNzDH3BszY3CtOmalhk+8YiGOxGFA7SmiftS8+/fRg1FTm
	MuwY6JLkVXuGtkMuvDsSA8C73Y21pPhUkHV7lTXim3cDgauiiZR1hUdRbCkxNGg6CEDWbbRrfsC
	f0UbGeMgmNTXth5G/Adx8fD052mt+22VJP9FNAGyo1ET/36duQFdOT6HGkYULScwqAmyRmy3Sq7
	KMRNM0N+sUo8NKRptDAt9JXTp7ySfKDVY16t0Hs73GhK29/3TneOMQzGFWsbT89EqKUOl4LRu6T
	je1ufRWuaKfm2oZpklJr3t9AEacxIUSE5ldNeVrftH8RH33C0QOnqKQadxBXQ+9beXREdNJIrw2
	3USWKyvFKnxQODRCTQDUo1NCWDKzYZQELP7bEFtaEB0uRzydg=
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id
 ffacd0b85a97d-4ea5bc73449mr3750737f8f.11.1797411219518; Wed, 16 Dec 2026
 00:53:39 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <2026121609-robin-squid-9403@gregkh>
In-Reply-To: <2026121609-robin-squid-9403@gregkh>
From: Pooyan Azadparvar <pooyan.azadparvar@gmail.com>
Date: Wed, 16 Dec 2026 09:53:27 +0100
X-Gm-Features: Aa3M54p9vi5WG8KohHi_81Ri8jxewKfWf_79DfPq64FMLxugqBWrpljAkyu-fg8
Message-ID: <CANC3H++r8MRzRxe9kVZW1KACvykSjgPQLBJruymPp5Ru-PdE9A@mail.gmail.com>
Subject: Re: FAILED: patch "[PATCH] Input: raydium_i2c_ts - validate report
 parameters" failed to apply to 6.1-stable tree
To: gregkh@linuxfoundation.org
Cc: dmitry.torokhov@gmail.com, meatuni001@gmail.com, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Greg,
I'll take care of the 6.1.y backport.

Thanks,
Pooyan

On Wed, Dec 16, 2026 at 8:59=E2=80=AFAM <gregkh@linuxfoundation.org> wrote:
>
>
> The patch below does not apply to the 6.1-stable tree.
> If someone wants it applied there, or to any other stable or longterm
> tree, then please email the backport, including the original git commit
> id to <stable@vger.kernel.org>.
>
> To reproduce the conflict and resubmit, you may use the following command=
s:
>
> git fetch https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.gi=
t/ linux-6.1.y
> git checkout FETCH_HEAD
> git cherry-pick -x 47d15cbc6b0d602f237108e415f15e57640fb7c7
> # <resolve conflicts, build, test, etc.>
> git commit -s
> git send-email --to '<stable@vger.kernel.org>' --in-reply-to '2026121609-=
robin-squid-9403@gregkh' --subject-prefix 'PATCH 6.1.y' 'HEAD^..'
>
> Possible dependencies:
>
>
>
> thanks,
>
> greg k-h
>
> ------------------ original commit in Linus's tree ------------------
>
> From 47d15cbc6b0d602f237108e415f15e57640fb7c7 Mon Sep 17 00:00:00 2001
> From: Pooyan Azad <pooyan.azadparvar@gmail.com>
> Date: Mon, 28 Sep 2026 18:26:16 +0200
> Subject: [PATCH] Input: raydium_i2c_ts - validate report parameters
>
> The controller supplies packet and per-contact sizes used to allocate and
> parse touch reports. The driver trusts these values without validation.
>
> A packet size smaller than the two-byte checksum makes report_size wrap,
> allowing the IRQ handler to read beyond the report buffer. A zero or
> undersized contact size can cause a divide by zero or make the contact
> parser read beyond a record.
>
> Validate both sizes before publishing them, and reject reports that
> describe more contacts than the input device has slots. Return main
> firmware query errors from initialization as well; otherwise rejecting
> invalid parameters would not stop probe or firmware update.
>
> Fixes: 48a2b783483b ("Input: add Raydium I2C touchscreen driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Muhammad Bilal <meatuni001@gmail.com>
> Signed-off-by: Pooyan Azad <pooyan.azadparvar@gmail.com>
> Link: https://patch.msgid.link/26ac42dd18a98c4928cbe7f6b6adb4b396be4c8e.1=
790612085.git.pooyan.azadparvar@gmail.com
> Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
>
> diff --git a/drivers/input/touchscreen/raydium_i2c_ts.c b/drivers/input/t=
ouchscreen/raydium_i2c_ts.c
> index d046eba4b12d..68ada037f694 100644
> --- a/drivers/input/touchscreen/raydium_i2c_ts.c
> +++ b/drivers/input/touchscreen/raydium_i2c_ts.c
> @@ -21,6 +21,7 @@
>  #include <linux/interrupt.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
> +#include <linux/overflow.h>
>  #include <linux/pm_wakeirq.h>
>  #include <linux/regulator/consumer.h>
>  #include <linux/slab.h>
> @@ -64,6 +65,7 @@
>  #define RM_CONTACT_PRESSURE_POS        5
>  #define RM_CONTACT_WIDTH_X_POS 6
>  #define RM_CONTACT_WIDTH_Y_POS 7
> +#define RM_MIN_CONTACT_SIZE    (RM_CONTACT_WIDTH_Y_POS + 1)
>
>  /* Bootloader relative info */
>  #define RM_BL_WRT_CMD_SIZE     3       /* bl flash wrt cmd size */
> @@ -332,6 +334,7 @@ static int raydium_i2c_query_ts_info(struct raydium_d=
ata *ts)
>         struct i2c_client *client =3D ts->client;
>         struct raydium_data_info data_info;
>         __le32 query_bank_addr;
> +       u8 report_size;
>
>         int error, retry_cnt;
>
> @@ -341,6 +344,17 @@ static int raydium_i2c_query_ts_info(struct raydium_=
data *ts)
>                 if (error)
>                         continue;
>
> +               if (check_sub_overflow(data_info.pkg_size, RM_PACKET_CRC_=
SIZE,
> +                                      &report_size) ||
> +                   data_info.tp_info_size < RM_MIN_CONTACT_SIZE ||
> +                   data_info.tp_info_size > report_size ||
> +                   report_size / data_info.tp_info_size > RM_MAX_TOUCH_N=
UM) {
> +                       dev_err(&client->dev,
> +                               "invalid report sizes: packet=3D%u contac=
t=3D%u\n",
> +                               data_info.pkg_size, data_info.tp_info_siz=
e);
> +                       return -EINVAL;
> +               }
> +
>                 /*
>                  * Warn user if we already allocated memory for reports a=
nd
>                  * then the size changed (due to firmware update?) and ke=
ep
> @@ -352,7 +366,7 @@ static int raydium_i2c_query_ts_info(struct raydium_d=
ata *ts)
>                                  ts->pkg_size, data_info.pkg_size);
>                 } else {
>                         ts->pkg_size =3D data_info.pkg_size;
> -                       ts->report_size =3D ts->pkg_size - RM_PACKET_CRC_=
SIZE;
> +                       ts->report_size =3D report_size;
>                 }
>
>                 ts->contact_size =3D data_info.tp_info_size;
> @@ -428,7 +442,7 @@ static int raydium_i2c_initialize(struct raydium_data=
 *ts)
>         if (ts->boot_mode =3D=3D RAYDIUM_TS_BLDR)
>                 raydium_i2c_query_ts_bootloader_info(ts);
>         else
> -               raydium_i2c_query_ts_info(ts);
> +               error =3D raydium_i2c_query_ts_info(ts);
>
>         return error;
>  }
>
