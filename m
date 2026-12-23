Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798034542;
	b=r+qLKogvW7TrGGnEnTlCp0siyAtRYH1WgvUwBZQX8pUMDjKPCqroPvq+wguEmuYxDVVU
	 6atDSFiVYfTttJIfLXFSJ199PTYwywudlu8eM4nvEIZa6EA2lfhUxR6bfAYM7Q08I9MFw
	 z+iOHY8nRzzPZ0jt6VQXkwlxnJgGzyZpDxlxT0TejErkgv9rvtm0vPpe8xmTcqrDinC1o
	 7BFACyzydMLdTYc56UhliWrZm9tsbN0UT7NnCCkEfVeUHWK2kWBENbMyGoSw5KunUH/O1
	 1RhFeHJ/9Iq/tql5n8umA1nJwT6rWH7AR+Uym4KgREL7m7nBQKCUU9D3s93m02FKMUA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
	b=PmujKlGup5TEsLVEgKGxybd4bmErJMoFjlhdY5o09/d5SkK/kzMdw7jDZPOgMyqpBd1S
	 MPifzOXOItQwmlb2rHLh5RROUFzNAzhl19gCWJvDwbSdYZ2x5WNNIOY6yu9nYHg6faXf9
	 EdPYmnz63opAJNe4BjxC3lxd6vZrqlI/39yoEA+emCVzMtdFXOaJFypOXjMxsJcdohEV9
	 w55vGYZDqb9vIODHXeA3Wv5W85AnSLoG00RguvP8NjnfNx5oEr+kGUJqXs5gn+GiYpqVe
	 4el6ncIeZeJ6T16xcPTTKVFM0/e3F+/En5rHSmGHNW7u2fUgHV41QM9SACnupQ3IoMg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VRAlTM4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D33CE606A31A
	for <stable@vger.kernel.org>; Wed, 23 Dec 2026 14:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D33CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VRAlTM4h
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f721f49a7eso11690465ad.1
        for <stable@vger.kernel.org>; Wed, 23 Dec 2026 06:02:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798034541; cv=none;
        d=google.com; s=arc-20260327;
        b=p6LQWe6k+dssEVvYKguQ7PSDw2xhUuSeVecWJDfICAIKDpnZ9DM0YCJwmTS2VedkAw
         XUezhkmDxUemCZlKyqh3L8Pt8XIoNSHWDpOpsNBJyKf1YjUxw/3VUXkGTWj6aggM0PfE
         iPSRCNpYd0x3yLwisuo44WApeXopxM1fnfLxJde7IYnv7otw8ozju2rMPNZG3+ye3yza
         lyJ+KRqBc54sjcwhErva54Qz4LPBzQldckVxpzrCy7gt8DIBeIXw8wnPnQ4sZqY2Rj26
         pWxK8j31r77yUcwM0YDTh1ahfsUllzgogM0+InF0Q6ADNx/lrK0aIba46CjJEidPaVKO
         BSYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        fh=FemZvG+d5HCtUj0aGTVxF1M29ZIzdUyyfVu9CShg/qM=;
        b=R2Ew5I82q7Jwg6wW3965qBPqtS6oLyZvMfyBPx0jQyO6guHDmWtE30DI29baAMx+y4
         cmjhKDVmRif5coENfNHCQfzqCQVUkQrqiczvGTU0mU6QZXKHuxo8Bv9nzBoo2R7RbD7Z
         4MyxaUSe1njg46dTzpS31cfFxowX7fvmZ18PLamL5+4/hbYZxaX20PK9fXCgdZaXV48Y
         pfyCQp/KlJxbcm580+OUlFq4yUZ7pZa95bzNh6tOWl5au/9bXY95KzOkaW8FxUnstPR/
         puU/1J5bMtmaGv9Ucl6+KcoqC/toRhLiJy1nE8Mf113kW4iRUZMzdkJjMeC3k0qofEcV
         lUWw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1798034541; x=1798639341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        b=VRAlTM4h704qtCVzPtYJkok87Smskmms5ts0h4fH2u1qlTTYrmGMmxRrU1xMUUCuq2
         txpWDuaE8yzGt2OBs20atj1yTI4oCDnNKpI6RNYOEraQz8xROf4nsVBO8lkCTuQ9CZe1
         6pyDQnoviY+UHVyI3TEGsCy8kpB4RRYM92YiY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034541; x=1798639341;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ikUl/4vyTpUkxeMgHaZS1BpJoukei6bAaqD1gdEbAI=;
        b=i6etTEdobBOo42WflnxCAKHL3v1d6QkEo3tzmMgK75LD1IyastrCthy9WMWgR2u8yR
         DGrybeIeOCZfuGqhLVDCyfwahRtcBCId30nFZCM5fyeEU7Tjp1+OldDgsCGUoubd0Wh4
         WeXMgt92CDJScjOdSsaL55khTMWXlL3JyH7JUY+L9pDy/EQdOpfnsu/OBQG/J2u/vxIy
         /v7OB/ZKzPHhKbj2KvQ9aw58EIaIOV+uKGW3CRG2Tk6rrkk/yTx+OalqMV3bPbF0d/zn
         1/8bKTcqm2uB0sEWjpWBj7rVSWzb4z4rwjSiWkHNXcgaZEnwJyKJ8tkm8nWdLSkMiGKD
         1Ztw==
X-Forwarded-Encrypted: i=1; AL+hErHG8cRwofJqgUND7/UAK80LURtwbAAVRYCad6IpgesQGq6z032lGX6WRFu1H0rvbyQasQ99B3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1ETlQ+NWWM5yLcBxgBcUuD+9kI47W0hABdcGWu4KSa+sh3T3R
	Jdawq7zjupwd8PJf7pa6AmbTJwhbIiRXjQsRpF58YzLdqXIca3OA9ILzKTR7HxTZkYmxAUyTXRS
	O0C1UONTie9UVizj9pL4a+IqcoIIDJHfmCK9MqjL1
X-Gm-Gg: AZFdTZffXS1y0ysbdlXzk5WFN60wlOWeIA1/hyGHH6mdEpMqsPrE8KxGNO/8j9z3oL+
	eCblVb0xIpSXfYEOb6WQSEMuDKFYFLsBK4S+zwOCiet5nYGjvV0bHE3361NCzxfjzUDq4fEZ3pf
	fZplxNVcIVeLHgqgCHw7nnECc+T9kmwIIX5bYR8eIFLI7mNhsQfO+p6o96UToLJ/Kj1uAV1W0gZ
	YL3jPbqiLHllYcC0GD4zDOQLvvXUQ8mWyQe7CYTtfBHc82Q60gXAP2pd8ez+DhUAMAXogK9B6eJ
	G61Wl+CI1Tbc5Z687wvnA8ln9xlNbn9LUlow/8JR9ZIgvrq73OsDtT1G5aAoPPZaapzcI9WKvFW
	nZHtK3IniMxrRFVsF3HmeaFD7V3NsAvjx7kTgx1gX7eXvy2ZliIHbKOR7cqgCwskNcVZuGXPwog
	g35v6HdMl6vFQX5A==
X-Received: by 2002:a17:903:2f8d:b0:2f7:349f:a766 with SMTP id
 d9443c01a7336-2f772395afemr45428975ad.33.1798034541248; Wed, 23 Dec 2026
 06:02:21 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219062051.2858761-1-acelan@gmail.com>
In-Reply-To: <20261219062051.2858761-1-acelan@gmail.com>
From: Andrei Kuchynski <akuchynski@chromium.org>
Date: Wed, 23 Dec 2026 15:02:08 +0100
X-Gm-Features: Aa3M54ompxbjgxMrBBKt1sYCXnhzUkqaNWNfVnH8uYkGOowi7X4orYP7KfsfRWI
Message-ID: <CAMMMRMc7Ozxnk9mm6vKae5xhHYZYK-t2Cvu1Q2F4PCF50rFmyQ@mail.gmail.com>
Subject: Re: [PATCH v6 1/2] usb: typec: ucsi: stop connector change dispatch
 before unregistering ports
To: "Chia-Lin Kao (AceLan)" <acelan@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Amber Kao <amber.kao@ite.com.tw>, 
	Jeson Yang <jeson.yang@ite.com.tw>, Yaode Fang <Yaode.Fang@ite.com.tw>, 
	Benson Leung <bleung@chromium.org>, Hsin-Te Yuan <yuanhsinte@chromium.org>, 
	Jacob Riff <jacob@riff.dk>, Johan Hovold <johan@kernel.org>, 
	Pooja Katiyar <pooja.katiyar@intel.com>, Guenter Roeck <linux@roeck-us.net>, linux-usb@vger.kernel.org, 
	"Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 7:21=E2=80=AFAM Chia-Lin Kao (AceLan) <acelan@gmail=
.com> wrote:
>
> From: "Chia-Lin Kao (AceLan)" <acelan.kao@canonical.com>
>
> ucsi_unregister() disables notifications with a fire-and-forget
> async_control() and then, for each connector, cancels con->work,
> unregisters the port (draining and destroying con->wq), and finally
> frees ucsi->connector.  ucsi->ntfy keeps UCSI_ENABLE_NTFY_CONNECTOR_CHANG=
E
> set throughout, so a connector change notification delivered before
> the disable takes effect still makes ucsi_connector_change() queue
> con->work.  If that happens after cancel_work_sync() for the target
> connector, ucsi_handle_connector_change() runs against a port being
> torn down and, once ucsi->connector is freed, takes con->lock in freed
> memory:
>
>   CPU0                              CPU1
>   ucsi_unregister()
>     async_control(disable ntfy)
>     cancel_work_sync(&con->work)    <backend notification handler>
>     ucsi_unregister_port(con)         ucsi_notify_common(cci)
>                                         ucsi_connector_change()
>                                           schedule_work(&con->work)
>     kfree(ucsi->connector)
>                                     ucsi_handle_connector_change()
>                                       mutex_lock(&con->lock)  <-- UAF
>
> Clear ucsi->ntfy before cancelling the connector work, so that
> ucsi_connector_change() ignores the event like it already does before
> the Connector Change notification is enabled.
>
> Do it under ppm_lock.  Every command the UCSI core sends runs under
> that lock, and ucsi_notify_common() dispatches a connector change before
> it completes the command, so a connector change reported with the
> completion of a command in flight is queued before the work is
> cancelled below.  This also stops the disable command from overwriting
> CONTROL in the middle of a running command.
>
> Backend notification handlers do not take ppm_lock, so a handler that
> already passed the check can still queue the work.  This patch only
> narrows that window; closing it needs the backend to quiesce its
> notification source before ucsi_unregister().

This is why, this patch looks more promising
https://lore.kernel.org/all/20261211161608.1773-2-tvlad744@gmail.com/

Thanks,
Andrei
