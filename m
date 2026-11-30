Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796044949;
	b=jZJdEM7cxgrEF5GH/Zb0qatDLWpTGNJP2AZywjLMJOP3Y0ulFI7PpimUf6TDV11QFEP4
	 y84j0cwCgEtRfz44zt/d0d2D085hNANb9dyRbDxkywwk5+7rf79bg1dJxVbZyr29EUfC5
	 wlwHUxnEzBH0k7tHy52PYimFEwGPXj+SSd1MJY2WflHlgQ/tmmNvGZgTDHYCI0/HPhi4y
	 uLHwxWkNzBk/8nZssb9yrs0xPfunWB9kKOXB1ICF5gQc72rOhtF5UEu9px0N5IIL+xQ4Q
	 QO4DEho0+BdH5VFeeqQtvNbZmpjjsKv4RReMw+lQ4HZ/n/Uw7bsNemJ/REPJ4lAC1GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
	b=kQzpkFtK7MUkdkBo/6fwvv1eLv8OEnvMR67OMYuwXnmp40qES1Q+QbonCQ8x8MFozXuN
	 5JlluPlUbaYEUfVo+43l8EhOV8kmzJanxYb1BGSGQXr+QG0Uj4WZK2MAc0C2GnVjHXsLu
	 IbpI3kW7NfmSsC0HHyPg3FJLV0VJ8i5WkKFRCIGZLTqzD972HmEfGImHubZVsASvkDh4e
	 R4NNzgvgkBh8VdOQivQNzgvej5i6U/G9LJyABecKKoJNEb2cPLz+ZHda/MUt6CKn5e+M9
	 gV3dJbx/yVHcIQgAYpe/TSg6i8y6i090FxdG7qtjQN6lSabxCVxRh1WtnyaImutn7jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AE84606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AE84606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UVuxuMVL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IkEkDP8w
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8a4K1058117
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=; b=UVuxuMVLHcoV6K1l
	R5KNxedSrYKlhSkECBRXDfHgu0u/r1tqRJ6ws0SVLQmHHd9XhAMRHzW1ACQHputb
	eyNCmrFFvewU/PxgkZP/U4ht14nDVt7Cuu8BVow5UJhbMjdASfbiLOFTiCU37Zxj
	ea0gY+IzUHvIj9EicPnAk/5sXK7+Q3nUpj+/HHfNz973ZJUV2WNAcycceXrSpGYW
	IrFA1P6kt69jqk2rtJPjMlI+OuV+OhZIF4Pz0ZjZ7W7v6kuR8B6nnAmzd+ezTrq4
	6FnOmuuV/FnTkj4YkjMLTcv0xHqYXIwAuxDhP23tuMuNMkIns1MLtPTJDmXQBIPT
	uygSZg==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrhdy0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 13:22:28 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b0d978e4faso77610817b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 05:22:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796044947; x=1796649747; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=IkEkDP8w2QiokkhP/rPaBe/QI2PkWq8j/i1nQh6ltDbQX+YaHOuMKSzTVbyUBADAp/
         fm+luldZZeD5Y5c4iGW7yUrMXGFP2o4atH/1suLm8m/L4B12aKIw3fVPz6h8STbmxYcs
         YTn9/+n460R5BDWgUJMytPQb5vtcWnfCVnsX2+ExCKvXaSYjVvENzyDyJEpjB0CEQbKJ
         UA6lD8sv6LxD1zL2MW+A9XS7w/ilmnn+4LukKzTiq5dav6rVn8d4LEUtKC2ZeeYCbby/
         dtBQr+JydjXSyxR6ktOXIWoCbxs6Q8TcDqSK4fmkT+seXKK6ThpE3kLoG4xFumA/A4Cl
         Gw/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796044947; x=1796649747;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94ntiyvqUwV/ee14k3rv9Ru36JMls2S88+LhZ0DIIFI=;
        b=CLVSx0GrDGBTOzkz+4UzNk1/CmRjMlEe6rhraP4DkrOOq1CKgnY+wmXXuZzm2QsTe9
         QKHlCs0HsMWzKl4mBkflGej2fpemYh9oIJOY9os3X8pRyHi2329t9VonO3QHjYi4bSGx
         9aggr8BTG92cNg4AIAJwxdYdKwB5IKnXUcpa+WQzB+cX7UiS143CWQJdAuHjTWpXhmUg
         hSY0qELPZvu1wdF8wOyG8HdDwmMcxaBb0brbFo6GUyC7R5KFV5ZFfrwbuEW08aqu7hib
         4+oG8HH6ejbuJs+YBXWNOrbiQ+L5uUcI6vmceFKkUQIEGVK2fYvCnNE1SDX/qMNrzfxZ
         frHw==
X-Forwarded-Encrypted: i=1; AL+hErE/s8tPNn0AciIgDeUJ46rK1Mzcbo1IDMwRZVJN08i1qzAeiJpjWnQ+HViV4KvqYyjwYN17cqDkm6cbfYri@vger.kernel.org
X-Gm-Message-State: APuU4Z9E1GURjRAaQP4i4IvzCIpcJbfUy2oRPdgQnJkQZuQ4QFvk6ft4
	Mk0zuJwhcbUdwTK4GnP0Dyz5T6buG/vo1Y6/dv4qm2kqx4Y3ij7TtVxcax9AoQqNoABCSUGXgWl
	e4gHb9cM2rlqaXtTssMYQafk9n2FW8OyevGi4ZZsy3Fw+AzCQJN69cBUGCtcFqF7qJyHN
X-Gm-Gg: AZFdTZfiSeo9vHzrsvqsFq1XFkDQj0d8pXwVUfLHRxJH1hvtXJu0mfDYODQySPY1Mq9
	b5dyer5Pc7YyiTL9ZIqjqHHliHl1WdLafAxiH78w4JeyWq4mBPoeggFF2/Hj1rrynIu4SQTOg7U
	dhN8gSBpQfYKazTN4+PYUXpVVjRsGXYtqLWAPR9q7WTcVMBDLpffgvJ6wUZvN+eFAXbwZcLZFQd
	mV2Nl1SLZExcbEnjO5ApFCFhlGkoqPGE0qLabFayAsiO5+FXuftX17syIp41KbOhn7svdwe3D2I
	egJY9suad1onn+cBFRz0tb+o6K/JjkTYCxnIIyTF3d5TxgHei/CDQeSxzL0tKwq+pOGSudGXcsr
	FT4ldJ9S20E66R0a2foLyOjXyMMbF1GfmsPF49SoF/+Me4KKULz+CDaaQD/Wap677HohbkTKRJK
	Y6KBcxCZbOKKUBvA==
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167696267b3.55.1796044947137;
        Mon, 30 Nov 2026 05:22:27 -0800 (PST)
X-Received: by 2002:a05:690c:dc5:b0:8b3:4122:f464 with SMTP id 00721157ae682-8b5204f191bmr167695827b3.55.1796044946648;
        Mon, 30 Nov 2026 05:22:26 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b2052c8sm65119661f8f.41.2026.11.30.05.22.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 05:22:25 -0800 (PST)
Message-ID: <90ebfb59-3333-432b-b735-2e621bf15d10@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 15:22:23 +0200
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/10] media: qcom: cam-icc: add the Titan camera NoC
 driver
To: Bryan O'Donoghue <bod@kernel.org>,
        Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261130104955.1288089-1-atanas.filipov@oss.qualcomm.com>
 <LeF5wj9mAGV9qktTGcFFg-rJ34vOamHo8dhvBjPSZ0bwETp_iXk-wstd0s5nBq40ORj1Q_Jt7hMFeeIGL56xkg==@protonmail.internalid>
 <20261130104955.1288089-5-atanas.filipov@oss.qualcomm.com>
 <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <9669aac1-da2d-4125-899e-35f2d93bad03@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfXyiKim29beQVo
 yS98eym/2ZgzQGMZoxz+3FJvols/MYLrIC087wtxkb1U2Gfw69GFqaHVd6oiEmjZoC8irOVPIbo
 rW1EBXvMY5n1+PhCyu2nJdurUzwc2Dte4VetfOpdDw8G+DpzbiOTd5sEPao+2ELimNIsCIDWr0J
 CXvMtRNT1wc8plzk/C3pBCBWeMCFNM3UDlhuqDkC8cVTtBpjs3i1P9ncmQFHCoRb7GUGCArUNSa
 XfokUy2qscQsEulgdAX5QahORvWxBLcfZIvesEgZglghT+hGJ2do6tRBEpWzGBSvv230395XSCM
 hPdsbpvgS76RdgziWAtvUzSh7NmFyPp6K0pR18K96p1ojX+ygOiKLrGsux2VCBUi/AnlHbAps5x
 d5axlKMw6O3HK19xTjqC5ogQPB6FXeutOgf/KaSnKwgrwbD7WLMdcVm2sQOmw/yKqSG1pYOKTi1
 YtP1DxAT0LQIji1NE1w==
X-Proofpoint-ORIG-GUID: _POY0DvwEemd2X8AzTJwomJd1VCpsqF7
X-Proofpoint-GUID: _POY0DvwEemd2X8AzTJwomJd1VCpsqF7
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d7894 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=AE4ORiN3VHStGIZsChsA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA1MyBTYWx0ZWRfX3p7HgxqYsWwu
 4ALedty9T8yc5pM2JUxkPn5NraS+9U8FId0pENDCWyTNfZOExxytGftftZuzKiTh9MwdNDTSNB2
 KZmBMK1Y450rpRBRDonEFpVi3yXEK/I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300053

Hi Bryan,

On 11/30/2026 2:16 PM, Bryan O'Donoghue wrote:
> On 30/11/2026 10:49, Atanas Filipov wrote:
>> Add an interconnect provider for the Titan camera NoC. CAMSS blocks
>> vote bandwidth on their camera NoC port to DDR and on the camera AHB
>> path. The driver sets the camera NoC AXI and AHB clock rates from the
>> aggregated votes, and the rail level through an OPP table.
>>
>> On every runtime resume the driver writes the static QoS settings and
>> enables the camera NoC error interrupt.
>>
>> Signed-off-by: Atanas Filipov <atanas.filipov@oss.qualcomm.com>
>> ---
>>   drivers/media/platform/qcom/Kconfig           |   1 +
>>   drivers/media/platform/qcom/Makefile          |   1 +
>>   drivers/media/platform/qcom/cam-icc/Kconfig   |  14 +
>>   drivers/media/platform/qcom/cam-icc/Makefile  |   4 +
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.c | 635 ++++++++++++++++++
>>   .../platform/qcom/cam-icc/qcom-cam-icc-core.h | 142 +++
> Quick query on this design. I thought you Gjorgji and Dmitry had agreed 
> on implementing this as part of CAMCC somehow ?
> 
> I guess the conclusion here is that's not possible / undesirable. That 
> said looking at the volume of code here I don't think it should go into 
> a clock controller.

The CAMCC proposal was dropped. So this is what has been agreed, based
on my latest knowledge. Separate icc provider is a way forward.

~Gjorgji

> 
> ---
> bod

