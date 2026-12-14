Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251841;
	b=WRucdypSi1JCEeHa19pvxVO1mmyPb2a5mUBuQGTUTmjpK4yYHg1XX0btAoYVvrO/QYfY
	 jFknseGwfgNa4KFhZfbsR+u++x3P9vJKZnIuLoJtp7XkRAVbE40OCLA+zhL5RUWIToe8a
	 FzhBzO9+gTuRqBFHNCs6g5yWFiWzyqOijUk0OsmlhVDcemZ/TJSNMx64MguNT1zOHaju9
	 NErHV1AKKQnJBEjyyZVdAroutNW+3NSSZS/5DJwGMJSrTSfapArfOmz55zn0gwsR/fGVD
	 OEABXPXQ+f/8XhWR0BguDOSbjNPKlu8ecAONuj9PnjekWoHTKXHTeFM/8H7tn3+kBwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
	b=lBqxzp+EvrA6j83AlI1Ykjhnfzvmlh64vN8CMPM2BDoHkYsa+5DPoaLnMrpqe5j7ZK6F
	 qWql/D4KkfzCkK83k1sDMlO1+pTXjlN2WcUqUdh7sLvHSVM3F6T+Wu7vRgCt7PGG8FIL7
	 Fl3SbjNANlQNvhjc06Gr9XH/LJynoe92M7d+0lZyDa8PKpHt2lyuTBBKeGPjs72DmTxJW
	 RaVw4LFKf5Nr8qK8wOAvvLY9TmMN8ESmz+Q5obrwB8w5fnRQzUNVYAyY5w64Hf7Gex31s
	 iPqiIbmlqJw5sgM+FBjw03o9M2m7/xt1/KZwbT2vt6j1YpzjZbPfua8BET8bFJb/xxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cz/+ji6G";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="BR1/sNyt";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22148606A329
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22148606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cz/+ji6G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BR1/sNyt
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHYaq1966705
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=; b=cz/+ji6GiNn1BGs+
	VmpDPEsFpedMqRd1fjI0KqZRTx8gce2DncFuQsOTbqcz8goxt/aGVe75jJ0wmvoY
	fxy60cdMbJn2U8ejDuQIDMJtdOvSKrWBpno5+0vO/WDFfRJjbFYE4f7BvEb/5/KE
	L5bV85Y0rT28V14zqtdNRKWgOWkSxvNgUWgI68HYtEMhArViv9JMugCC89X0t+i6
	VyHOKZqgSFe2Tp3sDi35TsQobWi/Q+Ycl9cY34XudKsARomtT8HmTNSdrQbRZdGL
	eja/NjhLsH7SR5qCODPe3BSeI+ukEoNF0Tk1lXf5MmhpgWgr5rYT2H0t9Bp0sU+n
	wp/ymQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8qm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 12:37:20 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55dc507006bso11325781cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 04:37:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251839; x=1797856639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=BR1/sNyt17oA7broOGtW9G7NKFsCexaCFx1kegWhoes+8zwih6H39KWQxdvGqkah1+
         u4qv4wQUg0kaAjsynVxobSrwmra1/dNu9c4RqSy1gTfaQvMDZMZAMsCT/jelU7Io79Kk
         q7LpplE9BwPSKtFJrEn2a8K9PsGJA08T1BmPz1ZhPTGiBWdEs6rwm9oy0aHqdxXSqn/R
         k6qiKyUvEsYfIPmkzRgxuIyvXOrWuKM6rN3y9rfTUqkk1h1Z6viyAzLY+BbzfT76DQQ+
         IUJvjx8x7jnjflTabhvoFrBoCWWrlr4AgdQMeMj5idZLt9t3F64Xfecj01nUDjTJnxK1
         N2QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251839; x=1797856639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Worb5O3TnmR2aDmcF+cmtMlH6QwUIh+Rz4/+Tdk2jjM=;
        b=k/ReuhMQfN+hSN6DMQnUrwzagWYkDFQXkQSvpHGX3d1qK3Ug9pHIi1aRPGZ+fXgklX
         MyktKPGIAJL3ixkZW1bjvolBLyRAELTqM1FPOVna1TsFfJySrICo3pxQuNSoFzadiUnh
         YXc0Y1qboSZy1QJRGGJQLtPTZ3XLhhdtimDoYiDs9qga6ViufoXBIxQGorOhV+AOFFG0
         BFjlrKza+U/wnW+Wxp7+D0bgtr1P0CcoeEbzVAUl++ytj+o53xB6I29eLjV0GdgBpLVC
         ACdfvni+in8+77KqDc4wF68oqbOic2MS3tPJn+tTUb5YxnUKJF66TZke4/WGL4ZpZeWH
         PXrA==
X-Forwarded-Encrypted: i=1; AL+hErEZDIM7tTZx+zuBzZz2z6Wjo+gLZrfUxAy/hqhNlNqIEdoeqFcNedaDRbHVdb2hcFtw/85HRL5gl+QYK38e@vger.kernel.org
X-Gm-Message-State: APuU4Z+02AjyFGczrUbUmYtyrAZ3PnOFlpPJy+Kb/50ijsHSG0jDSMSN
	pFZVaGPkYMUExJsN8gFHr2e1sir01OIcdmuYQWdvjR8ZYXFFHszKbbdjiy/KwCOtRzaQkKocQPM
	Q/CAnZEXS2sYOsBrAzRIs+F1PVXclVL54rb8eGYhb1umPVO1BRLLaW8J8dSQX4vCMf2Xf
X-Gm-Gg: AZFdTZcShAlzWHWCTinPH9fekYByqqrN28hDj74p0sDM4cHjfBjb6fcyODnyUzROEGC
	wazcrhG+P0U/R/ZuSyjQ/f6ehdlfYDQx3/QDa7ckWDg2NrpVavoE2hTzFcxF3HfiopbH6P1+tpu
	cZujiVjLzLMSkKqFRHQTcUDewaFFZgb007p9brMorMCh73XGETAIwVst+3Utq5N0zbgaDTLTHPE
	ESfWcg7hl8e+rYUj9He2xtR1PwZyJ5lQ9/K3NyRyJmpRY7ubFrp8z6GXFNGdrLoqDS9s/aPLi8p
	yHmhmdDTEFWGtgViwtOUtHSj4mAgGxx0awi7HX3tgXjod2I/JoIJ8JQ5yFohnli7ArdAjSYOo9C
	gCmJxolz+pUNEzOVqXSuE8YVTdy6Yvzj68FT2EfBNqdTl+1rmuT7Gx2jE
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141091581cf.5.1797251839307;
        Mon, 14 Dec 2026 04:37:19 -0800 (PST)
X-Received: by 2002:ac8:7153:0:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-55ea6bc2639mr141090951cf.5.1797251838603;
        Mon, 14 Dec 2026 04:37:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51aff244bsm1272565e87.78.2026.12.14.04.37.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 04:37:16 -0800 (PST)
Message-ID: <5d8b0543-9de8-41cf-97b5-430a4d2697f8@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 13:37:13 +0100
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
Subject: Re: [PATCH 00/14] arm64: dts: qcom: Fix fastrpc compute-cb unit
 addresses and reg values
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX7fDYZKL9Uno2
 XNQ0NY0XP3QVRoc2t89kJB2v4bggbCscAyNs6n5QFhFK4fKV9hnmSCDa2ZE07oQc+b/mLkYeq/v
 oYxZrI6rOyPGOAfaiM0D4don81FI+4x/dihQfZT1vpOYszrsHjmjec45rPUpKiuaWYulTl1JGLE
 XY/QyWa2s/t42teRcvwKbcGdXaMX8ETdvxnpHJSAuwF3rr4dYTl+nusFznmzjUz0T4YhlsDAHuh
 P+w10QSzmDJTvej9o1vk3Kdr6tda2x2FsWV+XIIaPXfRmXJiq+HV779vkKQ06OL/FEYTkljUSw0
 yhWPPqGjyJaFZtgrJMtCqFYFlBT3ASfUe77cPDU985RJVFToOCOcOX5Y/HiVkun15CkbVWQ0TbB
 QVUv9kaE35ISZTcMszBnM/zDjBSrIu6s7VmOG+ey9c92pYB4V7cxGraLA+odjKnkzWNMCrh4KMU
 /JFh+0HQGPr+O3iVx6w==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fe300 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rBYm7k62hI4qCaZNjh4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: 7yp1nQw3yBOIP3aLZEcjceDw4Ytplin_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXx7E2ucbNDW9S
 SbmDwXtKd0xxvUbmPpkZiNQD86s7BmQ6nQ6qB3S4JIdeTLnxRYXgmFiMGUNNQVSaoQFnWm++jX7
 sQ6hKQMO/nQJb0So4QCJCFah+dEw4JA=
X-Proofpoint-GUID: 7yp1nQw3yBOIP3aLZEcjceDw4Ytplin_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 12/13/26 8:54 AM, Shawn Guo wrote:
> The fastrpc driver uses the reg value of a compute-cb node as the session
> SID. That value must match the context bank encoded in the low bits of the
> node's IOMMU stream ID. Devicetree unit addresses are hexadecimal, so they
> must also match reg written in hex. Many Qualcomm SoC dtsi files get this
> wrong for context banks 10 and above, as Ekansh pointed out in review of the
> Nord ADSP1/2 series [1].

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

thanks!

Konrad
