Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295489;
	b=WHkY6E6h4fdwt656d8UeWCJRFXl+6xVd059SNbA7EfLH2iOlD56DAapcM9IykN6weWkq
	 8grWB/m3gXOlWAZ3hcT7CQxZCjaZGGMRhZLrUep9rIUv6V5YkC5/pLTY1XJXRmC6zgh6f
	 ozqukXiRwbljVbezmMVHbR8Sjx/0hVnb5EtD5AObNg5VZIyE+gQxrTNlxWdMzIwpims3M
	 MpLGNiZgAVXpkoJzDTLeMkdxX+kuQ0FjTzA03x65BZl97nbb6txBlO98j4h1IEIIY8YIf
	 4N5WOQQ79XxRSMzPszkf6sZo9nrkFG0PloIEDNpTaVPqK+n0X+7oIX16U+qxkUOSzDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
	b=KhsAW0UOGljOG2WGBxwsgEJGUZWZFRLvSJGQi+8L2WoweDTggajPgaLgniiJ/RwLYAmX
	 u2CtTDN3wXFMhOBxzRz6jPEZMYszAoCKfGa4Ilu6YvVR16KO3sg78jJPFyZNo8QbsKetH
	 AVFnnPMqb3d5b0pwwWWLRWXIeciDqG3ou+L1YlSb5Gh6thaKC5YGt743FUuybu8ul+puh
	 jv442QwQGSoEDwlR74YrZbO8JJM2l/mXztRhC8NSVMjYihFSWWhUcc0Rw5ANKVVW337Vd
	 QcPQgxA4g8HsqNUmP4ANEAXX34FAVJIEmpAW2cMFC2I6k2nYehekEINGo7aTJWwoAsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDRIqgwS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91899606A332
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91899606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZtcOXaHs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NDRIqgwS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF0F6CS3728854
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=; b=ZtcOXaHs7fg6Rhn1
	w7Lqe7gyynNmHp7NMCww64csg8QQmoDcpAlnx7pdHvoWWlpjodsFaytNvnmMFXV5
	t/nCL9JHaR4lvUdqu1fluLohjqqmAYFfL+Uc5H9JucEr1kkfbGbD5YYOGYWP6qG4
	b3nDNxHhUsEmL+sFsz+iyg5IF1HL3MMCY3GnEQiU9OLZk16M3CI0+VJDLm+8myBb
	CYbUXNflkRcy69gypNPAIfh71Gf+i6C4ZBKiqWJXhNcoId4V2secQ5wFf06/2hxa
	cPFc9p/a0Fgp0CJfc5qzAqJuh4ea/tReDjSnLnlO7Gb+1aXXXfs3axfGaC9NvhxH
	1/4DEg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf02py-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:44:47 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9109379so449986eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 16:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797295487; x=1797900287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=NDRIqgwSmhjwM7ZbWmW9D4/K7APGCBiOHNUQy4sVE+m/XVF3MrWggEJoPiVi0FSbrh
         fsYUGw8n+ZXOqL8nQQ9Z4ejVZeb3+0BeCVg6i3YpbgFhY7fKs0l8kXcWVVV5U5Mkg9cV
         c2/Ju/DBthuTFLIClRmzcYrsGrBzSZTezcCLLTfzkVtcAZtAnRkrnhqIuglt2Pjpv23Y
         wu2GFKV/j7chiLWktVcVg+Eq1eay40h7G/+zm202p658Tp2Rqid0IfB6xkBRDIJmNnpt
         +3KlhqmaToX2pwws0NdEhwU5frHHj7021Wuw+Bp6F3M64C2cutMrLnY3fCWjSCpwi5Qo
         Pgnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797295487; x=1797900287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=blQiZgCsGqzEK7D/Yt08OMjSw4D9ufBp8VBWwetizwA=;
        b=GVyIFe81D82nzoORrQvapKKEOTA9sX6WourqDpoNeoT1X3ESMZpMPFXeLrto9xj36P
         vc2FljjoOA1sEQwYdU/yW0mAeK/ggtXYgdGOvzxfx6SF4/fQaKquW4hsgJaGZvGH4eUz
         bx8PD8BS3m3g48DRlM3StLsGAKcvpnwUOxkUmi49nb8Ej8p29GahlQh9OjBV2CwcDjut
         hMIB0daza8uO6pL/J9xBLEhUqPv4bgt/DYnam9SPvy54BRUB4EXCCidQ0aJJ50EiG0DL
         +LrBKl97VcRD71LljSVgPhZ/nzFnKJzNDig4+bmxfO/GT66ZA26mTY4ZO+cbjB7b8zX6
         NQbA==
X-Forwarded-Encrypted: i=1; AL+hErH9ttS/wl6T5pTvBWDrr+BcbdeAKJNlS791hPAIHJ4yQ+2v6xxV1Yu8yx6IW4DETDoCEnCioRrLGjBg9i99@vger.kernel.org
X-Gm-Message-State: AB4q+uHAWg+Y6fOwIyMhjgLjz2h4jBuBPC0MdJxnOOUaLPQaogLLMsTl
	DJ+k1/FZD6IrTNXMZvXFRN4n+YMIz+mwaKWvuagzr2FDwrt8Ug7BmLzcc/FDVYkQCLkFul5hAQL
	y9VE24ksKoHSZ/jj40IqvVOOe92AXTG1OK5Uu4+8pJvycN3LfJYYoj1ZWsq1OudW2YVz4
X-Gm-Gg: AZFdTZcZRd5idLQBaJ/dUU5r6Yx79FVag6U+nj529TKXUE8pxpaiXhtHFaSvY7J9IlM
	N4RK46MpCm1N0ilzcLvhpocDP4K5r5EMHySCK7zmGv7Oqnt5QIsZIVpTrdNS65jhfhuRPtgijlI
	2JYlRA5XATgW4UlFaCfltCSbQEcSzE1BCO4rvlA/XHHD/pEgSRrjGFMT07UR1GqgXLT2AN9dKa0
	SzN0B8vRMxSJgYjvchZS9mnf/1ttw/ZoxX68WqLlJQTEI9Pf/o+d6UjgtJEGq3IMxrEgEUaHn5D
	JreoTpwT4ncygoMIwdSdT7GKr+Zc1Qa7sUpzrvLPdz3sFZe5YZ5F96C2DL/h+7YnsHNTiMK82mL
	hxZ6O451uFZCMJG5jyZupcGpcYuitK/8sEsNVtZMmEecDPCVHwDCK7ferXSDEm4a8NFF1oXNZMr
	bDXuLsNdi4NxepO3ePoy1oQmhMLm3P
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710113eec.15.1797295482147;
        Mon, 14 Dec 2026 16:44:42 -0800 (PST)
X-Received: by 2002:a05:7300:3b03:b0:377:678:2309 with SMTP id 5a478bee46e88-389fc93c6cemr10710079eec.15.1797295481608;
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm583341eec.14.2026.12.14.16.44.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 16:44:41 -0800 (PST)
Message-ID: <7acb9535-c0df-4ee7-aad3-5385c4edf5d2@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:44:40 -0800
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc8180x: add CCI nodes
To: Robert IJtsma <robertijtsma@gmail.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Robert Foss
 <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Wolfram Sang <wsa+renesas@sang-engineering.com>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261207-sc8180x-cci-v2-0-8f9cb9e33cba@gmail.com>
 <20261207-sc8180x-cci-v2-2-8f9cb9e33cba@gmail.com>
 <c3909780-4c24-47fc-922f-a542e3b1d151@oss.qualcomm.com>
 <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <CAPcTEm8BeLLXMx-svT-Sb0UE0Z8C2r1oBfh5JfEv6gChnLb6mA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b208d7f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=lNc2FUPIy4GYjGkubN0A:9 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: EDubkb4fS-8pLPshbA-hb2YmxG3XARMU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfXyWkT/PuXvl8T
 f9zQbyBIdnSZMCAdrqTRm4Y7DsZFvUUuQxzqIJoB9wfEcf2klC7N2Qdk69qCyCblN4qhzfetOhp
 4UVcRYcFZ0RroFYdJi/a5QQBscoCnGShGCWTHpu3O7kPyWBqK9ATMFJHN+zCV4+76dZzd6AI7BS
 7Z8w5zQ520DEw4io8XKXdhex3Oj+3Cn1TVwec+E+eu8n7aWe+lnlH4skdgOrUr5rhOYF+IhGjby
 xG5e7dvk4zdGms5bxUES4w6kGsqCU8P8OxLX9iHxKpzT4MPAt+la7FzCe30VzIH2cixW92HYLGx
 9eXI+/RFWPkDD+7PuIMNkMHN8LIJ33g0L5/ngxKYFTupzcPiK7r2es4Q5uVqyG8j8oyk+Iustwi
 CzEb2MSyguyQIi3X3GUMdWUMBohnXFIeZUdPZ9zhdC/mDxNpm3gUTtF2vTL9Hl2mfO028pYBHN5
 E3cn+m0mwc6Z3dAPe4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAwMSBTYWx0ZWRfXzmu0HkNDvOSP
 kMzUmFNegzr9P0gSNEmkTKMzpE8aiRcVpmFiruwOs3rOJ4mK4X6B5o85GTDJzYsnQpFgdDsxudk
 YD0K+g5qkvBHYnntfLtGDALsEBbwUdA=
X-Proofpoint-ORIG-GUID: EDubkb4fS-8pLPshbA-hb2YmxG3XARMU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150001

Hi Robert,

On 12/14/2026 1:35 PM, Robert IJtsma wrote:
> On Tue, Dec 08, 2026 at 06:50:27PM -0800, Vijay Kumar Tumati wrote:
>>> +			clocks = <&camcc CAM_CC_CAMNOC_AXI_CLK>,
>> Does CCI require CAMNOC AXI clock on this target for any specific reason?
>>> +				 <&camcc CAM_CC_CPAS_AHB_CLK>,
>>> +				 <&camcc CAM_CC_CCI_0_CLK>;
> 
> Hi Vijay,
> 
> Unlike downstream (where a separate cam-cpas driver manages
> TITAN_TOP_GDSC and cam_cc_camnoc_axi_clk on behalf of CCI), upstream
> i2c-qcom-cci attaches TITAN_TOP_GDSC directly and enables its own
> clocks during standalone I2C transfers (such as sensor probe while
> qcom-camss is unbound or runtime-suspended). I followed the existing
> 3-clock Titan entries in qcom,i2c-cci.yaml (sm6150, sa8775p, sm8550,
> sm8650, x1e80100, and similarly sdm845/sm8250/sc8280xp), which include
> camnoc_axi alongside cpas_ahb and cci while TITAN_TOP_GDSC is active.
> 
> That said, I noticed newer entries (sm8750, kaanapali, glymur) only
> take cpas_ahb and cci. Since Andi has already queued v2 in i2c/i2c, if
> Titan 175 does not actually need CAM_CC_CAMNOC_AXI_CLK running for
> standalone CCI transactions or clean TITAN_TOP_GDSC collapse, please
> let me know and I will gladly test dropping it on Surface Pro X SQ2.
Yes, CCI should never need the CAMNOC AXI clock. It is only required by 
modules whose traffic goes through CAMNOC over the AXI bus. CCI register 
access is over AHB, for which it requires the CPAS AHB clock, while the 
core itself runs on the CCI clock. All communication between CCI and the 
sensor happens over I2C (GPIOs). So, just the CPAS AHB and CCI clocks 
should be sufficient. Of course, TITAN_TOP_GDSC is also required but I 
am not aware of any dependency on CAMNOC_AXI for power collapse.

I think it is safe to remove the CAMNOC AXI clock, but if the patch has 
already been applied and is consistent with other targets of that 
generation, you can probably leave it as is.
> 
> Thanks,
> Robert

Thanks,
Vijay.
