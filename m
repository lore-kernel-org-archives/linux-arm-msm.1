Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803675;
	b=q5EnN8C5VHS3z3QdVsa9Z7i0eZr+5kQkq1rBxL4+jfaeFBEhD8AyRzs0U0tUymWWFGT/
	 yg6+5q5PI238Z4am5BQWnQ9qSNRaG80m93qZPoTjg+U7mSyToxX3/MkFxZ1doS+rjyrlJ
	 htgPeMeA0Hrij4vsG1sx9GlwycaY8nvAPw7BZfDuqmwgsGuWtqre8j+ot4QXBMowqxILX
	 8ToYYjO/eRYviDMpj9Ca5J/nKEzPZZ82QV024hSBqPZXs7cGuOOgGc4TNT5WJ30bPCGd4
	 Iah9pgT2+SfNQqEeM8bEjkynRZ51P4ylucxBxwfzpvIhPsOnYLvWJL1c3P6EmZmyu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
	b=lU0z3KhsZTrTg/8HF5gCVEytTDVrsywyNJHwvKLOP0BLg/r69wiBNDsazKsZetV4zIU1
	 C42NWKawocUPE/2yUisVaA6yJRlNtNT77HLdWGNQG8laoWg0B8djYSZvPfX5bWtl+Z0nh
	 fWIMQPY82cfHRdg7nz+xdNpmhOflnLvPlGAdFO4W4EslZlWDiPeu5aIrYF3zdeu6REfXu
	 pPwqXSIXNcA3qDYkXN9jNekTIk0oP86LaBWF+23fAcLoUqSWhZ6sioDebppljFpI7Fp0m
	 hgBhGlgxm4c5xyW3QdxQWy7kJ0dEfgBr58Lc/+/DJE3iqKOvpvdushU7E72Qv93TlFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD658606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 08:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD658606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o5E75lUH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A393C0QE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aI3I1467453
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 08:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=; b=o5E75lUHxnkQXzux
	km/g9F6zHRpMPZA8oSEDHc/3YZ/4B3rgBy7nOuj7AMiyLKkXi6wfJoPwWcX96O27
	SQliQ05xbFHaPimjuaaPsqwvbPvbgUzGoZddHpRp7mpf8E4k4PcqatuRAdtNS5JV
	z30oSqYR10GDZJAv8DnZR3Aq76XpdGYuDkrwbF8uFH/fjK/tBEQ9VUwg8uxXYns7
	TPrjfIpUsV1be5K71HKOR1GUra166OemHOpW8CasCpQU2AYyAjPVvHt+aQm3OBJl
	3JM90y51k5Qnu95X9Cxf0Qazt7s/d03Uv+6Pybn87gRqze77qeR7sjo00HZjNwbb
	qpr26w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererac6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:07:54 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536540909e5so1554191cf.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 00:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796803673; x=1797408473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=A393C0QEx8/P858Zk43noYxPzU9b76/L4VZqv+legTmcy5oIN2m37hyN3HIJUFzyIk
         /F0u2AslS2+hcHm52q1oKMakGAWQfy4uBS+//65Khy7XRSFNeaubI55jQNfflLjxbuVp
         5U6H8UrM5bpmuMiuc2kN11q8ctnBTupDb9cGxPXimlD5xn+uJnsgBylf3XigvVIIh7C7
         v43d4/6sQykuibxwIXpxX3HQvSrpjes/E0O1DyNFDRbiapMAlEMdkqABYSmaung2qU+F
         h9zRC17o/rHXmj0fRWhBwREy/53YSBPYkxpVRfSmwF2ExKrWGzjGju1/fQhU0bHU9rc4
         EUcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803673; x=1797408473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RayEHqXfsxSxqXO2rpBXxsg4gYYzGg4j9cKPyqka8QQ=;
        b=ol8qsqBzX4CmFTtCvC1+wQ+2+o+JCGLnvL4RKUeZDeXvdliPPHsGgFNYu7ADt9oKmF
         go6QpyqsJCmncW7asRewQ6BBnFDcWUGkMHXVvdrfDZPLqUzKVB9JyuiFBUAKSWeDRIeP
         /d2C6QBtaKlSdCAfKar7tli3jtCmvuefgbCLU0+0L9PiVUp00OKR2sZSZgdPPBWjsCIf
         47JfPWRHQ5MZFZyU2dB2qFSiGKrrBIPU0d173VB9qTzqfcmF0WVu7XBFTu7cr10nnBZ5
         GS++kh9Vne3k/D12BjdHEevBZbMC00jt9UDDFiy+vEXNd4gyuZ8A1wm+3G2dYzw+irtY
         O4JQ==
X-Gm-Message-State: APuU4Z+0hfQHQ8CUWXC/1f+QZv843Bor0Af/aaV9bGNSDOxzfvQ89G8z
	N/qrRVNiFW2OawjyYXoB851VwQixefrTHFGN7vFLa+1SfaJr4uDIS7w2miyi+sWDaYsLMUDRZj8
	mPR1vAWn7yaRqLETEjKqxQP5Db4xDsXwNo2bS8N1qONiLik7nSd0u891XgqP1rl0LAkZs
X-Gm-Gg: AZFdTZdHbQiczaCVudV2NROVrcfkAN/W922Y/aCMjRODE6OyUBPtM0DRjYb/RnCuH05
	Sz1OeSl2SvwOvVfVja44de2C/255cXFVrUHgUZ9i5zHyHXLtI1e2X/OIbwBsdWSwNveiUrFyc/3
	vBQIpvZ5Q6Krpy7zukP1/phSX53IjX2TgndVlJ7bHRYzZfsMJm8HcsVhKKCkmK1C/K37f2/3V0f
	RGbgV2GRPwb4zttXZiWkQ0BZO/1zkgihJ31qBOcGXuepYQfaHipLZ1QvcRc/hLFjC8Zw6eFrFIp
	WUmMeCSajxf8zOMuEFBtXqxL9KAwBi/HALtFc5xV8PJiJS0uv3l2TT97TpOjG7m1/fLb63sPKlc
	YyLul9JxfoWfKb7bDgE5wJ6gfdYwWJoWtkGBw8N5xAf7TEWHcAALETzXhr6n8zvZFf10QUg==
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5233231cf.0.1796803673168;
        Wed, 09 Dec 2026 00:07:53 -0800 (PST)
X-Received: by 2002:a05:622a:e156:20b0:54b:18a5:ce08 with SMTP id d75a77b69052e-55e84ea137emr5232761cf.0.1796803672554;
        Wed, 09 Dec 2026 00:07:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bf7ce1sm56963166b.39.2026.12.09.00.07.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 00:07:51 -0800 (PST)
Message-ID: <cf4a16aa-77b9-40e3-a012-ec4b3f97ec89@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 09:07:49 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: sdm845-google: Fix battery minimum
 design voltage
To: david@ixit.cz, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Joel Selvaraj <foss@joelselvaraj.com>, Vinod Koul <vkoul@kernel.org>,
        Sumit Semwal <sumit.semwal@linaro.org>,
        Amit Pundir <amit.pundir@linaro.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Casey Tunturi <casey@samaritansolutions.net>,
        Alexander Martinz <amartinz@shiftphones.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        phone-devel@vger.kernel.org, stable@vger.kernel.org
References: <20261208-sdm845-battery-min-voltage-fixes-v1-0-5146981795fd@ixit.cz>
 <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-sdm845-battery-min-voltage-fixes-v1-1-5146981795fd@ixit.cz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfX87D9SifTk/+h
 5nU+ZLGL9DTPydxDBG1jPH7IAwHLkbNGzZKzJ9BsHwO11HhiRX/XRCd3nTNaFZD82n4c1BytbXy
 dStGkAVqq3tULiflttnmVhnNSxVfYAYmxGOc6z4CogsFre2WjBp4Arsu3+4L45iOq5l76rWLnkY
 bWxcmVboo0YC5M6c+TEYuQMSN3Hkkqhd03cFBM6l8sAuw/nmqJ0HtQYeSSf6VslpWf2Bu+DMEPL
 B51/O1DyTkk025FF5yTY/+b4ArOzilIeq6LosLPaakFBzEvV9oZsjb+mqfX2MfOX0UdrVmHwbom
 L6LVDG/ZasdbavgSMghWyZBBr5bw3G3WFNN551SO3V6l6yQrhRCgDtNAeaJDyIka5qfdz3wWI98
 FTDaLjE/kxU7yVnnaT4utahNlSsnb75THDuUnz84WOkrmvMcxjj3fDtGiPDNdpvlWGs8/30Bj8B
 cnBOhKNXp96a6E1MQdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAyOSBTYWx0ZWRfXzqvV4G1RFw91
 WGOxSSu7kDEXCwUkPjX+npNfJXMmCcgRNw0ERzXnaNMjguW6XjWCHSUQKxOXWQvCxi8k6gF6y+z
 pn0MaqGh/oOy/dnZMUd38e61wUQuGls=
X-Proofpoint-ORIG-GUID: 6MDh27B4wNVUA1rycm6rkgea3U5C5U-x
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b190c5a cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=693wIOSVd_ZVeExsg24A:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 6MDh27B4wNVUA1rycm6rkgea3U5C5U-x
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090029

On 12/8/26 12:50 PM, David Heidelberg via B4 Relay wrote:
> From: David Heidelberg <david@ixit.cz>
> 
> The Google Pixel 3 (blueline) and Pixel 3 XL (crosshatch) downstream
> battery definitions configure the PMI8998 fuel gauge cutoff voltage to
> 3.3 V (qcom,fg-cutoff-voltage = <3300>). Setting
> voltage-min-design-microvolt to 3.6 V causes fuel gauge drivers that
> program cutoff thresholds from simple-battery to prematurely report 0%
> capacity and trigger low-battery shutdown well before the cell is
> drained.
> 
> Update voltage-min-design-microvolt to 3300000 uV on both boards same as
> vendor does. Vendor critical empty voltage is 2.6 V, so we're very safe
> here.
> 
> Fixes: a678adbf2d22 ("arm64: dts: qcom: Add support for Pixel 3 and Pixel 3 XL")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
