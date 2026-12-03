Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796268104;
	b=uh3puPB5DOB+Ttu96Ctxgq1jTpcmyEFLViSR+37GcObNP0R1X57kUyZ2xdtrcj5tyxLy
	 lyQlA6AEEMByAiAwuBwKD88HhOZ68gD8f4o6/IxZtyq1+4FYRf8ng5y7hCwQU8UArC+1P
	 BYZMflU0Zh5HwNTqY55SRgbbl4tEJEyiUXiQB5LStQnMPGOOdvcF0V1PO/1MaU8+Hd2Ip
	 xibR9qmR4gCs1hdOtNDrHeSSsUR7pOUBTTDR9EsCK+rBuI1vfXuT0U5VNdMljQh0BFhqK
	 8vGgGcZLixf5VlRL91xxOSGbsSUbZrHLQpyo7y4y0YbdWPd7yA05lIkUoadN7aG7PFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796268104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
	b=F7E6iI/e0qkbtLf8ias+htJXfu6Ir4oyPUuqvw1uXiGrs5uWMwLnKtCsR1KSgfJQt3Mv
	 bq2OGNVpoxFi22G7atIF6tkY8jpAyuzBvGfA0SBg4oiICINtSFVL53nACz7vSC5fHNr+5
	 gD2dCIyyS2oUTOVbDT4eCk1WksTV402npB2v65xPNwdCdZQCMWYrxxo4f9R7hcz2RTXcx
	 2d8IZ8YDRXmq25fVTpl6FtnftgMSIk+jMDO/evTjGoLgfe/71M8VihuNEHI5tMOPUFFto
	 PNcFQVhGjp511nl6ZO4QnQ2rIgS5PDNQmCXEdlsLikfFW3Zb8LUQ7avjvlxz8jbhNTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SGPFnbQ5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJOEpPd8;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66180606A322
	for <linux-arm-msm@vger.kernel.org>; Thu,  3 Dec 2026 03:21:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66180606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SGPFnbQ5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hJOEpPd8
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3362Me3563019
	for <linux-arm-msm@vger.kernel.org>; Thu, 3 Dec 2026 03:21:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=; b=SGPFnbQ5SENs38da
	q55JbC/tbqiyonT1vWCD4CqtLDRfgMe/MgDfetL23g2jzn70BzcOY18UFBdYv+ne
	ITu0nzciV2ONcaQeGwNbu0JntGCoAUe0X3glFyKSPqnUsO1cADNZrfvk/oVwi5ba
	hrFbGWcfpcCZaneuWfaEHCRhfaF9rxyeNSD2qUzPARa3DdXn/RnTe8WxqYBQPjJl
	wybgbBlEbxt8HeYyH0uDR5LUPaoipDRUA2j2iMV2cwMJXS1M+yP4lOiPEVfaAMcF
	j9wbiZp9T37/mdZBMcjMnQrHqP2Nw+dU60P+NYPYCWc5zdbz0CHyhc2DciSfk7Xn
	hT2EUw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq3gtb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 03 Dec 2026 03:21:43 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so13599821a12.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 19:21:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796268103; x=1796872903; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
        b=hJOEpPd8GMy7M9UZPackD759P5HEWVZtzOxZsnfiGesdjqc/MNEfKKXzUCfDEqOII7
         MhNGDEAvtijSfYqdraWgtY6/gOB1zIyjW+ZMOzxkQcaj3stvf+Z6ZbHs64Axc38i4e9e
         nIvRz7POVoE6ISLvKhj++bEyBi6psZRrEutb0KyV6escGZXKSjNvhkev9tzk7VHcBK2U
         7l4psbKj6bVbUNcYRDBWHLtyKzKEy3JuZHEEm11AZpWBRLhFcTAZh+zAklGIUPCgx/eG
         a4AQDnRY7lTUihYOHuJbw2ZFJuYebVLDp8V9iIMyq2S7TG4Ff07hjBSe8zGjQh7RTZ4i
         NjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796268103; x=1796872903;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNUUJupJ6DR/ja7UHg6WZy6hxkfkqnrKj9E/HKabKN0=;
        b=TJPQa09W5txlVR5r68U1oxSNbvmcB+ttgAZ2k7Ugxx4H2DBKq5PiOIXeZN2tycI91j
         1oy2TRUO4/uSzP2zSXT6yBrU+TG3yEK+hCBSpX+pt8I6RufRs13iHsCfRUayoc7psP7V
         XcIBS7AgVEX5ZVUFFlYn0IinIB0Fq5RSlPDsDmrPPn+UzppUXZ1yRP0cSsOkD3y1rbOA
         rH6DUN4u6uBRFSTj7yhWM6Cb1n2vRK6Tg0bqhj+etrRkkd4tvaT1y3dbOeMchzohZ1tM
         nmeLQCKYDQur4GK8Xe8vwjEzGPzyfYe7BmQzWlwFrA08rxk0hI1e7xbBNNkHypzsFJWJ
         PaZA==
X-Gm-Message-State: APuU4Z+c/TtNr28ozNXLlMma3MPVOYrvuJ8jhEPCyfbpRa4WE7eRf779
	yxo0TAV0h3PLNWXJ5/798ab8C7yQtsSt6M59mMJfHXm3xmPv/I9fBDILmX945dYmbgGY+zr8TJy
	iYhy5otxPeKMM5U+3BXh/NcIgABJMWmcVbr1mD3uRF1A+8VHefLhDO0H5aMltiz54HE6S
X-Gm-Gg: AZFdTZcLe1+SziArrW5iojJ6TUhNgZElZNZYXxnOyb1s5WRlEmnwub+crEyiiqVw+/n
	LUlRZ4P3RKuZSuK7wItTRkRcyVhlxGMfvJT6tWfPHoCfMi5G73KRBmDzSqhM/sfPSnsfb82ug2c
	lrWq7vRzqVjCiEET4P9Nfpz1D/9/kHCGxompipqJVhhjnlXe+yxuXX6Pwai3nEimXNIs7xrK9l+
	iJQNUJhYhwhDtmE6kqymeVURDBFaenWC5QKXaDjM+HA07Z27Lnp1CbeS4TI8QGcPfhR7NCugiEl
	2UttjU4xir/7eNofFBxu0y04/2Epn1tC5C5JR7BO2Qy6/xDAONR/L1TUm0vJPYSeIxi8gGN9rmA
	+7HR1w0Q9nzDbnlufWY3+Fc7giyRB70Mzz1R1uRHRe8ztJ6H+GQOg5TzbCMKtAxPX+X8TcrpALo
	AkFudDzw==
X-Received: by 2002:a17:902:ea01:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f03f1ed55dmr450144445ad.26.1796268102365;
        Wed, 02 Dec 2026 19:21:42 -0800 (PST)
X-Received: by 2002:a17:902:ea01:b0:2e9:8ef0:cf6c with SMTP id d9443c01a7336-2f03f1ed55dmr450144255ad.26.1796268101921;
        Wed, 02 Dec 2026 19:21:41 -0800 (PST)
Received: from [192.168.29.63] ([49.43.231.64])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0c42a6sm213536765ad.23.2026.12.02.19.21.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 19:21:41 -0800 (PST)
Message-ID: <31488efe-ef47-4f5b-b9a4-ddd155383179@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 08:51:36 +0530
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
Subject: Re: [PATCH] arm64: dts: qcom: monaco-arduino-monza: Disable ASPM L0s
 for switch DSP link
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261202-monza_aer_fix-v1-1-2d919e277a31@oss.qualcomm.com>
 <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <e0269bab-47bb-4342-90b5-27c19e28eef7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10e047 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=8ef0zXpqeCA/JTMSCZudzg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=3OiUcujNGQWxO1q5BaQA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDAxMyBTYWx0ZWRfXzRldlXAqM8f7
 9/bMGnRKxhGxRbIuEkz+B/G+8f2D4snTsNiPCzxry0YMhoIZAndKuU7lK0ep/CMDPtXpzt+WrXw
 RpOjss6uxmLwuo7lIqqWkhIxDIngL8o=
X-Proofpoint-ORIG-GUID: zMMAHzwTix7rzoN-ifqGQXiGUHrq05pw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDAxMyBTYWx0ZWRfX6ZucwHWoFlTq
 1A0prTtWZQU9SoEh9cXWb+4TP7JXtmxRzk1Mz3R8HT4XtkgDIMYHHQB3Fgwbrr4w09IOLnMsy85
 tmkyCk2/D74uE0IpGUQbxgWfCfU/t7G0hfay4Ky5d4hPiBUWwy6xEqC7oFGJL52qpyAFIlZTHzH
 8yPtUVpXw0X9iZUZ+VBSIbWobde81jEaUaHi481Bj/TeWz2Gk3YY3glI81aMnbNkW0+vccYRf+n
 3IK8EpJQsmAAhqzYi2rJ/ySGuC/P2CUtm9N0BEtUH+XzABubN/pKLC3PG6FahDVUNWOq++7H8rA
 fZWmM8SqaUY5VT6+wd8Oo0k6uvRElRZt6cJqAuSeWBT9/27dTTRcBAHexn/+221wCPoDRt4yob2
 u+brDgYX12itSFkNpZLLjwsSNLI1XdJtaWFq1ontO1pI4A0x4cOPRF1I3VyOclj7cK1KcL8OLqi
 lQ3h5TeBa8/YMmzDk/w==
X-Proofpoint-GUID: zMMAHzwTix7rzoN-ifqGQXiGUHrq05pw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_01,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030013



On 12/2/2026 3:04 PM, Konrad Dybcio wrote:
> On 12/2/26 7:57 AM, Krishna Chaitanya Chundru wrote:
>> The link between the PCIe switch downstream port and the USB controller
>> behind it reports a large number of correctable AER errors when ASPM L0s
>> is enabled. With L0s disabled on this link, no errors are seen.
>>
>> Add the aspm-no-l0s property to the switch downstream port node so that
>> the PCI core doesn't enable L0s for this link.
>>
>> Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
>> ---
>>  arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts | 3 +++
>>  1 file changed, 3 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> index 940a03732eef..611e3c226d83 100644
>> --- a/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> +++ b/arch/arm64/boot/dts/qcom/monaco-arduino-monza.dts
>> @@ -549,6 +549,9 @@ pcie@2,0 {
>>  			ranges;
>>  			reg = <0x021000 0x00 0x00 0x00 0x00>;
>>  
>> +			/* L0s on the switch DSP <-> USB link causes AERs */
>> +			aspm-no-l0s;
> Is this related?
>
> https://lore.kernel.org/linux-arm-msm/20261112-ik_disable_aspm-v1-1-f43d8ca7703b@oss.qualcomm.com/
>
> (please also see my reply there)
It has same signature but both are different PCIe switches. And we are seeing
only correctable AER's that means controller is able to recover. i.e when we
try to exist the low power state, the other end of the link is not coming up
in time so the controller will try to replay the packet so we will see AER's
saying timeout, replay timeout, rx error etc. Atleast on monza the switch and
endpoint connected is 3rd party switch we don't have any way to fix this.

On the indus board we are seeing AER's in a cascade switch(two switches are
connected one by one) here the timings going little out of sync and we see
this issue, on single switch we are not seeing any issue.

- Krishna Chaitanya.
> Konrad

