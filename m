Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798173446;
	b=TAEx6QricjULKgyoJQMsBdBhJWktMhWfVxIvIH2wXDuv6i54bOyk2jjSbo+G5Pl+9TXw
	 21yuUuNn7gpuHD+C8jFcPxtNiY2JULNACpLurbshvPyHCpa2K19+yidhj9T25LpglJB+p
	 5iJ3uis9OFiAm9B5zPhZtNQr4atrgo9Dx0nedwk/Frhi6M8NEetBQ0lNDf374qTou2LnV
	 4DqRL1c/z5N4bGTSP07T6e8V7EWDTyPWtaTLXyNKnGUtExbiTVgE8XS4roC76dFZULa9o
	 iaaz2kqUizBmq2dBV72xre+C3P2+FU866x0sBkG8055wfp6ALw8jakgWdB4NTvdlK1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798173446;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
	b=gHEZcqyW47tUk3zvPxcdhiWJ+B+0BDFiE1eMUnrUGK1xMD1YshLXJ0yJ2iP1sw8624Nd
	 jCHh2oEOZEV76GI5FzbRkfsgyUgZsccrV53YJcHRNEKLWMwDGPrI5HSyfl2QGbXvy99Td
	 8tqxu6+FTQvu1F0fU8Yybp9tCX8nlE6mTcivED/rgShst7jz52Q59TTauMEY7IOb8jHN+
	 ZbGEgVgqwEOFtO+P3c5X8m8MMgmvaWEu+YUTSsMLZTar/1D5PJ1XQ/irJsW97N/C8bylC
	 YdiGoHi6p+lRhINEOSJ5xdkzLm1sMUUTU+jcgU3DmLOf9EjV5NztgUkxnEXaK3tRABQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHBkaglQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36CD1606A32A
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36CD1606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hYsKRyAF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VHBkaglQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP41Ap52100243
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=; b=hYsKRyAFhiA2pDNl
	+CA/nL4Qb61P8j4YntlpQMYbBrRVitwnVV2GD+tHo14Dhbp5jn7huO0uC4gtfPe4
	oOXtFnB1VBf555zk3RUkNiH416YXifkIbevxZpNlCs7pCowZULup+PxlK83Nig4p
	fA4WdqbMvdbnwz5Okiie4ZloxiAKmhomdgGF99qBVShgOGYrFgWZLvrdOg0BGtc3
	RtG8kMBuFb43hQxoj9q8Gy2eW6L3KXvFHIejTcyz/PE6AfIbyoo6I+YRtW/dwcZD
	Ytv6goQdMUIVUh4qpx2tgNAHb+9MUlYEE0HZSdbEx7hGGf115cWHlYZD/7Opu+69
	OSoG7g==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js8hfh4qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 04:37:25 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b8fd36f990so47933287b3.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 20:37:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798173444; cv=none;
        d=google.com; s=arc-20260327;
        b=ZNBKZHyCZIKj4eA3aU4KDnJtF9AYYjvQIhBsS55pJQHRkHd45v87Yc1tJOuVIYxsHP
         PUWA0eon4kbfXZGtrA/hb7sUQxsN5Dz7malJJq7eufSJtFFeojdeSiISArNwlvlO/WY0
         iYgiNW9VGvdafoekP5dbdVpnEH1zF7vd90yI3ztwsskvui6+V03HlADDsrBbWqfk9U2r
         M3dr450unVWDaNXjGDA1uau1Zbf6cb21WYWPqLU8YvXm298dJUBd5WStm01SKFJiz/CU
         XDvUAL9pn1lGK2tZQ8PSejtbOCZM6Op1mjrm8pOS2AMarSu2wtefrjJXarf7+IrQLKBm
         R1Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        fh=vntLXXczOeK4H/YFTZ+0vbnBnD7TspFYUcSDYExvgo8=;
        b=aUyi/dx7IRPxNtYdFVuR3Z4If/3bOVOT3uiEhMHEhYThOxXhyFacgCK7ey1dtj6eHH
         NpVR/K3kCTbV+icZnPKcgAo5mSNJpJQi3HbkpnyG8vDAH/c/xAh4HANLecpaXwi8/Y4p
         +kCWtIVE9QRZYDooQbJCEhZXHl/drPELKSlWxIP8qVYCVvlU1kY9BuvgNBggch8wb6in
         xw6QneBbw8UdSx6TxQzG9qeNaL36sqPKLhEKngJof0lWnfhONPEETRQ3gGKKkaqBsxc3
         SPLRd20qLez7Y9tVwTNYTT0B5OPRFgHUPSTq6DIhnv/52Z+F1D9fskv0PIqrlSGuxzWk
         A9Ew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798173444; x=1798778244; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=VHBkaglQqHHR/MKXJ+DkHg6CxUWT1l1Yi77ZBgYhFCMXO8og/nCJm2+ctk1CdPUUzY
         e0hcKEzQs+a66JiYLJkV26K0XoYq9VOHma0L2JbQM3dc4LoA61hSVHqTUUz0E5lqopK8
         vwq01R9pc0RB9WTsE9JlgEDhSpdTHAqbthcOj6kEToCTX2vez4eLvT3L02S59h0AJ3RY
         C9ceb2zmuWocZVGlzZPDaxXw39ddxdCp0f1lpUfLAXIfJ3YQkvYziWGycEhosDHi0PVC
         KKy8XXYGL3tefR3c4BZkvlgI/voNnR7YwQ2cWFCjYI8MreS1O/dm3BkyHVKpFzg0Pfe+
         xEjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798173444; x=1798778244;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ko47XU9o6cTJ9SrddcVCysKJk45692biR6eYA/k7le8=;
        b=jdIJYXAx22FS2HgOiiTCeWhRWs8B88I7HTu2KN7UcArDYtlm1GSsYeIy3C8z6R3wFH
         XMp0AGCr6s8cNUFwsEfBENEhZcjlFHcEUoxa1nFlHgC6ouRj8ur8xuCvcYz3giQV2TAY
         CHBKrmv9NUP+vT1VMDj87jn+kR6/XLLTC3dJYEyw6CXNalizHR8VpSvcLvCFnI9UcTt1
         /+cC/5G8gZcAptuyU+cNIncxoZR/k6cCnYu87xAhfXN6x2L+odizqEJb0ceLG+zmrKuq
         kmQMhp2+4rJPsPaCExTdzw0s6hJMDLqbtWuWG036bSLUSKS70Vjr38Ome7z7SkwWSLCy
         oL7A==
X-Forwarded-Encrypted: i=1; AL+hErEBuPgRjwYXe2ZE4mtFIWFW2gr5WGH8E8pq9e+iCUISQ1bmTnDyd+OwyJa3slosX0+8X7pAvPgNIQ/ULP0p@vger.kernel.org
X-Gm-Message-State: AB4q+uHfnuYTvxVa1MqsN4OJZbQ1/hVo8JO8TCEA9FkLQuJAt8vBjq4X
	cu0pQVBwdU1kxYuDtP1JHvZlCHtb2HXPMB8MToOUcMiTBTBxtn3CFlmfzTW5Iw3g7PDeIC4zL3G
	NvnxkeM/TeWbuE/k+V2trq/zliEnoXyPx+KGx0xIvCXFD4ofECa38+dXjkPg10TF2MR920IgSoh
	WCnDBdkjZcUY2S4h0ClG2IEX7CGyE1jPsufcKQyhKl/jg=
X-Gm-Gg: AZFdTZcjIiSHQSdW7mumv6GIk1ne5HMT6oDMijtTJeIdbcC2F9OJJfEEQJu53tuNutl
	dJNi/OMrYAzgFfeaoiW9UigBvVb2WXOv8isHjXfm+1182f9Hz+CYGRQRsYipryrmEXbp2+MNdMA
	OEtpG1w4t5RDuWCVtGCNtxj2HXPJa41NgciCxvS7IOq41YRB66BDA0ewRXwuzWHQ8P1EWA
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id 00721157ae682-8b945d8ec61mr5656047b3.7.1798173444559;
        Thu, 24 Dec 2026 20:37:24 -0800 (PST)
X-Received: by 2002:a05:690c:d91:b0:8b9:45d8:e09a with SMTP id
 00721157ae682-8b945d8ec61mr5655917b3.7.1798173444128; Thu, 24 Dec 2026
 20:37:24 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261224051715.1129100-1-shengchao.guo@oss.qualcomm.com>
 <CAPTcHHR0ui0sPZ36uiuCZSi4kGDPsP2tjM1kAqwMByMGLXO3hg@mail.gmail.com> <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
In-Reply-To: <ce631568-7a0b-4a40-a847-2b679b498495@lunn.ch>
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 12:37:12 +0800
X-Gm-Features: Aa3M54rt7qG41LBl20WI8LNnfQ62Em3Id8rcFtnUHewOF8r_sszO_JXWCgKbjMY
Message-ID: <CAPTcHHTj9TJ8XTLai1iNi5RH4VwzTn4mQgBsfSwnY3veMYDbBg@mail.gmail.com>
Subject: Re: [PATCH net] net: phy: aquantia: read AQR113C abilities from the PMA
To: Andrew Lunn <andrew@lunn.ch>
Cc: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Jakub Kicinski <kuba@kernel.org>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        "David S . Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        netdev@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfX6LEa9L6uO66O
 kmUDFPbpX2Pt/d/M0w11eksfmrNdMqYwGzsCFM0d1ZLnwAmlJISUjpL/R/z9gon2LpJxcf1QK77
 n9C/vr8/2lzjR+o1gn6pAnd07aK3cMA=
X-Authority-Analysis: v=2.4 cv=OI+yTiaB c=1 sm=1 tr=0 ts=6b2df305 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=Y9o8NqZQWh3uEnKIINkA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22
X-Proofpoint-GUID: b4fdf5G4VE7LBVTQtganEUHl5VBvfkVc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAxOCBTYWx0ZWRfXyG0vQli1pNme
 4TAB0uP6pV8KlJD2cPzyOoCUCPoCe5bwYX/RUYM1SomdeGiDCNhiZnU5v8DIV1vAJFyIeq1lCSt
 QQyVzObe+O0/qWJ9sYfLyNXeaFUSEfDopT/iEwieplmGRQoZHu4JOjDst6tO8XNSQ4rFQte5Vlr
 0S904NtIMNwD84eYs4aoO2AaxZtBeoWMXv7GEkM7UP1SlrcU+TBPLQ44xm8Nf/J/uNs0anSm1/v
 SP5wUfKZyRaOuGPW32o8GLZEJD9IPy85TG2DanPv6Mym7TQW4oEuoD3BcPGyMxHuBYvsb7Uynon
 OEHI/V2psdUuir8X07AUZAxAhjFJ2jBn1mRS6FsHdxN3WjTEHa0Z46Bq6WJOjL9gxq3gOAJtXpV
 DdiY5nDZI3zvZITq7dNvIlmVP7uOkVRKtruDsVvwSnARYxL0gcepk2O9YDClFUUQAQOYrj3vmrM
 hSWC0U+Vo2FYcEHzDMQ==
X-Proofpoint-ORIG-GUID: b4fdf5G4VE7LBVTQtganEUHl5VBvfkVc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250018

On Thu, Dec 24, 2026 at 6:37=E2=80=AFPM Andrew Lunn <andrew@lunn.ch> wrote:
>
> > >  static int aqr113c_get_features(struct phy_device *phydev)
> > >  {
> > > -       /* AQR113C does not correctly report 10G in PMA extended abil=
ities.
> > > -        * Build on aqr111_get_features() for 5G/2.5G and add 10G exp=
licitly.
> > > +       /* The PHY can be found via Clause 22, in which case MDIO_DEV=
S1/2
> > > +        * haven't been read. Set the MMDs needed to read the abiliti=
es.
> > >          */
> > > -       int ret;
> > > +       phydev->c45_ids.mmds_present |=3D MDIO_DEVS_PMAPMD | MDIO_DEV=
S_AN;
> > >
> > > -       ret =3D aqr111_get_features(phydev);
> > > -       if (ret)
> > > -               return ret;
> > > +       linkmode_set_bit(ETHTOOL_LINK_MODE_TP_BIT, phydev->supported)=
;
> > >
> > > -       linkmode_set_bit(ETHTOOL_LINK_MODE_10000baseT_Full_BIT,
> > > -                        phydev->supported);
> > > -
> > > -       genphy_c45_read_eee_abilities(phydev);
> > > -       return 0;
> > > +       return genphy_c45_pma_read_abilities(phydev);
> > >  }
> >
> > Original patch manually set the 2.5G/5G/10G abilites for CL22 mode,
> > now it totally relies on the PMA registers reporting 2.5G/5G/10G
> > correctly in case of C22 access for a C45 PHY.
>
> Looking at the driver, the aquantia devices do often seem to get this
> wrong. I suspect this might be down to provisioning in the firmware
> blob, and provisioning tends to be per board. So there is some risk
> here. I really wish this provisioning would go away, so we have
> consistent brokenness, but Marvell says it is necessary.
>
> > It does not bring any benefit instead it raises risk if PMA registers
> > can't report correctly in some corner cases possibly.
>
> What happens on the platforms you have? Is your provisioning broken in
> different ways?
>
"PMA registers can't report correctly in some corner cases possibly" -
This is the risk that I can think of towards this patch, but I don't
have a different board with AQR113C phy (only rrd board is tested till
now) to validate diferent platforms in different scnarios.
But as Shawn mentioned "If an AQR113C that misreports turns up, it can
be handled the same way (e.g. by adding the missing modes after the
PMA read as for the AQR105)", then it's fine to switch to this way.

Regards,
Hongmei Xu
