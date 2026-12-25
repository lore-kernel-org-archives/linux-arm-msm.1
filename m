Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798209775;
	b=KoRGeXLhEP0G2bALiUt5S/56Oga0gzeIOkxkuBWhO0wYr/cm1OiWJFHZGBedT5WvVxm1
	 clxFfOeg4xQkX2YVT5974kQIYNDtOpS6RX92NScotrwUq31ZXQLWL9HTcPUDEibkideiu
	 QtwtB/2xawLeWbp2IgL1g43m7qTjSDTG1Zasjr/Ha+s7eFTepT4fWTE5zCxZt2FcmOZDR
	 7lqvskDMdDzgOVFd4NIzfzHXvcUS4IsMuU/2WPQL8OFXc3ykXpGVLSLwzFmMJnaET8C4T
	 0jmIq2txCOBH2Ev2U+iNye5RDVS0HZHWEOFZfk0uyWxRHp6yYI3yWtoOOZj5LkDAO9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798209775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
	b=iB7/UF/hECgT4rpKuJKqVw58lLyzXNz+c8KTvyFhaCR/I+0AWpHD6dIvjB65SB2pL1Zu
	 duUOus1PUtmnEY8pVMRPjBYy5PyF9FX/FKDhboVTe1REETKl+8ju1FstpW4+re+97tjGQ
	 vHeTWotxP9lTUu3+a5HPeTgIQL0xcouWPSjmXm6/AWxqJ0+252MUM3HhFm7JZoUvnhCWb
	 F+gqRVS6RQLSoIe//twatqzQRA3t+2JlFWv6gnqO6jYsWeheUCEOto/sbYx6Zvqnh1jPZ
	 XelJUbwkR+pnfXZORtcMM2RrhFQ5lZRjaJyOZ4cUA0n6WihPbqxn+tSH0GSyf0dXGSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g;
	arc=fail smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70909606A31F
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:42:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70909606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WsUlDzq0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VN0kH19g
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BPCB1Xu3420898
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=; b=WsUlDzq0bocEbHC1
	iLaKDg2AZ4rt2WG4pMXTkwNhttcY53Fjx3Oct2TTOXgeint3r1bixN6ikWK5l7cA
	W1cSaD/fPVPoORhV7T5Oq8531rUMnJbvtuywseakV7uNL7T0dyMDeqxj+kCYiRUV
	ge83n+RwZ8NOyUrW4iXG8emYwJluXNe/UWJfay3jhFe7vHWteoJAlZv4Cikh9G3u
	HvCScYMhi5cd7ZpC0N0B8N423Rn8vTChd8Ofcz1XvIwqlhI5CBzs6dum0vZFUse7
	y42/mm8tuuhkibnpbbwXgiL2bS37bJmFwaJGCMVBT3gBAlgSKHMMGJ3d9Kz0w/4v
	m9fmag==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk46rx1v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 14:42:54 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a9d455ee4so8212731eec.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 25 Dec 2026 06:42:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798209774; cv=none;
        d=google.com; s=arc-20260327;
        b=HHnSqyGX9tHE+ocDws7MKdITPWLpfqNtXg2sc8EeDgmGLGURy7cUOVIXGlLsUFvsWZ
         AoaS4EfYJRKhZGDem2q7627r2krS2FjsTHWQEZyCfhc4Nhb93JUBg+1dwOnUSCjF88TH
         E4QbRgUIwJMZFYYZxfl3AvVC/vjPezrvwZ5eT13LRmT2YjHi8i6geLK7S3JI7WMDNRzK
         68QCoYyBIaUyhLAFS4WnItsndPlNsD+sF4p4y+Lcif2oQ4IRnMuXKMHzzY7stOS3P6oy
         0ubqmvDaam+lyKKAvruEKzvcwnbn5AZ1RIlN41ziIUiDUTFTjBtqIAKOqidtQ4wxNrxn
         e8QQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        fh=Q/6ZO7DG2Ddo3KeDrW3EMFbV2UQPW/qrnk90jE8hSvU=;
        b=Gv621YfPouN1m5cTmMiROj8qMX2K91NhqYZDLHgHg+uNQTWCP1DpK85srYt57j/AvY
         iFR1QTLaJE+vx3+EmhDWKGHOh781SLC+0sbKaWDwUb/LjjzH64fnGkhX/FmbnCnyOQt5
         dallTZtgT2K0XaVHeHUd8aI7jWpP2zAlQY9oLw3oSiUIDfXb6fa0ReHvNjXVT5KUKpk6
         7xeSkaTaAnyBdqOT8rfknxTRkPxzahquK6DO81OrKKpYcUcoLkzXWbPdgPkx+z3mzOE5
         I4A34xqfZ+GLwqgVD4GpY44zpwCiVyNx08WN9vSftRMd0Xxwd877w1OzKJGB8xKCBYoJ
         g72g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798209774; x=1798814574; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=VN0kH19gTwPpSrCcweyU/VY3vu3lp2zpT4UNyKeUxkVQW7eSLCDlktjwAXOboRaIXc
         TUdKMlUqEu27Z3vucyJdKYEdZkyI9HgDI+mBjv1exwPesF3Y4K/I0fHDPsbmq9wh08nI
         V4m4A/xI4n+ysrd9WvPyEaNu6cXvqHeKF0I/T5pFmzEbmd5EGrJYLCLd9F89LShzZgdr
         Cnaq06jm9IPF1R4+hilAvzyUpK4FjcCtB6HWI2KWuy0uKO7xNIj25LQwphfGiwdkJ5V1
         so90TIhmmRGjioj6UJc4zsckQBb5ISBWy+BriCV44xWZozebRAjGP/DXXi+5v6A8nuKy
         lgpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798209774; x=1798814574;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cIJt9UT0y6NQv45/DLEDJu/DIGaZSZ+LN5xM9ooqS/Y=;
        b=1A/lTzalvCPn3tqAzIT6DCugzFP8tdb5BfD2xyNvUm/dEWYpPj29wvd/lOg3sBCboG
         fLRSeVYF9UqVoLs1HM0v3RQ0WfIE7IXpCL5WlsUlOKhgqRV6OWIAym85xrhr+fA9SbLr
         CiJ7gwADruI8hlgNFkc7yTlJbKW8aP1nE5ahjZ3Ddfm1VPX7r1t/4tCbgvZD3krxnyq7
         f4N77+XLdyzmHusAkpeUmFtxeZKYrHgcF3/lFxvBLYCLUwPTAYYv7hn50/1cQBqyWWoC
         sMu7RMFEDj7klzb5fa+huJswU4B+S8UOgS8O7UCb+Ybol4E6RJLz6Z4hfPtoZobZWVJN
         J5Tg==
X-Forwarded-Encrypted: i=1; AL+hErFj+wzxj5EAkJ0T3DpdCdx+XG7M1Y8Rtj7Jx8PNSPLBcBHNiUJVdXfo82C/Tge31a9FkpmWeWf5iQdYIeQO@vger.kernel.org
X-Gm-Message-State: AB4q+uEqtZXRbN/6w2XvxYsYDUtNZLmN2wPO5nu3XcVEmxdzfKa+F6UX
	E9X0OApLGi7ssQfE1DKAqd6/w0mVBeRFT9XX+3UIqN4c3vVRW7lzW/IhtuVjUp6PdroT3IMWqgQ
	T8QlD6FNpicEnllfWojT0X/zlxWE4afRv1lgjzzJ/6Hxz6N0sYBFJu7i/AE6l7ZNlrZ1s/ohENN
	5w1aKGR8V0Sq7q7UkqtIG5jKq7B2JZDKU9U5ymVnnWS/I=
X-Gm-Gg: AZFdTZeyW1PnYOWrcZ7HNMvADWz4/iCAGTiqieIMJL8SO83bk2OX964623+K9fEv6jK
	9KrOvVUkyFISukn0EPiye3Pm37IeIxmFQbfDg9Nyh497sRI4VD4uBl1R5T/bHLPT7pDkdI7DuV5
	jr8lvmblOvp47jd71V1298ptcDN1JK6ISKkfuXbn/nwx/Xuin/mjFQUp/C72PJUI8/Vg==
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id 5a478bee46e88-38b1fc8a16emr21426059eec.22.1798209773801;
        Fri, 25 Dec 2026 06:42:53 -0800 (PST)
X-Received: by 2002:a05:693c:2294:b0:386:ebc5:3dfe with SMTP id
 5a478bee46e88-38b1fc8a16emr21426029eec.22.1798209773314; Fri, 25 Dec 2026
 06:42:53 -0800 (PST)
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225-qca6595-bt-support-v5-0-e46f548b0d61@oss.qualcomm.com>
 <20261225-qca6595-bt-support-v5-1-e46f548b0d61@oss.qualcomm.com>
 <20261225-sweet-therapeutic-dove-2edac7@quoll> <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
In-Reply-To: <d4f52cf8-a597-4630-9e85-6027e1cf604f@kernel.org>
From: Junlin Zhang <junlin.zhang@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 22:42:41 +0800
X-Gm-Features: Aa3M54oh6F50X8Qy_voS8PRJg07ZXQHY415nTyaXCBnx3gbjc6jG2qgJ9VPLrnw
Message-ID: <CABEgwVNGHVHhXpj-23ia6pE+613EsoP7duiFp3dOpok_yoOwLQ@mail.gmail.com>
Subject: Re: [PATCH v5 1/2] Bluetooth: dt-bindings: add qcom,qca6595-bt
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Marcel Holtmann <marcel@holtmann.org>,
        Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Balakrishna Godavarthi <quic_bgodavar@quicinc.com>,
        Rocky Liao <quic_rjliao@quicinc.com>, linux-arm-msm@vger.kernel.org,
        linux-bluetooth@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX1g3K7+CB+nJl
 yEEUrh/uPLdWvQ3quPbFo5mD9DQ/HsRWIVnGsD4hJOcG+CjgRllqitq2ztEHMzgYENa7DAFQABy
 nOvbTvu4zPY1xEXk7DfVbjrZP59uXXY=
X-Authority-Analysis: v=2.4 cv=Urf2pOwB c=1 sm=1 tr=0 ts=6b2e80ee cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8 a=bFpduCsOeZ74tSISwroA:9
 a=QEXdDO2ut3YA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: J4zLU4fq4B0fhmzgQ4ltFQWR8_gd1mi7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDA1OCBTYWx0ZWRfX2GogAOJPh2XS
 9wqVrBLi9AAD2AyqxuGdM/EiQCiOCDHP6MNtdIqX2Mul2Gy7q0E4qlkMqKxeDEoGh5BCD2CBl5l
 lci7Pgpn0iplRPohWRs0nkJMBrSckq0iCyKacmJsneEgkN+RhxPtOda3rPiY0nwbz3IEniNuLVw
 ILEZN83AWL+Vfy5fMHR3zO+0AnkPE+Dg/HGJh2N8bHEje4LM1CnSX5YrirB29lbhjwwTyCrIvdX
 1WRLUe94KaMXg2Ky8x1LCVZtzAV0HnPvBp0ZYRxMh0DOxvuPoKOytJNyj0v4yFCCaHfJvEGc0XR
 +F65VxlBJWPImq72ez7uwR4B4Q7D93MOY8cSMZQC0VJTWBXYUmxc4vNbPgbk7vikBAtUh3yJs94
 vSdy9xdpmVerHH+t7fiHaH8B4RSaC8mvX5L5yb1Ga2oZFsqhf2nmSLvVqd1pSH9BeB/BoiIC0ph
 9tuwEvHwOfSU7nMpnOQ==
X-Proofpoint-ORIG-GUID: J4zLU4fq4B0fhmzgQ4ltFQWR8_gd1mi7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 bulkscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612250058

Hi Krzysztof,

You are right, and I apologize for not addressing this earlier.
I misread the review comment as flagging missing regulator entries,
rather than asking for a hardware explanation in the description.

The QCA6595 is an M.2 Key-E module that draws power from the M.2 Key-E
connector and contains all necessary voltage regulators on-board. No
host-controlled regulators or enable GPIOs are involved.

The description in v6 has been updated to reflect this:

    "The module draws power from the M.2 Key-E connector and contains
    all necessary voltage regulators on-board, requiring no regulator
    supplies or enable GPIOs in the Device Tree."

Sorry for the noise across multiple versions.


Best regards,
Junlin


On Fri, Dec 25, 2026 at 4:24=E2=80=AFPM Krzysztof Kozlowski <krzk@kernel.or=
g> wrote:
>
> On 25/12/2026 09:22, Krzysztof Kozlowski wrote:
> > On Fri, Dec 25, 2026 at 10:09:39AM +0800, Junlin Zhang wrote:
> >> Add device tree binding documentation for the Qualcomm QCA6595
> >> (Genoa) Bluetooth controller. QCA6595 is a UART-based Bluetooth
> >> controller in M.2 Key-E form factor. When the PCIe device
> >> (0x17CB:0x1102) is enumerated, the pwrseq-pcie-m2 driver
> >> automatically creates a serdev child node; no regulator supplies
> >> or enable GPIOs are needed in the Device Tree.
> >
> > Why? Device takes power from thin air?
>
> Not mentioning that you GOT already this comment from Sashiko at v2.
> Again at v3, then v4 and v5.
>
> So you will get it now, next time at v6, v7 and every version you send,
> if you keep sending the same.
>
> Best regards,
> Krzysztof
