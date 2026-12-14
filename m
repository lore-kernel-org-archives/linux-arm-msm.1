Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238659;
	b=TyI/SokFHwqnCB2vcbyCmLVsWQpzXhKgR53+8gHeDQrkjNjq1UqvcLpxZ17nb83NaV7a
	 bAWIm0Nv2aS9Sf30SYajObubBRXqbI2e18NwQlZu6ZhGE18GpUjbtr94J6Hks2RMBYb0c
	 N1geX+/GuULlE8uQhCOi5pKqprUQH4w6wovwfMNlDyOIWTtjrF8kozef3GJhZAknN2jLy
	 oynI91hXD8nmBOnluybh2+7PWcTx9hMbgE53uDHpgQnKL3rSWJPseQIoIxuSuWhWpU4jb
	 4r227/mf5v3g7eYdUNJ+NxP/+XeOYdOhZ7eFMLSGbSrm2fWEw9s3CXLzCIiUzU/+Lkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238659;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
	b=0zg7QrXk8YVfQJc1sFoNLMiO+Wj3wGwvjCRUvcr9UbcNkEHxjmUPyWrUaHFkLxNBNu6H
	 7hv0LwK89ay36T2teDCUVloEaqVbUcwT6uI0eJrUvlSzXJVWGNAuH3HVUgFbaYpx6HGAz
	 ifL0P2I1A8sX/irBczq+UNnosY84xkzC9KVPAtAynYH3TFpmWpNy5t8L8Wn+k4iTJL8ln
	 5kYy0/oW/3pBTWgRU3zQZ4fmMBxxvm5woWcK8TGa1Rm9WgjOI1lxB2X4J76m4/GGDeZet
	 4YxCObBqmjsWm94m6U3PViFn9ACLJSxXqXrsWr4iHofgcSL80uao4gAsTybdTtT5CQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3341A606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3341A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y5BQj32h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eq7Jy73X
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oNO53893119
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=; b=Y5BQj32hROWn8sto
	gxOZ3zbQ0Cm/KsX09WAFVyDk+bwhsO2KuMEXYCVyvEqqFoCc2I5TMrPvS9VbpmBx
	TRHdU1iIxeJRNqpHIB7gfaJxnTbzal8+hXhFsDIUDvZUL33o/EyAawrUWcHyBJSZ
	e1TWMx6Zl65HR9cYi8+1gmCAkTOZbH+WEHWfKE0p/82CqB24tSF07MZY91tUnAG7
	NJ+iIZ+8lR/rCpFEuSy45dfqypR5MCA5I2s3DASfX0DY4Mn2U8sjWiXxGeqgRgH9
	se+J0hgE3kKbWCckkE/eCvzP/r/Gzd/SAkjqze9XsqFduvps/e6Xf9sszq+XV6aq
	Y9ZukA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g0yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 08:57:37 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eac84f7b7so1889671cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 00:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797238656; x=1797843456; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=Eq7Jy73X7MiI45TG3HAHjaT+L+R2Ub4CeRy4Cwcd+L1iWz4is3cxo0yJ488qsND54v
         k/hsKsWWavgLcn/BBlKY/SX/Glk04Z+EK8Ofgq8AHAUoNZHe7/zM3WVUa+PZG6/P9IxG
         IUNKc1nKRxvok7gvwJFEz1nWm6q2stxjzNxQN9xc6+nLIjJXItZZzd2z9r2KlaWRy4B7
         5kDhHicf1JjTWJ/cFROp+Nrr0OH2VVX+bPqo0biaE2gZ09cIUSxHR/QW2lXZruyll4oI
         jciWJzHtoirnj9w6QHwIiGC0N417QWb+31fZZDzPK0aFWFE4uLlBgtPplDTHUDqi/Em/
         0dEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238656; x=1797843456;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fEMVzKtnnYjStf+sQoMQWaZeJjz4M/BnIRmFFXDdms=;
        b=00ViKFkLDqd3FISWX3YTssXNSQick2nfaaziwmI8wwEYfte270tMblK1xU5Ioj3v1Y
         T/v1Mc3uCFWaBcOX9ARqtqoMKUh7z/zgfR5W9mf5H1ekBReyZIKkNuWqhiGTYJpqCJRN
         LnhR/GxrWavO0UHXIGl62c4DN/IrYD/D7kWeVNQ/E9RaWrvrPKd9Q6v7yWjN4YdWvu9m
         9roi4QRvk/oEvzRMYeVwHI4spJ40yRU0GpLaVChr8Dj9nEScCw4wAdM+RwK5BXJc2g28
         YqmG12QATmf85G4JjM/IXKNQ0Dqpr/v73VuOnzEDKYZPP+LwDuaJ81MuC7uid+FK8Vjz
         2XQw==
X-Gm-Message-State: APuU4Z/cimuVxJ8oLe3XOSuPhemjONxrKIcKXmTWbffyX6Mvbvq8FWJw
	NkT9v2eVZbKVRvpad1A7JeMcAYT1nh/NInv+FPYhDfGmKY/1YJLj4ZM0bs82N6qutny7dSK7eh5
	PKrUOBOLnS71K1a+gztmgr/i9nvVzWaIDuWut5sqVPby54Hf1NAd71W0cTTZ1YVN2jmxh
X-Gm-Gg: AZFdTZfVKqHTVkf2y1SAh9vMdrem0fCwUFsoEUh4NFHqU37dCqbGO+Y5q5ndFZOWw+r
	6ai3SPCr6VJDqB9/QLqbC2NNxtZNOt+41j7AAs2KjECr+k7XvemT8r+zJhJDTA+zVZ0QnMEKhob
	v2YkapjwJiBH+K0A1Fn8ofIEIC/uTKOMGzftmlryn6AEdA6oa4v1oL3+FG3SvUFXqaUdOrdZE/y
	+uSXBtcBJTenIE9DPwbbDmILtWvCLI/AywGXVy0YLAkpP/5ar8wc/EFreq9idRbNj0hTBNJHExU
	uIl94EX76DePty1xRBJbwCVNYSnyKD0JxNi3FvX6lowFtLdJFZGf8OFAnOw6iBVZobAklV+Mwsa
	GtIpBn5Ryx3ybRrFn9As4n+8eChOUD5dl/kPZLlFESSgqSUYBSqItkx+tCD7MV/cLjij95Y4=
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354631cf.0.1797238656402;
        Mon, 14 Dec 2026 00:57:36 -0800 (PST)
X-Received: by 2002:ac8:670d:0:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-55eac9b1a59mr111354291cf.0.1797238655926;
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601788f6csm152514366b.26.2026.12.14.00.57.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 00:57:35 -0800 (PST)
Message-ID: <8f00e355-65c2-4b37-b054-2ebb9b568342@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 09:57:32 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sdm845-oneplus: Align battery design
 values with BQ27411 OTP
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213-oneplus-battery-energy-v1-1-bf04c78ccf78@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1faf81 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=2bIBg2SvnGtnxbQ5LwAA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: kxTcJ_3CsjdwjDi6pCG7upWtFqPAEuR7
X-Proofpoint-GUID: kxTcJ_3CsjdwjDi6pCG7upWtFqPAEuR7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNCBTYWx0ZWRfX5ps2NHXKOWRZ
 v6oEXWSdDZ1Id4k2i3rUSI1wRhxVJhHft4EC8Q0a4G+gnuBNLmHfg6CyPmhuU6efG+K6/9tCCHo
 vAM9EXY5jtZYraaToAe1V3Y6ldG3DU5+47Qds+rBUahhJ2q8xKdYHu30y/ucUod2vX/PqJ9RJha
 i8YAEd8ihCyZvKeBWoswIVl9JTTBZ4VDDmzVfLDh+Ap9jTGICiV0SRNqcik4mtieEmiIFmmpKWC
 0SPRcRJueBCyVS59hRHV1JRKSkwRxtV5gVq/i2aF3oQwDeTG4a1cBLvAoFtqlSx7PxhaKivHRyi
 er4p9a5/mhLOnZbZVv2FQAZUCoFMkU2bbmVL5YeX+3VlA7MLLwBmelV6efGqYj+WLH3E/m7p/2V
 ozwb+CxBo8exELPYWjHVPmmOkmXSbtgFtBGfYPgrkDd7W08AGVbtb39aBu9UR6M/7jIDCmpnRFc
 6s8OtSkr52DSGDS1wkw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNCBTYWx0ZWRfX7tKVd17WgK8j
 AfiXKIH0UPmLp4EDcX7n6HY7IiIkYYGCCsqjyGM1/2aeVxfrxoWP4BcvYHHp1RsXVKL95W+N9bx
 J5eT8vFFlxFjUAHC8HWJ/ACvAV1ACpA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140034

On 12/13/26 9:33 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The TI bq27411 fuel gauge driver expects both
> charge-full-design-microamp-hours and energy-full-design-microwatt-hours
> on the monitored simple-battery node, warning on boot when design energy
> is missing and otherwise reprogramming the RAM-backed data memory
> (Class 82 Block 0) and soft-resetting the gauge whenever DT values
> differ from the chip's factory OTP configuration.
> 
> Dumping BQ27411 Data Memory Class 82 Block 0 (DeviceType 0x0421,
> CHEM_ID 0x3859) over I2C on both devices shows the factory-calibrated
> OTP values:
> - OnePlus 6 (enchilada):  3240 mAh, 12474 mWh (3.85 V), 3200 mV terminate
> - OnePlus 6T (fajita):    3640 mAh, 14014 mWh (3.85 V), 3200 mV terminate
> 
> Add energy-full-design-microwatt-hours and align
> charge-full-design-microamp-hours and voltage-min-design-microvolt with
> the fuel gauge's factory OTP values so bq27xxx_battery_settings()
> validates cleanly without warning or overwriting the gauge RAM.
> 
> Fixes: 12dfb002ca01 ("arm64: dts: qcom: sdm845-oneplus-*: add fuel gauge")
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
