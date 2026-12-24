Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798114619;
	b=eG5UYl/UrxMgps9kipZ858X8WF/KepAS7vsta9y+hRpaqQhERygdQ7Gq0KycQimNZnF4
	 zZ08apTIVXREhozpZefs4CpxAiyJfMrxlF9/ApOnAudsYEYqMnL4RIKgN/UGP8XsmPHPF
	 K76Gy/UEPQaMldWXovCOKk9QdSIIH2mGrb184GyD7cTYe5SUogkvnwyKaolY4QS4GSPUG
	 KfSbAy891OVtFodGEvI2lUrTPS433XMaTFYUZgsvTXU/NlFDKjhrhQNASOTgxZjf3kWPV
	 3DJnJ6s8arQG5OxPmkGr4w4S7ll5C3DRlhtwNYFW1FTl+baT439vCHDjDicGKVF7cEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798114619;
	h=DMARC-Filter:DKIM-Signature:Received:X-Originating-IP:Date:
	 X-CM-HeaderCharset:From:To:Cc:Subject:X-Priority:X-Mailer:In-Reply-To:
	 References:Content-Transfer-Encoding:Content-Type:MIME-Version:
	 Message-ID:X-Coremail-Locale:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=eDwCSeOMLI1AT3gRyWkiPDuq0EhPOEzB+IXohGi9uRA=;
	b=L4dvZ5XzU6CYG53FHmyj1mEb8TAda1bjlBWvHor6SSYMnvsMxQ39kWOu9t6ewO4ZIVLr
	 7mb+rnwL+kGQ6k3GGl6JH0ctZMgliBOQ4aEYoO1cd34zCIVu8CeU1vOXgSh0nrM7UgzT1
	 UYDtkGa2kpm37ykTCgU2P6PKZQ/m2fATqRU8B2XyNTndcTtcVGwtHENru5Kxv2v9gusFZ
	 PPXa2B5bojopvp4Id4NP5eeNNwIRSFOdu3vDIerndWxNsxfbU9ToaxoeGez98W99J+1O9
	 xzHXjUde+fsussI3pB5nndpKTbrLfvUCSnKdMQ8/PlG5mKSjTLdN1Njiaf/G+qsA+tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=buaa.edu.cn;
	spf=pass smtp.mailfrom=buaa.edu.cn;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7F965606A680;
	Thu, 24 Dec 2026 12:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F965606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=buaa.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=buaa.edu.cn
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=buaa.edu.cn; s=buaa; h=Received:Date:From:To:Cc:Subject:
	In-Reply-To:References:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID; bh=DpgEOjXD9kOuuQOL54DxyvCAwlTtFKd7uys3
	orH+Nh8=; b=Q+aLICpC1C2x5gfhk2j/AZPOcdr8kW+NiVv5wl6xyKlgVbM4+1AV
	JnEv2OsrGhfXMRixohBFeyxHci9lnxjicU7mrK1Wvuik+OgCyiMg1UIPkq7oVUgD
	4woKH/Q9BxinI1uFJieyxLPiGL8J25B8FAziCj+CL+O+t9T/WgzVXwg=
Received: from linwb$buaa.edu.cn ( [10.134.99.1] ) by
 ajax-webmail-coremail-app1 (Coremail) ; Thu, 24 Dec 2026 20:16:37 +0800
 (GMT+08:00)
Date: Thu, 24 Dec 2026 20:16:37 +0800 (GMT+08:00)
X-CM-HeaderCharset: UTF-8
From: "Weibin Lin" <linwb@buaa.edu.cn>
To: "Qingfang Deng" <qingfang.deng@linux.dev>
Cc: netdev@vger.kernel.org, linux-ppp@vger.kernel.org,
	stable@vger.kernel.org, "Andrew Lunn" <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	"Eric Dumazet" <edumazet@kernel.org>,
	"Jakub Kicinski" <kuba@kernel.org>,
	"Paolo Abeni" <pabeni@redhat.com>,
	"Jiayi Zhang" <zhangjiayi1014@gmail.com>
Subject: Re: Re: [PATCH net 2/2] ppp: protect SIOCGPPPCSTATS against
 concurrent compressor changes
X-Priority: 3
X-Mailer: Coremail Webmail Server Version 2023.4-cmXT5 build
 20240305(0ac2fdd1) Copyright (c) 2002-2026 www.mailtech.cn
 mispb-63b7ebb9-fa87-40c1-9aec-818ec5a006d9-buaa.edu.cn
In-Reply-To: <9ddf7223-96af-41e1-ae2b-4fbdfe3d7298@linux.dev>
References: <20261223143831.1180197-1-linwb@buaa.edu.cn>
 <20261223143831.1180197-3-linwb@buaa.edu.cn>
 <9ddf7223-96af-41e1-ae2b-4fbdfe3d7298@linux.dev>
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset=UTF-8
X-Mailing-List: stable@vger.kernel.org
List-Id: <stable.vger.kernel.org>
List-Post: <mailto:stable@vger.kernel.org>
List-Help: <mailto:stable+help@vger.kernel.org>
List-Subscribe: <mailto:stable+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:stable+unsubscribe@vger.kernel.org>
List-Owner: <mailto:stable+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-ID: <6fa5e164.52f6.1a2a7fb5901.Coremail.linwb@buaa.edu.cn>
X-Coremail-Locale: en_US
X-CM-TRANSID:OCz+CgD3g8glDS1rf1kcAA--.10820W
X-CM-SenderInfo: l2esjiatqriqpexdthxhgxhubq/1tbiAgILCGsrvHIazQAEse
X-Coremail-Antispam: 1Ur529EdanIXcx71UUUUU7IcSsGvfJ3iIAIbVAYjsxI4VWxJw
	CS07vEb4IE77IF4wCS07vE1I0E4x80FVAKz4kxMIAIbVAFxVCaYxvI4VCIwcAKzIAtYxBI
	daVFxhVjvjDU=

SGkgUWluZ2ZhbmcsCgpUaGFua3MgZm9yIHRoZSByZXZpZXcgYW5kIHRoZSBwb2ludGVyLiBBZ3Jl
ZWQgdGhhdCBTSU9DR1BQUENTVEFUUwpzaG91bGQgbm90IGJsb2NrIHRoZSBUWC9SWCBwYXRoLCBh
bmQgc2luY2UgSmlheWkgWmhhbmcncyBwZW5kaW5nCnBhdGNoIGFscmVhZHkgYWRkcmVzc2VzIGl0
LCBJIHdpbGwgZHJvcCBwYXRjaCAyLzIgYW5kIHJlc2VuZApwYXRjaCAxLzIgKFBQUElPQ1NNUlUp
IHN0YW5kYWxvbmUgYXMgdjIgYWZ0ZXIgdGhlIDI0LWhvdXIgd2luZG93LgoKVGhhbmtzLApXZWli
aW4KCgoKPiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2VzLS0tLS0KPiBGcm9tOiAiUWluZ2ZhbmcgRGVu
ZyIgPHFpbmdmYW5nLmRlbmdAbGludXguZGV2Pgo+IFNlbmQgdGltZTpUaHVyc2RheSwgMTIvMjQv
MjAyNiAxMTo1NToyNwo+IFRvOiAiV2VpYmluIExpbiIgPGxpbndiQGJ1YWEuZWR1LmNuPiwgbmV0
ZGV2QHZnZXIua2VybmVsLm9yZywgbGludXgtcHBwQHZnZXIua2VybmVsLm9yZwo+IENjOiBzdGFi
bGVAdmdlci5rZXJuZWwub3JnLCAiQW5kcmV3IEx1bm4iIDxhbmRyZXcrbmV0ZGV2QGx1bm4uY2g+
LCAiRGF2aWQgUyAuIE1pbGxlciIgPGRhdmVtQGRhdmVtbG9mdC5uZXQ+LCAiRXJpYyBEdW1hemV0
IiA8ZWR1bWF6ZXRAa2VybmVsLm9yZz4sICJKYWt1YiBLaWNpbnNraSIgPGt1YmFAa2VybmVsLm9y
Zz4sICJQYW9sbyBBYmVuaSIgPHBhYmVuaUByZWRoYXQuY29tPiwgIkppYXlpIFpoYW5nIiA8emhh
bmdqaWF5aTEwMTRAZ21haWwuY29tPgo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggbmV0IDIvMl0gcHBw
OiBwcm90ZWN0IFNJT0NHUFBQQ1NUQVRTIGFnYWluc3QgY29uY3VycmVudCBjb21wcmVzc29yIGNo
YW5nZXMKPiAKPiBIaSwKPiAKPiBPbiAyMDI2LzEyLzIzIDIyOjM4LCBXZWliaW4gTGluIHdyb3Rl
Ogo+ID4gSW4gcHBwX25ldF9zaW9jZGV2cHJpdmF0ZSgpLCBTSU9DR1BQUENTVEFUUyByZWFkcyBw
cHAtPnhjX3N0YXRlIC8KPiA+IHBwcC0+eGNvbXAgYW5kIHBwcC0+cmNfc3RhdGUgLyBwcHAtPnJj
b21wIGFuZCBpbnZva2VzIHRoZWlyIGNvbXBfc3RhdCAvCj4gPiBkZWNvbXBfc3RhdCBjYWxsYmFj
a3Mgd2l0aG91dCBob2xkaW5nIHBwcF94bWl0X2xvY2soKSBvcgo+ID4gcHBwX3JlY3ZfbG9jaygp
Lgo+ID4KPiA+IENvbmN1cnJlbnRseSwgUFBQSU9DU0NPTVBSRVNTIChwcHBfc2V0X2NvbXByZXNz
KCkpIG9yIHBwcF9jY3BfY2xvc2VkKCkKPiA+IGNhbiByZXBsYWNlIG9yIGNsZWFyIHBwcC0+eGNf
c3RhdGUgLyBwcHAtPnJjX3N0YXRlIHVuZGVyIHBwcF94bWl0X2xvY2soKQo+ID4gLyBwcHBfcmVj
dl9sb2NrKCkgYW5kIHRoZW4gaW1tZWRpYXRlbHkgZnJlZSB0aGUgb2xkIHN0YXRlIHZpYQo+ID4g
Y29tcF9mcmVlKCkgLyBkZWNvbXBfZnJlZSgpIGFuZCBkcm9wIHRoZSBjb21wcmVzc29yIG1vZHVs
ZSByZWZlcmVuY2UgdmlhCj4gPiBtb2R1bGVfcHV0KCkuIEJlY2F1c2UgcHBwX25ldF9zaW9jZGV2
cHJpdmF0ZSgpIHJ1bnMgdW5kZXIgcnRubF9sb2NrKCkKPiA+IHdoaWxlIHBwcF9pb2N0bCgpIHJ1
bnMgdW5kZXIgcHBwX211dGV4LCB0aGUgdHdvIHBhdGhzIGFyZSBjb21wbGV0ZWx5Cj4gPiB1bnN5
bmNocm9uaXplZCwgcmVzdWx0aW5nIGluIGEgc2xhYi11c2UtYWZ0ZXItZnJlZSB3aGVuIFNJT0NH
UFBQQ1NUQVRTCj4gPiBkZXJlZmVyZW5jZXMgdGhlIGZyZWVkIGNvbXByZXNzb3Igc3RhdGU6Cj4g
Pgo+ID4gICAgQlVHOiBLQVNBTjogc2xhYi11c2UtYWZ0ZXItZnJlZSBpbiB6X2NvbXBfc3RhdHMr
MHhmNy8weDEwMAo+ID4gICAgUmVhZCBvZiBzaXplIDQwIGF0IGFkZHIgZmZmZjg4ODAwOTk0ZGI3
OCBieSB0YXNrIHJhY2UxLzg4Cj4gPiAgICBDYWxsIFRyYWNlOgo+ID4gICAgIHpfY29tcF9zdGF0
cysweGY3LzB4MTAwCj4gPiAgICAgcHBwX25ldF9zaW9jZGV2cHJpdmF0ZSsweDYxMi8weDdmMAo+
ID4gICAgIGRldl9pZnNpb2MrMHgxMWFjLzB4MTU5MAo+ID4gICAgIGRldl9pb2N0bCsweDE1OC8w
eGU0MAo+ID4gICAgIHNvY2tfaW9jdGwrMHg0OWMvMHg1ODAKPiA+Cj4gPiBUYWtlIHBwcF94bWl0
X2xvY2socHBwKSBhcm91bmQgdGhlIHhjb21wLT5jb21wX3N0YXQoKSBjYWxsIGFuZAo+ID4gcHBw
X3JlY3ZfbG9jayhwcHApIGFyb3VuZCB0aGUgcmNvbXAtPmRlY29tcF9zdGF0KCkgY2FsbCwga2Vl
cGluZwo+ID4gY29weV90b191c2VyKCkgb3V0c2lkZSB0aGUgc3BpbmxvY2tzLiBBbGwgY29tcHJl
c3NvciBjb21wX3N0YXQgYW5kCj4gPiBkZWNvbXBfc3RhdCBjYWxsYmFja3MgKHBwcF9kZWZsYXRl
IGFuZCBwcHBfbXBwZSkgb25seSBjb3B5IHN0cnVjdAo+ID4gY29tcHN0YXQgd2l0aG91dCBzbGVl
cGluZyBvciB0YWtpbmcgbG9ja3MuCj4gCj4gU1RBVFMgY2FsbCBzaG91bGQgbm90IGJsb2NrIHRo
ZSBUWCBhbmQgUlggcGF0aC4gU2VlOgo+IAo+IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL25ldGRl
di8yMDI2MTIxNzA5MDUyOC4zOTkzMDYyLTItemhhbmdqaWF5aTEwMTRAZ21haWwuY29tLwo+IAo+
IEJlc3QgcmVnYXJkcywKPiAKPiBRaW5nZmFuZwo=
