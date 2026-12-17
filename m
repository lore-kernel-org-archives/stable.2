Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534120;
	b=N5I2TD+Cj9AXXvkAMbhCaHtP5QUlrz/OmpfbvibgD9wvIYddhChNohz11jsP8zDnX62r
	 /c/t6CzynSejwOUrNhXomumQvev6dUbzXwBx5wDQVhwtVi1ZIahDqnMsk8hHeOI2pV4O+
	 Ef1avNBrW/w5UWp9UrwOAOQf5TAS4HzaeBO3w1OH3dIYviHT5rAJvIsCOslaUJjlJGqQW
	 T4hqOBDBf1Y//f1adr2Oypw78Do2qCL/Fz41tfx8kxUlBHu205iql+U/Ct6LEsPNG6EPq
	 7b0QrAS0dtJUjQkqu6ey625Xvzu78fDdblCKO+RSWVwwPYKuM/jKhO4WTl+p2FmaS+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534120;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=zxP1Nii4aQf7hkb+Iy+R4h3dxy2pLoFwn74rhhDGQ+ysz17dr10Ttd2BQY8dQUJxsIwI
	 o9+lBZai5/7fzFNPPX5fvyzqwhJNyHClqit/K89TXUX9mDHyDKNuJZRHd901Tk5biPL/P
	 VlNBUyqZckaSrKlJ+vLtKKwiT83iKe0IOBHDCOPm31yghrfOxIEa0qtAkcwgxDEEzjUtA
	 yoA8W01LofBKCn86pVD0CT1VZOwBttdVhG52yh9R8OGnuCqnk4+MeGwN6aYzOwqb05iQF
	 V0re+a86tBTbCpnSkWkTnPzrCArAgSk5JmwKjjxDyyRQyTmZnGTkkHbUdNcMjM9wiWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ihPk+5bY;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QmqZpOM+;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 803FD606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 19:01:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 803FD606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ihPk+5bY;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=QmqZpOM+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797534118;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
	b=ihPk+5bYOE+Y7ttNPmnQPz3+LSf8RUEBXQDrPFh21SV2Gf+zjpteBivyrRv85CtccnvTI+
	gU1pWsiKDBAbBvB2KE4guoWXXr2tVWOf/dwSXLe63xZIkRNhj/OGb9tA8rHKtGCkG+JbT/
	ILAXkfkxswZXyigYF2sHIFbzdbdyQ/o=
Received: from mail-wr1-f70.google.com (mail-wr1-f70.google.com
 [209.85.221.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-674-XyzrR8uDOYebabVHrbc59A-1; Thu, 17 Dec 2026 19:01:55 +0000
X-MC-Unique: XyzrR8uDOYebabVHrbc59A-1
X-Mimecast-MFC-AGG-ID: XyzrR8uDOYebabVHrbc59A_1797534115
Received: by mail-wr1-f70.google.com with SMTP id ffacd0b85a97d-4ecee62ec4eso213166f8f.3
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 11:01:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797534114; x=1798138914; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
        b=QmqZpOM+zqT/3RZXpromeNyZoPiutx6WxsQOUqoj6szh0P46tSLxoc5z3gs7Wy4oY1
         NfW4tvieE+bQ0PvzXeu4v31ffKeyKi/cU+keCm2SuOj2iQgbz1Kj3P4sNE32UXLXxNfn
         taJrMsZdZx5GszqWgjyn7dfd0rswAcYz63YUMA92qB/UC84GWE00Hxx0CSe7qYa+puxb
         rM9zj01uxmPyKwPLNmLyLcfr4UvKNu5vA5+SwSAv3j+Ug0GVOHNc8z6sovX4nXTgfUiZ
         4Pvgt6rN44Y79kU1z9dWVgtMwSblsY9wf+jaiNNhD144imS08SwtdOXz6pkyu6k0kL35
         RR/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534114; x=1798138914;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kx7/LzlL5BXJuBo/8k/8ZkWT+yb9JAh9QHjx1JLOT2Y=;
        b=MzRxL+8ZfKUFUBG8cgb2we4ZiZ0MjSc+H3xbtRIJ1vDBUkT75G0+xYybUT7/+FhUOx
         deHPAnx7V+DyWNoHV4PRLhFqtdZMH5M3POXd37KGzRZXmn9n8EIT6rdS65cLw9mp9DdV
         V/gU130k8RovRjalMwjH3da4hNgOgLZT+7cqu8zXbC47hxqsR0vW2cG+xJoQgoYvALou
         lvIFp15eEtV3vhhd1E5RIVgIA3BP1vnGguH7zarYk7Mmnt+Y8WuVRQoG64xBkCwzEPs0
         Mef2fhklHt6ejRd8Srb+7dtY3iR8EJZWSCbipDNpJ6/Vi6TbrorMIf0CA5WEmH3np/mq
         Z8Cw==
X-Forwarded-Encrypted: i=1; AL+hErGRvHvSl3+lX/Cah/eiOMV4Fc3m24H50B2xL8RuEcqMejlxIiOj/WXvi3IzgFfABCEi+t1GJ7Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcUaM5C6KtIIHXgBt2Am50xUH0ifMjqByU4IkyU0qB/P83P11/
	aTIFUsYh6/IwaQVh4INjpFd942DH60qXd83xZyEBVfLqOGVn03RTcD4movLJJwaRuimsq5tdAbu
	mkfldCVCrbhShouv27n3WIiHhHEBOQmjk5FHD9wbzNmR+WAamMCxCdkNndw==
X-Gm-Gg: AZFdTZfxiPaA1h8oA7xWPTs5fKz8oKs3qYKgdrPmlJIBSZkqcEbaqq2hxLLAJ7arqj2
	u1N2B94s/glwlQTs9vDy6nFb+0CGFZrM067B2NUOvAn7K87GGOp8v6mzEsel7IxqMaee1jnm9vx
	b+F/o6JRYER0VKCNH2e0SBMKACCzG9nS1A9hdujgZ1Gy4VnHFCKXJVBkMFGvoSJ/lrER2cKFa3G
	QZHcHjGzKSo2Kt2Qj4WJK/DjRD01Pn3wsNGDhda6g7ldNsj7/ygc481wjwIGjVXnHYqAE34MCIX
	shNKbAka/nROdheXutKy5+b/iJ++vrw6l+3C+AuP8tftqX03RfRXPEbML+Rm3evUlJVhpYDCo3S
	hQdnViQWWB1Ss4JTRR4CEKaU7yTc3xX4VWJer/2VPa0r93got7xDPuF7TGfIvOS6O7cMp6OzHwO
	dcnSdWvpmNdkhUZ6pvnHqBWYWrkoWLcvLkS9edeZjBySrsAcuV5CfyBHs=
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546831f8f.17.1797534114659;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
X-Received: by 2002:a05:6000:40cc:b0:4e8:fa8c:7b77 with SMTP id ffacd0b85a97d-4ec1c92bb30mr5546778f8f.17.1797534114173;
        Thu, 17 Dec 2026 11:01:54 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eca70db00bsm3867245f8f.1.2026.12.17.11.01.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 11:01:53 -0800 (PST)
Message-ID: <6b5ebc6a-9aec-4cb3-a797-d332bec6343d@redhat.com>
Date: Thu, 17 Dec 2026 20:01:52 +0100
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Bluetooth: btusb: Fix broken HFP over HCI data path for
 Intel 8087:0a2a
To: Luiz Augusto von Dentz <luiz.dentz@gmail.com>
Cc: Zijun Hu <zijun_hu@icloud.com>, Zijun Hu <zijun.hu@oss.qualcomm.com>,
 Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
 linux-bluetooth@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org, Marcel Holtmann <marcel@holtmann.org>,
 regressions@lists.linux.dev, Kiran K <kiran.k@intel.com>,
 Adam Reeve <adreeve@gmail.com>, Jakub Kicinski <kuba@kernel.org>,
 Willem de Bruijn <willemb@google.com>
References: <20261215-fix_hfp_0a2a-v1-1-c9462f4592d7@oss.qualcomm.com>
 <24b3c354-8d55-4d8d-98e3-1ce91e572f55@redhat.com>
 <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <CABBYNZKUhAXdLTjNWDGbdAo43nD5=c_s+8HQ56LjRxoE_L-nxw@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 12/17/26 19:43, Luiz Augusto von Dentz wrote:
> Hi Paolo,
> 
> On Thu, Dec 17, 2026 at 1:37 PM Paolo Abeni <pabeni@redhat.com> wrote:
>>
>> Hi Luiz,
>>
>> On 12/16/26 03:31, Zijun Hu wrote:
>>> Broken HFP over HCI data path is also reported for the Intel btusb
>>> controller 8087:0a2a
>>>
>>> Core spec requires [Input|Output]_Transport_Unit_Size of
>>> HCI_Enhanced_Setup_Synchronous_Connection to be 0 for HCI data path,
>>> but this controller rejects 0 with "Invalid HCI Command Parameters".
>>>
>>> Fix by setting HCI_QUIRK_BROKEN_HCI_TRANSPORT_UNIT_SIZE for this
>>> controller.
>>>
>>> Fixes: 3efdadae3a25 ("Bluetooth: hci_conn: Fix SCO/eSCO Transport_Unit_Size for HCI data path")
>>> Cc: stable@vger.kernel.org
>>> Cc: regressions@lists.linux.dev
>>> Cc: Kiran K <kiran.k@intel.com>
>>> Reported-by: Adam Reeve <adreeve@gmail.com>
>>> Closes: https://lore.kernel.org/all/20261216005717.114512-1-adreeve@gmail.com/
>>> Closes: https://bugzilla.redhat.com/show_bug.cgi?id=2596766
>>> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>
>> This fixes one of the few known 7.4 regressions. Since we are closing the net-rc8 PR
>> right now, do you have any objections if we pick the fix directly in the net tree,
>> with your ack?
> 
> Ack, please go ahead and pick this one. I assume the one from the
> Fixes tag has also been merged for 7.4, right?
BTW the fix does not apply cleanly to net, because we don't have:

	{ USB_DEVICE(0x8087, 0x0a2b), .driver_info = BTUSB_INTEL_COMBINED |
					     BTUSB_BROKEN_HCI_TU_SIZE },
//                                          this ^^^^
	{ USB_DEVICE(0x8087, 0x0aa7), .driver_info = BTUSB_INTEL_COMBINED |
						     BTUSB_BROKEN_HCI_TU_SIZE |
// 						and this ^^^

are that somewhat related fixes or we can ignore?

Thanks,

Paolo
