Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070466;
	b=R+P0N6pVc6MdoFTnSvopZxO/Ytt0kovVn5UIkFQY1K/h6sx49NDB5IQBL76WjeBaqLD4
	 bqoj/pYPHEL2tSXsR3B04/1YY/0I0c+8Go/vP1Pa/SAWRPViJCx9IVtECdskAWUZYCYdr
	 d9spbOuRhYiOVMtDphWqHzDoyOuOvCM2rcsXgp7DIgeX59+DBMoIG2d6FRVShi3yeqyHc
	 Woq8jF99QWNf76SfdU0Ou7PPRL76xQTlnYgpfpotaR8Bkale3IkFPFIJYEKTjMxyQyhni
	 A7DtjZyK40NhaOxHb2KeOWdf9S6eaUF9aVJr6HkhKiiHq0LbajPowalxJvfodQgAcVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
	b=iNjN1wDZDXGuSbcvfBQ3LCrgN3bXvwcbB0bT27k5ikiUTtw7EqP7VCFYdmSVFPs77su0
	 EvWxTcYUAstVztPB665zuhoeobhIn7TFz+JyJvXTtTKVNLgJYfuH8UAeGVqvq+SFrDoHQ
	 mhgAAp8zpFxVlnTqyvcbHf+b3+O/kjr/B3xFKBiSGoJ3+iVvXeo4Xn0u5Zxt2MvuRWl7o
	 WwJtFNEaCaOAl17U8mRQWhHzHfNyrQSPtYr40dBijnbneaWDfWrKAVdSv5nein22qm7Rc
	 z/1kKuzNL+gfSM2rsRrQ+TEKrOBIgaLR7XyenS4aCX5nSQ6Xt/sr9/nSjMgW3Ocqo7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82920606A325
	for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82920606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386cf1041cdso10254683eec.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 12:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070466; x=1796675266; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=RJcpTOIFaJvwqJFJ36W7umuD6dQIQGZm1bmZyXqxuag3RBBXWeSb0rv2DXtdeAqcKr
         JZhLfRh2jua5i+eLU3XhvraYgJ3UCLeQ4H1eLY1j/QrFbjZhQ2NDBMB2wGegYBUYHmde
         HAI18yICaNzpe7qjDKHy5saxuC79fpGXJgDjlp6o5AI0NdOWthimq7jWuWQGN2TI0HkW
         tebvXFLdOVaDCGVC9EzAxLTUpo7AmDOJ8pzsHb/d8ucpCCKC27UXrQuVQyc8IgVjm1e7
         qiOg6Zcmincn0CuNlt1kf2QuAEzNQB5isBTPKCHgLRKUZxB2UTzSlmwWva8i351ju3cS
         y1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070466; x=1796675266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=oeJBJ+KneX7nxtVcqZS6dPjyGC3T4KEo6gyRPooIfety+ivSeV8NZ0pxyNp+oMlYFS
         uALt676KQvv7XWU/R0v/mUkPT2n+pfEs53boya6rGpMChWokSxigX6OB6D18Ei1KyOEo
         P3bgeRzekhAeKZchA52cSxsKpHijoSvnpMYQ+34nB5bfrN0Zi5szQmAXQLyQXcbU0VUh
         85KVlr89C1lROT3S6HQBfz65ypapA1XkDpwQq6KLmhlusgr/U16bTzLdJi2GETrHEmU3
         5QVF7svSgFOsUYjFOMai97m7Vs8IaMeRhRuR6VX3cwL6KB+qpkJS8Q+uORHo1oNfqMte
         YJEw==
X-Forwarded-Encrypted: i=1; AL+hErHZeAGJmtfSAOcakg/g3V2KN7rQz8R9f3p0Ss5dzeCQx0N0KLPxnvLYt6jhHoxlBCJzzCh7/3I=@vger.kernel.org
X-Gm-Message-State: APuU4Z8C2BWbWH7QUIbbKEYahOpb004N0eSp/PYxMokrgb3B5CT5UarZ
	q9oKIAK+pvvPOhtbLyaWNHIOwhMjJEMHWHkiXukRuABCzDJsWpHNVVY3WR7zvw==
X-Gm-Gg: AZFdTZfqTl6CsOD1rE+rnsU/cdTAHl31rZLfjwZCG6vfdcMfHhFmGj4xjJyWPSiu6+m
	15NqATBshv//mtrq+KJQhYwOQnGSKU2VUIcijMGn7/xq8gohlFz2pyC7m8sCent7qkdRTqEPIcM
	u+lIAwhK6aTQ9u2FVScw5mOaMADHyyMjsPwJFCdkpyCgRyoHkuBgFr7/0Yl9YQfG1xRLO1a3Wc1
	H9TSclVixV8f9dLeKwxWODPgACeoxTphvarbMaj2xT8Duq3VEFbJSETtuOeeK1KUbnJFEOTvDZB
	2HMwhySqa76MFI2fDZmWieBGdDaKsPAkSVl9aEBGHP1bOgTX7OJ+6Yfgz/6Lo2IAs1c5fasoZTl
	lbJVOrT3yJsPvpCu6GiDLZJB29FF/iZ/MQnFheryJvtuxZU+wuDjVNy0u5nPTadfpJcK+fdblDt
	q8398MbV2XC0JaKeEY6CWqPuyDqQsOChVCLTa+2A+yT/AW0vZ4hBQ5WHTKeJOB1g1i6nD+dCEm3
	OJHB1fbaaZ8ySFhDOmJGiTHqwjQNZU/boFSdrpSMukgwQZgj1FRGAW5Z58s8p79BkPRulzdChFh
	Dix1CmUfJ3AVHyXVEmlQ39kjSDBej+lIcGns5nbg8pj8hi9Uw51I9qRcSyBUfVswYNae0A==
X-Received: by 2002:a05:7300:c001:20b0:386:d2a2:135b with SMTP id 5a478bee46e88-386d2a213e1mr16411114eec.39.1796070465577;
        Mon, 30 Nov 2026 12:27:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm107611648eec.6.2026.11.30.12.27.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:27:44 -0800 (PST)
Date: Mon, 30 Nov 2026 12:27:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
	Gideon Heinz <gideonheinz02@gmail.com>, Filipe =?utf-8?B?TGHDrW5z?= <lains@riseup.net>, 
	Bastien Nocera <hadess@hadess.net>, Hans de Goede <hansg@kernel.org>, 
	Edwin Velds <e.velds@gmail.com>, Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, 
	Andrey Smirnov <andrew.smirnov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 04/14] HID: logitech-hidpp: disable works before
 stopping transport
Message-ID: <aw3cIKbh1kWJeXAp@google.com>
References: <20261120-hid-logitech-hidpp-v3-0-cfe2caa1d0eb@gmail.com>
 <20261120-hid-logitech-hidpp-v3-4-cfe2caa1d0eb@gmail.com>
 <r078ror3-9q6q-s581-35r4-63pnp1p93s85@xreary.bet>
 <awCMOvYf64DZfuWF@google.com>
 <73r1s387-pn80-s74n-o50s-056r1pn8512n@xreary.bet>
 <2F4EEC0F-5662-4FE4-B9A3-9FCB83B587B1@gmail.com>
 <op182q3s-q21q-2r18-9p5n-60p7003o64o1@xreary.bet>
 <awDGXhaRpNcNirgq@google.com>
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
In-Reply-To: <awDGXhaRpNcNirgq@google.com>

On Fri, Nov 20, 2026 at 02:16:21PM -0800, Dmitry Torokhov wrote:
> On Fri, Nov 20, 2026 at 10:45:21PM +0100, Jiri Kosina wrote:
> > On Fri, 20 Nov 2026, Dmitry Torokhov wrote:
> > 
> > > >> Ah, yes, I un-exported it in my hidraw cleanup patch series that you
> > > >> just applied.
> > > >
> > > >Hmm, but that cleanup is sitting in hid.git#for-7.5/hidraw, while this 
> > > >build breakage occured in for-7.4/upstream-fixes, which is based on Linus' 
> > > >tree and doesn't include that hidraw cleanup ...
> > > 
> > > Doesn't next mix it all together? 
> > 
> > Right, the build fails on for-next, which is a super-merge of all the 
> > topic branches. Sorry for the noise,
> 
> So how do you want to handle this? Keep this series as is, and apply,
> and drop either entire hidraw rework or just the offending patch and I
> will resubmit it once Logitech rework settles in?

Jiri, please let me know your preference.

Thanks.

-- 
Dmitry
