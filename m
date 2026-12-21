Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797856288;
	b=OBP98RVsQsX4Z5OEd4bfjeqAoxXB7jHLXyqg4vu+I0wy7DnWbL5R1o5PFvulwvY72gYa
	 3c6Fpxmh3i1tjy085/thMJMX4KwgnOke/V6bKZyLljIrvbrsjzJbcm612ZpRXhK8tNOfn
	 lffZVnM6g85VTLPf0YK+0KLAziTsbF1xhmbOD/tSTqk7Zi7UgKlfjKRnqcLElyFq8HCeG
	 BMZJKjC/R1OfMzPwY1ZTHutql9o8Zro1g5tHnzvpWjakccfnODw6t1AtsooaUzXA7HKDw
	 whH+OWT4kFFbmYZ15yNaweYN4cSWFlFJ4s7LablKYAfKe5B+zeFU+cN0dtqXlP0xamA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797856288;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
	b=Nm3GM7Bi6v7xH03l5KsUsnBc+g8iQMH8Hh+q+ay+lTC0yEM6neWNN2hjCplheYpjEkHN
	 XnhJ0lIxgPtIiXkM3RYwKEgo6uFZDtigMsFFnM0wD15ZQBoM7fdRGbRywzY2ABe+BTC6u
	 dMzCjwMGtYC1m+EZnpMsex09eSiaghCpLWI0NzfmsLImjB/CzDJz0aDpevJnA+/1xF4Wj
	 h6FM+AOtG6RDJ/zDAiAhAVfqUFOE/wdsITKQ4GO5MqV0jmSgj4q7lrBdAg8TlfDaS/Ruw
	 A/ANBeHNICHbBMiAQMBMmtWy+yzQdIuSJFUy2ZLGEd1LOPNTLC5m3JIsboXuHCKb9+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D198606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D198606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YLL4cfEH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NmOEHKq0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV5io1886760
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=; b=YLL4cfEHjzsk5xRN
	xPDMB3kT/KJB94BUrdFYR9Ydtqq+Fgf4IldSBtB4YbIbvJgeIOq6twotI38zy/yc
	tpgGXwfwz7qFYepU2XvwjPV9oDP8eJ09KUiTLPccmAA0ENNtNRRO2mZBhDbYOzIq
	msx7dRzJpC/07NOJZGcquw/49NnRszIAkGw5d8ENgS+9SpGC/UU01ZEFBcpr/mwg
	Ry6hG7vLPllpMAPJWVtpKBeS9kAZbHRKEEmXuoSHfOZEnz35/ciLXgzDrPFsMaMa
	lDtq7LgXpcKTzpK9GZQ4FbrxTvxrOeP+HV8K6xA80ZUTXmrotG22d/1JCBfiKAlQ
	Rq9bhA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgnj2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:31:27 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so169198e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:31:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797856286; x=1798461086; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=NmOEHKq0ofOW6XWk28Bm8uSHfsJmEJpJqrzfMwoluZD59uTKepx4me29IGRPuBosMO
         BnxK5bp7KxBGCqGALjACOD/FzAdstEumVKr+qBKyebsoq8/c80xOF/LPOqxzVGh2weok
         jJb0gAFgw7aC3vuPPA3gnKSqPBQjqbXEXXNY9FFyjUFJjlHoydtHtw76qt5UftXSW4Z+
         yKU6WnOG1FJsb5F2TVr4A6rSSgwEWXAciCR+RCVOWEjHTHtZAAPV1aoRD/Ga5ku3NmDw
         ugNmZ131hlQnhVezmo+TxR5bw2CrosjPwVmyLID0DzGxPpfRefwFXctsW02gGynVdlR7
         A09Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797856286; x=1798461086;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3d8dS8Tgb1zOXwmcEVLZp7ZombFOCdGJfzSDsvzfhEM=;
        b=aPem1Bv45wNEBizubai51n8nkZzPSl+0rGPNidoji6+6SsTxzG86A60A31YaTHoYq8
         S5YDByQlLXut5l7SLQvpqiTGHmkFWS/uBRQ1c2iIc9JdPCr5Uv1M1VwHNSRfFo52Wykj
         5YQz6oW0zEKhgoLw2H5zW7CIkQ4Ir1PpxL2U360JXFmFpclIaM3T48LpD6jWIp/CpZOk
         pQ0zjsvdATok+9aO4OipWsDns/wKRfOyfbmZJGozb/QJYfNRqcYz5pdK3FuNnfHsFRvv
         +Gqu/IGAAdGsUvwybAISu8LYFAQF+iaXZ+31fVoqKhEQdoWbwecSykmKu+Pz3HWWzyfM
         +n2w==
X-Forwarded-Encrypted: i=1; AL+hErFn9RsSWvU/iYyBXTsEFzSWA7iGpstK1QfKWXm74PVg+a5zDhhd8PkjPRW3kWbXmXtGUanwwzqEQfe4O5P2@vger.kernel.org
X-Gm-Message-State: AB4q+uHUTbhtZ35AN2A9rT+jW+qYfYcg5pfYMJAZ2KbX2UFyrMLFAtki
	HN45uRVHAEyCM2G8DncCKtufyfu70updKNKhpARrroP1XDKGDLNEE90uSeEZ9q+az6cNjSGrwrB
	fwVQhYUKE7ZPF6nrj7J6JmreXox1R3iTxxOaJTV9QjGOWw+vnN1stUaWNgg22ByDleUbH
X-Gm-Gg: AZFdTZelqLlR06HlU08hJ0IT16Fv1s/HT7Qtn02cZtUWOMkIlR+r5AlAZI4u3ZMmCVq
	LjkcZoTb4k8Th6R+US8qcG9aCVoKF5SlbcXvAyDREPow3tzuYIqItEzpLM7xW92gSyS9UQdsLgU
	FhTjlVQLJIox5bCrcLrU637fqeaoIErAOEKhyr2nTw/AyE8eNZZ/54DBJCrOJym94ETvTNlZCzp
	o8gEbG3JyGlVRwsX2dxsevWTX+3dWv8y/l2gMkZgIeQxT8GQdPpA+iCwjVoTAtHxqjWT6RmZ/Lq
	+G1Vdwa84x27QPSNIgQlY1emwgJIsWrXyMcZUshhdoiuw42vD2GIPJzi153xDKK0XV0KjzY78zI
	rBM/m/aS3jDSU81Y6VTMJW0irWhBVxWv70lyqyz2/E19nfSpO3J+WZIgCScxZcZteXfa33hu3uQ
	81XuTpgA==
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483592e0c.2.1797856286443;
        Mon, 21 Dec 2026 04:31:26 -0800 (PST)
X-Received: by 2002:ac5:c00d:0:20b0:5f1:d75e:cf63 with SMTP id 71dfb90a1353d-5f1d88bece7mr1483538e0c.2.1797856285942;
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec44sm164757366b.80.2026.12.21.04.31.22
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:31:25 -0800 (PST)
Message-ID: <d415e1dd-831a-422c-bfb2-e0d3757e1955@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:31:21 +0100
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
Subject: Re: [PATCH 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
To: Luca Weiss <luca.weiss@fairphone.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
References: <20261218-px8618-v1-0-ec6569ea3b1c@fairphone.com>
 <20261218-px8618-v1-2-ec6569ea3b1c@fairphone.com>
 <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c43cb8fc-5cfb-4237-8746-4d5ae7cb6389@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b291c1f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=6H0WHjuAAAAA:8 a=5r7Jmcao08ynBwTH8FQA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: d3tTiecdT0xPdaJRhVdCtKz-KR_D2SNQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX3xC/3hqgih3u
 KiWkis/OQ43v5FL2DwsxJ0w5Fwi7pXkKkIbCHPgvEnWB7pGcWxVd7OlCudEBnEqjmJaahOZgoSL
 9Y7pvEVSeYINPIiUgELmYEzM+IO9E4rB7Ndvq5msQ7YShaLuj5L+IdxUkDSIIQGBE+ZDdMJvHpi
 3g15vGNKMWPjVt8euMOWNe87r9XdlctIxXbsuQluCc20/aSsp8prQDOCZJThY3KWF4odLuZzfNJ
 +GaqAHknE3gi6DDrPI/BfJHgFCRz4zBvPPqrK2Klx+ewXajjHshV8iOlOY2+SoP4/jDar9213wi
 0k6jdde2Z3HsfTJ2FaDz2tFkGJMVA4OA5ITxfeC4U1BTrYiyiNZxZonLAYIOpJUUlrumP+zoY8T
 No++e/Pyy156vCVcR2Emamae3wY+A0ROt1KSMFIwmbx0AqRrpQfJSSvuoDFNtLiuJoFCcg8WHZc
 uFqFCBmPMWG1uY6l+Vw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7VlNaBk6vn6b
 4SgKHlBaoKypx7H5fnLFeb/+C3UfN5JPZ+b6scfJ29fIGoHSkm1O2y+W6CcNiRiLIVHzG8U+I2v
 DErvNu1Szu8ko8Dcl2zSRA2pAlx9quE=
X-Proofpoint-GUID: d3tTiecdT0xPdaJRhVdCtKz-KR_D2SNQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/21/26 1:29 PM, Konrad Dybcio wrote:
> On 12/18/26 5:39 PM, Luca Weiss wrote:
>> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
>> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
>> function 2).
>>
>> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
>> ---
>>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 10 ++++++++++
>>  1 file changed, 10 insertions(+)
>>
>> diff --git a/arch/arm64/boot/dts/qcom/pmk8350.dtsi b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> index 565752af2204..b846af3f5ec3 100644
>> --- a/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> +++ b/arch/arm64/boot/dts/qcom/pmk8350.dtsi
>> @@ -68,6 +68,16 @@ pmk8350_adc_tm: adc-tm@3400 {
>>  			status = "disabled";
>>  		};
>>  
>> +		pmk8350_clkdiv1: clock-controller@5e00 {
>> +			compatible = "qcom,spmi-clkdiv";
>> +			reg = <0x5e00>;
>> +			#clock-cells = <1>;
>> +			/* 'clocks' need to be set to XO (rpmcc/rpmhcc) in the consumer */
>> +			clock-names = "xo";
> 
> I think we can skip the -names here in bindings
> 
>> +			qcom,num-clkdivs = <1>;
> 
> This should be a hardware fact (# of instances of this block)

Or put another way, we could do it like SDAM and have a number of
node like this, perhaps

Konrad
