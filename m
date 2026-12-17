Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500402;
	b=LVsU/X16AHFO319UyPP50LEEZua+IO1l1Zi8GLlZfES1twd+vqy1MdbjunOVsb0CXLEe
	 x/O7TgS4aAEw1yulrEJBNtMBuXzijcEB0DK+xOPMjJ7lzfQuq4fOqW3iip2OTIvfxHti3
	 mama3kFlcb6/csyjYfMPG0IQcnbcZzDZs3IGAnayXx43uIAuHVgVydntZS48FOAmyNXXz
	 DwGWiK63QXN4eGawnHKFGty4DHcLXrxbeLK+3aFPbSCQ/9pCEl1yvNecClZ005TwlLtJM
	 RG655IigNIHImYms9NMudc+GnlQ/zMyAEtVvLsnZmIGyWik9iqm4h26zvIUGyTVuUNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500402;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
	b=SkVs1mTF6to1y/juhJA0nuwFfkT0AsmGUPoYCO90/52bM/RVOYYI63aCw51ZN4BMmU+s
	 xQ3BsoAItrhyiXsqkWCJqAt4cKXF/b9YqHzFjohX9M1j19qXWkg0u1qOhCzae4KxGIY+x
	 OvO1qmnSdg7usU8c/q59Y6vEGtWZhDDuOoTlsYi9Nst9+tZ2syXEo87qiNTw+pgr3m0KG
	 xDJOvZWYgpV57/O3qCLXyvvrKJsPCHbWwGo4uZpknhk2Rag+HMbpFdwGNatVX7NHn6vyq
	 +/aE2d9Skx6QV45muJr3HXlu7JfWHMdKAWNvZ0ww3yCh/2TlNOvzA/LZJYfKahqWlKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o45JDLqj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjvqcwzx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DFD606A331
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DFD606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o45JDLqj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jjvqcwzx
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7bmeC1859725
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=; b=o45JDLqjU2jiPUAY
	+6aWoC8kEyuIEseaWLvS9lu3/kVOXNdZc0geTIq/Ut66UoqjtV+lYV/ucCScKiMP
	9sgJvS/dq88tf/TNwFtLF1qJ+b6W+45upaVpuAjszq99N8f1Bqw+zXudU7R76xQo
	6seSPRjS/HONAn9n/rtQtxsvt5GbxW+kOT389wVt3ccVHQhjqCj0+gOWPR5MsqpF
	+9Wd7rg/M219bTmu/b+LRpobaDdDFn9jSxyDKJwxiDJVgcocMdh16gaEWWZbECpF
	vjbMbMBD3KV7Z0AejimqJbNw/aDALyBOEb8JatC8X/ryrGQZ6HqoTnLVHAHqnLo+
	o7o1ng==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj037-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 09:40:01 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e7c8ba388so1118511cf.0
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 01:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797500400; x=1798105200; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
        b=jjvqcwzxTKrmlZDSauvmuKuY3T2h+wi0zPUCLnGTrOONo79Zn/m7SVPYnPGPgsqIhv
         Iyh62VeuL/zawQi+BGC1Zkip6dSzeiPFJFv3KO53NZB7cGPu7KMGtUZw6Jz6GuswtnSZ
         qAeCg9woz4mdQFpZqMYJSwZHCEeoGezEtOUPT4XdixG9YL9bF3YlpxrO7I96HhXBIveb
         QI7qdXKhd5Z71H3D6+PZGz5DqsvSvVb4lVj9uMVyYF+DAMLkTQ997iDrex3OzPIgstWF
         JIy7nXYdbjd1TG3YpLYbcn67tnWrP4gIfzvoRgPljzp7AyvkZdexgYJ8c1OWtqqv68Rp
         OvQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500400; x=1798105200;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nrWXd3PVdWk9YiTHre5ntQg0e5YmekRaXnlQ6KIsMtg=;
        b=rG27dAvPSE8MxzaFMg3tadQ4yfQDqazT1VeHpt2IS32xb6fdY9Ohu3LyA/zNQ7Nc/4
         Hqa11kITTF2trmx6gPyu4iAyd0079JRIOzsY6aF6mTS4v2vnmhHtEFbnWSrA+68bz+I1
         acBHZUPtr187BcFJ6Z6enu6DfR2MB2hBiOm/IfcO42O9shq5Drb0vonczCIOykkAdt+g
         lI0X2SqE60ZrirhcXe6gAmzEJn2woYjBOXMHIVANcDW/eTjFtc/fmB4DxxUe49ClCgHL
         i9coi/yKrl3Ff8X4AAJkRGIlkjBina8bwW2uO8txI1OZxbSYBpbsARm2pF6dSq9fBdHH
         xHGQ==
X-Gm-Message-State: AB4q+uHseA4/ppQF03pUTCnCiAq9FECL9qA8JPS7qvyMmJwU9tb2Lfeo
	0fqGsnmg4NjDhO7SX+PKYz9aRbryTuwfST3clgGZX62Tvy0nhnbXGiJziDXqP1YjcJiSVW7qjPt
	4G9SajUcQaTsHTFBmFYLsS4Pf0zRcp3hfTLP/VV2SR88wnC0vorg2UWhOWxuqtbYjFVAZWVGE49
	xk
X-Gm-Gg: AZFdTZcSN0g2kafvqqg8rS5j8Y+8ibD3JdkbcGrtvJJhjf3T6IVz5VhNy4tyTNzta+X
	qVGV71t2V4tamfr+SPfETVwTXYiotBbmo424hGoagI1GPDPSALByQjRht/mrGITOgMFWDI7W3bA
	h0p7UyZqTnxlLvZJO1cnNEbw7KOAFAz255WGhnBVTq/P4pwh4LCK+UsYQ9/wAyLvGUNluSSeTC9
	puCkuPrVB2NQWjwk4C6hDqAeVtodARhFnnWCPC4zFW5PxjfBSyAptN7f8BQb26tNRM3ImDCeDON
	uwrbFS6nIqHAcrSf2Fh05Hekbj4JM5ppegts3UZqH6XqzY4KT4OAKaz+g8LyrbL35Mq3c+LGQhH
	1Ai1vMxj+cYA2oETCAcrAHF4dsVuN9S5Yj4aRDbhrHq05jOBr0Ks+K6u1foj/bQE63QqUv3G8YX
	P4q4WHIw==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr17138491cf.1.1797500400250;
        Thu, 17 Dec 2026 01:40:00 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr17138121cf.1.1797500399710;
        Thu, 17 Dec 2026 01:39:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef3dc9sm155195566b.74.2026.12.17.01.39.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:39:59 -0800 (PST)
Message-ID: <08ce0933-86f8-428d-8e29-a484f0fc3c65@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:39:56 +0100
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
Subject: Re: [PATCH RESEND v3 5/6] arm64: dts: qcom: sm8250-hdk: Add support
 of QCA6390
To: ShiTou Hong <redstone.dcity@gmail.com>, andersson@kernel.org,
        konradybcio@kernel.org, conor+dt@kernel.org
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ShiTou Hong <dc_redstone@outlook.com>,
        KancyJoe <kancy2333@outlook.com>
References: <20261214100225.2115624-1-dc_redstone@outlook.com>
 <20261214100225.2115624-6-dc_redstone@outlook.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214100225.2115624-6-dc_redstone@outlook.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfX7bWy0Co3ytdo
 /0LtWh41bipFzFffvFyjgBILt2zNnU4DLuo/cFJ8cd+KFP9h0GlQDNPyXrfxqFZe7+jRaOJScje
 Zu09398BY27uU2ZVkXNGx7EVKFt/6FU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOCBTYWx0ZWRfXwmm5Js1rWBtg
 M6XRmAtKFF+Uu3awMrEQ+ZYstxeiyFG4sXAiejdsSJ5BXEXGpT5OGNVBxvWk8g31POBzfEB2Yqv
 CHCdn0rsNgijlg38EsMDJeatUtuBiYNOPqaCt5DCaNy7anBS/hsFqO4n3coj1wF9TdaVT9NLEqQ
 r5RXcgXEcP8kAlVbl2a71AriFH0CwypjzP7W7U/D5MrPlKXxrXqUuZp+wusf8YWzWDZSPwIma7i
 7Ws8pbGDj8b9HA847GXsrXSZ0qcN05kjldZy0Ba+GmwK+53iOf1alnx69Ai4DbyA7uZenxzU3dI
 EcdJvb+sNwABFfusnghcrHbR5JTjrP13KYINgSPf2rhXe+7odkrHLNsKa7zwugfDV+w6Y0RPcQj
 TpSZ50z4TZiuMjAouhUt1jY2OLUNfHtYoAm1bt03BCP3REh24m/KxFxUUznDdTo4YXTkSNrrWw/
 dDMedGfBBinoy3CMufQ==
X-Proofpoint-ORIG-GUID: AMj4miZc_CUfLRXxAXI0btwxufQrb5i8
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23adf1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=UqCG9HQmAAAA:8 a=EUspDBNiAAAA:8 a=tvCCRJzxmQMyQZFMsn4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: AMj4miZc_CUfLRXxAXI0btwxufQrb5i8
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170038

On 12/14/26 11:02 AM, ShiTou Hong wrote:
> The sm8250-hdk has a built-in QCA6390 WiFi/BT module
> which hasn't been added in the dts file.
> 
> Enable the UART port of BT, add the bluetooth node.
> Add the QCA6390 PMU node.
> Add the wifi node of pcieport0.
> Add the missing regulator node of PM8009 which is used by QCA6390.
> Add the pinctrl of QCA6390 enable pins.
> 
> Co-developed-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: KancyJoe <kancy2333@outlook.com>
> Signed-off-by: ShiTou Hong <dc_redstone@outlook.com>
> ---

[...]

> +	qca6390-pmu {
> +		compatible = "qcom,qca6390-pmu";
> +
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&qca6390_pins>;

property-n
property-names

in this order, please

[...]


> +	qca6390_pins: qca6390-default-state {
> +		wlan-enable-pins {
> +			pins = "gpio20";
> +			function = "gpio";
> +			drive-strength = <16>;
> +			bias-pull-up;
> +			output-low;

Drop output-low from both, the driver asserts the gpio state

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
