Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645824;
	b=O9h3yAsvSOrghnrimVoPeyiffGzUuNRfzRBKh6cBiVihQWFmOnSTjnm9VcMUtrDMvnaS
	 BW+GuPuEwwy4d6oygP32i++eg8bhF9pUVM23Lx0H02R09OwnWxX7M2ZWok9/Lcxf/E0ZB
	 /SHh48npqWcQbCiFyou2cYZiZD17+rvZgurNF/RVHMt3Iao8JtI1QJhSkMFq/F2lrtJK5
	 En7z7kuwAUtSAzCsWDdclZTiEzIhKUr5yql0PQmsIg+18gM1YHMi+DAeErZMaiWgy+s4y
	 +JPYHJ/hmf3TSM+bbHbb87JwtkoQMXnOYBXPgpsjrSEPvIMRMl2qgNtZ3EQmgZtDlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
	b=oNGoOCDD/t9Q3xiMULn/YjFj+LR/MHhHum+auV/lIgXeBAHy9aMS2R5Jv9QG/bwBMJIC
	 xtuaQM56XiaF9k9mfBjUgHopAmwapzaxfD12eMbXMXoAzAYJNNCgEsZ3MuAEVuNnDcXgn
	 v49woMz4NvmxqxTb+PyQGb52Kdc/LPo4D4z1j9Ai0NjMZlr01jpMisxdvhIA+Zpwei0Yl
	 nwcAuU/9eeAcJdr2ZpSBslSl6d7omx2DeY7/9xAudIKm7m0sBRCcDQWfisZF74SeBpZWv
	 GZmulSP2aaWQ88DLlZtYvFbKOTvTzgIihb9aVcNgJYuqhTxqNvRqSzDaNjyhlUIkpPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1555F606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1555F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BEhrb+Qc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YuEYfsOy
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ2ZH2876379
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=; b=BEhrb+QcUE8PnmuP
	8HzdSgmn0TGPrARv6AZcZ9Y1gFkE6IjP/OD1LFBs69dIGBYNqhs5ji47thdZxi9/
	SetI2kC2lXuVIRisuY/T/11pNuC5y+B/gsdFkSyYYVOkiQunnsuOR1d/HJW1uklj
	owJRMVckM0YUDQcXpKB6/5vEiVVODTSAYlcIwBxpKcjfZXlE5H1s7K87v+wqlAYU
	3nJflhYvNuE1fQJ7+bwMqrgEO94YO9fYkT94xBmAeFX7ViwDTeIwwEUtjggUG6bv
	6fvkmBowzvHwzTC8tZikEmUCEeB0WMp5XbXy6BIUh9K0YHZj9bAR3Rtdw48+x74T
	/gh9uw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau8jgq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:17:02 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso6429481cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645822; x=1797250622; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=YuEYfsOy7IeTnpFdIPgNtnUHomBhzvWzdjRMHzZvd3B1EMVyDcyfD4kzxGdNt6jx8z
         uEZ1lTdsyjcPOgn7Y2oftH+Bd3/VDh4Aq+bohVpfysmrBApzPNlBpAdpF9aCaae7Fhqz
         ktKTe+SLOELdjQa6WrMTrMGqG/nLbnoZkqovywX9VYdyUhNKahhmC+nRQkq9a6Omov4P
         0nNcbOBy8FgsD8vrgEjoSkFmoSiu1b7UGTFXIv3M+WvYUduTz96oql89+MCwAdU4VxNz
         hV6bKjBQdY/u+xtgFTjzlbyswNYXa2etikCwo4NHRrXipaW4hNZiIwIWhA4fqWvpMiPH
         L58A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645822; x=1797250622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WMO5StEMf8zPPWnGcsYFFUsg1pTxIVdza5q6p9tNhyg=;
        b=jCEoPMuLMC0tQUgLi3DcDiWYbvGrHOHhZx81x2mNZC8chFxUBe2BMczghH3I9NYzG+
         YuE/vn3Q17lmpklCpCfjWdwtkLnOoWS+NDefz8aW+24pKWeAfbCXXrmEvmRwvTOwKDWC
         BhLsFAEEi/kEktsWY0i3kx8yCiPCp7mMAxbgixZ3/iy7gVGITh+dru46d/LzC0d4gwWJ
         p61N+ZCXgir38g99EHW7L6RJJPMr6JWDNzvG2vFbj8F2lskABdsPvPGwUeoRlG0x6Vwc
         QIKAhwGJFMHCezmtboB7O1cF7yRO7zfv+Qhs2ix+u++A4jtsK//bik0YSrKxUIZsL1Qb
         cE1Q==
X-Gm-Message-State: APuU4Z+WoostaYum+7MFuCltOtobuM3oRLvLxU4sS4gfrvqbHjiImgS9
	n3vkitkgxs0xNR766Q8FtsVQyLraT3ZewhsL2M49aJ4/8InJJFgwn5fB0FxzTTU66Kuls0kU8o+
	v3Y+zTJoZ1O6uu88pyBzQJC0CfE8+AlF7qaGL441XPA7KrG8hcX6tqnn2IHzUBxHghY9x
X-Gm-Gg: AZFdTZd8jKO1Ba6L8/73SAexPgvF12FY1ZQ88DEjsdaSrq7F9aNBpHBNZBR4sRUXeEV
	zR2s+1Wph8wa9AEU5FTJuO12lWz4dAYp1R7apR/TWadV4VBCfYHbriW5hQlUGVtPtpICAXLthQz
	9uRKv0fhHv9kgupD6L1ntJG1yA3NmXNS/89ENzHv+ZmxcFmxXVm6c75q6uM7mL02lm9x1QfNMwV
	AOECUVPQddzzqpjpRAkocHxlnbDmxmLV8Up6NEvQy4bJWgN2HW0h75K07yu6v5wrBOl8qLWBh4D
	fR1zLo5GzWyYRKPeNMew9suFmIfCLRdaDppFcOkvT+3z3cNqGhKtyLTYjTXLes6+hS04m1wukWY
	DAlmdpspdbJ7tNJ0w/8dia/LInYFHkkemaJD5B7sAK3LYOHBj2ApKz8EGIUvpOtyReS1yCQ==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080831cf.1.1796645822304;
        Mon, 07 Dec 2026 04:17:02 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr105080391cf.1.1796645821702;
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e62asm62927366b.28.2026.12.07.04.16.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:17:01 -0800 (PST)
Message-ID: <083d7651-3f29-499c-8558-252b759ea90b@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:16:59 +0100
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
Subject: Re: [PATCH 1/3] arm64: dts: qcom: sdm630-sony-nile: Set pin
 properties for volume down
To: Alexey Minnekhanov <alexeymin@minlexx.ru>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261207-sdm630-sony-nile-some-fixes-v1-0-14a00d0dba79@minlexx.ru>
 <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207-sdm630-sony-nile-some-fixes-v1-1-14a00d0dba79@minlexx.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfXx/j13irOEK+9
 EAvsX6Ddt4C0PBoeWtXDYE4RSOcRCbbEbHB7TyGx7nG3vE5i96TyJ71KMZvzjI2NEZbH0kEnZSZ
 A4L1nKnvLERJuhgO0kpNQJYULb5piKo=
X-Proofpoint-ORIG-GUID: mQvehsv3qLUrRM8xcZ0LklHAmdmGQb_4
X-Proofpoint-GUID: mQvehsv3qLUrRM8xcZ0LklHAmdmGQb_4
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16a3be cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=ZEkBDfZtAAAA:8 a=EUspDBNiAAAA:8 a=iuJBO5WxV2FOiJLjwmIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=IqjDwHP2KxQYjTbYCZGP:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX+bdTudvsxsjq
 YZ7bfDiNyf/G6iDOa3b9n+O41J7g+1r1Lo1BY4Y/+KaYCE3rGJI1l9RDgRFP7RKIMx8JIRdyGrA
 gm4peXuIy71o/8IYVJYZqvtTBINts55UJGUmPBM+Cs9dXISb3AGL/ArrQhnOXYB2tOn9C6DTgWq
 PJGPJMCWi8e4BmfTrZqAup7ISiMgbpYnIiGolBGnqMLkAhJ/W7fNeQdhp2qVJoVjJ6U55l9TR3w
 /kqo1uEBkWDtSc5jM9dvBnAb5T72xmi+J/lalyYBYebarF1Nf7KjpAJljiKuaFLoylbTSpWh/zX
 RzHfgb/Xzgd3MZ85ULHYlh8qRZ3EFkKvAcvcs6o/b9Deg9scy3lG5VccpZLl5CNJNFbnPgXDhHb
 couEc+q7B3xqI5blXAi2g8oqJCgxZ/fXMrKHDxDw1fdRbBOwQT7N88p/jrL6r5ISm9pUqEvyW8B
 Wwl/babQs7V8h56jcMQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070038

On 12/7/26 8:08 AM, Alexey Minnekhanov wrote:
> Add missing pinctrl description for volume down key (which is on PM660L
> gpio number 7). The missing description did not cause problems for linux
> in practice, but lack of proper pin configuration was visible e.g. in
> U-Boot.
> 
> Signed-off-by: Alexey Minnekhanov <alexeymin@minlexx.ru>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
