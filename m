Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026441;
	b=I+494aitwrNQsfI6PcnXzcMJuizvmIaLHS+Xd5ICyF+okQ+0/kAj68BajN39jeVVDtHo
	 LTPX+T6r4F399oV+891Z9HJQnY/gDf4AhN/OIUG4HbTN00e8WEJRYcDPo6hVG45GFc7Xy
	 M0+4k9Exepp7Qd0jzskZDdK3FxaSupLcwVKv7xGt6dS088iPoGIxp+orFJTZm4cECElk3
	 NLSjswGZwaf1VpLGyWHWDoMwZvODJ52XIy7tPogq3xJjlKKn04k3WzaKWPUAjeax7kNGp
	 xvBA/E2eucGBEZEhRBOA0o2+2N5dcnnYMrkKLq/P3Sjb+lD8ZocLh2Hm3vIFv0V6yHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026441;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Subject:From:To:Cc:Date:In-Reply-To:
	 References:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=2sYj3M0Pohxb9BVznlCTItKzZFJfQ7hJ1UXrKG7vOYL9bcxw98pupkiSOmGzxNQs4qeq
	 HDg3TreTYBKaiKR2OyYEsayUEdgLASvZcvLhS09MWBJwtwHkWNweHe/G4IzHjVDz6Ht3T
	 FkGErVZzX6LCBq8u+mt7SukdA/OtEjj8myVyJucbObnu5QDgLVH8J4H3oXqVaMR3AMR5w
	 Jr6hziO4oXJ95KqqQ9Jao29pHF4Bza0z92/b6JvTieahn3l3HRf3ApHeMPp6WJQSKVWVe
	 rXaKr0Qax5alVW0EVNAb3Gi/I0JzviTdIrM79k6JtjsWpBgSLFJXlSdMLlmYN2P2lbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h3kuJKSo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PYQT99x/";
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C07606A329
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 08:14:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33C07606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=h3kuJKSo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PYQT99x/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796026440;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
	b=h3kuJKSo9J4MsA7bEkcBXHGr57tynPwZnwAgeS62x0/FUCMm4JwDf3v2Q+lYdS2X5Ej9UB
	F848eP3Y7F3IeVhNRNXTXYFzsthhp270yMw62Q0RKpX1wfztXMh0oIAit7TFq6JN1Y32o/
	QQ7sKKv1UfZBsJkLHeOBFrtaONv/fak=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-65-nUobmalWNPetTKC4gsXq8g-1; Mon, 30 Nov 2026 08:13:56 +0000
X-MC-Unique: nUobmalWNPetTKC4gsXq8g-1
X-Mimecast-MFC-AGG-ID: nUobmalWNPetTKC4gsXq8g_1796026435
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-49337a224a8so6198278f8f.3
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 00:13:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796026435; x=1796631235; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
        b=PYQT99x/1x7B/kd8VvRH9APKwhRcib73R57RF5E/BwGI0LO6TafzCa0Gpj6w3z/wjf
         +xna4x1XmRIkUVRD/hYX+61/5CE55bSb8/E5dYL8ZXLwPhojGItJaVNJMEXYH8uupUkX
         Fc1E0PucYUK/EP8ccSJU6m+R05lnJlNcWw8LgR3qeGKPi+N5vYBkEPtG68i9OXlWp8TS
         PdIxhHcj2kJajjrkSW5ffhtKLO5NcPK7KXM/gZxuaa2yrdLfC7g0ppWaobtgZyIYb/ls
         yqY5UghH9HhJRbzEMXW9fYaIbB920SVpyT4PPre2JYne9RvzJr72tWQt4slsGOLBPaWn
         nMAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026435; x=1796631235;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :autocrypt:references:in-reply-to:date:cc:to:from:subject:message-id
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GI67NFo4gGvPtJJ63a155tiuImqQ5CGlBasl2fA6Bxg=;
        b=xnycVv6ZbVq4G4HzdCtEFzWd6jxCjHMmYOszuO0R2qiGRwloSybH28B2hKUEZYChiz
         wnt4g8W+KJOfVDXR1V2GYEBac8C3T+St4BOqfAd8RwTV1S4YxcGaj/FiGUJIUrBuu6PD
         0up6StDncOvOWIzwvA1Hd7rrc2NePngMQW+iVtDxL6F1x3BSX5FemTXxy+SoURdopNyL
         8nNfhCwBxHr+8zG26qIFpBJH54vjvazumdcT87mYAsQ7qWJY1tRfNhnPBVBZrv+VdLn8
         RA+0PSuasgjEKQpIn4WaVZXe1oSr0W9kRhxgUCToJa/5wv0wYsLR3mW09DtHQOcvpXjr
         MUcg==
X-Forwarded-Encrypted: i=1; AL+hErEKHCRqbsqU5W2kwnnhNWTbpqzpKGssGP3YJkCzVsHZ7sorDFy98nw48LAuYV0KqGUrjVC0d4I=@vger.kernel.org
X-Gm-Message-State: APuU4Z99Lps0uWAvZWGwfgA0gstmwLDQ3hyeoumpTHoNBKMAcpnI5/vq
	yjQdaYezp0iMLiZm4QfAHyNzYHdhkK22TxBG/fwSSdEOTFijLt8CAUDOMmxAcPaqbwPSD/41xc8
	1ZJB5QsXQHwNXFOcObomnGmSu/iFsN+Vmqzjx+PhYuikyhFePUWEY768w+FKe5DJEvZXe
X-Gm-Gg: AZFdTZddVLQuEAiXNkNWYjCKt1bButv7uSr12E4uOOisMaq0xHeooiUXViJZXEQ1xf7
	qrsqlq1+mEg7G3x1V9RgR4UwJGxaGp4lNs9tRuMBlYs+U9j2n68ZbE1nGIIewk7uCVdZiKQUs7z
	q5WdLzzF7O8Z+p4yIPNM4jl2Y+qXj7o6+R+eQDuusG9n12u5tYRBgmfFeJAfRXKXaE41oRk/4Zl
	DblRgwBFc7QWY6ehc7eHwfRDtWz22btsSeUGmAKedU0e4rnjHrbu78NZ+3cliPzitIQHYmubkz+
	TJa88Y2Eoj9Lub64qPXvU8JzJi3CquQrjVmBHb5Tgkudnmwf25HJGL3/CyalTRpdTDHh31dKJBU
	LJK/7rpLvWnUliEAAFThSspK49hsNvAf0/ItICaCpVZyww1E4mSFY1LNn6hvNCXbcZ6TovQmh+0
	j6Xw==
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885905e9.26.1796026434894;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
X-Received: by 2002:a05:600c:4e0d:b0:4bb:5f07:10d7 with SMTP id 5b1f17b1804b1-4bb8882445cmr608885615e9.26.1796026434571;
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Received: from gmonaco-thinkpadt14gen3.rmtit.csb ([195.174.134.236])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853b2437sm1257726705e9.13.2026.11.30.00.13.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:13:54 -0800 (PST)
Message-ID: <97835b29ccb9f9d0e504d38e2b10a2a2eb123a30.camel@redhat.com>
Subject: Re: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
From: Gabriele Monaco <gmonaco@redhat.com>
To: Karl Mehltretter <kmehltretter@gmail.com>, Steven Rostedt
	 <rostedt@goodmis.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
	 <mathieu.desnoyers@efficios.com>, Nam Cao <namcao@linutronix.de>, 
	linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Date: Mon, 30 Nov 2026 09:13:52 +0100
In-Reply-To: <20261130005328.11709-1-kmehltretter@gmail.com>
References: <20261130005328.11709-1-kmehltretter@gmail.com>
Autocrypt: addr=gmonaco@redhat.com; prefer-encrypt=mutual;
 keydata=mDMEZuK5YxYJKwYBBAHaRw8BAQdAmJ3dM9Sz6/Hodu33Qrf8QH2bNeNbOikqYtxWFLVm0
 1a0JEdhYnJpZWxlIE1vbmFjbyA8Z21vbmFjb0BrZXJuZWwub3JnPoiZBBMWCgBBFiEEysoR+AuB3R
 Zwp6j270psSVh4TfIFAmjKX2MCGwMFCQWjmoAFCwkIBwICIgIGFQoJCAsCBBYCAwECHgcCF4AACgk
 Q70psSVh4TfIQuAD+JulczTN6l7oJjyroySU55Fbjdvo52xiYYlMjPG7dCTsBAMFI7dSL5zg98I+8
 cXY1J7kyNsY6/dcipqBM4RMaxXsOtCRHYWJyaWVsZSBNb25hY28gPGdtb25hY29AcmVkaGF0LmNvb
 T6InAQTFgoARAIbAwUJBaOagAULCQgHAgIiAgYVCgkICwIEFgIDAQIeBwIXgBYhBMrKEfgLgd0WcK
 eo9u9KbElYeE3yBQJoymCyAhkBAAoJEO9KbElYeE3yjX4BAJ/ETNnlHn8OjZPT77xGmal9kbT1bC1
 7DfrYVISWV2Y1AP9HdAMhWNAvtCtN2S1beYjNybuK6IzWYcFfeOV+OBWRDQ==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 2026-11-30 at 01:53 +0100, Karl Mehltretter wrote:
> Enabling the wakeup monitor without the sleep and pagefault monitors
> breaks the build:
>=20
> =C2=A0 kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL=
_ATOM'
> undeclared here (not in a function)
>=20
> RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
> with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
> wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
> rvgen generates for LTL monitors.
>=20
> Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
> selects RV_HA_MONITOR.
>=20
> Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
> ---

Good catch, thanks!
Technically speaking, the issue was there way before the wakeup monitor, ju=
st
other monitors selected both LTL_MON_EVENTS_ID and RV_LTL_MONITOR so it cou=
ldn't
show up.

From stable's perspective this doesn't make any difference so your Fixes ta=
g
should work just fine.

Acked-by: Gabriele Monaco <gmonaco@redhat.com>

> Assisted by an LLM.
>=20
> Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=3Dy,
> CONFIG_RV_MON_SLEEP=3Dn and CONFIG_RV_MON_PAGEFAULT=3Dn. Without this pat=
ch,
> kernel/trace/rv/ fails to build. With it, the whole kernel builds
> without warnings.
>=20
> =C2=A0kernel/trace/rv/Kconfig | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
> index 9bfd429ff..24a400b83 100644
> --- a/kernel/trace/rv/Kconfig
> +++ b/kernel/trace/rv/Kconfig
> @@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
> =C2=A0
> =C2=A0config LTL_MON_EVENTS_ID
> =C2=A0=09select RV_MON_EVENTS
> +=09select RV_LTL_MONITOR
> =C2=A0=09bool
> =C2=A0
> =C2=A0config RV_LTL_MONITOR
>=20
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
