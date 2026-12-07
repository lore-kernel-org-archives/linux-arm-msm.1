Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656513;
	b=RyASERCa33Z5hLflpusTuaFESbU0aoa0v3vi3bosgb1FT/oejs/KyTk/PwEPZhxnLGHF
	 QBm6CcHqNdHgVF15iETkkXFXqbwb1zI9oJ42NC2q9BQ0tXQyBvyfGuZQcMSMVc0gpmqWZ
	 1J00ou+FGLpQYG/w0DTawc+ftDi+4flrmCOji2ASVG0d8kcESfsYSqM6qQTKr0nFQcTn7
	 Plg6iv1IaEMExr8EOzUDwoCfPNdxKzRC6Py3lYT1U6GqIFDZ/tuhJOee0HVofJfHXbTOC
	 oYMhLtAgyinpNssDcTXy+Cwva0gxMEgEvoVwTiDqQAs9oXclZiYK1OReVBa2gjsQ7GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:From:Subject:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
	b=5O+ghSTAfalTkc7LnuOKqnOLpxvZ/CCIbk/QqnMyCLnG4kGwae/Wt3IiQ9NmA6byRiES
	 welK+E4uYKeFe1UF92K7nV4lKpvX2WnQuqlfY8gQi/+Wul/XgjRZfK4KO0/m2YyHDEyEv
	 ysoEPuRoEAtUgimNCRFPQXVDWxkUsjNkcB0+R7MjMMArb9i8PssWvk2hHd9rXIDEHP/oR
	 r5vQA8dRFdWR8n9iTwrpVBW1lIKdChY1vSKhka6BxqScq1nMNx1LUeesLwl6eMk4jCk6B
	 YQad0WoUoHJzCMTkLQ1e99l60ZcJai7pucDkJEA194uIXm0SywuIT2E15ooKirhuQlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="nrPojE5/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEyAxVXe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFEC4606A680
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 15:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFEC4606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nrPojE5/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dEyAxVXe
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQBD42404885
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 15:15:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=; b=nrPojE5/ccx5hQPt
	f0q3kcG4FAw7eCbxjMeytpypCy4oPZtA96EL28dm7m1gOb6M2d2vwPscGUwPYf6Q
	IJvvLiaDGCgwA3Q5zRF/v4hJnEouHZPj7i+TgLa5JGv76fZwUQzgVGiGxwg2NChc
	YVdlSdD570xlKh2uRA6MwXwpHfxITLt4LrWUE7wjEX+xaP/Xb+Tcr9btoD3zQnHt
	SWwKUg0X5MEaUdEJKTmoxNibBaSmtzBJQOuYpUCY0A08w9pTsKZBBOG7BKCM+w/K
	JDrILb5oj5BGO/vMQzc4JSaQ0Vgd40pknvHyTt65W6J5EZeaFtPRsZ61nijgXmbc
	CUL8QQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0tcfx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 15:15:09 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495dd0f07eso704222085a.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 07:15:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796656509; x=1797261309; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
        b=dEyAxVXei59vJWf0MJ2tE7vgKx2b3gHbdN5kx8nAVcl2oFlq87LpcHMx3WY7wMba3F
         xHEx+cNMvYvUxknbFOc+oZJ45bKmpzcl6N0Ak0eyK/V/dNx7MYFcw4xfLecyov6++swT
         cQDj1X3OWWIDeplDfIwxmf+q08/PY4kPKXHhmIZaJ2t/oNrFizGnnkj1D3oeXKICtx0d
         l533pNnYqdhXcGH8cK965M74FRvc0SdJfSNFqPV/KNfk7LGBdVeFDAUtg3ANhea4VLjg
         HDMIwBjinjJFw4UIKonOpnwBihoq2o81jmjR3AwfnrcjhfpCCczl0htsetRiEgJE2zxN
         /c2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796656509; x=1797261309;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7037RRBEt89NmhBXNvvR2BCT0g+Znq1Qlp9J+8qLRCY=;
        b=O2cBG7TsoRN/16jHLlQYXJn6/omEnVX9TdbxWRyry7SL8OeAfXMDs6B6xS6mLbki2i
         HMVMZ8mTq4s8ngPF3Vv5xy1lZLi5+HoHyzDY67IvZHGuY+jrdHSGmgf6wgyIQWgACl9P
         QJVDFGfMFu+hes9y8lE5z+xB5FAPh+aJqWD1zm/BLxygweva+UffzPgfzQf4fThI6xpI
         izJIBAUM4qCfJkiaMxNEvpFwk/691hDgntlZfTSyePFOMNA3lVPpTtWCA9fGTIVTJP8I
         hyHciO4RWeqD1y7xBZhkG4Vc6Txbgjnu1tgPhKPAMSp5MudIYX5LekOph8b8nXIOD+wR
         VTsg==
X-Gm-Message-State: APuU4Z8KXc0deIg8dmS66acjUbfFhYm44rvIHkE7z0h/K7D6S+lW8zHN
	i+4ExUAslJPKSMnDXAAzEjUqE1pv6HzhELTTOX5BiszAHQc6z/Yt8oWpyyzE45ERV2/WdEmuLIG
	sHa+kbsYll/wrh13ym+ULBRmsIHgbgRgiYhVuFJ8VdSgVxWX1I0n8mLNYeEziOMhuVbiI
X-Gm-Gg: AZFdTZdFnPlXmaSYqO1Z59zHjy9K+g5a+Ely/O5HDGq0KTLveoOjSSOJ5FOKkI6hW1/
	2qROTH1S7V0LuCuXlgbRnIrhZ+kOjco60JBBH+W+ogDo1Eu55CQmqPcN+3JGY9V+LIONrrU3KjI
	s+uUmUhTiKlF71G8rro0vlC1/LYKg28lXZ3u6sVMJSD51kJRcWl0Pj2fN5Xs6NHaG7dzq0+XPgA
	x8rLa8iPMIgh8DdqLrtiETHEwo6yzSjV5QZzdWNmuex4bEHliCqAntw+OjC2cfcdLXUNuBgify0
	dJSV3IHdvOwezV3EYbYrOYiI4ee0cxycQxuHgX0yi79PAylv4w+jO3EyT12hrB2nhmI9s90sKyk
	id10xlE3NSswOp/6HetAuW3+uK2Sw8hmk8SKn+BV+B6NF3Wh4WW1WxNt4WJUyoL0i0Xc=
X-Received: by 2002:a05:620a:4411:b0:94a:57df:83bb with SMTP id af79cd13be357-94a826b6eaemr1700553385a.12.1796656508770;
        Mon, 07 Dec 2026 07:15:08 -0800 (PST)
X-Received: by 2002:a05:620a:4411:b0:94a:57df:83bb with SMTP id af79cd13be357-94a826b6eaemr1700544585a.12.1796656508224;
        Mon, 07 Dec 2026 07:15:08 -0800 (PST)
Received: from [10.40.99.77] ([78.108.130.194])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm77393566b.28.2026.12.07.07.15.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 07:15:07 -0800 (PST)
Message-ID: <56199c49-136a-4f8b-b65a-f087507bab5d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 16:15:05 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH 1/2] arm64: dts: qcom: x1e78100-lenovo-thinkpad-t14s:
 Describe the PCIe M.2 Key M connector
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        manivannan.sadhasivam@oss.qualcomm.com,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261207-pci-m2-glymur-dts-v1-0-adf125da736d@oss.qualcomm.com>
 <20261207-pci-m2-glymur-dts-v1-1-adf125da736d@oss.qualcomm.com>
 <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Content-Language: en-US, nl
In-Reply-To: <23bf8937-cf75-4ec4-b832-c9a0b9c9e2a2@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfX520eNe3s6H3E
 ALPkhuD8PwCuNCFKft9nkebYKJN1A/x1LUw9xrg5W2mWa51l4gLg9EQXjaG7YgD39zkTXtzIPb+
 8ZhCTl4JAxwdsRksxGtN1jpFj9+/1gy8ncQkos6mCM1zKK0HSUd8Gw6PTiQG/bpVVKj+9H1MI48
 /GJsW8XpaQi5kaWPDGV2j0yttDc3VDO3G2zzGqa7/flJE1g5RCbtyIOO+wGiXQ69op/+NrgciUf
 5WUHtNkHydxqsgKEkD32t++MDFHX2nB7ngXd5RpVO6OY6087bct1fE94vvKz2PqQVRPZVmnoul0
 7lEmp8H/b2+M/+hMnV2AD2msCAxKSrz0T8fwKuPSS33IuEHGmsSwmqEqrAFSZ9DVPC24W6oCfYc
 A4MvIZXrLtiZcZQb/z0Co//ywS9yKOvzQE8YYYnDFShIKbIeDJhkFZXgYrSnrN/ejzkUhlqGBQF
 aGM6EucLlbFJfgmOkAw==
X-Proofpoint-ORIG-GUID: WlDeVst5L9fjWEHePmvsZDjpPDZ-H4YF
X-Proofpoint-GUID: WlDeVst5L9fjWEHePmvsZDjpPDZ-H4YF
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16cd7d cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=rrvG0T/C2D967D07Ol03YQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=8TDD6eQzMhtxZVWb3vMA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MCBTYWx0ZWRfXwt1Koq0l2lNb
 2zuAXsS1QlDXzaTmX/i8A2QdovtuD2Ru7R7CkhsStN8mfpjUZp4BCFMWQHjkNrWMWP/AlXisaFh
 Ub6UKuS6Q5nFdFAEBRQ8CZhJxSOpF/k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070050

Hi,

On 7-Dec-26 16:12, Konrad Dybcio wrote:
> On 12/7/26 3:38 PM, Manivannan Sadhasivam via B4 Relay wrote:
>> From: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>>
>> This platform has the PCIe M.2 Mechanical Key M connector to connect the
>> SSDs over the PCIe interface. Hence, describe the connector node and link
>> it with the PCIe 6 Root Port node.
>>
>> Signed-off-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>>  &pcie6a_port0 {
>> +	compatible = "pciclass,0604";
> 
> This belongs in the SoC DTSI, PCIe3/4 set it already, but for some
> unknown reason, 5 and 6A don't

IIRC doing this in the dtsi causes a wifi regression on Abel's
Dell XPS13  ?

Which is why this was done in the board specific DTS rather then
in hamoa.dtsi.

Regards,

Hans


