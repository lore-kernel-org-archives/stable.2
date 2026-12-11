Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980637;
	b=du2Y2rZU5EjHKf6bnogGNysYF873k667mvhrIBcaUbVSELX52BGwomIE+rf2/GsnOq9o
	 HhZp/Ndzp4U2mxyv/H5LuXdXv7rL/xv6H1O7Y0hN0kETajU9DfR/EXr2mTx01P6SjJ9Ab
	 rzIXynLV/qDHHfLQjvv6eUD0KngBhG8IHtTCzneFZFipaWl6HlKE1Z346ZOKDW6ae0Rb1
	 4r9/yVWGn45jGN0ZfG6eRN/H8raUYJ1YSq7+mHG65YgA7VLDNT/gcRfOhqCC6rTr/HHFO
	 BWi3mYbOsecdhJJl10k0Q71oX0l2ATifWCtuVmcZ8ql/0/+2AlChY5sm9h9S6ddM1rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980637;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=GtHrdlQbxoq2UaTYXTDNsEnIP/22KyDU28DAQKOY/us=;
	b=ywQtcpL5/n/cqrc/X5UG/Em/bxsefDLpNVU8muVKfJKkr9iLEZKcSEbRs3k8netQEaYQ
	 yj4mEZdA0AaoM1Bxr5otbxe1qhxktBe7TwKz9cN1mM15Y+QYe1KO3XtKYl3gked4Z02HB
	 O99LCnQeYmyT2Blm9amNRiOMpfQ7kIY7hWW8rng+IhPk1fd/hgA2iJkeqavefWc2akRM/
	 4Ezh+749fhnAUVs8MVF38UJBUNA2nl1vR4S1/N4rhXkKgtrhnzCnsXIGdNldQHcybcWHG
	 USMSo9kDLLoX9vm3hfyFc6VlBcwzFxq+4uUjmQHnPdHbx681nxAo8q1qIxh8HdGjQDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=En6H8T5i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E010606A31A
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 09:17:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=En6H8T5i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86E4D1F0092B;
	Fri, 11 Dec 2026 09:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796980637;
	bh=GtHrdlQbxoq2UaTYXTDNsEnIP/22KyDU28DAQKOY/us=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=En6H8T5iXyM0eDcdQWAKc4raJ+v3YiEQzQqJAjWQrD2qKvQ4VKg6h3TYuKk/GJJ5m
	 XdBS04ycuFygKzEIsXLv9925F0tZpJbdo7VQUM+6+J7Q7gleDOLcVe0dw5ckMnKMa/
	 Y7G8RtK2iGIIX3tcd/CePx50Du3zS3zPN0hxoCyY=
Date: Fri, 11 Dec 2026 10:17:13 +0100
From: Greg KH <gregkh@linuxfoundation.org>
To: Simon Gomez Arango <simongomezarango123@gmail.com>
Cc: stable@vger.kernel.org
Subject: Re: [PATCH] Bluetooth: btusb: Set
 HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for Intel 3168
Message-ID: <2026121107-quirk-trivial-ee87@gregkh>
References: <20261210164240.10897-1-simongomezarango123@gmail.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210164240.10897-1-simongomezarango123@gmail.com>

On Thu, Dec 10, 2026 at 11:42:40AM -0500, Simon Gomez Arango wrote:
> The Intel Wireless-AC 3168 (8087:0aa7, Legacy ROM 2.x revision 5.0
> build 25 week 20 2015) advertises HCI_Enhanced_Setup_Synchronous_Connection
> in its supported commands, but rejects every invocation with "Invalid HCI
> Command Parameters" (0x12). This happens for both CVSD and transparent
> (mSBC) air modes, so no SCO/eSCO link can be established and HSP/HFP
> headset microphones are unusable. Userspace (PipeWire) sees EINVAL on
> the SCO socket:
> 
>   < HCI Command: Enhanced Setup Synch.. (0x01|0x003d) plen 59
>           Handle: 256
>           Transmit bandwidth: 8000
>           Receive bandwidth: 8000
>           Transmit Coding Format:
>             Codec: CVSD (0x02)
>           ...
>           Input Data Path: HCI
>           Output Data Path: HCI
>           Input Transport Unit Size: 0
>           Output Transport Unit Size: 0
>           Max latency: 10
>           Packet type: 0x0380
>           Retransmission effort: Optimize for power consumption (0x01)
>   > HCI Event: Command Status (0x0f) plen 4
>         Enhanced Setup Synchronous Connection (0x01|0x003d) ncmd 1
>           Status: Invalid HCI Command Parameters (0x12)
> 
> The same failure occurs with the transparent coding format used for
> mSBC. The transport unit sizes are already 0 here, so commit
> 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for
> HCI data path") does not help this controller.
> 
> The same headset works with this adapter on Windows, and with the legacy
> HCI_Setup_Synchronous_Connection command on Linux. Set
> HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN for this device, as is already
> done for QCA and MediaTek controllers, so the core falls back to the
> legacy command.
> 
> Tested on 6.18.67 with a Soundcore Life Q30 headset: with the quirk
> set, both the CVSD and mSBC HFP profiles establish SCO and capture audio
> from the headset microphone.
> 
> The failure was diagnosed (btmon trace above) and this patch drafted with
> the help of an AI coding assistant (Claude, claude-opus-5-5). I reviewed
> the change and tested the result on my hardware.
> 
> Fixes: b2af264ad3af ("Bluetooth: Add support for HCI_Enhanced_Setup_Synchronous_Connection command")
> Cc: stable@vger.kernel.org
> Signed-off-by: Simon Gomez Arango <simongomezarango123@gmail.com>
> ---
> 
> Notes:
>     Testing note: the identical quirk was tested as an out-of-tree btusb build on
>     6.18.67 (Arch linux-lts), where it fixes SCO for both CVSD and mSBC. This
>     exact patch against bluetooth-next has not been build-tested locally; it
>     only touches the Intel quirks table and probe flags in btusb_main.c.
> 
>  drivers/bluetooth/btusb_main.c | 8 +++++++-
>  1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/bluetooth/btusb_main.c b/drivers/bluetooth/btusb_main.c
> index c18844e..1747ee3 100644
> --- a/drivers/bluetooth/btusb_main.c
> +++ b/drivers/bluetooth/btusb_main.c
> @@ -70,6 +70,7 @@ static struct usb_driver btusb_driver;
>  #define BTUSB_INTEL_NO_WBS_SUPPORT	BIT(26)
>  #define BTUSB_ACTIONS_SEMI		BIT(27)
>  #define BTUSB_BARROT			BIT(28)
> +#define BTUSB_INTEL_BROKEN_ENH_SCO	BIT(29)
>  #define BTUSB_QUALCOMM			BIT(30)
>  
>  static const struct usb_device_id btusb_table[] = {
> @@ -530,7 +531,8 @@ static const struct usb_device_id quirks_table[] = {
>  						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
>  	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED },
>  	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
> -						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED },
> +						     BTUSB_INTEL_BROKEN_SHUTDOWN_LED |
> +						     BTUSB_INTEL_BROKEN_ENH_SCO },
>  	{ USB_DEVICE(0x8087, 0x0aaa), .driver_info = BTUSB_INTEL_COMBINED },
>  
>  	/* Other Intel Bluetooth devices */
> @@ -4628,6 +4630,10 @@ static int btusb_probe(struct usb_interface *intf,
>  
>  		if (id->driver_info & BTUSB_INTEL_BROKEN_SHUTDOWN_LED)
>  			btintel_set_flag(hdev, INTEL_BROKEN_SHUTDOWN_LED);
> +
> +		if (id->driver_info & BTUSB_INTEL_BROKEN_ENH_SCO)
> +			hci_set_quirk(hdev,
> +				      HCI_QUIRK_BROKEN_ENHANCED_SETUP_SYNC_CONN);
>  	}
>  
>  	if (id->driver_info & BTUSB_MARVELL)
> -- 
> 2.56.1
> 
> 

<formletter>

This is not the correct way to submit patches for inclusion in the
stable kernel tree.  Please read:
    https://www.kernel.org/doc/html/latest/process/stable-kernel-rules.html
for how to do this properly.

</formletter>
