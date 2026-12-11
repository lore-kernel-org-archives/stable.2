Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796975192;
	b=wOSeRc9sLTf0eNdL2PTvLyidq9UeQGIhfvWcAcd+6ZWVfnjchoclrPyQSjlqWEv9eTxS
	 mU2UyAPmKbtJoNEtDfUuaXZBkaFqTqBeJ9DL6tqTNQzLHkNs88kaf4OSIIxXfXTjWNrHS
	 Qfpm6VVZj4gwNOUuMIYCvRh+eAZ0vjSqybRvvA7tSj0ogK2fMGhKdhxzRT0SPulBSspCs
	 9UhkA55/xbw55LBKCtVTXqYibwIGTQkgwsecgecN38fsKEO+QISKIri0LoBtL0hrKf0vF
	 +G7CXixQmMpETKihZECKqtsxw1wCfd+Kduf/LztviHV6DuYtOSNgrcPG29dY2IF+9PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796975192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
	b=QUWusD651Mk/Uo7Aa8yph3t5X+3dXo2LtkpoLEO/r8wPApkECu1/pHt9LdMW6zJV5c6r
	 EwnhWhLJiJ8pEUWWuIcJzjI9Rt+ox/0HtbI3xjdwlqY0h/NcFmQ1e2nYovcv/+PLDkXrz
	 IdLAWEoLhu1IRkXYZpP9sPajBr0/tVkFLM64u0cWh+65SNj3n+k/SmIT/Sigb/atQ+PRX
	 Rtwp5cHsqH0YxQ/3AN7fAiaPrJGy6sYA8a3R0BmdqDTsWQpY3tJHkCKE0AxzVF4SF5deX
	 Tlpk8lg0dI+vDMZUrg0x4YXjRB5CXAMjzmETRDxrYAsW/eay/ElH0b9LKNjlKQClKyg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93417606A685
	for <stable@vger.kernel.org>; Fri, 11 Dec 2026 07:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93417606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IyllQYKF
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b1c6cb11fso124826eaf.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 23:46:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796975190; cv=none;
        d=google.com; s=arc-20260327;
        b=nbZ00EVyRS+8o+5CI/1aldrQtCcA4sXyMZl2SCr4fJZvobnVOElY9wfJNHie5Aiw9G
         KyCQ1OZAsnABiOlYawHaA/+005RZFPBxktjn0svnPYV342XB7gu+s8K/YNb1Ee5Akr2U
         2V0kHzk5ziTF3vOq7lo8W8mshb0UhxKLP8h0fJoSJ7T13U4U+bmJmVSraoaqOlwijaL8
         06ci17uR9y3bFkfUZk/6jvKOBWEwHypyX3wahfw/qlwA/Rd65YhS+82gm8kYu79sTBf1
         oELWAJy1hceaiVBPIy7nWz6TAiATYonGg1JCMAUyzY+6xRFu+n/9mbxFPL9P3r2JL9/f
         VKlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        fh=h9i7aoQjdkqioUGTMa6vErEl/8Kk+3uFsrciNAFo9II=;
        b=rYTpcqe9MFVToFaY0PsFUGOC6MNTaLjtXHEcJxCDRUZTM3ZpnbHqf+cwiKv+DXXFSc
         SIKGDDqmlBCeQQHlXGEigveW1MJG4tCQQJJmJTf544BqFWHZeS5sHie3gymHMPT/Bq/2
         126aSfTgRf13t32kfPNYitMzOSsEH/J5QWaACFDYL5JX7vge4ghvZsaVW+pJc7afFyd1
         YoCg3EV9PrWGGx1qYyNzooeKNEp3xa8XffBV4Y/LiHc9Zv0bpT1gU0RaYwxIA0ZiPoAg
         Ziway1Z+XexgoLBIQVod0y2ENhAYnchIrFbzYgLQjV0k14pK8MUSo6rgifL93OqltjtY
         hMwQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796975190; x=1797579990; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=IyllQYKFMy43a+GqFrLhwhf+RO/c9P64Q0AcreLeCUzE9K4rxfWa3TfzYWj0/gKNJM
         sgCIEyvBfZ6fiY55dGMMosZ0AhqFZjdWNmJaTiv6sRCRruKBK8JipRXnpB/I86A5NX8r
         YGzPhRNOJSbD4OwHLPpi0FRcmAMZuGEV8PKSnL6yh6ZLABRj5qMH1S08d7T8h2zNS7Xd
         dDS28SSA5yEadbiequuwR4tdpeaI4NleWHWK4pPyNuaSoqlZUrfeRrv0+IvgBE2PlsrN
         vi6zQM/PvgNuj35CCRfRtTvwOVFKO63lzs9FBjh2N/NIzDTrfntLnz62VOsmZA0vF9rT
         o1Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796975190; x=1797579990;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=wSeAEk6tFGo6zt75TLxdGctzwjDY22rz+t6QaNXkREA=;
        b=jBwNwsHJXHBipYuTnwT/WBG619/B8VRUdbcnbtDJPQRP+yhw4/4z4iIdg5wvg168Ti
         2QbZiWyvMuynsYINfM5U2Q1gRPhzTtzYqDqHB6mHX1tYP1MHW4Fs7PXo37T8Oad8aUXG
         srbsHwFEnQnLoZdkK1/8w2hjJsl/y4uelvTYlKM56+cqftC+FjSNu6v1S5dIwDINCN0J
         ul7+3dJfUdEIJGH9N9oY3wQlO8HGuLA6PMHET1LX7TiaV5oXrkin0KAh/BEeklVYGKM1
         4f/qGjeNRub1BWd9p7+f/KSthd+pHSmSJFL/3JcN0vK0J5OTcJnVJ87BdzvhpmwOb/Ti
         n8/g==
X-Forwarded-Encrypted: i=1; AL+hErFPZsVqW1BxvDF6S/E3g6jtw8Wh1NdHWZZCf20DmY0dK2zv5DaILbwC2PRz/ctsjjwqtTDvdCc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8Xn1R34pWq69y+DYwlaGiRjHUub9gPkBy4sTcZOnnCv4bGBMjM
	ukF+T2L6n+IRntQlUMpgmtH5y3yjwmyylJ0cEbGUUCbnvhzX5scatNyXtlOQZnWfsZhm/ZuTTeI
	8i3KCq6RiTaCS8FwZsC862Nl4LxqK0/w=
X-Gm-Gg: AZFdTZfdXsY0+KxQ1hexjSmkFqxPcd/HHDNF7OIYOyWglSLXPorfE2neNpAOjrZDVfE
	/BwvQi5+hHBdBfegx5+6MaFHXpws4lmxWtaNrJRu817NBDG7EIg5MesiPtrs9hI6GExJ2P1GLch
	qNPdpv8MZBsKQOBu1KzABc6Humr5mS6iqh6+tByDezPqdDBnSbqB0IgO/YubrAdeVtuj9uEPV5j
	2UyoTu0FZlEGQ2WFCvdo//szfB6Dbt1rQVS6fwZ4zJGnNho5JQVU7O+YnRRXdBAEQHC6qsxs09X
	M22WLViWMG0eDZjsh5JpsV5QvJ0c9KaibsJrb4dK1xsXP1/GvFCfGjz9d7Qt8f1hsMP5wzNga+q
	kDlv7dg7kChuFb7vs2EPZ/2L2pr2V8naJtn72WNz8iaq+0uiJmoit5vrP9l4tSMtoaoJurpRznQ
	RGwhdUEdpSeICNg9lZBLgbGDXpClWGSOJMqFCasgWlH0FFi4aOw8HP
X-Received: by 2002:a05:6820:162a:b0:71b:e442:ad56 with SMTP id
 006d021491bc7-71c4cf4fa18mr1331655eaf.55.1796975190421; Thu, 10 Dec 2026
 23:46:30 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Thu, 10 Dec 2026 23:46:19 -0800
X-Gm-Features: Aa3M54rCcL2OsCbleTPJWjVZHAkOBzKsUTJqr_ImsoNduHrYyH3G9XkTFUKgTKg
Message-ID: <CAGEkeHdCjUngk8mc9uTkux4y=xWVs-hM2c936M-Qo94kX7kBPw@mail.gmail.com>
Subject: Re: [PATCH 2/2] usb: gadget: configfs: fix ext_prop race with composite_setup()
To: dreams200260@gmail.com, gregkh@linuxfoundation.org, nkapron@google.com
Cc: linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 22:25:08 +0900, Jaegyun Lee <dreams200260@gmail.com> wrote:
> composite_setup() answers the Microsoft OS 1.0 Extended Properties
> vendor request (bRequest = os_desc b_vendor_code, wIndex 5) by walking
> desc->ext_prop and copying each ext_prop->name/data into the ep0
> buffer (fill_ext_prop()). It runs from the UDC's interrupt/softirq
> path with only gi->spinlock held (configfs_composite_setup()).
>
> [...]

Reviewed-by: Hungyu Lin <dennylin0707@gmail.com>
