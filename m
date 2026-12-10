Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930922;
	b=d/6qP6HKt9qgjySRNZlWghmYm/HDFpKHzXc0Tle+uSc+h9T0+kSrEZopF/yZ1ECNtfTI
	 bf2prOfolzz+X3bnEt95yQxN1PMgmEIJXcyGaIV5ZE0OgMU0wsDaMOatVPNE7LDXIuAlN
	 jTWvGe6U9N9AT6iR3Zw012yLGlLSHPyP1bMo3QJsVyD3YIBSLIOxyy4aWkxWEIL8+rDS3
	 z1TsiNcdKCrw0kBI3bil6PWB/dg027Vjs1sPQfO6Jf9BItb/EiSC8wQpXljyd6RumDh38
	 vZTtph5rua/Au/Mju51WHosg9de8u0wtQOUe7Ajop9+blkdFCQ8ljNCaHMmwklVJw0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930922;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=qvlWG/L3H32a4gH+kGCctZ5fiMW5TCq34RElqzPm50HtrMusYSamrcb13xJ7nL0DhYE7
	 fOdCo7iiZPrjLkujHq/f5AonEZMgMPb19axxqLfjdhGoTIX/hLXRtUM2z0WShxVBNqNFs
	 IeGipfroWHUPAk/x0rbw1ONVoxWsFOmUS72tlDiLQDndj7GZybS+43r+b68fOtoOqNCeG
	 Q/BOtxWfP7ugk5oF2P1yCwracZVPlXCn6gi5UxgynnW7tQdT7tc390MC9Uww6wwe0s04V
	 CwLrPo1gVp4jq5aCw7z9nZUhxNWkZDBdBVvpdS2ClnKdxz9qVCaKQyFxVZp9/vfQJIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C78606A338
	for <stable@vger.kernel.org>; Thu, 10 Dec 2026 19:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C78606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ZcNbYHJc;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gWSU4V5S
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796930921;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
	b=ZcNbYHJcAdw7ycXfqEDDZAbsfW4rTVESP6yOory7t2UQBoExWbP3L6Qw9pgvVoaBoaIf6u
	Faqy1cRn7vxAHD9Sh5msVX3ALlZ6qYK7jvzq3OUx5BGRY2Y6vC9O9ntFOYtJ2AjzYmmwA8
	CYn2IplYvx3Nfn1KHY6a6FQvUenTxvQ=
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-80-SkbaL8i6OpexVm-N3Ekqbg-1; Thu, 10 Dec 2026 19:28:38 +0000
X-MC-Unique: SkbaL8i6OpexVm-N3Ekqbg-1
X-Mimecast-MFC-AGG-ID: SkbaL8i6OpexVm-N3Ekqbg_1796930918
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-9495dd0f07eso29785685a.0
        for <stable@vger.kernel.org>; Thu, 10 Dec 2026 11:28:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796930918; x=1797535718; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=gWSU4V5S77OFgqGBgAUytue7IT+eZ0MA91tU/+4s/DKST7MwyHx669U2CJOYY/6WU9
         qac/P+RPML1dnCiscvKzE+3dgNx+REOI2Rg93VgK1mofpvIULtqGai8zHn25wnbjSDmm
         8wFXtYsbujyhD3pTUMVgxBkVWjw+3LIq+k7/K9afqX6+oDnEXRQ/bzQboNJX6v37tWnG
         dQTVyuM/6CIu1l2HFWR9TDS6mPMDk9A8DawnxF4eYhIQdjA10Z5SEQjEkbOJaQFdU5S7
         +QGVPbggxwHRt5nfG7nrYbeHAfralFDWP+LqlxoyGDYlvhf4/qZv2MULDwiabhYp2YLN
         tk7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930918; x=1797535718;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5ZkcJRD505onyG0jxYA5lPyFYIQgNC/Uh8KEZzx92nU=;
        b=CpItXUHQbHD6GDCwWpmBonfQlDfzhKh8LQwcJ/YB7V03lzEq5Y9GzChIcLdIwM+8aP
         ct2pT8Y1Mt7sRH6Zfawe6iYeAHOIhEE9GYP/To/CftJyl2JUkKo0abyJwsNNQ1X8x0sD
         c4+fGzEci2y0/h88yrQfSthziGFmyxhrx20gFMjQVaATrDR4gkFEgv1YPD9EJUuHFRYx
         eAoxWnVK6QQwjtMd64ayC5eGZ2qoWbB3M4z/LDMtUC9M2CBiW+u8hFNLuvKBUtxziHD/
         tOIUHTVDiCwlM8mb6pTT3RJZlOltlHGrhFNaQBiLJVHYKt776l2EPpKVH9Wtbbqvrh88
         oeIw==
X-Forwarded-Encrypted: i=1; AL+hErG2w7mfAyrntDqgi/NawPEonYnKKSbJuzCPSjEchmCyIohlm1+CrBJZC4NRIgtFOa5VTOjU26s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LdeNnkWDA3Jhugx5BYPaHKtByysVTTVCPKM1yqUr2lllZYCIT
	RiQ3Wk0wgGDdB0MbQyoSduQz/gDnlrLCPxVSyPvBaW6cwDEqRH7HDvZFJbJl2E9bi3q+ickJqd8
	GDj5YaA2W2q73aMpD8NY5XGMc51y1Tole0U7INYxTc0vm9WUPM1Lp957u8w==
X-Gm-Gg: AZFdTZfF1WvyMWCXriqXYWTC7EJZJLqo/Di7Eanui3CS9hrzdJUt4MAYF9ADOaO5nLN
	CP+9+cvTL51G4clqeMJDMHTHOX1FV1zU/bukFS1pTVKnqnjaW84zet9HZ2RmQllD2KiGKgUP6gg
	cIqUksA1Uh/gtO3WOes6Y/iS4ETUPUdRbTF14Ms9qlx4DtcvMAXEUgti5j8D6jqOsDwjs+Frybx
	Jr0dNotZId0M30+j9o6KxzPHkF942FQwWdZG01hSBjwFA3nR6EgCHDC/UYktpQ5pL5Y6aYu3K/Q
	IxXP7nluLqbqx48xIHZmBTcpZyI0d8DQx+CyiuXIwQ6+VsvqCg/E1YccmGKHbQ9cexFYJL7S7QT
	mmGnGpvpBugwa0LPhUyX2HStO4oOlb/oumHQowWMIZF4uBBKXIJvfyoLh0jINcaHz8V8T/bg4FW
	dIX+m/GHqTwbZYEOJOZvQWVxcJxwZ2tpNkm+4e8WOq5WgJZW/CS6hr22v8tHBDwQU6F2blpF7As
	5l0X9/1s832Cm1YtrPBk1gcIWL8MoTjCBx5AFZOxQDd7wYf1S5f
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2868585a.6.1796930918034;
        Thu, 10 Dec 2026 11:28:38 -0800 (PST)
X-Received: by 2002:a05:620a:4116:b0:947:8018:978e with SMTP id af79cd13be357-94ae6b39159mr2864185a.6.1796930917582;
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
Received: from cluster.. (4f.55.790d.ip4.static.sl-reverse.com. [13.121.85.79])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be2555sm37235985a.12.2026.12.10.11.28.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:28:37 -0800 (PST)
From: Alex Markuze <amarkuze@redhat.com>
To: Xiubo Li <xiubo.li@clyso.com>
Cc: Ilya Dryomov <idryomov@gmail.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] ceph: remove a closed session's caps before unregistering it
Date: Thu, 10 Dec 2026 19:28:34 +0000
Message-Id: <20261210192834.3124437-1-amarkuze@redhat.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
References: <20261210-b4-ceph-capfix-session-close-v1-1-d7b52853cf3e@clyso.com>
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Xiubo,

The new CLOSED fallback in handle_cap_export() drops the source cap as
if the export had no peer. If that's the auth cap, the inode can
still have dirty metadata but no cap to flush it. fsync() can then
return success without flushing those changes. Please preserve dirty
and flushing metadata across the handoff, or report a writeback error
if any of it must be discarded.

Closing the connection doesn't drain an import already in progress.
Please prevent it from attaching a cap after the final removal pass.
The map handler also needs to hold its session reference through its
last use and recheck that the session is still registered and not
CLOSED before moving it to RESTARTING.

Thanks,
Alex
