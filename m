Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796301295;
	b=X9zbNsMVPqYKuUoIcuUAno6sUPloWQxIRc9DBuSpTQHsV64p+zfT9Jom5SqyGDroIsda
	 okpEBxGBLOzGtCBzyRGDvzNp6TaWHrp9Aqr1LuzRjxgg7YtlNTkCuM3sqB5bup/NpSd6V
	 Ecynxsv5+yk+pZQZ9Ci+ykS8WO05jErq5tb1ZGlpqAuW/1to9mHjlULQLoSfmJybf814i
	 JPOoiNaC87zccO0rdny6ici9rfOmhESC2MHVj5dA4Qo1V26MF8j0yHawZl4n7XNn19l3S
	 yClI6MrmXG99oJ9N79ujuVXesnDnu0+gtDGIj+PXvaLC383vNo7dTcnDVQDnml+7tTQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796301295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
	b=OdefQMnSTF9w3th1hAWAYeQ2sSXwDtJbtdCYM3HidLcGgiTuW3hG+MMZiGP9tEI945W+
	 xR39pJ9Nzq2Y+d4en0dTAk7m+qopwn2+RvHBK9+i4vnLiZVa/vf1UGoto7mJhKmha5MPa
	 2H+sVJFmmGVODY/0dMUrzUV7pG6wJOfUeGm0VF1vU907LOYYTvvw4SjeBeh8TIsJiAcxx
	 /aDl+p9Q5t96nwkNyUm3mC/PpNz8zs2ZKcPyn8sMDUDL/xF8/z/WGuuAbUo0yBP1XLUgs
	 AUrxg8OfeyoPCmFwhthK8fq+apZ2FO4qYhC3bf7MXP1WkveibkPl1xFH6RDtpc7QBIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpvgizdk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98CFC606A33E
	for <stable@vger.kernel.org>; Thu,  3 Dec 2026 12:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98CFC606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpvgizdk
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c3596f18a8so390639e87.3
        for <stable@vger.kernel.org>; Thu, 03 Dec 2026 04:34:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796301293; cv=none;
        d=google.com; s=arc-20260327;
        b=k5409P9KZUwbJb91lvEcXkE9a6qw8q5t4m/Kbvq8cGArs+1aQapAHSi6SHjQxI2pIa
         jwPMuLgUYvxmpSmwbrdhtiwn7/dXkabgU399DDYIebz8RPvAnCYBufufOHUkp6i5dRo0
         BLzRdiieAoM9YnkXsNHHyL+WMUst1UR413l+i3EnGhkuLwLi58RHytnbjv7pVmSs+J7+
         1UPKv1JYFlEw4bhqW0vv53uyC50atVLSbQSSYUYhPNT3iNxcepaq75KjbTc4vbDL3Vcc
         rHzUvyE9idzqyRQY6CXOqBLBTNQrERoPpvOwxOWiJLMvcxfd+BqHz9dtD3W3NZfdj0KO
         9cKQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        fh=EONkpT6Pkeb23gLgtWOOmcqB9QHqb/7c6vWp40cSXt0=;
        b=M/JeD8umBkeJ5Bd915EyWIMBOV0UzRX9AzN6Ba71JRtTF4fVrhHQRIUt3X7YGQ0hcM
         NUk87jEq8YIo3FK/c1XkDA1RWw/6sw9RHQpA1/4awyXWPAqfmohNg3GtoUm+c8AlegVg
         Vczk8SeeU4+tt8Vew+JckRT9uyi8he1C3rSevN7I52bu3PzGbcnDboOs4JKRUaFFdJ3i
         VEggnDygoZf6b9EdF9C2NFtWJSEa+877UBO85km91gfErSlBNeGJJngT19RV2uZIgl4m
         L+wZRfKANAHpVLk4e5b+0kJloQSrqAeLoBQDWqndR4SHVjze3U82EGooo1c4NdZoBOXy
         7FYQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796301293; x=1796906093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        b=fpvgizdkArW1IaadTZZ34k6zs1/njLu7vpAPHooTGrGqHZ6gaIQvTnN3cp1kOLI3m0
         qhG/ib6QkqLrxmHEyojEPejf82Lk/av5jdEN5wj/Uk16bS6cVHacRTGrXN96Adu6cZoa
         A5btrZuNk5KVq82htKz5n6CDNNscZF8JMFO55tX5xBoVc9Oe0HerZ5mM4ArD2jhKLCU+
         9fEkH8pIx5GdXXSR/Yg5wmgI9DPOKt5BUz0YBO3jj/qcHMgnWzKSXdLB08KFZoXNDgW9
         45NIwu9ttTT/PVbW5waIF9Nc27PRtQxwtl/jd6qx52/jkz4nqhQ/YJE8P4zW/TOK0y/f
         xSfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796301293; x=1796906093;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jT7PZznG9MYUNkVvHeiNsQ6jLdKyvjbFfI+rQxDU9oQ=;
        b=LqbnxVbfrBy7vtC2vtkrssSUGMhcUcBqskLORZulJAFjIjjP4JXA/Vb2aKg4dwM30T
         zgZ6MzcLlvN/XTk2BPdyUtwFrd2l+s24I5uvgX/Oh00U7T4L/c1+8aImZo9xww4hWDt4
         ALdhd+2eHXkhn3viAoQknWUcA0IMh1DyeLvw8DBh4qVdrRXmbty8Efs2exny81jlizdV
         YB34sI6F5ea88qelmXSy613+gsglC227VVEViVglNMtnhIM4UkmFfWUn7J0pnko3/cQ/
         r1zkRZGlcrXfSICkXc6X2ed+i0CyVHWDiLn9h7CE6+oQdRlLVCKFtBKm9TCW78eCeqxI
         TodQ==
X-Forwarded-Encrypted: i=1; AL+hErEK+bB9i951UgngF6dsgURHnHnj7cJvTIrxUTa95PVV9oMzWfgSG+4gTJZudnNbkFiExS5UMS4=@vger.kernel.org
X-Gm-Message-State: APuU4Z869Kk39WOX5D9hgiVSu+DEUzEiNrjMWutfAgyYXog5vp7UYQx1
	mqjXx3/+j+vjP6VZvV+bzzYyuU1OysH4o9Bi/Pg6QPZjNr7MO7rywHU83sG88Q1gYA7sX3/ANDE
	9W5MakuwdtcoKt50t5rtUGtqxyZ+zZpk=
X-Gm-Gg: AZFdTZeQ+XlkoQCXENG/ki7KfbEdud0eIXd7Qeq1MvPbWR0T4h2ufQSHdxZCkQOlxFN
	E/TNKEyiy/PSXamH/2yekN/xklJutZfcg8OkyyOud90BTFl8j2u6wRjGyFv5qSEepfv8e/7GsEf
	uNJE+l7bQOgBa+cXZSn60DmuaAaarEDMSOe3KZHMXIXt5a3goWIXvs2c83A/KrALHz3ae0CbD7L
	PuhEYYF09XKY+rXMT7lNA6Nki9P9QkUG793jsQ+2xkO8TaB+xqqicQ18ROsg7LNd0wYCES8CKHL
	nlkIoMrIl6dyn+00/Zl1sM2VgXsieP1biHOdTfxYtzklJqBufBh7yIEtA+2lbynmspsSNf/Y3X8
	FIfQSWDkV7jKWm2ek0bTZR4+rvr6ZJItT4jsvyFshuHLNFSIdLb2uRoSIA7RGBzSPiEKznGRRU6
	pztAR9m2PQcBuGoRdfkpOj7aFK5vYc1JtgVBKa0+yUwNeymLIXGrsnAvVqKw+OhFQ99JbY46GEu
	k/x1DTR8J4fcvljyQE0Fl9FqRH8uguJAKRfZGfrHzo3bSXuEohBTuFh6JyBXhvaW5PVIZnk
X-Received: by 2002:a05:6512:118d:b0:5c0:ca1:46d3 with SMTP id
 2adb3069b0e04-5c37b6899b7mr522629e87.5.1796301292564; Thu, 03 Dec 2026
 04:34:52 -0800 (PST)
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202080227.898512-1-yusq77@gmail.com> <20261203092101.63850-1-yusq77@gmail.com>
 <20261203092101.63850-3-yusq77@gmail.com>
In-Reply-To: <20261203092101.63850-3-yusq77@gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 3 Dec 2026 13:34:40 +0100
X-Gm-Features: Aa3M54qBTbYEVWTmzctWGok2P1BvBkMomBBALSPa2Z_zn-c_p0isnDLcStFHTxU
Message-ID: <CANiq72kVm6BS0XHfmExVWgqsKxRaXvQzTAhGraVCWQ=TEEG=hA@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] rust: time: add KUnit tests for Instant Delta clamping
To: Franklin-Qi <yusq77@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>, Lyude Paul <lyude@redhat.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	FUJITA Tomonori <fujita.tomonori@gmail.com>, FUJITA Tomonori <tomo@flapping.org>, 
	Boqun Feng <boqun@kernel.org>, Danilo Krummrich <dakr@kernel.org>, rust-for-linux@vger.kernel.org, 
	Thomas Gleixner <tglx@kernel.org>, John Stultz <jstultz@google.com>, Stephen Boyd <sboyd@kernel.org>, 
	Frederic Weisbecker <frederic@kernel.org>, Anna-Maria Behnsen <anna-maria@linutronix.de>, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 10:21=E2=80=AFAM Franklin-Qi <yusq77@gmail.com> wrot=
e:
>
> +    /// Build an [`Instant`] with a chosen nanosecond value for boundary=
 tests.
> +    ///
> +    /// `ns` must be in `0..=3DKTIME_MAX` (`i64::MAX`).
> +    fn instant_at(ns: i64) -> Instant<Monotonic> {
> +        Instant {
> +            inner: ns,
> +            _c: PhantomData,
> +        }
> +    }

Can we use the public constructors instead? That would solve what
Sashiko points out and would give you a `debug_assert!`.

By the way, unrelated to this patch, the `from_ktime` constructor
doesn't check the upper bound because it would always be true, but we
could add a `static_assert!` to guarantee it:

    static_assert!(bindings::KTIME_MAX =3D=3D bindings::ktime_t::MAX);

Cheers,
Miguel
