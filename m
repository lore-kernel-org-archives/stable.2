Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798469152;
	b=2LIOaAEdXE8py4ZJQOA0LSeTJrRykXUI4UX7HAeZAL8QMJVEsjJA9TJWnIeBlsk7Edtd
	 vauAyinSNanTnDgvpVwYm1GlRIjZd4d3ErTZVrfkbE8cDllbaI0b1ShdOeU2CxdnsIg0v
	 ahQKQYmNVwYJao8uvKlcDRi4JJulQ1pygmP16erGO1ZMyKvtPst6p0r/sRuK4ga98bVLZ
	 TG4sFKAX7ETX/tUnvYqcU67BWBkoguUTEp87sGTp0AQc4A/0eEhFxMyX9RxIoDrV7RyhJ
	 a3F24G7bN676EGHU7N3a4asBmpimfiXkjI37B3nfdOqUM3cJ7lWpsWYuZP47qXKHIFw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469152;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=Odbf1fHj73fEgzFJg/KwC3NXkfuL+ntIyuqTd8DmNlM=;
	b=C9q6YDJYRVUeZ8SMLxc0XdnSm4nGciktA4i9/5XD71aPQW5GNoqgVwLyxertRFWqbCqB
	 WWdJ4DvzZNiQdOU2EFCASUwEJ8rP01F6gwSzErDiDlIlielCyl1XlxpvXCel7nWh2oiUT
	 pGQ1cvyYCKruJYTm5xebWoN4BACFyV28SG0N/msRx3TvG10pF4KhKgVcfXQEGN7gbzZ4q
	 ZqzxRM9jnm6TFk25oud731feZAoTlFCMMyW2+rX7V0c7LVo/YChJA7GRkDH8lY03/JJWk
	 Mg//F8FsHHliMjlfttLSYg2q14+hYwxN6QhLmwF5hg/srP4m35Yjh1n9H7AzySCVMaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fKZm1y+P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8560606A31F;
	Mon, 28 Dec 2026 14:45:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8560606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=fKZm1y+P
ARC-Seal: i=1; a=rsa-sha256; t=1798469143; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=KhdCDvn4VAuFQ57HaTiqiaR1x0HAPQ+vPo49fvxUOzqAOVPNUV8QatX/tU9ZJIu+J1r/aNlbtXVo1wDS/LVTVs8OEo7/8j57P7KHGcoTuliBeuObwAj5ZQFQRCTxtAiptNK70mp46rr1t6pu3Bgfs5pYBZo7v5SgW+CaI0vVTNs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798469143; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Odbf1fHj73fEgzFJg/KwC3NXkfuL+ntIyuqTd8DmNlM=; 
	b=TsjJwu5dupfH625uYZaBXkJBuH6KE5GiAbCnioSlZ0HcU3fMyfBZ/uQxLWjxLNrYtH8SYHqul7vpcTx2ITJGhJjJH326tzA+r55lz13gNqQyg9G2MOZjaJp6dhMgJ+XJD03DgjHWYEPYitroJ6NAr+RR8WHOGEPxNLs5FrhglJQ=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=fKZm1y+P5LmnDiyIxlWocgUJLGCPHWhL2XxS/Yu9klWHqDX3ChnZK8HYsm8uBNL8h93kHhZrRvjqPhndtnd6lTtHsJL6jJOfoc+nCcfR9EjXnEaQMDQB24ZaUjE4MsBGGmq0vsgMeGczpb7yIpQppsJoSXiBQVBwbmM8lOVF9F68GtstgxTha4Np6STp1QsRe2UK5ZXLf329C2h6dq7WmW9n67rfGgi2CsnQybxDqTtCRUkE7pQkNSfihBNksOv2ExwtWNiXWOY6IJHm96U6qHUcpONWa0qEHj77WxBGT6AtOOnPN/Zvy9MSiZYLAaYzb1QENKuaQ9UEdlGQuFGL4g==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=Odbf1fHj73fEgzFJg/KwC3NXkfuL+ntIyuqTd8DmNlM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798469140597971.6336006537899;
	Mon, 28 Dec 2026 06:45:40 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] platform/x86: lenovo-wmi-gamezone: Init lock before
 profile registration
From: Rong Zhang <i@rong.moe>
To: Hans de Goede <hansg@kernel.org>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Mark Pearson <mpearson-lenovo@squebb.ca>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
 Armin Wolf <W_Armin@gmx.de>, platform-driver-x86@vger.kernel.org, 
 Punnay Sharma <punnaysharma805@gmail.com>, stable@vger.kernel.org
In-Reply-To: <20261228105659.17254-1-punnaysharma805@gmail.com>
References: <20261228105659.17254-1-punnaysharma805@gmail.com>
Date: Mon, 28 Dec 2026 22:45:30 +0800
Message-Id: <179846913056.172467.10461239765721516021.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Punnay,

Thanks for working on this.

On Mon, 28 Dec 2026 16:26:59 +0530, Punnay Sharma wrote:
> lwmi_gz_probe() registers the platform profile first and only then sets
> up gz_mode_lock. But once the profile is registered, a program can
> already read it, and lwmi_gz_profile_get() takes that lock. So if the
> read comes too early, lockdep prints this and turns itself off:
> 
>   INFO: trying to register non-static key.
> 
> After that it cannot find any other locking bug until the next reboot.
> Without lock debugging I have not seen any harm from it, because the
> lock is in zeroed memory, and zero already means unlocked.
> 
> Move spin_lock_init() before the registration, so the lock is ready
> when somebody reads the profile.
> 
> Fixes: 22024ac5366f ("platform/x86: Add Lenovo Gamezone WMI Driver")

Cc: stable@vger.kernel.org
Reviewed-by: Rong Zhang <i@rong.moe>

-- 
Thanks,
Rong

