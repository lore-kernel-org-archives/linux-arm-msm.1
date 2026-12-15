Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321065;
	b=YpizreAL/JboNvfhjCysA7HEKwnPQiySN84Ypvg8TaCzkbdel7bhfB+bPwZzaXUNJwb/
	 J418/lz72uhqaPecDM0NDG8GWEM2rkp62HYlKJmSi0TSwyVn4KBhNLIYuCn2dJoZgRWXd
	 5Px1bUfv+9SO+NooyiRhNQDBPsyX7vHyGUDWjt2cR58TVTjTYC+mzhRoVXqSDw/MiulF5
	 RZCp75WdzCSRdY+Iuh8m17NWYEy2LLvR2CylkxmgmaVEamrRubP2VZwqWwQh6cZ33LZUE
	 r9nICeF3e8xalM7eM4b6PX2lAHi9GLm0eu8Ro3zttyzAG4wdm28l6EAWO0TuFKbzRJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
	b=rbAMCEd+uJQxjlE0Jdil72IcIg77HzCAkBnQWkcoQ+OvwY3Pk6eGSwr4v1RgP679vfPN
	 HfmNwX+MVJOAONxOgBE9tvZ2PZ86nOL2x+WcCe5sev2Pf8EVrK1JdIX3jtQw6peUWKkZp
	 lKmdLtfAH9pVMh8f9e/hFGJvnGD0TftwXms5z2CRqiLu3sOIXxTOKCWC1vqjKkMjtu7Qg
	 OQcG688RB9ANl2DD1vSTBMq03WNumhfymztMOc4BeLUyeNdNUxTD1c5yxkBuyYWTMQ7kx
	 3x/V6gftZ0NgAuPqu0avsMnAiAi/moPD0JHor2VUR+04gPIjDdId2bKZgbr+vqLIC3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klb2OHYB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 646B7606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 646B7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=klb2OHYB
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF53FlD144732
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=; b=XIOQ05S+npAv2J2V
	5osUtuaWEo5RVu/PLNC/TQ/D7ZQF3rf9MPKumMadneiBNYpzR8ry/BPWuDRznc1U
	JgWhrvJenbIBskThhJoWwldr9qXHrt/Qmx8jZxL8OezK6Gwk1V9CWIcSdKQU08wH
	u+YTnA06IUZOXxmTNIJtsh93ZtqeDdWIotnVi64AFZlSo5hTWdjW5uBCQTveIp+l
	qMlUGJzm2YJ0vgSUMgMOcHPXHZRqGMcvNcm7w4oOk79wIneua7AkSJsh+YuQ27Q2
	24pk6W7vtnXiZ4fAEWYqGep1wuFYcme7SRB2raSMNqFrH9tEYLFnXCgjf57mnYp3
	beCqOQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mgjp5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso591715a91.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321063; x=1797925863; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=klb2OHYBgz/RifrBT3PAmbrQcu9iXqu23FwKiaBOm6QHOzaGwFlSOoSMptRKIxHY7A
         tFayOl1mCegJsUf1GQuotdnwK1Yj1yVoEagHMPgXPW145DlhaZFf3wr5ZgjYDcgShJhW
         1h4dyyJ/Gk20+GLN/vgdTrZJqELRGPjAl/x9uGxURDU4FVFhYKuvUwdoPleqVurIhqDf
         /nSmdER2FarXcaLfFWX/xhKnnrEd3Ku+oFoFDl9wNg2rW0ICEWh45dui3RmdYQX72zHo
         hBRo/Yazy7X2Qk2O3eZntcJwZjRR/gievcfmREZbC/UwAtXeQZTpjh+wGVqPPj5236/Y
         6neA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321063; x=1797925863;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=OgnGFD1X4BpSA+vWiuY8TxUbez0KqIlSc5FRvrnHinzbuLxMxkWWN/QRryiXLgzO0C
         hH6FvUOLGouzA6rYE2SdNT3sxMKenVpmX8DmVkp29UEcOx9QxLVffAjw1LiASYI55Od6
         VPta7dtQ3DIQFbZEDSco0F9lqHY7AoRdR176Q/plTuySmCIIydIppqUWBwkN357JD+Y1
         N9d98AYWJ/sCaO7PIG22+6qVScBEd62OpNqn0apNtlI6aVLnbZgN1kZJQK4ijvBLBoeZ
         wwC7Cb5JsZkzUs4q0df/VwJXQWgSYr0gUWFdrXPg6tCsc0xFatNfsy+zoRxg71kJ6M3z
         5sww==
X-Forwarded-Encrypted: i=1; AL+hErHYooHo2uS1+jlU5byJCwjI5ujIwS8f6aeTrWbeZF/dFoWRoUVdlIG99gFLF4eLle4T2t3Lug9n9Tppot14@vger.kernel.org
X-Gm-Message-State: AB4q+uFUa/sfZ3kByEdO47AEJykyj5rz0nlom0Y1W2HT7TZrVJH14ciR
	pbXfK5hlsTSjSwg0vM/SyQi/bZuujWOEdPm4DvGJE9XECqoAXqaePM7Fz5HND1EahUHntV+uu+w
	CXqfeu48uZhbpNL4gouUo9gO7xPkoAFWow2NVksO51nQGudKJtZGNwgvLeC94ntEn7tiJ
X-Gm-Gg: AZFdTZcMLWE+bBxr4/8q5yJ5C7iaRlhN/5YJ1wDcHxIUYLvXib6GZ282SzLHwk/gCUG
	HcARkZpVxxiEUuei9CZEIIhq+/YUHNHZftP2QPdmiR/SkryhyU4XQfgo8wZ8K7pdQ0gcNthUIsy
	1XyMHdgppx7Q3isH3w71GTOZ1/tuO1nyqYREfyUuJMTSOcA9Ez0sqVxob7F/U73j5cR08LGE1P2
	K/zwNNH67Q4Vrm7LXw5xFdCXV+mOHjlcF71QojQDNsRP/35/+RV4mwh0/X01IENSx0Xs+cl3afM
	/Dl6TdTHBLhTK3gq/brVafGUxwSWP/LY4HLhSdsns378tdmmgtuFmepOCXYELGLlFdPE+A9OCaU
	2/W/36SwQKLAxiFQBlj4qQFn9qB8pJK/MZ8qlk87AUqmS+yRH8DDAHlmJnF5RpRh1ZPAqA33EXY
	k/jtiQCwXMq91F
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663302a91.39.1797321063389;
        Mon, 14 Dec 2026 23:51:03 -0800 (PST)
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663276a91.39.1797321062724;
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Message-ID: <6f22ad37-03d4-4bcb-ac37-519868601ce4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:59 +0530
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
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: MnwAZSBNB-vYfbpavhhs-byzu4h72FNt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfXyXgblpab+n92
 7O2I1lqQSjOGkobxXiDnm/Y+773zAm7Yu7wKpWAvheJfievJ86BpFeIRfHmO3/ffVdRWKxtWTrj
 M61c/QO8xXuXzOy/AY84qNPd2sg/o6XKDOz5Gk/Ou6i4je4AfOaRr64thJi60TpVBs1glwu1Vu6
 W40uinFimQcvgi+8j4e9u6QqBW7n0TbLYKNX3rsRrBNznOm8+ia0GGSK4kw7n92TQjvkaysq5y4
 wJy8kX1DZYZGy1cejXCs6dnS3r87g4BMq3CHA4Kjr6vxxvskaJLM9muVTrDBXu8uHybfzV9/8a1
 1o0tlFjsB1iFkZQrpzhPI26Z83R2MMOiYZ2/1HjU+t+UsQqbyDr9PyuBV832kjixJLssb+ssex6
 qFYa1xJwR1IUAVswLMWpPFmrEI/RTPIapzBnRsRk8LYeI9Tgm+KUvH0c3jzDDkLc6cNsNoZcdam
 zLJyL66/Obic3F+P4sQ==
X-Proofpoint-ORIG-GUID: MnwAZSBNB-vYfbpavhhs-byzu4h72FNt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX2fCKE4Yj6TOc
 xCSNBfq9Xn5Q8ry9cZ2j5q5EYWhVQkufKuTuOhBer8zhvkcs5Wk1sWKLYO+yi9pUNpcFAiULWWn
 MGsKgGPFteym0VVLhlZQ6K9Bn0MUtRU=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b20f168 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
