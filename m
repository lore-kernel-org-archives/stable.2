Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098838;
	b=MmQPAoYTH0XOH46APFmmIaGxbSxbFDuTGbu5AXnCDXtwiD0H/9GDwbWbkTMFstKDIPI2
	 l5/fCsBLyR2avq3cyKJZ4vW/8UkVTW/2vd8XaBHXBJ+UcijLj6Nco0YSUSg1xi9a0Iyqu
	 DyUbnMbUMET92OHsjY1zH5i6vVm2spNBsLtAjs6d9PBV3imLujQZtBYcihfxsHExjyisG
	 qhxvzm6s/PonUEU1LLxZIn/4JboLQYbH69jmg8ificyDMxPECE6oVqYWQ3y3wN42le8tp
	 iXATfXgVZyc0vgDARkeOhd82JCcBubuKzraNBrh3s4nj1+X8ZROROSBPF6nLveGNW4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
	b=QPUc6Ly3oNtfVcBmGnr1qTEHd3LDPrF0U9Sw4Lc1eAWjmzd/u5PYn3cOdPycMBfY8XIA
	 LUxirPqGbtXaYNzNH/oMDbVj5bPmqEi+tj66JqlTEWonnfnXXyix2w3euwYlAKHXvi67p
	 YeQiIX4tYxk+GfGKDyYTSfb4z7Oih/8czppQotn2/JskpqweDI1ZL+gCSWy/VYfsnOHZf
	 BlfTy1gl4rC30T2/+0bO+2fbTInALI/li30yUtaa45brMU/X1u1WDlRy+vam47hBIFz+n
	 KXUPRQIzplJ28/Cl67syWmbElRfPGAlnvNmZtHbvXxzkHkraN4v62YCH54gtD+OH6DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2bfp4GV;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E6B606A320
	for <stable@vger.kernel.org>; Tue,  1 Dec 2026 04:20:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85E6B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q2bfp4GV
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde827b7b95so3955765a12.0
        for <stable@vger.kernel.org>; Mon, 30 Nov 2026 20:20:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796098838; x=1796703638; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=Q2bfp4GVKyONPuoFUuo2xO8bYDHmbVg3VdVnxKVAbAHHeqTGVw2AVaCfSXn0/mk4J9
         PTGfxWnK1EDWDCpoaHS2AnujrBl2Q+PeBeSaHb8Am+nOgl7Bf8VNpISgR/2NRsvjAO3n
         Siuma50KZco0fs68eplbNZEhV2ApqeH/VAl4nCnUyxjw6wR73uwITi2VvNXzqGSwgRSv
         l5wztF08FEDdzUq8+E4SurKWeuvsr9sC153jG+jjog/dHMm607i2kolMX9wqYQA1Vx9t
         8JbGmWsrCDVQRTXG5nLYttdfd1OpCk3opwiVSbDIBo42webBaL7SK3cgXDq858db41Az
         ltvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796098838; x=1796703638;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hr8cTfLygk3nk5GcqkFHo9PcEZxTHsUQu48EXPWypYI=;
        b=TmFJ854WZBEaMCOWFCs8e0SiCM5AkBKnCSf4i2LfcPEXuQeo5NVUsm9hwBvvN8RnUg
         1n5bnCpz/cl0AWrdkvikV3KEPNq7JHrr4SBN/7PWokruVRUEwlbPZ2EVTIASjA5JCHDm
         fUAqh0O50An41WDjEHB3iN6CvGDZK2RMtm7yG+hXVXQuvQhPOB6fkNkkfjohkI3KVoDQ
         J9ixkF9+KwHo1Vt6emhL2U/med4kDHATdWRI1pSxMercDR8n45AKTLCJnjECX77LC28m
         IGDW9tSCBSuV3FsczSUhdvIaDR6bdhNrfnumujJ9zM6TADBiUYChIy7mNs/Lp3+YKsVh
         Tfyw==
X-Forwarded-Encrypted: i=1; AL+hErHnpcwjg8WMJSFP2dnsHYwTqkj2cYeAIkVp9LBIk8zXZ+PZOiZjSlRfZzyhRzZ0NaGFBX0i9K4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+oKp6yThvPzMOHZAM16cHWvQplHFpQj6a9GW6N0uN2NS8jcwrx
	a6OG46nDjGQg1OHREu5ji37B3fZDrf7sddt9NGPt4XfC6P/f3uqQ1oM+
X-Gm-Gg: AZFdTZcwc8xdWUrGmJ/kAhF640YI71o2FFdOR2HoVC2EpdQWhBugvTGZ0e5ejOUgC71
	1xVN34gTTtoIiaGU30tFTeb5lSoPqTstararAOIbVb7Vxj157Nepa6B28H535Wq35p8sAlfyTl5
	VphkNg6HFq8OmZinIy/TbldY1pF3MV2P6Sdq0iKijeV2jRRjuUk5SMmioC/npooGd1kMJnR4nBV
	M1APeY4yym2xXbHZIz+c+CaGXkQj5ReVLvDYfVRNRaCpOfK/0BosFN6wh13uhYWleGOuiPxheVu
	L4JW+YKIkC9szNdG9nbVU96m9F8ZCn3UJK1Zuxj1lKOzbV9zxq6zfQ2eObDPdvWevRxlhg67xSO
	1DWGqqlpfCAFhPH1fZoat6uCtvD6KGqiHTuz6p4AhLucZeul2sxjBRJPBCvA5n+oOujwrLMJHka
	dacKxFnB3CW0WZ6+lL/milrvUVy8VYwKHR/ungy/32tivEQdEBhxWSOeV8JiRRN/5Z25AbGYwRA
	CX0gzPaqMAq45aj8Vdm/0Hf5ueVDW0J+lZYGqLEGXPtfG2bl9iB7Zu5lKR5qAUHPFsudNm28dlb
	KD5jh7L87V4i2W8RITB8na/jt6GnYnJvrTCEfA==
X-Received: by 2002:a17:90b:2ecb:b0:3b0:accf:5c66 with SMTP id 98e67ed59e1d1-3b41c989fecmr32414075a91.49.1796098837683;
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
Received: from ysq-QiTianM428-A376 ([111.201.215.191])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm58711082a91.2.2026.11.30.20.20.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:20:37 -0800 (PST)
From: Franklin-Qi <yusq77@gmail.com>
To: Vlastimil Babka <vbabka@kernel.org>
Cc: Miguel Ojeda <ojeda@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	rust-for-linux@vger.kernel.org,
	linux-mm@kvack.org,
	Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?UTF-8?q?Bj=C3=B6rn=20Roy=20Baron?= <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	=?UTF-8?q?Onur=20=C3=96zkan?= <work@onurozkan.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Harry Yoo <harry@kernel.org>,
	Georgios Androutsopoulos <georgeandrout13@gmail.com>,
	Vitaly Wool <vitaly.wool@konsulko.se>,
	stable@vger.kernel.org,
	Franklin-Qi <yusq77@gmail.com>
Subject: Re: [PATCH] rust: alloc: reject offline NUMA nodes in allocator
Date: Tue,  1 Dec 2026 12:20:13 +0800
Message-ID: <20261201042013.107172-1-yusq77@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
References: <20261120021633.12274-1-yusq77@gmail.com>
 <73c18685-8115-4ee5-876d-a276902488aa@kernel.org>
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

On 11/20/26 10:47, Vlastimil Babka (SUSE) wrote:=0D
> IIRC we however don't remove node data on offline, so the NULL dereferenc=
e=0D
> won't happen?=0D
=0D
You're right -- offlining does not free NODE_DATA, so the v1 commit message=
=0D
was wrong about that causal link.=0D
=0D
The GPF comes from never-possible node ids that are still < MAX_NUMNODES:=0D
NumaNode::new() accepts them, but free_area_init() only initializes NODE_DA=
TA=0D
for possible nodes, so NODE_DATA(nid) stays NULL. I hit that with=0D
possible/online =3D {0} and nid =3D 2 under KASAN.=0D
=0D
I'll keep the node_online() check (never-possible nodes are never online, a=
nd=0D
it also matches warn_if_node_offline() for offline nodes) and send a v2 tha=
t=0D
fixes the commit message and comments.=0D
=0D
Thanks,=0D
Franklin-Qi=0D
