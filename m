Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798715145;
	b=uaSs8PPqY/8icolJkQjxIB2mtDuQ4okIr6Z6wCBf4cnOkvJTpn0C2Sm+88skpTdeCV3M
	 1r+/8J+4L4ySHzWTdVmKLYTi0p6nh+ZmZz6x4WfZWhrLUA1ZDZ8qWbJcPbdeAN2/5B8VK
	 Y7zeEAEG1vSA7kN3N0xD3wujI+olZ9gK8ATjG6G3vptm/BU2omMeq9H5nYx0KHdtxO2DL
	 rFEErEa9uIjPQ6k0OvgYbWLj2AQQzV5bOrCB6K88d/wwUGqlXgzXdUt5mcvRFsdaSTZsd
	 0NPxsPfQISqvuUvyY9ALKpZksxflokiLZZA3XoubkB0nDI2FLgD50zsmOu9ZJM0gxnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798715145;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
	b=vugUbSVfdvc0bUi0VrPShf8yRRXKW7MwOUPhikzKlH4rC28vYfIhiYKcxUJ2H5qudw0T
	 8Dm1RnW9+1jg33UK5c28dj3O4wDt22NQu2OOmll/8CiNWnxzJe2ZGnhnyDoM9hd7Ku5bM
	 RJp93Gu0I6PPIqrvmMlkJy0+wXXBVuZf2YMCK1CiF718tpxJUH4VtLMZwbtWwudzsDNbL
	 RMJSpCsPbNd6Jlww5OtVEsRd11X/3mZStQ6C8FUYcNgQgIkdCi7oYPXekTuYvCkLQAIXa
	 0DwCuNn9HRaZr3fvWedWK2xJ2o1Wl7aEVuq/3RoQh5xSR36l3jpriVGLBWmQHQLLrtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMZvN5sQ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1A9606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:05:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1A9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PDbiGbeX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GMZvN5sQ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVAtE4h460196
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:05:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=; b=PDbiGbeXBpCpayr3
	5ixvRkE9TnPT44foOfgU53eywp2V9uD7HTxZ3JX8aN8dXCvM3j19vSsvzBgk0iPv
	QjTsM/k0Cb1Ry9lOi49hWG+rgkWTkmB5juPRIvwqijgX3MMZw0WdhK+E4pqVlOXn
	kp5wx1gOo4baPWh9JHk3XgqLy/OAQOpVQyY7gRGCz4xLSI0BMps6J9zuFsIVYe6C
	nFj7O4lerfFBfOVfI/blHmw0bUQ1A3NVrE6DggMO2J6XoLNuOlSXf0c/BNly2hLA
	PmF7jiVNgAGTroAWLnE3aPbZQqSMLI/gMWLnuzFUWn4RR1sp+mt4htmhlQjqLvhh
	QYgbvQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayv7yy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:05:44 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f71b09ea9eso115555735ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:05:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798715143; x=1799319943; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=GMZvN5sQQBwEvhGYkGAawrpKI8B5sGZKWAgeBSNUZloQHn/gUABx5spHUBDxS8vvQw
         84LJDAPNVK6JB5cefNc+xHG+L03Ta3U9UxzS0gK8rasABMdLNaWC5EQby+QZQ4Q8MAIu
         BlRU+M1NYsTPUzkG3SxYT+rcrwhRqD5uAZVbOJB58+zVXEaVPTyk3UCSGDO3Rypwqi6H
         oXgHYx21NzCNijhzt0a+aytwYMVIzyl/iiqzT3qcc6S7qcmfb+buLudjkmJhAYndv/d0
         +gJkpE8zqXGvk7xQh+Lue7F/lT10YanW97Gi6LSCOfHE81u4ofJO+rpOpl7lNek6+9Lg
         29Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798715143; x=1799319943;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zVTy978+gQdX3z6TDzG5GcDwmRkzbz1Wmw3hvM5FP+U=;
        b=dR6XwCbYsZ6Oro/y3e0VlBHH9Qp0/S86aj2a/dwIM+CUz/n1HvJrTONHCp+fdo7ozt
         /b76TB/LPIkKhHEpbBiqCZrXzZII03r3kcAo/wLPjd6yiuV8TZjvKIeRBe+57W53XFNz
         oReVqkefQpubdX1+/ghNPlo/crlF399b5BMcyCcszSNrZwVzVMxVVEvUr/JOkINPO3Ii
         Uv8ujvcrQw9opi2ZadaNAQ6OOSzM4zGxRmVwznSjGD2I/KAcLdVlxAZP1ysLbsl0jgeA
         oW6VajXDIn/C+TUqv+JiXFUJsQNv+ZetuEqC3xtwWi6sEthY/uFN7xTf//0V1dFNOz5Y
         0jfA==
X-Forwarded-Encrypted: i=1; AL+hErHZqahIzVqxNWztMqnGli1YoNHSLbiWgHJBrkmtpnv/lPRoK06LhWRgAvUmDCm9G7Ek9uW7kIjxY1GyerWs@vger.kernel.org
X-Gm-Message-State: AB4q+uE7AmxAbbpcvwbEo3L8gOQE65sklJ+9dLyJcAKUJuI4BC+/Ny27
	96XC+wXc/YtVgTLONJY/FGFU0BeI2bfFdXuC/8vAl2CI2Btnu8rxurOYrpQb+czk/lXj2Z1IfkL
	ieMxhbc2LqLdi9plldhTGdrcir/ox734InJrTk3PNSqKy1ZzAeVH05pX5Y2GAkECRXXmjKgQQCC
	bN
X-Gm-Gg: AZFdTZcpB0wfObM+AOcc7xNZCcJf7UhuPHvBRXZWDDnI4LIzeD0c9e6hSnvdRVWcV8I
	Zaxt0MM3Z3KPZtsRC/JUHt6T6FqDEDu0Pu3eJ1kZ+82c9UT5xfSwXh3cxu7JbKD5/002UVB4wfc
	2njFOPa2rhQS/2VZeYly1D3nhp7uS+YDUoiWZJe7bl4QNRom3JgzfqvR11oc2CyAZiwbgn+0l7n
	UMLTBVKHs8VdaHdTHQ0QLi2PURLKsO81ZzGb6qjoWDRpqtR5/r9LcxbSNA4zsyXBellReHjuzrH
	nJUfmc16G1LqndT1L2Bab6w0YPIPsZ1NhoTv22b46q4ayfERiIScBs04OMo79VgE5iwbYSzz6dN
	Y9HNlXpdAqzm+QyWCemLc4leleUmIawF4Tmh6oF6ba3+xFVssrccXL6ysqBQZARFkWdoFRVr3Pf
	g+KF3UNZnHEtb4Ww==
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547505ad.43.1798715143409;
        Thu, 31 Dec 2026 03:05:43 -0800 (PST)
X-Received: by 2002:a17:903:181:b0:2ee:1fab:158f with SMTP id d9443c01a7336-2f772149c1emr240547375ad.43.1798715142857;
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Received: from [192.168.1.7] ([106.222.235.116])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246097ed7sm26447832b3a.7.2026.12.31.03.05.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:05:42 -0800 (PST)
Message-ID: <e0800a5a-ff53-4da5-8325-8ce0f005d8a9@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:35:38 +0530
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
Subject: Re: [PATCH v5 6/6] arm64: dts: qcom: hamoa: add thermal hw-bin
 support
To: sashiko-reviews@lists.linux.dev
Cc: devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org, robh@kernel.org,
        conor+dt@kernel.org
References: <20261231-thermal_bin-v5-0-215c58f5d3ec@oss.qualcomm.com>
 <20261231-thermal_bin-v5-6-215c58f5d3ec@oss.qualcomm.com>
 <sashiko-outbox-293877@kernel.org>
Content-Language: en-US
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-293877@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NCBTYWx0ZWRfXxhp2iHjjlC/Q
 wXrN5pW2tTVdv57bJBhLq4Z9NPl5s5EHeZzKhMq6Lfa5zUddBINoqUP5CmJlcXu59q/OZi3jKPl
 4zXfyBFAKljq4CT7PhLD1u5bl5ugz4Y=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b363708 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=SYo2sVvyZeVuW0nyWEYhkA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=4pTQamBPA5EoFFgkj9cA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: N8kMM4-4JQgtpAX_wNnWjiTOCcFmF_On
X-Proofpoint-ORIG-GUID: N8kMM4-4JQgtpAX_wNnWjiTOCcFmF_On
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NCBTYWx0ZWRfX7yvQDXqFIVTI
 sBT0OKsOMUSFamc2JA5oTeKeRvZmqp/6JuLjTX/tODy8oNc7wfGgS4nZY+3TU7D881EBOGLPMLz
 on0p85OgLNDXoXftV0I/H+k6/n8c30AQJyBJaPC+z+0pJPs62Tksx8owVXm3zjPjYfkOaKDHPzy
 phTEZJNxCsySLhIeZu9+6B+BQ0mErc5TVhzVCafr6WfGNa/SWcxgH+X/JbaL+QsiTP/48E5ynTw
 ZaiX1g45VDvXUaoacT6FJ3ksuZ4l5P8djfKB9zQUJNleZdSWDuzD8fXkLp23EBup/sw4dL80XZE
 OlzNQxyQui/IKYoWtcKNgpfvoJ8QvVzyVAMXna64vUif2+5n+fiiWqQ5QZMiteqftB4/RCly49a
 hRQGmu/QAufKL2PyKBmG+qSjNOjdKSDw+MvwMdTru10QnZOvvaMm+sEFDFLpD/qHSXW7Az+ddoj
 Mr/bQn8VJKD5lyOoKhw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310044



On 12/31/2026 4:26 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] arm64: dts: qcom: hamoa: hw-bin trips shadow IoT board GPU
>    105C overrides

This is intentional. On fuse based kernels the fuse bin decides the GPU 
threshold. On kernels without bin support, or when the fuse can't
be read, the board's 105C applies. This looks false positive.

> --
> 
> commit 51d5265c8193ef3ef030bc7d39a738ffd73f8d63
> Author: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
> 
> arm64: dts: qcom: hamoa: add thermal hw-bin support
> 
> This commit adds the i-temp qfprom nvmem cell, wires the tsens0..tsens3
> controllers to it, and adds hardware-binned 95C/105C temperatures to the
> gpuss0_alert0..gpuss7_alert0 passive trip points in hamoa.dtsi.
> 
>> diff --git a/arch/arm64/boot/dts/qcom/hamoa.dtsi b/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> index 7d540e8394522..461ab3dd0ba50 100644
>> --- a/arch/arm64/boot/dts/qcom/hamoa.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/hamoa.dtsi
> 
> [ ... ]
> 
>> @@ -9949,6 +9967,8 @@ map0 {
>>   			trips {
>>   				gpuss0_alert0: trip-point0 {
>>   					temperature = <95000>;
>> +					temperature-bin-millicelsius = <95000>, <105000>;
>> +					thermal-hw-bin = <0x1>, <0x2>;
>>   					hysteresis = <1000>;
>>   					type = "passive";
>>   				};
> 
> [Severity: Medium]
> Do these inherited temperature-bin-millicelsius and thermal-hw-bin
> properties shadow the board-level GPU 105C overrides in the four IoT
> board DTS files?
> 
> hamoa-iot-evk.dts, hamoa-som-db5830.dts, hamoa-advantech-som-db5830.dts,
> and purwa-iot-evk.dts override only temperature = <105000> on these GPU
> trips.  tsens_compute_hw_version_i_temp() always reports 0x1 or 0x2, so
> thermal_of_trip_read_temperature() always uses the binned property first.
> 
> On hw-bin-capable kernels, that silently drops those boards to 95C when
> the i-temp bit is 0.  If fuse binning supersedes those overrides instead,
> keeping temperature = <105000> makes non-hw-bin kernels throttle at 105C
> rather than the 95C fallback stated in the commit message.
> 
> Also, hamoa-iot-evk.dts overrides nsp0_alert0..nsp3_alert0 to 105C while
> hamoa.dtsi leaves NSP passive trips unbinned, leaving GPU and NSP binning
> policy inconsistent on that board.
> 
> Should the four board DTS files either drop their temperature = <105000>
> GPU overrides or override/delete temperature-bin-millicelsius and
> thermal-hw-bin?
> 

