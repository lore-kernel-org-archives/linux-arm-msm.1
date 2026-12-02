Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213902;
	b=uox90q3nJYdDQZW3gY6YSU+z4qUfVc6iKZhT8g5MrgJ1r7U0j8uUCAsux8e3J9hAV723
	 kFnqdNPFalEvH5HPWx9hTOr89wOJyrW1O2EX/Yj2H1hDmJtHmNgiFvKKVqPvlbMBWv+9O
	 FwSe58yPVMF5061z0KgENTFMycecB7PjILk1HHQmCyZze2IU6UqHpct9+WLyXDnM3FcwO
	 DVCeeX8oPXu1DWHSpefjZG/tFzvNudDfC4du8gZujknDA+FY7/Odt86p7ii+DBSmDqQAX
	 jdjyNE7q9RMWulk/JYs/lRgBawsmhkCeBvnY5nTxeLVn2IiEL54vtz+UwSbsldVHJnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213902;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
	b=26TNa02Pa6fhj1dc5h4tHfKxENKle90GQN9qDrmrCJcrt1bm0WJDsGWsdYjMr8Sa7Muo
	 NUTm5VnJM2tLcWKKZ90dVkRhtqaoB9VjnbIEayzkhkD0MzEA5KNyGuY+2Gr/OzjzoCS0m
	 /n4xXd+TLRlvNZ2Mxsm5+RKFnQRq4xGkt5Mu3lJTtwIaY3A6MH6+G/b+OxgPeG6ECiiYC
	 AriXCdrqwWN8y37gV4mFmwbmCgo7QSg0OqOJxc5tmPUZrdiyj2hayFA/5m6fo81m9Rvil
	 xrFw+TNiL5lCsKw5V+XoAjreEklA/dH7BhnpTQWqwCBBj01BhMCkO0voIADW70vXO8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29039606A685
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 12:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29039606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=afZIfq47;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kJWAsdh7
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B524d2143286
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 12:18:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=; b=afZIfq47ATvGk0KH
	dGsZLVBfSbagyLck7jCEfh3mlTZ43Y9jzL5sTge7UElS0TON9nb+g/vpeW1VDW3q
	mPob/GKC6AWMFmvEiSCQ3gvWaETgMCfH4x2bvjMLCxFYPbtyn/qJAvdp6PZFkJLw
	uZbrSTqcGX/3z3jNbyzk8VvFKYP9dN6BSF2ar7qC/cchHlS5kFRX0Vl2g/e/JSkD
	FDI8bSQVBstK/uvxj4q3GfL7N2TvZJvUA65XrFLdbHC/xKtPt/5qQHW6+rOt3ITk
	SZylLI3NjSgqP7Mv6Ln7y+3syaq9Eyk3wuREqy1k+TqG4yPAMxJOSHljfxHE7vgG
	zz+9JA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56g852-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 12:18:20 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-943fffbc5dbso110222785a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 04:18:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213898; x=1796818698; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=kJWAsdh71CysEjoG+eIS7jqYntUAVGVmBxXWqTh/xKCsclAtWvcACDw0yOeRmaHzc0
         I7jKVIusIb6fwSxIMRrEncPoZ79eePd830bu6hmdy5sl2QQMOHXlmO+5rkdgLam/6oBA
         qBWJiRndRYas+aD/QW8GwcCQmWGm8cRCTgV7wK10nT6Fi1T3txuzakvohhPqaUGz4TAT
         upxJwfxezuRnJxbbR2b8a6ivlIDlm6tba+0Dsi7rf4s3zbuYvHnhT7etN7tsb4VRmDm/
         ymLG5mGzoeYnexf5tLQGBvZMo8+UYaUZu7fHO/LfcWsekxJq6yE1PiNju+74GpHDjU/+
         K/vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213898; x=1796818698;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g8TWPBzd0yN0cskMinOxcc1Iquukur8ZQzbZvnJx+sk=;
        b=0PP0nsSPJi/sl9J4gXeaOryxZ/pTA/sZJcAY0AGWJN3CBKw44DkBL7932LGrDqQWW9
         lmLK/U/nrwMcTC1M8UwtE6O3sFkubrFFLCJX+uGNpMUlTO+DmAeecVxn5ZowYkSlNdRd
         EJy8ybB4B/MkkTyL6hkW8MMgprOYvHOitdXNvtVM7N9LsFLf4MHolEXlbN/bLJEeQyIb
         30L8B9ZgSHLM5YI8LX1ORgkVeq3RBdeDeAerDPoK2TUmtdfilWlfWrEu8UCN9U92E+8l
         OPusBn6o1xkHsR3Df8/DXlaNOcuu43x3nIaTWz+IgN1JPXrGhZ5V/YVXX3V3q0hT3Kw+
         iORw==
X-Forwarded-Encrypted: i=1; AL+hErH2WO6vR/dcvb6R84DGiLi+qDu8zPlPk3c9a82XJvRVFaI23y3LCB6hsExCfpcjDzls3ftDNsAPPQPvh3cH@vger.kernel.org
X-Gm-Message-State: APuU4Z9XUeZNj2WTE/Io+tpxL+w13vjSbdfMWNo8zV2obj5yKrnppt3I
	1NwMDyPiWjgz7Uy3/GlGWLI7rf1+V5+mZXj70wbq+IbeYvliaMPeI4ZV93L+ZMXbXIaNJq2PLtI
	Nkg/M9BnDoISM8ZHz3FvRCMGuR3HZdZl+HE4vmb0TlBRIj3rp/a63M+BdxRWX3M5oSljv
X-Gm-Gg: AZFdTZe3VSi0P1HTUSlLie2jSINgE0oTI/JtJI2Vf7eZP+eMKGbJ3HWo7/kIsKRNyaI
	rPJX/CY8UbsrT4ClRFLuQSwMh/+TkKC/w0ix4F9yT2sV5MeJvK/qKBBnwSRjRRvWjmdJZgigy1f
	ZxSgVfeOBmEtf9UU1jaXH4QJecPrjGOVRrY9QlF6HGV27egZYVAvD4jfPmpjaeMy4BwQ9DVgU83
	SdIJzHWdKdr70Y4ehASCIrVqz/IZtxsSHNhS8rGIMFNyfuwYXXmHI1zn/PQJkaUUU+xOiSVFwWY
	IEETENKr5QBQ6lzpnlT2tzuRcYe9YeCW04fOwTEVDFKb4uPQ8vtjtzLzohK4f1dPbPdDZWTilL0
	YuyRPE+nE1Ir2hgb53cNJ6ZEy4WdQdoe5GoaK1tb8dwg+UgmQ5Rjp6tFKKkvbf5DyocZL7Q==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558734285a.4.1796213898145;
        Wed, 02 Dec 2026 04:18:18 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr7558727485a.4.1796213897681;
        Wed, 02 Dec 2026 04:18:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342699366b.23.2026.12.02.04.18.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:18:16 -0800 (PST)
Message-ID: <8e021606-a95f-40ff-83a0-7d7b348d268a@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:18:11 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
 <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX1JI1RNvPVdaR
 xAiW89peF6MMR+sK2wdIjXmY23aOiPmAvwk7Nm4onCc9h6Y2ypatYWETW+pIRe3ORCd29EyzOnd
 4tr6MkF26zTxmVvnb1lsM+gJEphlbfM61R1ZCRrOUKOcrlr2Kh55bfmuB9q2xYPdr4VYbDUWNRL
 V2fHKJ4Q253c+nr4H9uMOI+Ztkgcx4TaANqUU3nUTANPaWiYL1Mzg8egbvlPwTayK6fiiZ/tnfr
 8EiwQMy+qpPzMQ2wTOkkpkprhpNSJAasHZmgrTEj8l/n+Y5PyuHwTXVqm+MYurA+W2VHNL4vvda
 Q7JpRH+5Av0l3c1p0khwOL+NvG5+m/zxRJ9YhKEndJHuoAmVqiGy7XE6YTqtwMX01xkrCW6BuRQ
 trp+AlYcZIOkdZRFgCV544FNZbl/BKBorciYtvRb+3JmVGDPUux8hcZPxZY2nODeKIFAUP3wSoR
 F97Wq8zJGgHjLTzeDcA==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b100c8c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=rkni7ciD8VbCVJYVBPIA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: tWQTwluBqIplMqqbTAsyK4bcQNv0WOHl
X-Proofpoint-ORIG-GUID: tWQTwluBqIplMqqbTAsyK4bcQNv0WOHl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfXyNmGhjltR+Vy
 YIXv996RQm4NskbDXIFVRm5IAorOaZ0e6SZ0SgR4GaNJmK4Yi8rcrM2K+9Kzlb+Xpwm35ffp4Jr
 yoq/EByYRpjG1dFTbGkIy51fumfcXvo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 12/2/26 1:15 PM, Konrad Dybcio wrote:
> On 11/23/26 8:51 PM, Taniya Das wrote:
>> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
>> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
>> Shikra. This lets GP_MND select the supported PDM source clock rates.
>>
>> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
>> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
>> ---
> 
> [...]
> 
>> --- a/drivers/clk/qcom/gcc-shikra.c
>> +++ b/drivers/clk/qcom/gcc-shikra.c
>> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>>  	},
>>  };
>>  
>> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
>> +	.reg = 0x20028,
>> +	.shift = 0,
>> +	.width = 4,
> 
> My robot found out that on shikra, the register reference claims the
> field is only 2 bits wide

And on talos

Konrad
