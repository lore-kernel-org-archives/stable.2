Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533181;
	b=vE0esdZqmiPaXwbjb9OGCxkySxxb20d1oedt1XMvP/k4aYaE3hiqRVooUcgHiBWXbR81
	 St92709jkZWYhpFbGLWEU/Q9TpftV81UuL1pFCIAjkVboy7Iw8B2C6PfOsWbaMK81QK5w
	 5CNwORMUN5BsqsrDttR7jvBL4nSNz7JSyav/qhz9dC4dM6hibV4Bt186XbxP0pJCuPBuj
	 VevP6Nx/FyMgMLor66ZFa3E3iiLKlK9cXi2SVJyPDhVK9zYs7hI1trFnkSSDbFq9U/JXh
	 RcfFuFbD73BDxgxniEPfMe+0gQogAfSyTzUijfbe7ZVAHajc3Z76wmMc2ndVEMRUKnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533181;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=O6SHR7YsxcDifzvGMN39Q7aAokdF+2PqX+AqvaU+IKk3eycM690PWkcn6xcL/Ikw8nNB
	 +P2f1NT+kaDs4L3IjiG48ijzJDw4HReTSJpdvJsACWre9ACamKvNN3Fd57MicFZxIoCSA
	 vfY6eHST9ywfnZ2evFd6c2w80CYA+gemgWgd9I9eDZ2GgkCFsApMF/tLuecuJzvd7Y1Bl
	 GytpXgzday3zYVfuOReSmNWONsTLthc9g9LPFx6XJNHGnQPyJKa9AV+Yi/AaYGMpV0kEP
	 0KSniukKaVJmVCnuUgW/uud9dm1M58BIzHQ/vCY1H2IqNU5mWoMr1JPQJnrLsZOyWZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OUIoIRK0;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58F06606A329
	for <stable@vger.kernel.org>; Thu, 17 Dec 2026 18:46:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58F06606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=OUIoIRK0;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=qike5uZ9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797533180;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
	b=OUIoIRK05m+RTX/7xbAYNKf98ZVvIFMnoxNf2XjfmRUDJ4jvXlZ5y9sxbnb8uBCTSi+t8Q
	H0bKfzAWrwSSkTM4BbbzQNcs1JQxTUhJGzOTW4G/Uqm6do3m6z5jfq3Q/wsDxVF7uvonRZ
	+yBszFIUvIAlR96r2sJpOxM+2C3Z2pc=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-653-y-zpsoomPF-QiQJDcyE1Bw-1; Thu, 17 Dec 2026 18:46:18 +0000
X-MC-Unique: y-zpsoomPF-QiQJDcyE1Bw-1
X-Mimecast-MFC-AGG-ID: y-zpsoomPF-QiQJDcyE1Bw_1797533177
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4bcda4c853aso963180f8f.0
        for <stable@vger.kernel.org>; Thu, 17 Dec 2026 10:46:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797533177; x=1798137977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=qike5uZ9VUb1u8sXtDYo9jxP1vjqDyBoqjKKXZ1aj3/0Y2f/FMqjQg74YNw28/6O1y
         mVLzfBR6hsXPbF3pSjtAeGkrwvbAIkNPnB78f31muYb/sla+WzM2bQ8236sWD+zWUfxK
         /89QOPZbe40jXrwvy4VNx5J5ya3I0TzfrvulAGeR+ouWdrtEBXogI7xzSor56eQWDnrK
         fvaSzvrKx2U579eu2qL1a/lZuoEF2TPpltc2D/EdSzJzy6q+C2AjbtA4IhtgLinhh5tA
         OAt76uovJagizgpJibsUkIql4m3eCnhgIT/nMtXgQLrSrh7GwoC04faaBYejuAVjtS1n
         1Pog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533177; x=1798137977;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5XZdiKfn3ce9UjQGhNn31mbc7RcIBrYSEnT70vT9eGQ=;
        b=v2M3330r1tW3ez9qUCdAu6amAX9KwPn85hM0iHO/AiWC6QWClRkLmSpItF17BYkmg6
         pIrmCIYaZoZr5F7PwFmUFt7ncMdIN7uNoIMeeZ3SD7U8LQ1HN7byjRNEIbPvlnP2+rIi
         Ijxxxiak+i2CQH9vnpKAscr6MAZBLdUk2/y4kmuX671V5ICPrxgK+R0gb/n0h/1R2iiz
         cflMfSxCuMspBd2QIDvf8IOy5Qn3BNww7LXz6hbTvkvXIfpJxxPv6b3u8DZwpo75SdM/
         g8VwqInDlhe03Q9Bck0VhuOVT4s8G0JJL0vY86KqeIZQRuc7PGO3D6xNKR/yN0pY76Os
         s4zA==
X-Forwarded-Encrypted: i=1; AL+hErFgGn9rtcEcA8XnX4BaTxC1Sux5jR7ManFomq/XCxKI2GzkNwglGWv8wUky9bFxwpF+ItczbgQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uG3s2teQuTyy2R4NnfB/HHIXG6hFNLiZdlv2raehJuWkVzhA6yd
	aV6D3arlALmM5iIcxua/A1iFdYIaXy06M7aVqrybWOyNcb4NXcao4g++X+cB+RIVbwTA3iMDOJj
	SCadCV2EVoHCyK+IXetG5HHvRcReENzBCG44qkajzD8ME22zY5m2WG7ZOjQ==
X-Gm-Gg: AZFdTZc9aSqFlsKO4hhgBKcYsygzLQoTjncPbcxNgmIKbSNuhumDHSk5BqMUAlCbS8W
	Z2vEuPVBDfm/hZTVAjojSjMdMVInlDaTV2OTK2TG31LE/CGOd/FrX1vpelVY+ctToyy3g/A+oKk
	qT8RW4rOwft0mqzp5uK+zMPGftu0w8/sbSDd9LvvVJ81AX5ak09AcN4fs8ENGzi1KzvYrE5aPv7
	DMUm8PktWZRThn9VoZdIjUIwjFFKE01l6xx7vkQEU4KTbevazVvx9yMJQgxPvuSIaVlnAkfkLaS
	GBoks27te8UlepQKqeYUDcElzTTMiI9Sp5IxIS/at5I7LOYSCMBt6m+SAOT80fKylJBHXX0Up66
	gHQ5jW7Gjc8ufl4WED6DmOq3p8/b6OQ0loSTcV85e0LjwIN0m1sZmXYUWPdtzCU8wuwPUFcLSoG
	VFiyIsvKpSdhFPqh+cLHwFcaqXiaRThhMkNKO2OcMa3omCihXRBNZuqjI=
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914376f8f.3.1797533177275;
        Thu, 17 Dec 2026 10:46:17 -0800 (PST)
X-Received: by 2002:a05:6000:4202:b0:4ec:5562:2014 with SMTP id ffacd0b85a97d-4ec55622151mr3914333f8f.3.1797533176823;
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848ab0csm15274239f8f.7.2026.12.17.10.46.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:46:16 -0800 (PST)
Message-ID: <eea30cff-6992-487a-95fa-3f6911195f45@redhat.com>
Date: Thu, 17 Dec 2026 19:46:15 +0100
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
Yes, we have 3efdadae3a252b14ca1f62b16e31a9aa7c5d30cf in 7.4-rc3

I'll apply the fix, thanks!

/P
