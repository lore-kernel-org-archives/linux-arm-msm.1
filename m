Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206540;
	b=QivnoV8QXR1eaejZIeQboaJnq02s0Z9n4Jz3AVE1AGElTDhItJCnGU0gYMptxtKOW6P1
	 dxJMdDVk+5dZNzd/mxM4anZ6aJ2q9KrcDg/s8z+j8BmYBg0X9duOsnv2HGNWxfBHiROQs
	 hcXpg77z3o7VuXrbT5ufEAPw82TirlihNRGrQ8QwdZE22leZ1lJE6lumuisvFkNJ16asJ
	 6xce3PljbtYubyU1ikcMJzRjLeUtWtuqGsY9yWo0x7D8kTsnBF/J0OIugSedaTFepwrba
	 cuwSxltKjmD9iOOfuAAT/ZiGPgG430pUPH0i3nvqTXZ9cQTV8Tq0SAsul6hfo+5W1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206540;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
	b=cMNI3zH8k7PCeTdp5fheR4/FD4+BXDLggfouR7cAs1zXtGdANT3ozI6xTptJJ2Y1hxyK
	 fjQG7grFqEuyr5WARsVBborDTVSbZtcjXMy3ReAXwrs0eqMvxO3tyziC9pxFCtvyQmDcM
	 hPFeqF/xot9rVOf0k1lsbiY0hY561uSpHuF/ys481XupEhZHk5qT7baKjIzNWxyzWWF74
	 iOPQ8fgKbuN6OtLvkcev6BYBiz5YWAY2qvmq+TDdCOlTD0EYpGSUH8mMSBnsNrpbiruvS
	 L9sFPuGa4dlfZcLGu3ZRrqFX+tZu6g7fgSccLHUzbACNFRhAHh40ieZJw8ONgipr4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE350606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 10:15:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE350606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o1j0Xo6a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jFq2foDV
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJOe672445
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 10:15:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=; b=o1j0Xo6ak2MafTMw
	gJPF/MpqZCwP83hAbMt/ODG8cbDOdZ4Woano8bUa8PPJlVKkloAOe2CrGZ5QMF6z
	2lW5nbCDGVuTk7dEARi9qPf0g1JSu5VxiTyQWe3tgOcpXppLFRPuFckLATGkYjAh
	X0Ug2ufxlNeQ7pKIdOaP/Fl4ikne0zTwAjKLSuZ26fHn3Lm+J3zvt/u/9aywUEaQ
	EieizCwDZrbul6Rja+fFxHTTCSkg4r2guBWIvodL6FsCmrlOHmtngwo2H1fyTMIH
	TCatijq0nB7jprcVEn047C9SPMWX5rNTNbtDV1a6gQl6uEbvXdLfJM0dGqSzqpET
	nYMJ9A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm31nq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 10:15:38 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d32f54d21so246361121cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 02:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206538; x=1796811338; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=jFq2foDVIxkC6WR+o9D1YbMPBTzK5+IkW4QhizKREhYRgHJMcoKo6tNbjtvVpBff4P
         5y/cRDuUQBdym+lO9rhZtgu1TOLdYAQUy2slb2ngLa42aAzDqlgFqhbODnbnkTXbtk6s
         2J2jIa6ahewqXAQIxnMG45f+Mxw0cDta61h/Plv81YgvNhF5hyxHBoTo0ebjnz4F6FwK
         mkMdYHh46boHqeQcdbg7UeaY7qNLtAbIZ8fl7hpfwLcGJP9yEja5BSTRB86p08qozwjZ
         Fsq7iICBd3b2R570P4KXGxk9lEf/zdE4+zWMF70siU0HBmNu6S1RHrVlmbvt5LpZZ+Ym
         5u1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206538; x=1796811338;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3oZIflinS1ZejYDWIX3QgMcnwrBRGn/rI3MAaaDZRk=;
        b=jbJkNPYMv8nmTYtoUaKKyaR4HtubFYDqK2zlkaDDUNDll5TyH6ouT3OLLuFBidiiHf
         MiVNrviXQLGelmXxhRphKT3SHElE5aIbx8BXiU8KNdHNdZYm4N+Jc2oUaWgNV5mxgve9
         Z8LC0te9Raes9pO0EqEQ5JYMow+g5vJu3rmYvMjAAFtFhdOBZpkWUGSqgk1BWR3Bse1i
         l2YsXhXESUQmDEDJYSlTlsPkdpAm36StfsFjldanQISVWFcB2vaBdi7xnLLVbgzoKBL5
         RgIz2JovMlyoQULKqTFpi5z0EhFrVzSzxs+YwX4FfaVeILfqnw4jus9l9AMRG421FC1v
         jdRw==
X-Gm-Message-State: APuU4Z+TtjrTehVCi+o3wtsiOQdaVJeT7k9q6j4H4SkfOuBef+3/KUml
	f43ODoeo9ppm2b4Zebib88Oig26fQ9nAllnht2Zw6BA7vk8Smr94EAmdwQkXyJRrGr1EUGw400X
	N0tzPcOog1UT+qX/ro+EaWhkBNHy1H7p6+1a5HK2kQSM/8U6lISfa8mE4m7a0N91PpCGW
X-Gm-Gg: AZFdTZc9MSm/tk8Da8IvlIEJqGnujU0Mb5eY4admy7TiyrMFICRz1DGVz6bYdmXwzk9
	qY/WZW05AJPfppf9db+rTtOVAQ3RJhrwpnMj/uaRObJIn2jt9K3MxFxwq6kEZCVWEyDTGa+T6xl
	TsPnyqwal+WgRsii797aZxxC9gPY1t+1zW1H3m6V1j8o5WtrtskQJo//9Ad4sF3Ky56tzSTzxhm
	i5GDGGv/QqObfqOLORWzB2mjfoeZEXnrJAE++bHMET2boxnq7dTjlGIxJphwhlslSXAR97vT0dr
	2QcO9Gkri2BEvfDGhhTg/jK5BjHFeN5+EIBm4BuVmHvzlcLszoZjhohnL7k8lFtoPn/6uJhwonf
	/+xaahto5gH9R793ORKAzWjoxj5zQbcVlb9eea9hjYXdxgzL1GAQn4a+1qabPiZkIuo+CSZfxYf
	zhWT5LVoxfDvofbH8Rcn4/3FxNaLcU/Z9HBnL/
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898471cf.72.1796206537877;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
X-Received: by 2002:a05:622a:8847:b0:535:a5f9:7529 with SMTP id d75a77b69052e-55d76ae6faamr782898221cf.72.1796206537411;
        Wed, 02 Dec 2026 02:15:37 -0800 (PST)
Received: from [10.111.164.109] (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55dcdd1a2c6sm140677331cf.20.2026.12.02.02.15.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 02:15:36 -0800 (PST)
Message-ID: <e10a4bbe-21e8-45a8-80da-3c00a8740653@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 18:15:30 +0800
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
Subject: Re: [PATCH v3 2/3] arm64: dts: qcom: hamoa-iot-evk: Add camera 3.3V
 regulator and CAM1 pinctrl
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Bryan O'Donoghue <bod@kernel.org>
References: <20261201-hamoa_evk-v3-0-d3dba76b3267@oss.qualcomm.com>
 <20261201-hamoa_evk-v3-2-d3dba76b3267@oss.qualcomm.com>
 <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
In-Reply-To: <c5fda292-b297-40a2-b601-565b18fd1cf1@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX2lQO/BUye1io
 JA5oNXn+1R9JrKQNPam82S+22KUulT6tI0U+ZY9KfKgMUI0ubAmMrX1Nl5etYXF6kSyWkDxxtOH
 fcYLEmO1TFASAAnJy0u7cpR0tW1PLpc=
X-Proofpoint-ORIG-GUID: s0q8q3QkmTrkpwzd_-QMCHIGe1sXIxYB
X-Proofpoint-GUID: s0q8q3QkmTrkpwzd_-QMCHIGe1sXIxYB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX/tIvbzJuDxMr
 SlZ3Y1HXMrjobkm17Fo3eDS5w1JwOCTgr6O2A7LkN4UEKUS/6JDlx0CDchPH29YB0ewhQdqMJpW
 b/NTFJm9HAE23pOHQGM6kLwhBKJFAxsfZWF+AcwX7/lO9ummYa7+9oUZLIptnqU/C7MjXvDy8Lx
 t1rYq57jIGV9q+HHoBEQG54Qt/Ttb2SZgWrk8ZVGJMDhhlZBWwtWBT+kWD3iQWILLq/WTBTMN8T
 UKF9u6lZrXhviPFrllSn6WZBvdBrw00ybVgp4hrdmygHMo0ErRf+BuMGuN1DNoeJci0tlye+fO/
 +XNDPDsehwKEUKFq7/1c3/NGKGudbFSwssAEllMq5mXGMC8qU7uDEB/tFpCyGu6z++IwlipTfGc
 SUTVP2RJj9l9sFiXwlCjz/T5uxX/RxESud3Sch+DUSmfc4jdf3H1eOE1QUiV0Ihd8M80ubHpRF3
 I4ZSmsls2D6QKcKL39Q==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fefca cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=W4EikEscqvq4y0f-YOkA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040



On 12/2/2026 6:01 PM, Konrad Dybcio wrote:
> On 12/1/26 4:26 AM, Wenmeng Liu wrote:
>> The Hamoa IoT EVK provides a 3.3V supply for the CAM1 connector, switched
>> by TLMM GPIO19. Describe it as a fixed regulator together with its enable
>> pin state, and add the CAM1 MCLK and reset pin states, so that camera
>> module overlays can reference them.
>>
>> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> @@ -1249,6 +1264,29 @@ right_tweeter: speaker@0,1 {
>>   };
>>   
>>   &tlmm {
>> +	cam1_default: cam1-default-state {
>> +		mclk-pins {
>> +			pins = "gpio97";
>> +			function = "cam_mclk";
>> +			drive-strength = <16>;
>> +			bias-disable;
>> +		};
> 
> This definition belongs in the SoC DTSI, vide
> 
> fd3850cde71f ("arm64: dts: qcom: talos: Add camera MCLK pinctrl")
> 
> And please keep the entries sorted by the pin idx
> 
> Konrad

Yes, I did it that way in the previous version. In this version, I 
changed it to follow the convention used by the dependent series. 
Anyway, I'll update it in the next version.

Thanks,
Wenmeng
