Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984855;
	b=X3xfF+iGGjiELPHJVGRL//VCJgmrkIyUHSUzN5qv9ywX18so763DYZ6QcSLtCYsTHs9O
	 P1QXrHvb8RaPLezOjephduTLO0enddHkbE4SN5Blb9t/iogvu4FrCyWlsGz6Gla8An27p
	 XETjLyBzcR6FZ3FyOo5ELTay8y6wMirwhEzFeJYlFgYOpkm/kFlWN0L3z9wdw0WuXiZPU
	 4mkGp2u+1DzSyq7WpvS0QQOfgnNQfTDwYkNeV6vwlR+Y/kWSFS3FJrnuvt0BAbdihJKPY
	 yRvVZReOQ9E7Mmy9bAbl90tfWsl+1TLYJ3MT5AcW5mafLlKN8Y0Cp3I9MEdKNG4w+UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type;
	bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
	b=XCFqqpixsRQMnf5mICUizghvPNfWBr0rMilY4/BWSQ5kbxqeeEjzxmyZHee/P3wc8kIB
	 s6Mw3zjdX9//WhNz7A7C9TghhKHrCKtxsiUEmMF1gWGHrzbjVLnadlIo1tYnC+UcPo2RH
	 evbg1NEs+2izSPycgJOpx6m3ya0bdYxP2OYJexSuz7taptXmmAXmTzxE3Srj4YL1SePEK
	 ScXmlrRyCSekrGvY1reK/holsBnli6y1RvM2zgNqz/O0Rr8EIQD5nGdauN/pbIa0NN6nK
	 hSQmazzDFfC1KLi0J5KTFajjwoP6y60b/SeMPzbqLd3CF1N3HmhYl+w10E/Ep2+sYKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="okj/FLCQ";
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF634606A333
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 00:14:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF634606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=okj/FLCQ
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c566eb60272so222774766b.1
        for <stable@vger.kernel.org>; Tue, 22 Dec 2026 16:14:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984853; x=1798589653; darn=vger.kernel.org;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
        b=okj/FLCQvvTn+X03dYZBhvYh8HspmXSISIRqugTp6cH6tt7TNvJd8v9tr3+5f+0PYb
         dx5qrZxLTHsLwfQ0W3XXrrDsFZ6yMgxKX/UBuTJPVtxz87TDXj6Z4ZuhDF7HiFTTGNz7
         +2Cap8G7ByOBcXjytM3/IpuZ2l+XZofE+f2AYZFF4aeI5VxSBF18XNgAHhU8kHhfve5F
         ViZwA4qdfDVZ410L0sAcDYzgxB58IjhJRs3dA58x7w2SAcQVHvYH3o3Ol0qCY0iSdrbY
         zmI04MkaTcS7COtdmuEpnOpw+l7BpAREf8GFNJRRreBZtcFXanzJkhlhy/GN27Jgc9bI
         fnCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984853; x=1798589653;
        h=content-type:content-transfer-encoding:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwV3SluxmXQ4Zmoz2eqg/kjQMq9j2lRYXwmKyjwzsQ8=;
        b=pCUcoZuKMEM0bMtM/91BT24YsucEKirWdwrf9jWiVDyU9tXBCxExA4ZwvAt+kM1w6S
         1EKBd3fSsT8E4Ej2AaNJou/lYEDbnfetB0T2A+PRpNFdrm9erVBPfH6BAW/pTfXKNbfQ
         z44++Ka/I4wd4bR4nqWkNZkxH3MjHj7qoPjIUl6RXG5sudiei/uaDGQlyhMrTm82/jZC
         1R88AVtF09AmvqRm6N6RQ0+U4TgEV3zCPKv3TLKXUM5HlAu4/LTfZM4MeFMA+QYQCtWv
         5hCIiV0lAC/74JXkqst9CklrZcSREW+kdRtWaa9CyRRUYxTTZvElQoaP9OCMPhgvh0hW
         2AIw==
X-Forwarded-Encrypted: i=1; AL+hErFSgQNCuGFSYDMWC5QkRNPkihthTIm3sEJarlZp5bI/YwIX488F+gQASBvw+mxtaSsnpUcr9qs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJDoM+gHAzxNLYM7QZF24UnQLfDRhPmxZzITEyTOTTF/nFub5x
	Sk6WaFiNiQ+eSw/rAC/FhzXolIUvAPg8z3eTgOP9ZgPTX0t8UhiXJgQK
X-Gm-Gg: AZFdTZc8Y8AH/hUD3Yd17TpmkY0EB9rLOF1BcDIl0suftSAltWsifY/64frs246kWAd
	R0IvFJUe6gfQFWlzJ9fxFL6ztpudk+30SdYsKRQHjATowmMtJI3mUaUPbCjwwwNFfSZxGf1spo4
	o4lI8dGKgCLwvRy1YhqKPmdDOBXR6df1XmQZ0XeLZWiaixifluIUL1eArF4ZzlPP+dZW26zRUE2
	L+/qjkymOb02c/gnElQAI6GXOuNUrC9ua7tj25Ze9hjz6qvPPuHi+rqYClYUuL1obvOr3DliMwN
	J4NCLXcJScXVi5W+92pFtRnNs4esjx6bEYo5mkN9ReYGjUV+PeLg9uUH2uZps0+2Ook9WLy7ASR
	xlX2SGB+xgBn0ZvvziXMveyH3Q4PocOmKffWoi3ZRIas7cl0OQIDU7H4meAu+CTm+SL5kBnG1mJ
	/xYpaStLIRFIssYsFS3BEGXAr/6dx7g6zwPGv8QTsigReqsdTKLKdGpdnDZihBKKYRNDFF1aV3d
	NimOe/fDFAoH8MiK4ZdcUPnFr2EsRiS6YZR3bYpU85C58CTbw89100SrkmeIhVN25vwwtgmv5gE
	AsZOvT0wxFN58ek2ISGSejR1bn4rzOemCHkmetKTV7jxiXAJqQyoXv5+/pxby0aecRPdvOxLCT3
	h//8sFfslEQSfaDS4Tkw=
X-Received: by 2002:a17:907:2d28:b0:c59:9304:eef7 with SMTP id a640c23a62f3a-c59ea804388mr276295466b.19.1797984852920;
        Tue, 22 Dec 2026 16:14:12 -0800 (PST)
Received: from erikslegion.lan (81-224-151-184-no600.tbcn.telia.com. [81.224.151.184])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6327c2sm289408666b.53.2026.12.22.16.14.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:14:11 -0800 (PST)
From: Erik =?UTF-8?B?SMOla2Fuc3Nvbg==?= <erikhakan@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 codemunkie@gmail.com
Cc: linux-input@vger.kernel.org, stable@vger.kernel.org,
 Ben Zweber <codemunkie@gmail.com>, Michal Pecio <michal.pecio@gmail.com>,
 Martin Oberleiter <martin.oberleiter@netixx.it>
Subject:
 Re: [PATCH v2] HID: steelseries: Fix Arctis 7 (2018) receiver lockup on
 status poll
Date: Wed, 23 Dec 2026 01:14:10 +0100
Message-ID: <XXJMBm10Sp20CXKb2vvwXg@gmail.com>
In-Reply-To: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
References: <20261209-arctis7-2018-status-fix-v2-1-931d3a5ada26@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Hi!

My patch to simply space the requests by 10ms was applied in https://
lore.kernel.org/all/85945779-n7oq-8rss-spo5-47r928004q72@xreary.bet/

However, I think this (Ben's) approach is much better than mine.

Martin Oberleiter also used the same general approach as Ben in https://
lore.kernel.org/all/20261203-arctis7-battery-v2-1-5ea29f516329@netixx.it/ s=
o=20
that's also better than mine.

Martin=E2=80=99s patch has already been independently verified, although Be=
n=E2=80=99s seems=20
slightly more robust, as it protects more of the reply handling with the=20
spinlock and explicitly tracks pending requests.
Anyway, both are great, and both are better than my simple 10ms wait, so=20
either should replace mine.
Both needs rebasing and removing the msleep though.

Cheers,
Erik

On Wednesday, 9 December 2026 16:58:26 Central European Standard Time Ben=20
Zweber via B4 Relay wrote:
> From: Ben Zweber <codemunkie@gmail.com>
>=20
> Requesting the battery level while the headset is not linked to the
> receiver breaks the receiver until it is replugged. Right after
> plug-in, the hub disables the port:
>=20
>   usb usb1-port9: disabled by hub (EMI?), re-enabling...
>=20
> With the headset switched off, the interrupt endpoint starts failing
> at the polling rate:
>=20
>   usb 1-9: input irq status -75 received
>=20
> The connection and battery requests are also sent back to back, so the
> receiver often relabels the connection reply as a battery reply and
> the driver reports 3% battery.
>=20
> Send the connection request, wait for its reply, and request the
> battery level only when the headset is linked.
>=20
> Commit e0d28119a909 ("HID: steelseries: Add support for Arctis Pro
> Wireless") handles a similar problem by waiting a fixed 100 ms between
> the two requests. A fixed delay is not enough here: whether the battery
> request may be sent at all depends on the content of the connection
> reply, so the driver has to wait for that reply.
>=20
> The bug was found and this fix written with an AI coding assistant
> (Claude Code, Claude Opus 5.5).
>=20
> Fixes: 7e749a797282 ("HID: steelseries: Add support for Arctis 7 (2018)")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ben Zweber <codemunkie@gmail.com>
> ---
> Tested on v7.3.6 with an Arctis 7 receiver (1038:12ad, bcdDevice 1.19):
> plug-in and headset power cycles no longer break the receiver, and the
> 3% readings are gone. Applies to hid/for-next.
> ---
> Changes in v2:
> - Arm and clear the reply wait under sd->lock, and complete only an
>   awaited reply, so a late connection reply cannot race
>   reinit_completion() (Sashiko review).
> - Wake a waiting poll in remove() and check sd->removed around the
>   wait, so teardown does not wait out the 500 ms timeout (Sashiko
>   review).
> - v1 was posted three times by mistake; this supersedes all copies.
> - Link to v1:
> https://patch.msgid.link/20261208-arctis7-2018-status-fix-v1-1-a77dfd8573=
87
> @gmail.com ---
>  drivers/hid/hid-steelseries-arctis.c | 50
> +++++++++++++++++++++++++++++++++++- 1 file changed, 49 insertions(+), 1
> deletion(-)
>=20
> diff --git a/drivers/hid/hid-steelseries-arctis.c
> b/drivers/hid/hid-steelseries-arctis.c index aa51234278..e44e410573 100644
> --- a/drivers/hid/hid-steelseries-arctis.c
> +++ b/drivers/hid/hid-steelseries-arctis.c
> @@ -6,6 +6,7 @@
>   *  Copyright (c) 2026 Sriman Achanta
>   */
>=20
> +#include <linux/completion.h>
>  #include <linux/delay.h>
>  #include <linux/device.h>
>  #include <linux/hid.h>
> @@ -40,6 +41,9 @@ struct steelseries_device {
>  	const struct steelseries_device_info *info;
>=20
>  	struct delayed_work status_work;
> +	/* Guarded by lock; set while request_status waits on status_reply.=20
*/
> +	bool status_awaiting_reply;
> +	struct completion status_reply;
>=20
>  	struct power_supply_desc battery_desc;
>  	struct power_supply *battery;
> @@ -102,14 +106,48 @@ static int steelseries_arctis_1_request_status(stru=
ct
> hid_device *hdev) return steelseries_send_output_report(hdev, data,
> sizeof(data)); }
>=20
> +#define STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS	500
> +
> +/*
> + * A battery request while the headset is unlinked breaks the receiver
> until + * it is replugged, and overlapping requests get mixed-up replies.=
 +
> */
>  static int steelseries_arctis_7_2018_request_status(struct hid_device
> *hdev) {
> +	struct steelseries_device *sd =3D hid_get_drvdata(hdev);
>  	const u8 connection[] =3D { 0x06, 0x14 };
>  	const u8 battery[] =3D { 0x06, 0x18 };
> +	unsigned long timeout =3D
> +	=09
msecs_to_jiffies(STEELSERIES_ARCTIS_7_2018_REPLY_TIMEOUT_MS);
> +	unsigned long flags;
> +	bool connected;
>  	int ret;
>=20
> +	spin_lock_irqsave(&sd->lock, flags);
> +	if (sd->removed) {
> +		spin_unlock_irqrestore(&sd->lock, flags);
> +		return -ENODEV;
> +	}
> +	reinit_completion(&sd->status_reply);
> +	sd->status_awaiting_reply =3D true;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +
>  	ret =3D steelseries_send_output_report(hdev, connection,
> sizeof(connection)); -	if (ret)
> +	if (!ret && !wait_for_completion_timeout(&sd->status_reply,=20
timeout))
> +		ret =3D -ETIMEDOUT;
> +
> +	spin_lock_irqsave(&sd->lock, flags);
> +	if (sd->removed)
> +		ret =3D -ENODEV;
> +	else if (ret =3D=3D -ETIMEDOUT && !sd->status_awaiting_reply)
> +		ret =3D 0;	/* The reply came right after the timeout. */
> +	sd->status_awaiting_reply =3D false;
> +	connected =3D sd->headset_connected;
> +	spin_unlock_irqrestore(&sd->lock, flags);
> +
> +	if (ret =3D=3D -ETIMEDOUT)
> +		hid_dbg(hdev, "No reply to connection status request\n");
> +	if (ret || !connected)
>  		return ret;
>=20
>  	return steelseries_send_output_report(hdev, battery,=20
sizeof(battery));
> @@ -195,6 +233,10 @@ static void
> steelseries_arctis_7_2018_parse_status(struct steelseries_device *sd case
> 0x14:
>  		/* 0x03 means that the headset is connected to the=20
transmitter. */
>  		sd->headset_connected =3D data[2] =3D=3D 0x03;
> +		if (sd->status_awaiting_reply) {
> +			sd->status_awaiting_reply =3D false;
> +			complete(&sd->status_reply);
> +		}
>  		break;
>  	case 0x18:
>  		if (!sd->headset_connected)
> @@ -570,6 +612,7 @@ static int steelseries_arctis_probe(struct hid_device
> *hdev, sd->hdev =3D hdev;
>  		sd->info =3D info;
>  		spin_lock_init(&sd->lock);
> +		init_completion(&sd->status_reply);
>  		INIT_DELAYED_WORK(&sd->status_work,
> steelseries_status_timer_work_handler);
>=20
>  		ret =3D hid_hw_start(hdev, HID_CONNECT_DEFAULT);
> @@ -660,6 +703,11 @@ static void steelseries_arctis_remove(struct hid_dev=
ice
> *hdev) if (interface_num =3D=3D sd->info->sync_interface) {
>  		spin_lock_irqsave(&sd->lock, flags);
>  		sd->removed =3D true;
> +		/* raw_event now drops replies; do not leave a status poll=20
waiting. */
> +		if (sd->status_awaiting_reply) {
> +			sd->status_awaiting_reply =3D false;
> +			complete(&sd->status_reply);
> +		}
>  		battery =3D sd->battery;
>  		sd->battery =3D NULL;
>  		spin_unlock_irqrestore(&sd->lock, flags);
>=20
> ---
> base-commit: 47d0d5ce3cfca63a04eabcbeef7086d06240ff97
> change-id: 20261208-arctis7-2018-status-fix-3cd81e3687f4
>=20
> Best regards,
> --
> Ben Zweber <codemunkie@gmail.com>




