Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090490;
	b=STqRF+UL+v1G1I2U/+/2a+kz1Hdbto3VSAXhmxN9pzODT1ih3C9QfP1N05/AuERXv+ZV
	 kqbpQMY5aT3tjlaoWrysVPzpDofO+gopHcne2W23Zr4HXMRRoCFeLW0Us3KO2KMHbB/QS
	 zB6mWFJrTwGBplU0VtIjVR5YA+VFy0aIGxB6mwxyq57hoZFhu2sgS8j3eEQ/MZ0gDksVy
	 hG+dxZ9U9WMVSx6If0ahRyFI471glcVFPd6sm3wfcqUwJOl5fDjNirhJhLgwFMAXi1Dl3
	 gLAflgnRJtnsv2BrdL0N0S0DhY6Sytxmqxw46+nUqVkrmNUPrxGnwJ7nDF8kOjHPirg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090490;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
	b=eA81yeQrhDV5NLDOxZCH6CBbikDPXPqFUdHMw3hAeG9QAONZSWfDE+sM9Z6NPW8z/WEm
	 QVU+kROwmnC8GfhiUKtOJDj3nIojMeELHU8clVbc9JLug6oKUNQIuTOEYTCvK9N9Mc7Sd
	 UEyaFZU0Ikqwb97dG6gnPmuMp3CZBSb7X+DNwOoUaLVqzmFSb7oF70DIugVlEY4lQDo7x
	 z7/nx6O6PLFGyP7LyrATSnuN/Rt3VYo3oC/coGaok3isCWWc5D6Wf84HX8QK2aa3aFEx/
	 TCAxDXl5OPFBH8ivFV3v9DCuYDArdiivjvMggAbkP6ztqg7k7LOwJ1lR8pfSCxFBrjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwfNe5vL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cuHphMUd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 389CF606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 02:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 389CF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwfNe5vL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cuHphMUd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B10Z30f1718934
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 02:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=; b=dwfNe5vLNPJ7sNbX
	rwt2FA/5vT0SaCqmxSjd0s98MnQXhjlfdfD8f3ULjU1jHTkYwPxRGZtEcNuP0lUD
	Ob8zc2j5ryH78hOHl5TGRMus1xESw/uCKq1zvIAWakKTRDtAf90x3aqmSJWWIjGR
	og1upm0b32R9XHtZnyrbwV5IoctoLr5btKXhKclgd2qcxBLFSelIxcn9wKeEz05p
	BoZ8kImbNchEqDz5blXWj3P7wUurtUg5QtakQN7naUARQw6wgyYM0TBnBYMUvk89
	P7TRRsZh5uVm1E2Fx+PGecGXdFVvfcvzYXKlIM3oaTzyj4XIlSi87J9+rj70DayI
	vm3bfg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9cphsygs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:01:28 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0381f07a0so113928215ad.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 18:01:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796090488; x=1796695288; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
        b=cuHphMUd5TFuxkAcCD7Wb0FIobSex5EheX+9d3iqV0pNrBYzzk97WFFina6wdrZ3NJ
         xKdms/wsYjYKmJbDfhZOLqNhISg5PU3TFt5qpxL/RCReMPWLB5xiNnjq+AqVl4BhNt1b
         m65AbHx7MwJ1HE+0LOaUl9dr3IY6XvNVDcVIEJ80h76nSlQ/jk3ATLAMvVhOjhiWcOz/
         GhmXDiQrecPkrDQoF1jXz++2YPy814nm5VVb8UtspqZWjEimibjDP7xwhJ8t0UGrB3Pj
         v8ahvRfOgy0dtNEXEpzk7IgeJmh33oWqeKoSH0B7vznU+w+sKu8A5nv4a8X7KS+inRd9
         Zf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090488; x=1796695288;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yqQXcWFF1G8bQWft9eTlu0xVZykPebXmxbAfAG3rAX0=;
        b=25UlfaxQSs3oCq5jyluq8LaFJCF5fApTjsb/YBmYChBlKkeMF9/dGEk80yeH8ttX4M
         8FCbZXyuagsQijSPKetwmUFToHvZ1IFRRht30BWrZjqzgFrexWWru2Yn7jQD+hHdVgVb
         iULoAUJb7LLG1e7P3yPG4Gh7GClZFH8LXz2wq5sNEtRwQdqAXLpexCoCrd15ZXvFm1jx
         q9K4ughtGpKYg/SE1zHCyQEbw6FDYiTjRBvw8qNFYG5vpWpKokJzW46y+o+XlF8qdXJX
         V5r+aphL2sBCUmotsd2WBaqiZXH8JLSMzbNB9llHZGKhgqpL9Q6vdpSC9jDttQ9vdvJE
         Lm7Q==
X-Gm-Message-State: APuU4Z9Ve+7uAONwMHrSWCRzAZI/adsTmQvCfNqVejhRZEr98ltCxS01
	67uXAeJ8PlvzateJdm6q2MvTXcD9PdNYlYMmf7UKbP/RsM6U82nAWtUpAU5P7DI/JM798qi5nIf
	nFgAuaJ9Mzpc30PtnLqMEfw5yrFHR/+4KkCmbRxykbPbVcin38TDq+M7+IRLyeoukhfNX
X-Gm-Gg: AZFdTZc+/mhfhfXnmv1sxgqwB61JjKASOof+Zp2YdqNujVujHKb1+yWrg1QbKLxgwDr
	ZAyRuQ1Wlx5BVMhnKxUnuT1ZN/bqsxqyLNw8xhRo27Vi64s+ZjzJtISY+QEuBx5CUpIrMQb9/lP
	rMWGShcH5KltD5ISXqsC/nVwhwBxb0V4mY6XQyDACsR0wrpLAfT7TX1lHX92J0kDDTNjF3f9vi2
	Ef5T2eXxaof3q9xUbIbvaWqCs+s12HX6qCE6X8mAjn7DagXxBBxxvH12E5AeKPs7NlmERbwoBeI
	wUx+qYRnPe1XHF4R9a8pjjz4NxgEih2RRvGpDRf0gR8ucHFMArgzow80dm+PJeIwxzW3R7bXFL8
	OhiBmq1abe+ZXJYyOVxajWr68iwKk/cvKDhHvI8A5VvTC1Z8qcAk1LZtNe8MP8pztt2YR5vCtZG
	eVQI6PKNu/35qxRh1AGtp4ZzlwNy33/2CN36k6y0pw
X-Received: by 2002:a17:902:ec8b:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f03efa420fmr246681175ad.2.1796090487811;
        Mon, 30 Nov 2026 18:01:27 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f03efa420fmr246680875ad.2.1796090487293;
        Mon, 30 Nov 2026 18:01:27 -0800 (PST)
Received: from [10.133.33.221] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f162738c93sm2971705ad.43.2026.11.30.18.01.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 18:01:26 -0800 (PST)
Message-ID: <4eeb2334-7dc3-4f1c-a328-6fdf610db833@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 10:01:23 +0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: maili-mtp: Add WCN7850 Bluetooth
 support
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261125-wlan-bt-v2-0-3ee862fec57a@oss.qualcomm.com>
 <20261125-wlan-bt-v2-2-3ee862fec57a@oss.qualcomm.com>
 <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <832af89a-f40f-47c0-9d6f-897c311dcec8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Op/aWC/t c=1 sm=1 tr=0 ts=6b0e2a78 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=T9Id0NIx6Rhbv97eKnEA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: GX6lAsD84eG1yC-VawtFMLQrZ53WnIPF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX+WAq6NWYyuRP
 b0eEdv4SO0p/R0lwVhSemqU+nwveDCT6t0nPusqAMywFNVRjYpQdeZxPnE1KQVm+A3I4ZsH2xzd
 iTE+LUl5D/+Q1O2jWU8/ocid9TWHVqg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAwNyBTYWx0ZWRfX/pof2DEOP6hX
 NpYDoumCGHej5XtgN31T5PemZBzHKMx4aRJqaWYUbnbFmr9mz+K6dvHF7TP2cDq4Dd0ka/kMSfs
 YDpTtzoZe5kTSiBXfFM8UnTzu13GV/VdL4jBMGLYYkl9vvO7JZWqIwXPiNj5NBH+hpx3kOzaVDB
 cwbqudp6THiSGkAbvNQ8TDihw2Jw9G+ZWzPUrwQTR9uAN4qEUu4zQJ5uPWkX+s5YBHly8K7VX1e
 PR67y5Lf85QLH2ssZqA4oT0dok8SZVsXz5NTFhUHZz+g7PEbV3mggKzDb9Cn7hxmWwjBwWS3rFi
 s0wqSFbMhlTUUSeQgw2wf5bfLdtfD8+HU+hqjGWQ3enkCCNkzNMk3h9Md5UneafzkcPX+92hWsF
 eNr7U3lSPz+GrMJuWOd/0SwLZskN7Zl8iQRwQTnyynuyKJek/fFL7VOgZVrzz9z3vx/5cDnPr/v
 +z2eBLGDRNMHs47xzzw==
X-Proofpoint-ORIG-GUID: GX6lAsD84eG1yC-VawtFMLQrZ53WnIPF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 lowpriorityscore=0 adultscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010007



On 11/30/2026 8:33 PM, Konrad Dybcio wrote:
> On 11/25/26 11:02 AM, Yijie Yang wrote:
>> Enable WCN785x Bluetooth on Maili MTP board.
>>
>> Signed-off-by: Yijie Yang <yijie.yang@oss.qualcomm.com>
>> ---
>>   arch/arm64/boot/dts/qcom/maili-mtp.dts | 35 +++++++++++++++++++++++++++++++++-
>>   1 file changed, 34 insertions(+), 1 deletion(-)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/maili-mtp.dts b/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> index 09d5ba419015..3beb1c7e9d50 100644
>> --- a/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> +++ b/arch/arm64/boot/dts/qcom/maili-mtp.dts
>> @@ -146,9 +146,10 @@ sdcard_vdd_3p0: sdcard-vdd-3p0 {
>>   	wcn7850-pmu {
>>   		compatible = "qcom,wcn7850-pmu";
>>   
>> -		pinctrl-0 = <&wlan_en>, <&sw_ctrl_default>;
>> +		pinctrl-0 = <&bt_default>, <&wlan_en>, <&sw_ctrl_default>;
>>   		pinctrl-names = "default";
>>   
>> +		bt-enable-gpios = <&pmh0104_c_e0_gpios 6 GPIO_ACTIVE_HIGH>;
>>   		wlan-enable-gpios = <&pmh0104_c_e0_gpios 7 GPIO_ACTIVE_HIGH>;
>>   
>>   		vdd-supply = <&vreg_s1j_0p8>;
>> @@ -178,6 +179,10 @@ vreg_pmu_wlmx_0p85: ldo3 {
>>   				regulator-name = "vreg_pmu_wlmx_0p85";
>>   			};
>>   
>> +			vreg_pmu_btcmx_0p85: ldo4 {
>> +				regulator-name = "vreg_pmu_btcmx_0p85";
>> +			};
>> +
>>   			vreg_pmu_rfa_0p8: ldo5 {
>>   				regulator-name = "vreg_pmu_rfa_0p8";
>>   			};
>> @@ -872,6 +877,16 @@ led-1 {
>>   };
>>   
>>   &pmh0104_c_e0_gpios {
>> +	bt_default: bt-default-state {
>> +		pins = "gpio6";
>> +		function = "normal";
>> +		input-disable;
>> +		output-enable;
>> +		output-low;
> 
> likewise
Sure.

> 
> Konrad

-- 
Best Regards,
Yijie

