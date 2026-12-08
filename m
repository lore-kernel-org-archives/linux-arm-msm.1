Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734980;
	b=sXJ8fRFd50hFsdxXVNRqRTuZ0z5qkAOLtfUg4OriGyom5Z2oXu4n/zek+gSkonSVc7OU
	 tyQJmETCwW46RvpzmdD2/vYxoM2xilx0x31bUFLLKfGTAI0Y+sRRCxx4cJsjzaVfaZQDT
	 muYHmFRDyctnnKxnInVv8KbBkLw5bmTwAqcTPi74VwsbFHjToyYdWm6GbfFxAp3e6looe
	 VXfZiVLY8ekeLyDxcwbYj2jJLTJRbOpEn2n5Usq2ese2vhS5GF69kyLHKaoVfumYwWIVw
	 i1eEnP7Z9lzw3TWdX1xQVwA58g1qsdw/clGHfFTNJj7Ykk8yGnJkeU3liKIFgLmAFpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
	b=lvQFySj7qe2oOjbWlfGnbarwrMMkOv4SqO2ZHerEGturEC5J7O4NgSMQHFFpoP16mJFo
	 0XIy18jnykO6tr9p9SIXAQ4WWZU05AGmEQCivwVjUyJrUZXmtLZAgYvzTAdGI6dHl1lnK
	 MLs/cQ6/qyImY2BUvC6eD6V5+i3rW7cbQ+w/Riien7s5shc0SUspW9XHkWeht5oYNETuz
	 n6Z/bdBMskjah9dmwtVQsmkH8r4Afl45eBP4IHANCBomQ3009cEciDiAL/Fao3qH746Vf
	 Zt5AoygFA4wB6Np09Ln5kEHGfgFzgqJ/2guDqzIH8UNcD3+2ObOPX/0h6abV6yLbfOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF997606A336
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 13:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF997606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fvLzZdsg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z1GLrws0
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8CR9Ve786974
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 13:02:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=sF7LufwiyboyrRiIjIw4U0xr
	/CBc94R4wvopTDWgofI=; b=fvLzZdsgwKNLo71tCs2mAtuve8AmBD2o+2KZCupQ
	4l0svrCkfwaFcHXJDoAG6FRqMijvzQyTK3ApFCtQpOIrFZQDDW74wR+avZHDR0qx
	5+/98XWgv8McMGfmm6YMfrg+j21S77ImvNTuUaBU9MaTiN7D76pVcN4PdKTKWqh3
	3xXcM4bI4wvbcwgfjQlrlhN+A5CErvPRxDZUlwamCPG40iC+ZJ1Z+W1wuW6K56QE
	uKyHZHy47U07DKHRi3EtpxLoZCrrP2Cxucq0bWCkVtsxhxSyf5MjPFvJI2XaLRH3
	/9XDmMTltZbF34qZpNe/+Ua54igd1K1sOVvZuAb5Kx1dNA==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee7ygye9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 13:02:58 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b4fc2d32caso61162237b3.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 05:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796734978; x=1797339778; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=Z1GLrws0akHZ297SP9CsJ/oR57P5yGN0ccag4VHtmQpWwpOGwd5qpd1RaZIG8Kkmxx
         TtYJqG4nD6SdHyyVSrnf5oOEXbCLE3Pd6F62P1LZ80IqifO4Dbzvr10/rCMml8JsqKjP
         r7Lu9VkdsiBCr6w7jnTZlsEFI8oROCULDoNTz39/sC9xnBOb87HB0JoAxm7uw6/EDhnw
         qg0ow8KhKXTSQLnSR2NPPI8pQGPTOiwzM6OKxOcWclI2orGeR+3eRuGtV/GcZFmoPXXK
         cs7Yw4Fik0dgDCrHAggLkoTiAA1juUUFtAjFL+sivwPgLpjLzHByiG7m7D7M9E4CV6LT
         65OA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734978; x=1797339778;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sF7LufwiyboyrRiIjIw4U0xr/CBc94R4wvopTDWgofI=;
        b=o6HItNEUrFOHC0Si2ctdIO2LEfyrgNYvAOltst8RZdpem8HaEcse7wbT/mEJm2Ilox
         3/IrU4KmaPHDVPMlZt7siewG++5wy1HSzQUsiF3Nl8zYdClaM6ShDtGS/AMCBt7+hsVy
         nOMUKd2UTCGEqhryUUNHnJrhaV5bjqq7zzHXXg+x0mBTAqsmaOlxMFVeELglDmBGziih
         P03GXK3fKsTLgrmn23YCkmzt022LAf1X2k8ftfGoFZRIV4qCRxmHvmC6lWVA1E2/orvS
         EzJNUmgVeq7oCUN8ZOpQVb1c4Js9tMPMAP+NwxV2VKL9H0OgcmMajdWqB66W4XKT78pr
         m0Nw==
X-Forwarded-Encrypted: i=1; AL+hErGT8hsrSRjHn3u1MORzIeo/zDGe4dxHQBkTS4iws8trsmk1R+vlvt+iwLUX16aS8tnntp73Mh9eOB/KP0C9@vger.kernel.org
X-Gm-Message-State: AB4q+uGiBAcnEDtByXTZsA1Bpu5BpxkIasc0SHNfJxphzMlgxStXu0RB
	NcwoNWiBvsTdC79ANYqGzb37thzoGc9y9AE9jZfU0GltnQSX3sc/+ghjRKo7TeJdZyilcIVi6jm
	GWxp/fSGYVWOR9Z0GltH6Ce1v8pW+RrBp+txAWtU9Ho+vhhOPopErCxugQqD37nZQ5AJ66MQT9f
	wx
X-Gm-Gg: AZFdTZedngVfPxxPaRlTnGAfaZudavoTxRyb1w5XVsxmBDpnt+hUeu7oogWk5fv0cWW
	WR5oxKIEzLANPxt+qZJClZkXh/nPyQJ6DlmbMxDV+rO/fQHFU4NC658P0yLSk5FrxjVrXouBaTT
	yUS9CVh5tC8X1mkty9nbtLUGmZFU6K15KB0pCWBFgyQW+RkjXpsD3sRutj7q1uf9BqHocOvctSK
	/96cH6CyHWzYTzv5+nY5vy2PNpAzHZyPwK+nuf0s7GWFBUX36kxJFGRVqloehzrELzMB6uFHMvr
	KSl6nQryIOF64X70Mgys8Khvj0bhfpil/wDwHBaKtQ/5TH3fIvnT8HCc6y9XwQovdeJOCR3GeE+
	MRrOa5cXFyFN/rJgxAZOrRMEG+Xc9i8rbw7FaA3W1tfVH2j8z66dUZ4OKu9g/
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548717b3.50.1796734977815;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
X-Received: by 2002:a05:690c:4b88:b0:8b4:f218:75d5 with SMTP id 00721157ae682-8b660d50ed7mr49548547b3.50.1796734977088;
        Tue, 08 Dec 2026 05:02:57 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bff5cesm72571235e9.14.2026.12.08.05.02.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:02:56 -0800 (PST)
Date: Tue, 8 Dec 2026 15:02:54 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: david@ixit.cz
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
Message-ID: <424jd4kjgqzm7c2oobm5lijicl7426xlo2wchlgoiqqhhuknm6@s6zkhinjgv3m>
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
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
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfX3xDzutCUGmN5
 tdNZcVsYZZICTysUCbZ3fC+LROM1Ddx0Ka1nUtrx24wLdBxc3O4R+75vfC/f83UVugKzKFAz8qc
 4NSxbaeppVvoP1VCwZ0QGvf3aoOTgM4bxIJVrdgk5snwJogeYqw+dQIsE/TiTxC0qbZq58Rd5/r
 2WzrQu0r41YmrQR3Ue/tjNOgW4ScFmyboU/Hng2yeTvB3RW6lZeuldhZ7z4DJzYzI/HcCcFfCM7
 tQ3qFOlbpFhpwjaTkmNagDWmXyFLi1j+ZBt2Rn7bKfGg8HSJIcEEyNl9JDwW4TlhRss4KWPSNr4
 xhAY6uG1GkF2PEdwPvqTTbZgBLyrET4ETzzameY7ftRHPLVp4DH8uJhLi0VSZZoql+ivyNhGqqW
 tbsGibqfW0yeGdom2XMRPFVE0KvGiAxLZcdADIq0flf4fyYPPUJNWLP56frWj2tpnI5vAYNrk2L
 0n069C+3ZCfaUcHmsyA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA0NCBTYWx0ZWRfXwlLn4XeTr2qW
 FgGQ4o1Vi5JTsmE4ENlSBzDSSp0fbIRPKGKnq3oL++KayOmqn76RNjeQ6mL+BK97LL/YgXl8f9j
 cVYCurUFDRqlGjLTR/o+E4wJYy+CAbU=
X-Proofpoint-GUID: Gz9gGENJuVEq1SvZp62Cuwos1UqutwXW
X-Proofpoint-ORIG-GUID: Gz9gGENJuVEq1SvZp62Cuwos1UqutwXW
X-Authority-Analysis: v=2.4 cv=OdcNnRTY c=1 sm=1 tr=0 ts=6b180002 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=CjuIK1q_8ugA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_01,2026-12-08_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 malwarescore=0 priorityscore=1501 suspectscore=0
 adultscore=0 spamscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080044

On 26-12-08 12:50:28, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
