Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796794883;
	b=ztVJOGxOpXvcZPhTVfpFW81YKKZEyXh1/HrhnKDIgz8bS8NT0uoEHB6kxKnbK+I4Ncty
	 euAfU3MROFEBZPrGGYKgZNEGNduQmog04Jf9b3F+IATBVVC6IDAwT/UO3sBz/qra17M68
	 Jcfk+Egt6hLFsSNL2Ys4hn6JElTMumkJw0OLjiL2rr+CDDpGGPO810W3ci1UOgGQQrwGc
	 0W+gnGFu17Xapz51WWwEruBjvY8h16bH1NUkawuRDVhioh4XCZi/NBAzO+FvKHky8EY4F
	 YcjXSOUkXb/UZSKuYFyJZOKxy7Ucc/Byf64mJCatk5cQIMCiccIWhz9Qk8JYA69uv0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796794883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
	b=pgTF2PWjJ1Nhkq7MVBvgIsNNhxwcH0sofc0+PfwZS7tBHSnNVACIyzdYyjj5FsVj30Wo
	 xHJRQNHCvHOBFG0HP45qRDKI8oIA9fYTww8n5sqry7XtaiRM6HU/vVRVq270jy/AbPP59
	 NMEdtx22cDUA/dGwB0Mo1Vdw/IdNm5hPlp+SqCqWr+CXR1WE6dq+GJlbuvRYGAIffwyLr
	 Jk+pP/zhXQLem5hxpNkioROiOJidQJAsTApVtvNj1bW+nwW5m0f+9yJvhrLIdIe2ClN3U
	 a/bY3N3DA7VMrkwLf4HjrcfiaeS0NEElhN8qpIE6t7J4QLyxbA2wbRbbORhQ3G/tzCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E87606A336
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 05:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E87606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HAOsiRmB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cTz3DIMc
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B94D2xK3869584
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 05:41:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=YBLGndzo57qYJscORFjKwZ5g
	lXDtVsLtGKe+D348diI=; b=HAOsiRmBCynMT7DgfPj2QuP1UOV4St4Nt0i6fnYo
	HVM/IYsYat0FWEa57gLbXZ9hE9m16+SnKFWfUkRsI1wlFDtrcak6siY10Fh35CEJ
	6G6LD/LeZrBEF8qZNw/a6Bw1gkiQHWMnDBnDg/VfoFJ6zHg+AF9soOi/HrU5B6Z0
	C+q4fPqgjrRJ5LLyjUWDFRNNEanwDwXRoFWiy4bYZmFdcbTOtIOGs3C9i5bAFp11
	R0BO62QYTIXrsuSj9UR7VMrMuY/UNR9AA3UIPR55mTaazcyAcBHdGcPgfoT/zpnv
	U4yIKvCwvnt1VKYigoz/z9u058oKGOE7ait+HjrkuZ9wSg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqh1a1su-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 05:41:22 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b435a9e341so148130a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 21:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796794881; x=1797399681; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=cTz3DIMcCMLhU1gngE6mmjhGo/kuzVvMTOYFXabGZ7+8zOuFrgdH9kh67ZFDymxmCU
         fY5TZQLYLfxrKf76JLGDOSC1Y/gyZbPEcvP5XPEcVkQtZuUYMbH2i5HxFUvze4y9MDpF
         Id4bnUjC4AYH2NroE1hbvs9UUD0RtyywFebfpKM9drwv4MB5tmzPDcs6Xne7WibIsq+8
         yr8nhO6CuAua6/vBufXjMI+t6VU1mIJqK5DDt4A11wrDo1x6DKnTs7Vk5KnjUnVvbQkD
         zqtZS+42+uJVtYT0os4PTy0hf/ISVrUwzwMEqTr6cZuKmxe7wRF2tkdSq5T+v7r0rQH2
         tXCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796794881; x=1797399681;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YBLGndzo57qYJscORFjKwZ5glXDtVsLtGKe+D348diI=;
        b=aDYo+5rsAueOy5xvOhIqP1CsamlvPDij9EA/i7UjYG8TBxI2Sa2oX9FQo+yc0ZBcZK
         ywGODfYSV+TgSWHHDJSOrP0SumMYem6ODGcNliD3V31mX2xt6UasNMyHvr/MnryJzMMt
         Ny1LGGRCGLwIrALQtgGe14dsijexFd2Tc9EXcjGCwxmnQTk764b+LQAnwhq8qfBZZeNw
         GEGQkmKjAsOVI3MTURrh5FsN43ViXcVAVIoLXNPvbkyagPhmR7TBj7b4FkhzO6hWRgQ/
         1wtZIQM/Oh7Ddw/VismT9Ezw30tEPV6tpabTWUB1e6LRYA60YEWPetl588Qzbe1Qhv5g
         5KUQ==
X-Forwarded-Encrypted: i=1; AL+hErFvlXUSV+mEEtlLe94qlqdkhLZ3XX6YqispTw6F0hGnoEtfa6cdKTSGv7D1hbEJngejb1waiZpLZtK8Aszx@vger.kernel.org
X-Gm-Message-State: AB4q+uHLH93T15IQTM0ie6YTasHIhDbrGRfnCcBFN/mnNruH+kh3dKDV
	WBjA2otaBsuPyXUgQ7MMQLN6X8M6DO3CFfdXWzTF/5Jf6BkbajI1VYQpX0BFNdGSBeOYDutHOMU
	Ev01J/K5SSERVdjhLYVotj17xJFYCm+KcWvlcjOODNxDSN7I0v9dkA8tcQzSnYdAGOqJG
X-Gm-Gg: AZFdTZdoYNo2Hp7VKTr/2w7MU024DhnMfyhYLofO5qdchmt23E3dxVWHnAosVMQ0h42
	y9PEhQ76i4ny8n/HTtOkDt+ikDCNS+l3dqocsE1j9H+yMgM9zz7Ejb+FanPo53Wm7YkhTrn1E+R
	ZcWOkOOvxMCjQMRO0X2Z5N4JFIoRDsNGeSroeVZjdiP5CmVFwCmq/VDaEzm45KlIqF/W3QayZIx
	MDmmAhaPoZme0e07jzdHoHxzAW1Gf6oT8rRZDH2ANSyBr1l2208tgQab02hWmOTklcFu9ZahTct
	aA1GGdgNAbyGhmeUBUdQd3nyBmDh3VBi3loL7R2Xro0RqYtIRcbwEGc1TWfuvMz6YASSKHehGu2
	lVTWsJr9o+KG6I1FP8voj0FUj4EuK39dvsJyowRAx73h+QMgNxVCkImC6w94WYOwrqWqGcO/bwF
	pVCNjMI+oaWHNn8ftqQCFqN57DjNWh3bQAbqdXXZ997u+sbcsEGT873gaR3xub8y3QM2shBHDav
	R3THWsqrvQfboGkhVpAM+WrWtg=
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128298a91.3.1796794881120;
        Tue, 08 Dec 2026 21:41:21 -0800 (PST)
X-Received: by 2002:a17:90b:3bcc:b0:3b0:9984:18c6 with SMTP id 98e67ed59e1d1-3b8708bf19emr3128262a91.3.1796794880684;
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Received: from hu-vishsain-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0c9fesm435792a91.4.2026.12.08.21.41.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 21:41:20 -0800 (PST)
Date: Wed, 9 Dec 2026 11:11:12 +0530
From: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
Subject: Re: [PATCH 0/7] arm64: dts: qcom: eliza-evk: Add display support
Message-ID: <axjp+ISCgtXipvKk@hu-vishsain-blr.qualcomm.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aa5d1ce8-9078-4a71-9cc5-e73a2d81d15b@kernel.org>
X-Proofpoint-ORIG-GUID: 8Jx4hAIPqriRawso-FcWJXfPAAMznPmr
X-Authority-Analysis: v=2.4 cv=Wc2Z+EhX c=1 sm=1 tr=0 ts=6b18ea02 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=cSziVDP4AAAA:20 a=iE-JTsYvWRF6eiq5fEkA:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfXy+MeHr0kBfJ3
 2QQny4KH0llGcERgCrheQokUxg883OtdNBC0NpHzA14W9LRO0Ku1m0nCAIiOvIqhjHhwgaWoLrk
 0haImxFIGotuOOr+Pl0G8zIKgfBSSKVRH04yWYTVwWEEMEok024WYPMXYsc9u5uEhwXGb2u4Tcy
 awrn52EGNon9THoQWGoB88KAaKDqHfBdFIEQihsnR9mVf9o/hk3oXVwVs2HcmYtIrKYIQkLCDpa
 vjlFptpg/zvkX2xqyl952Sii+4pNUKVFsF4wA5PbX4kId3mfPK1I9y44EaIqX7OoxarpCx9hpnn
 FCxv23HuTp54fYBOeblJSJhHz2pF6Vo4OsXH49GH1reHW/zDXbxd2Wu4fmUgS23CgnjSP07jnvP
 kmgKGi92omN50CViQWfe8dd8tAIfU1mKZWCWsdW6pVUDi//vy1wdibdgN9QGCWF/wCtruInUbY9
 PhG6b12X+WjWfiR/2Yg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAxOSBTYWx0ZWRfX11z4ObkWZPLc
 7emGfLoCAkbiemhmzubPOo1aQid6W+tY43YuVP8Au6UOfpP4mVJBThexQG4XjK+a5qcW1ddj50P
 fPpRjr8CsH9HhPis3cW1+p+1HS+kwOY=
X-Proofpoint-GUID: 8Jx4hAIPqriRawso-FcWJXfPAAMznPmr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 phishscore=0 adultscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090019

On Sat, Dec 05, 2026 at 04:16:56PM +0100, Krzysztof Kozlowski wrote:
> On 27/11/2026 09:49, Vishnu Saini wrote:
> > Qualcomm Eliza EVK is using Lyra carrier card which supports multiple
> > display configurations through the DSI0 interface. The DSI0 signals can
> > be routed either to the DSI0 B2B connector or to the DSI0 22-pin
> > connector, selected by the SW3.5 hardware switch.
> > 
> > This series enables HDMI output on the base Eliza EVK DT using the
> > LT9611UXD DSI-to-HDMI bridge on the DSI0 B2B connector. It also adds
> > overlays for the DLC0697 DSI panel and AUO G133HAN01 LVDS daughter cards
> > on the DSI0 B2B connector, and for Raspberry Pi 7-inch and Waveshare
> > 8-inch DSI touch panels on the DSI0 22-pin connector.
> > 
> > The HDMI, DLC0697 and LVDS DSI0 B2B connector paths expect SW3.5 to be
> > off. The Raspberry Pi and Waveshare DSI0 22-pin connector paths expect
> > SW3.5 to be on.
> 
> For more ~three  months this is in HWE branch, yet you just took pieces
> of it without any coordination.
> 
> https://github.com/qualcomm-linux/kernel-topics/tree/early/hwe/eliza

early/hwe/eliza branch was not showing to me until i see this link.
But now i checked, the implementation is not same as what i did
https://github.com/qualcomm-linux/kernel-topics/blob/early/hwe/eliza/arch/arm64/boot/dts/qcom/eliza-evk.dtsi
it is LT9611UXC, what i enabled is LT9611UXD.
 
> Best regards,
> Krzysztof
