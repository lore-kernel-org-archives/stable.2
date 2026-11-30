Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017347;
	b=jN20VBPGbWYDxE+/Ff7oj/UaUFcL8YH+l/mwLWhy/5Hwbw4SXPaNaN55/VaPRMxZwTT1
	 iZfeRvvs3gyLwQxVR5nwV71Ft0aE/SRFGBi/rwgjji6DyzepQSi3Z9711Yhax734fBdko
	 Wi8L/irq+pYD3ev2fQQHKk243IC4tHgdKpjG59IAFVI4eQ3oCdU4GHJTWBXS36VvvozhI
	 uwXh+3ISB1Tipqf0272FRt9PsDl2/8vGttiacrv5Byz+0EMvpj7lRJkLcqtrK0/mS+RDl
	 4JeXllSXIWG+6k4oqGuoaJZm/Hj/Z8/Wgz8TFOsLtvwN0KIfQvF5yDTueQlCEh4Uysg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
	b=J6PeEGK2fZowDeMwvBxWj5GBx6TlCW9Fti3NG9jmgnC4jRz9KNa7w0Kzm6cDOWoml0ka
	 09NtV3bwIuFWEfat3eTebdYGj3bLjmOpUTyTmvyTZTkBzvYVLqj3vD8kFY1CD1s8QuyMb
	 iotRK1E+vOif7jkZFs2PYsG/VA137eHqUVBIUp7jTDI6/62JT9LwqdjZQDdz01KjMIhye
	 Qvrti6u1s4Tm9a7sLfKAZ14DvjN5HrEzh8TRhqzK3Ng790TIi61avMinDpkqAoO7piLTN
	 jB7M1g/riYL/h2coGTlGArTH+IKY+WvT6/gFYKfTMJvSx5WaDca/I4Vz9uRvyVLnwGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhmPaKHT;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD537606A31C
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 05:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD537606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NhmPaKHT
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38190551625so19065402eec.1
        for <stable@vger.kernel.org>; Sun, 29 Nov 2026 21:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017346; x=1796622146; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
        b=NhmPaKHTzhqplw+qhSwCIGSLIf4oYJ4neFD8+6xJXtc7/CcL48E6q8I142DGeC9R7O
         ep2u/MEV6Wpie6WObv9wz/e85IBbDLGYHW/AX0SWqAXPbxPaFBlQsoMl7ySPKptTA0PK
         6RmtCnjerrb9tqtpkIG5yjCKnqsqiQnJq5uQQynk0oDhSRM9kdVsVvl9YhepWe0A4rv0
         4z1KDZlMiUsYyj/sA5W32Bfi1YbaoDlg803ASJac0A87si2wHO9ssg01bgVf0HYFD+KC
         dQERAlmoP2IPEidOmJMqXVV7xZiZr/TlOBQbEOOknlCjVRZiGR+9h8SLU2d/SaQ6jwtk
         1TvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017346; x=1796622146;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tkxKA6dOvt1pPcrXysqUiEUhbAuKRRFHkvxFhILvGrM=;
        b=sqRao4gT4VkiOl9gPgMmouJ9C8Zwo05eg4EcG5D1eFlaoxx0YDa5AxLGNkXTc0e+Zz
         daCYEzW7yJ9eLRVYnK0Xs3wIz9XpCX9a27uxAaIbBQykuGemvSWpMxCFoPGqiSQ4dPF/
         zd/4FqRcrbK/uHLvjgfMhQWl1oBEVmPoJLLZaCmxpqJEXgj8uG8gycYwQKoKhmxuxx/M
         H2kqa3uZPzaIhkkXLZB7mqEoioDSahDHEuaozOSAnEk14KpHw7ArEzhONkNhVtvA9aB+
         vmcCbheDG7a+iLXjQCIXSO1DTXKPiNKiW5SV8ftcGTmPvWOt+zs7Vznf00n9aQnQxbN/
         WqOg==
X-Forwarded-Encrypted: i=1; AL+hErF4pgrB0KbHoewBfmoNUhXBvvIlnmOgPfUjtgZNExYT1vsHxu89IpFb/9yQ/nY2TMYvpDfk+MU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Fwd4IFiYDD42la+Y6dw8/38N7NMMHA/gN4aV+iymM8AWviESC
	vuc21T47FeXN6PnEBkZc9jr8VMuVaV2KlGV5KsELCu+pAs6wcUAW+JnM
X-Gm-Gg: AZFdTZfgxCVE8xHrcEUbFgX4rYZRtz77L9WR1TDscSDpZG0DWgPd0R3OV97c3T2F7LR
	H3Ic7gLObEYvH5YL1Nrk6I0l5aGqfik7ZZEdP7PUBR2futBLBZ9Urfnd786Cyk1mdX8cGCr9FPS
	GJJMdrydELnp/66TmVrn6tbzCE8/plKWCAk76Thls5O0anp/oD9YLfErONcOEGqUCsr2ZEJtF+w
	x4xN6YozDuSEwssnKGJCyX9RXKkktLI8LB6OpoCzAyJBLjl/3/OBMjgUUp0t7htPDqkCyzqgemP
	MXHZLyJDd5A4Tzab4MrprDWi3jQzYqfK8i/EBBALgCA0oau95tHRdfIMIfSaePZXNA8ltQfYTQl
	wqfJCMDduzJ2FTL0TBJ3RZ0r7prYvw9jWy9/xTN4pXmqQMzklLYYDw0sWyPKPm5N7/KuO7wwgTj
	dW1IqfqOQwHzSQyKCTtUUjTdYWlPvJfDAiMs5eUtVESsCPBzXHj3NHuraO4S1WWbVcRNyBh563X
	bIqrIPMt3Td634cG6wgacMSOtSqxr7DXNBeghY+efakr9p1lcp1G+//l2B+uzUPbKB5QnlMqdsO
	Ynu2nrEwLKMeuRk0BGTD5zT/VEjZiA/GQb7H+6kYTE1L92xBAtvWb5mX4F2k+k7YqkPNWQmktmH
	MgaLJuOwpvu063A==
X-Received: by 2002:a05:693c:8209:b0:383:e7af:c28d with SMTP id 5a478bee46e88-3856f14d5b2mr31300867eec.9.1796017345877;
        Sun, 29 Nov 2026 21:42:25 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386aaae4960sm63425803eec.18.2026.11.29.21.42.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:42:25 -0800 (PST)
Date: Sun, 29 Nov 2026 21:42:24 -0800
Message-ID: <0e7810d2990a7f37c931dc75ff0104ba@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Vojtech Pavlik <vojtech@ucw.cz>,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 01/10] Input: adi - prevent off-by-one write in adi_read_packet()
In-Reply-To: <20261127201050.3532488-2-lee@kernel.org>
References: <20261127201050.3532488-1-lee@kernel.org> <20261127201050.3532488-2-lee@kernel.org>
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
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Lee,

On Fri, Nov 27, 2026 at 08:09:55PM +0000, Lee Jones wrote:
> Compare adi[i].ret against ADI_MAX_LENGTH - 1 so the pre-incremented
> index always stays within bounds.
>
> Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
> Closes: https://sashiko.dev/#/bug/linux-951334ec-a996-4dc4-a03b-d7e6f716e5de
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

I already had a larger adi rework queued locally (including this fix),
and this patch also does more than strictly necessary by reformatting the
unrelated "else" branch, so I am going to post my series instead and CC
you on it.

Also, there are barely any systems left with gameport adapters, so having
a rogue device attached is not a practical concern and we do not need to
mark this for stable.

Thanks.

-- 
Dmitry
