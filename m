Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492365;
	b=0Tl+oDfMjrTdDJ104qEdXGcynli/wty4RDFkCpJRL4DBQVLqd2VrwwdHVRW8JCza3i4A
	 30SP2ee+X1HIthQnEh/8aDfe1AFGIEgAlwXDrN6TYRJORm8NWqBm33aMwuUCw23AO7qJa
	 70bTTHlC97kLLe44evNGORIlzoFEPxCzqMMbdROkWGXqq77NRTOqiqo49xZeB60z7hhaw
	 lPjV9u7Q2HlDTj3DRiZElEeb2CRRLVipZqKbrke/eCSqccbYytwPEdHmRRYaTqNkRt5Mb
	 xPR2cxD6fl6YGN0gmLLi24sm5qG88qnmNygxNGgHUBDp7ACgsqzGTYhxOMZgzKijCTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492365;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
	b=OxgaF7Q1FrUbiGlghAZ39IYzrwnW6XkozzvFdwagyWq3RH4rJMOFOQfTl4rKXzzhGv+o
	 gfJjCUpCQTQG7DdhyMLGHkq5FsPHd1Rdiz70Ns9oBOBaOHTK6uv6C5BZwRUfuAemu3Rqb
	 ja9QsJvwrxLOfs4g3UJxlINTrlhb3FVbfa5UN4sJIQXthWJXz9wyGEHivfMyhFh8XrlgA
	 pv3LmxWKzsBQkPJ5e0afkPw0GOYmZ+MUJsYWgMzjpFU9jX8ITcMUhZr1438pFjoociLEi
	 0S851G2Vnq5zRRqPRvOm3EdcBfna1o2xJoCY13AUfA/CCkgEs6ITOlriepZLZF1z9DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mX7YBNyC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrv9l1ZZ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37850606A322
	for <linux-arm-msm@vger.kernel.org>; Sat,  5 Dec 2026 17:39:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37850606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mX7YBNyC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lrv9l1ZZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B5GmGQs1375151
	for <linux-arm-msm@vger.kernel.org>; Sat, 5 Dec 2026 17:39:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=v2O2gKmvEhVin+xEmUHZda6o
	3Zlp56lYSdvdb6qXjBk=; b=mX7YBNyCuDSjrxNBb1ndzM1HikwGYgharHY8913o
	ugd2qDqSkOK1HlOtdboEG/hGO3Zi1+hnXXVPIUJdOx2yfp/kb2fnKVSL78Spcxcb
	1ZyppFz19W8HLSCMgMh23n7/1gySZEFtpcXaFq4Zkk9bQFx2SXfcAVjG9zic8P6+
	N3/8iqUm5/+PcvQunLYH1w8yrcE45W8yO1I5Fi65S1sdzQ6uAGmR77n6/x1mHGL6
	PB977yYXjP9GO6eUcDPLI0YwgGKCmhATJDA2b7QuVbcrKal1YQAft9aFTNNlpl5S
	dNDtAQ0c9uPnkYAW+5gX0PiHSnMG65Ep1+AhGMJGwVxbdA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbw89h7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 17:39:24 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc4149b885so1624450137.2
        for <linux-arm-msm@vger.kernel.org>; Sat, 05 Dec 2026 09:39:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796492363; x=1797097163; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=Lrv9l1ZZ5d+EIO58rDwxHtwYAt5Jp37ivn2f4LpLsOEg2F5/06FYiXdN50jcKJ82rN
         RjErd9xx/WmyO7I25YeaEcM2GgN+ED/pvCgnKhFOmjR16hDWuzX1lq4djZySL/mhmuOT
         GdoRAJhWJ5/SYjceefp4ZEjPEY3ZWWGA8Ig4xtNWLKx5F4FBCIpVQcxecuTOcEqin6Oe
         4rrHPn7Dh2TByhoF0oUjjIj62E4blRXCSUtOcFACIVAhd/cc7kT1K/LpircHQYZngEqk
         XJhX1jzcxt04oY9tb6jB633+wdvAwMnNX6Ojc1NU1yY9L1rA9wT9pZU4F0OZ4un7RGvm
         +tOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492363; x=1797097163;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v2O2gKmvEhVin+xEmUHZda6o3Zlp56lYSdvdb6qXjBk=;
        b=COd8jkmp2hHjmAfvsiF7Mkhhtdj2/18Xg8EK0q7y/1hJTFDTCv+HEqkmmc/nVznS32
         pUgo6EJAtLbsR+wZAz/hu99B86KTd2iZkcyjWX4b3yoBPH3EAtQikw9/wWSoTGQLzF4/
         ujklZ2FYMdg/ZIhXFDNKGGkFmIKBhupH7bUR8CbZdOnOmOaW1wdBncCN8Vx6URpa7u+r
         wyzxzQgyXUk4IgaTByxswm+POe0i/eQ63U6JnrL1VX8ciUnnC5ut1Kmk811sX7Q5a8cG
         LbgsJHeyatbO7cX1wjfHmfvFtnP7R7Oa5Nyzh5zHglCglNthyPfFal2bgJWgHooi6WJ/
         YhMg==
X-Forwarded-Encrypted: i=1; AL+hErEs1seNikwe18CQBGHYFAkaB99/xyaM+MmVb1B1ygCTHf7Jt5c+37F2mN/jK3KxdnVEioUT51fokdhrh8Zm@vger.kernel.org
X-Gm-Message-State: AB4q+uG8aypN2iH87SeroqrPqGZnynf40LOH22c6NDaY2scU782VbHtt
	mXkSspeQsYjU0rYFeaQ16L9zrqFkL6FJWCUmj5GCNiIsnm+2RDN+mraUAtv+bHRycVeA2MhckOl
	uY08rL2LxLhA2XeAKqZpLR0XM3oG8WM1VMDIiUgs3P/oznuhV3R9QWVJWb8QjzEIZA+bU
X-Gm-Gg: AZFdTZdV6b07gaRx5sJ5/0ftleLwl5J46SdyVkIIxRKGTAzug6cfq7nlEV8W9YOwzaH
	gzT9p4JunS+MlwyBXAfA871FX9nam5ovevx7CtGa50myY82/+wiTPLmJNJmTshK3DyYiIWoT1Sx
	gZZt4aOZw+U8+jLp5z6h6ot3OjO/iDvAYVFTdTMdJnZfW2sEE9+6UlGR7/hflW7eOBBTUgJHn9/
	VE/g8rKR9zLji0z7u7a9h6Go3le1x19xeJrUhAFdlzuhFPJqJzM8AaL3JBzHkomcOmjX0mfYMok
	agXWDMwdN//7S/uEAFIUFf3751SucSVUTby2mJD3XMrtHIzigpJBKSCfCrcfkvtu+fdnlhUL24f
	2FVGjTHxfyNut9CDQJmUvcIGgDqG+nLO6ilFij4F0E6B+aX1NoW5De1esA+w6lQ==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063343137.8.1796492362822;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a98 with SMTP id ada2fe7eead31-7daec750b0dmr5063309137.8.1796492362241;
        Sat, 05 Dec 2026 09:39:22 -0800 (PST)
Received: from localhost ([130.25.105.85])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfa05sm13045773f8f.35.2026.12.05.09.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:39:21 -0800 (PST)
Date: Sat, 5 Dec 2026 18:39:20 +0100
From: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
To: netdev-bot+sinfo@kernel.org
Cc: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Russell King <linux@armlinux.org.uk>,
        "Russell King (Oracle)" <rmk+kernel@armlinux.org.uk>,
        Jacob Keller <jacob.e.keller@intel.com>, netdev@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: stmmac: keep RXC running for atomic filter
 updates
Message-ID: <axRMSAhP3s-hHPy1@lore-desk>
References: <20261205-stmmac-keep-rxc-running-v1-1-35f8cb71cb98@oss.qualcomm.com>
 <179649221052.3305.15602691154606585271@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="G7yaP/+MrZOkgDph"
Content-Disposition: inline
In-Reply-To: <179649221052.3305.15602691154606585271@kernel.org>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfXxwWCBsQaQARu
 6A8Pya0zWWUJpyRq8w21PzSlRjORLcI7++40AB2ql+PYJI7SXKueFxnNDrXnPC1+Yd9epp810Rq
 g1VYUZxDsazGSNqKyL/HdBOX5odQf/8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA1MDA3MCBTYWx0ZWRfX4KigSFlLaUmB
 XthwkkeHfktVivX9K8ReL7AzkkHjmpmX9ziPVRJYUgrE0E1/meByD7myhUvjmIEXIttuTl1XxxQ
 oheL4B2DErYHaIxXLB7HiKixH+WLx25yMoNulUkmY7/5WJSGGEiM8dxAlEOJ0bOWttTqcUISTXw
 UMBl58j0CBWAm/o7PRtmVz1j9KUhfJjVjQXZF666vdmXh2FZIdvLVxV/gWNkWn+PWhOFnQ9mtPj
 GmKillB1uXaTqMOXU/TooOlG9KhbAaJgst8yESeG8gv3MAg+o+u8ygPvtryFW9Exf1OfTw1rQfw
 qJ6dMf21pbJiyBzGoGM5+3y6r615MuzQ5s+6Qm2m3QONKoaamUzFl7818DK88LSkZ75vSKyGo+6
 Ey6qWp64AIPlddxAdCGEtv7Gk11LD7R1uzpqRPO11E3YG7vgx+ijOY4f32ySeFI68XpAkDxY8Xs
 YDp2Wc9G3/KzCOOwIRQ==
X-Proofpoint-GUID: FDXDq49-u9jl2yovgi0QFo59FqwgsELa
X-Authority-Analysis: v=2.4 cv=b7cncdGx c=1 sm=1 tr=0 ts=6b144c4c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=RcFDq6c+avmIvxkL9iwlxA==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=jeKYxtEjmYGD5WCmXysA:9
 a=CjuIK1q_8ugA:10 a=B3okE6xkt7-XG4QQ1noA:9 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-ORIG-GUID: FDXDq49-u9jl2yovgi0QFo59FqwgsELa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-05_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 impostorscore=0 malwarescore=0 adultscore=0
 spamscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612050070

--G7yaP/+MrZOkgDph
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

> Hi!
>=20
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>=20
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.

The issue has been reported by sashiko

>=20
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.

This is a real issue reported by sashiko

>=20
>  - What hardware the change was tested on. For driver fixes please
>    mention the device (and if relevant firmware version) used for
>    testing, or say that the change was not tested on real hardware.

I tested the fix on a Qualcomm rb3-gen2 board

Regards,
Lorenzo

>=20
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>=20
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --=20
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.

--G7yaP/+MrZOkgDph
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTquNwa3Txd3rGGn7Y6cBh0uS2trAUCaxRMSAAKCRA6cBh0uS2t
rAb7AQC7U2af6qbCJKUbOHQKun9fy2S1Gs1RLC03T1PAwi9fCQEAwva4q7g5Zcqb
m/+WYychK6O4SMl7o+9+001ctdwMrQM=
=52ZJ
-----END PGP SIGNATURE-----

--G7yaP/+MrZOkgDph--
